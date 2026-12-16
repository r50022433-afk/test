extends Area2D

signal defeated
signal phase_changed(phase: int)
signal player_hit(amount: float)
signal sfx_requested(path: String, volume: float)

const EnemyCannonballScript = preload("res://enemy_cannonball.gd")
const SeaEffectScript = preload("res://sea_effect.gd")
const BOSS_TEXTURE: Texture2D = preload("res://textures/ships/boss_iron_king_v2.png")

var hp := 18000.0
var max_hp := 18000.0
var attack_damage := 48.0
var boss_speed := 42.0
var phase := 1
var previous_phase := 1
var player_ref: Node2D
var visual_time := 0.0
var attack_timer := 2.2
var warning_timer := 0.0
var warning_kind := ""
var warning_positions: Array[Vector2] = []
var warning_radius := 96.0
var warning_pulse := 0.0
var core_dim_timer := 0.0
var charge_glow := 0.0
var barrage_shots_left := 0
var barrage_timer := 0.0
var barrage_base_angle := 0.0
var lava_zones: Array[Dictionary] = []
var lava_waves: Array[Dictionary] = []
var hit_flash := 0.0
var intro_remaining := 2.0
var defeat_remaining := 0.0
var defeated_sent := false
var mobile_accumulator := 0.0

func setup(target: Node2D) -> void:
	player_ref = target
	hp = 18000.0
	max_hp = 18000.0
	attack_timer = 2.0

func _ready() -> void:
	collision_layer = 2
	collision_mask = 4
	add_to_group("enemy_ships")
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 126.0
	shape.shape = circle
	add_child(shape)

func _process(delta: float) -> void:
	if OS.has_feature("mobile"):
		mobile_accumulator += delta
		if mobile_accumulator < 1.0 / 30.0:
			return
		delta = mobile_accumulator
		mobile_accumulator = 0.0
	visual_time += delta
	hit_flash = maxf(0.0, hit_flash - delta)
	core_dim_timer = maxf(0.0, core_dim_timer - delta)
	warning_pulse += delta * (7.5 + float(phase) * 1.5)
	_update_lava_hazards(delta)

	if defeat_remaining > 0.0:
		defeat_remaining -= delta
		modulate.a = clampf(defeat_remaining / 2.2, 0.0, 1.0)
		scale = Vector2.ONE * (0.8 + 0.2 * clampf(defeat_remaining / 2.2, 0.0, 1.0))
		queue_redraw()
		if defeat_remaining <= 0.0 and not defeated_sent:
			defeated_sent = true
			defeated.emit()
			queue_free()
		return

	if intro_remaining > 0.0:
		intro_remaining = maxf(0.0, intro_remaining - delta)
		var r := 1.0 - intro_remaining / 2.0
		scale = Vector2.ONE * (0.4 + 0.6 * r)
		modulate.a = clampf(r * 1.35, 0.0, 1.0)
		queue_redraw()
		return

	scale = Vector2.ONE
	modulate.a = 1.0
	if not is_instance_valid(player_ref):
		return

	var hp_ratio := hp / maxf(1.0, max_hp)
	phase = 1 if hp_ratio > 0.60 else (2 if hp_ratio > 0.25 else 3)
	if phase != previous_phase:
		previous_phase = phase
		phase_changed.emit(phase)
		hit_flash = 0.65
		attack_timer = 0.9
		sfx_requested.emit("res://audio/sfx_mech_hum.ogg", -4.0)
		_spawn_effect(global_position, "explosion", Color("#ff6a1a"), 2.3)

	if barrage_shots_left > 0:
		barrage_timer -= delta
		if barrage_timer <= 0.0:
			barrage_timer = 0.16 if phase < 3 else 0.12
			barrage_shots_left -= 1
			var idx := (7 - barrage_shots_left) if phase < 3 else (9 - barrage_shots_left)
			var sweep := (float(idx) - 3.5) * 0.16
			_fire_molten_shell(barrage_base_angle + sweep, 450.0, attack_damage * 0.72, Color("#ff5a1f"))

	if warning_timer > 0.0:
		warning_timer -= delta
		charge_glow = minf(1.0, charge_glow + delta * 1.4)
		if warning_kind == "molten_trail":
			var trail_dir := (player_ref.global_position - global_position).normalized()
			global_position += trail_dir * (boss_speed * 2.2) * delta
		if warning_timer <= 0.0:
			_resolve_attack()
	else:
		charge_glow = maxf(0.0, charge_glow - delta * 2.0)
		var orbit_offset := Vector2(cos(visual_time * 0.55) * 290.0, sin(visual_time * 0.7) * 210.0)
		var target_pt := player_ref.global_position + orbit_offset
		target_pt.x = clampf(target_pt.x, 240.0, 2640.0)
		target_pt.y = clampf(target_pt.y, 210.0, 1410.0)
		global_position = global_position.move_toward(target_pt, (boss_speed + float(phase - 1) * 10.0) * delta)
		if is_instance_valid(player_ref):
			var desired_rot := (player_ref.global_position - global_position).angle() + PI * 0.5
			rotation = lerp_angle(rotation, desired_rot, minf(1.0, delta * 1.8))
		attack_timer -= delta
		if attack_timer <= 0.0:
			_begin_attack()

	# Phase 3 periodic core pulse
	if phase == 3 and fmod(visual_time, 4.5) < delta:
		_spawn_effect(global_position, "explosion", Color("#ff4400"), 1.5)
	queue_redraw()

func _begin_attack() -> void:
	if not is_instance_valid(player_ref):
		return
	warning_positions.clear()
	var pool: Array[String] = ["lava_volley", "hell_barrage"]
	if phase >= 2:
		pool = ["lava_volley", "molten_trail", "hell_barrage", "lava_wave", "core_overheat"]
	warning_kind = pool[randi_range(0, pool.size() - 1)]
	sfx_requested.emit("res://audio/sfx_mech_hum.ogg", -6.0)
	match warning_kind:
		"lava_volley":
			warning_timer = 1.05
			warning_radius = 64.0
			for i in range(5):
				var offset := Vector2(randf_range(-110, 110), randf_range(-110, 110))
				warning_positions.append(player_ref.global_position + offset)
		"molten_trail":
			warning_timer = 1.35
			warning_radius = 72.0
			var dir := (player_ref.global_position - global_position).normalized()
			for i in range(1, 5):
				warning_positions.append(global_position + dir * float(i) * 110.0)
		"hell_barrage":
			warning_timer = 0.85
			warning_radius = 52.0
			barrage_base_angle = (player_ref.global_position - global_position).angle()
			warning_positions.append(player_ref.global_position)
		"lava_wave":
			warning_timer = 1.25
			warning_radius = 360.0 if phase == 2 else 430.0
			warning_positions.append(global_position)
		"core_overheat":
			warning_timer = 1.45
			warning_radius = 155.0
			warning_positions.append(player_ref.global_position)

func _resolve_attack() -> void:
	if not is_instance_valid(player_ref):
		return
	sfx_requested.emit("res://audio/sfx_lava_blast.ogg", -4.0)
	match warning_kind:
		"lava_volley":
			var base_ang := (player_ref.global_position - global_position).angle()
			for i in range(-2, 3):
				_fire_molten_shell(base_ang + float(i) * 0.22, 420.0, attack_damage * 0.85, Color("#ff7a1a"))
			_spawn_effect(global_position, "muzzle", Color("#ff8822"), 2.0)
		"molten_trail":
			for pt in warning_positions:
				lava_zones.append({"pos": pt, "radius": 68.0, "ttl": 5.5, "tick": 0.0})
				_spawn_effect(pt, "explosion", Color("#ff4d00"), 1.3)
		"hell_barrage":
			barrage_shots_left = 7 if phase < 3 else 9
			barrage_timer = 0.02
		"lava_wave":
			lava_waves.append({"origin": global_position, "radius": 80.0, "max_radius": warning_radius, "speed": 260.0, "hit": false})
			_spawn_effect(global_position, "explosion", Color("#ff5500"), 2.4)
		"core_overheat":
			for pt in warning_positions:
				_spawn_effect(pt, "explosion", Color("#ffaa22"), 2.6)
				if player_ref.global_position.distance_to(pt) <= warning_radius:
					_hit_player(attack_damage * 1.25)
			core_dim_timer = 2.2
	warning_kind = ""
	warning_positions.clear()
	attack_timer = 2.2 if phase == 1 else (1.75 if phase == 2 else 1.35)

func _update_lava_hazards(delta: float) -> void:
	for i in range(lava_zones.size() - 1, -1, -1):
		var z: Dictionary = lava_zones[i]
		z["ttl"] = float(z["ttl"]) - delta
		z["tick"] = float(z["tick"]) - delta
		if float(z["tick"]) <= 0.0 and is_instance_valid(player_ref):
			if player_ref.global_position.distance_to(z["pos"]) <= float(z["radius"]):
				z["tick"] = 0.65
				_hit_player(attack_damage * 0.35)
		if float(z["ttl"]) <= 0.0:
			lava_zones.remove_at(i)
		else:
			lava_zones[i] = z
	for i in range(lava_waves.size() - 1, -1, -1):
		var w: Dictionary = lava_waves[i]
		var prev_r := float(w["radius"])
		var cur_r := prev_r + float(w["speed"]) * delta
		w["radius"] = cur_r
		if not bool(w["hit"]) and is_instance_valid(player_ref):
			var dist := player_ref.global_position.distance_to(w["origin"])
			if dist >= prev_r - 24.0 and dist <= cur_r + 24.0:
				w["hit"] = true
				_hit_player(attack_damage * 0.9)
		if cur_r >= float(w["max_radius"]):
			lava_waves.remove_at(i)
		else:
			lava_waves[i] = w

func _fire_molten_shell(ang: float, spd: float, dmg: float, col: Color) -> void:
	if not get_parent():
		return
	var shot = EnemyCannonballScript.new()
	var dir := Vector2.RIGHT.rotated(ang)
	shot.global_position = global_position + dir * 74.0
	shot.direction = dir
	shot.speed = spd
	shot.damage = dmg
	shot.shell_color = col
	shot.z_index = 9
	get_parent().add_child(shot)

func _hit_player(amount: float) -> void:
	if is_instance_valid(player_ref) and player_ref.has_method("take_damage"):
		player_ref.take_damage(amount)
	player_hit.emit(amount)

func take_hit(damage: float) -> void:
	if defeat_remaining > 0.0 or intro_remaining > 0.0 or damage <= 0.0:
		return
	var mult := 1.25 if core_dim_timer > 0.0 else 1.0
	hp = maxf(0.0, hp - damage * mult)
	hit_flash = 0.16
	if hp <= 0.0:
		defeat_remaining = 2.2
		collision_layer = 0
		collision_mask = 0
		sfx_requested.emit("res://audio/sfx_lava_blast.ogg", -2.0)
		_spawn_effect(global_position, "explosion", Color("#ff6a00"), 3.2)

func _spawn_effect(pos: Vector2, kind: String, col: Color, sc: float) -> void:
	if not get_parent():
		return
	var fx = SeaEffectScript.new()
	fx.effect_type = kind
	fx.effect_color = col
	fx.effect_scale = sc
	fx.global_position = pos
	get_parent().add_child(fx)

func _draw() -> void:
	# Lava zones & waves in world space relative to boss
	for z in lava_zones:
		var lp: Vector2 = to_local(z["pos"])
		var alpha := clampf(float(z["ttl"]) / 2.0, 0.0, 0.72)
		draw_circle(lp, float(z["radius"]), Color(1.0, 0.28, 0.04, alpha * 0.42))
		draw_arc(lp, float(z["radius"]), 0.0, TAU, 32, Color(1.0, 0.62, 0.12, alpha), 3.0)
	for w in lava_waves:
		var lo: Vector2 = to_local(w["origin"])
		var fade := 1.0 - clampf(float(w["radius"]) / maxf(1.0, float(w["max_radius"])), 0.0, 1.0)
		draw_arc(lo, float(w["radius"]), 0.0, TAU, 48, Color(1.0, 0.42, 0.08, 0.85 * fade), 8.0)

	# Telegraph warnings
	if warning_timer > 0.0:
		var pulse_a := 0.42 + 0.35 * sin(warning_pulse)
		for wp in warning_positions:
			var lwp: Vector2 = to_local(wp)
			draw_circle(lwp, warning_radius, Color(1.0, 0.25, 0.05, pulse_a * 0.28))
			draw_arc(lwp, warning_radius, 0.0, TAU, 36, Color(1.0, 0.65, 0.15, pulse_a), 3.5)

	# Water reflection & heat aura
	var core_intensity := 0.35 if core_dim_timer > 0.0 else (0.7 + 0.25 * float(phase) + charge_glow * 0.6)
	draw_circle(Vector2.ZERO, 136.0, Color(1.0, 0.22, 0.04, 0.10 * core_intensity))
	var hull_tint := Color(1.0, 0.72, 0.55, 1.0) if hit_flash > 0.0 else Color.WHITE
	draw_texture_rect(BOSS_TEXTURE, Rect2(-148.0, -148.0, 296.0, 296.0), false, hull_tint)

	# Pulsing central core overlay
	var pulse_r := 18.0 + sin(visual_time * (4.0 + float(phase) * 2.0)) * 4.5
	var core_col := Color(0.55, 0.25, 0.15, 0.45) if core_dim_timer > 0.0 else Color(1.0, 0.52, 0.12, 0.65 * clampf(core_intensity, 0.0, 1.3))
	draw_circle(Vector2.ZERO, pulse_r * 1.4, Color(core_col.r, core_col.g, core_col.b, core_col.a * 0.4))
	draw_circle(Vector2.ZERO, pulse_r, core_col)

	# Dedicated Boss HP Bar
	draw_set_transform(Vector2.ZERO, -rotation, Vector2.ONE)
	var bar_w := 190.0
	draw_rect(Rect2(-bar_w * 0.5, -168.0, bar_w, 12.0), Color("#1c0c0a"))
	draw_rect(Rect2(-bar_w * 0.5, -168.0, bar_w * clampf(hp / maxf(1.0, max_hp), 0.0, 1.0), 12.0), Color("#ff5a1f"))
	draw_rect(Rect2(-bar_w * 0.5, -168.0, bar_w, 12.0), Color("#ffd27d"), false, 1.5)
	draw_string(ThemeDB.fallback_font, Vector2(-110.0, -176.0), "ЖЕЛЕЗНЫЙ КОРОЛЬ 2 (Ф%d)" % phase, HORIZONTAL_ALIGNMENT_CENTER, 220.0, 13, Color("#ffd99c"))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
