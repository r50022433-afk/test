extends Area2D

signal defeated
signal phase_changed(phase: int)
signal player_hit(amount: float)
signal sfx_requested(path: String, volume: float)

const EnemyCannonballScript = preload("res://enemy_cannonball.gd")
const SeaEffectScript = preload("res://sea_effect.gd")
const BOSS_TEXTURE: Texture2D = preload("res://textures/ships/boss_overlord_ship.png")

var hp := 24000.0
var max_hp := 24000.0
var attack_damage := 52.0
var boss_speed := 36.0
var phase := 1
var previous_phase := 1
var player_ref: Node2D
var visual_time := 0.0
var attack_timer := 2.2
var warning_timer := 0.0
var warning_kind := ""
var warning_positions: Array[Vector2] = []
var warning_radius := 110.0
var warning_pulse := 0.0
var beam_angle := 0.0
var beam_active_timer := 0.0
var beam_sweep_dir := 1.0
var hit_flash := 0.0
var intro_remaining := 2.4
var defeat_remaining := 0.0
var defeated_sent := false
var mobile_accumulator := 0.0

func setup(target: Node2D) -> void:
	player_ref = target
	hp = 24000.0
	max_hp = 24000.0
	attack_timer = 2.0

func _ready() -> void:
	collision_layer = 2
	collision_mask = 4
	add_to_group("enemy_ships")
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 148.0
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
	warning_pulse += delta * 8.0

	if defeat_remaining > 0.0:
		defeat_remaining -= delta
		modulate.a = clampf(defeat_remaining / 2.5, 0.0, 1.0)
		scale = Vector2.ONE * (0.78 + 0.22 * clampf(defeat_remaining / 2.5, 0.0, 1.0))
		queue_redraw()
		if defeat_remaining <= 0.0 and not defeated_sent:
			defeated_sent = true
			defeated.emit()
			queue_free()
		return

	if intro_remaining > 0.0:
		intro_remaining = maxf(0.0, intro_remaining - delta)
		var r := 1.0 - intro_remaining / 2.4
		scale = Vector2.ONE * (0.35 + 0.65 * r)
		modulate.a = clampf(r * 1.25, 0.0, 1.0)
		queue_redraw()
		return

	scale = Vector2.ONE
	modulate.a = 1.0
	if not is_instance_valid(player_ref):
		return

	var hp_ratio := hp / maxf(1.0, max_hp)
	phase = 1 if hp_ratio > 0.65 else (2 if hp_ratio > 0.30 else 3)
	if phase != previous_phase:
		previous_phase = phase
		phase_changed.emit(phase)
		hit_flash = 0.7
		attack_timer = 0.85
		sfx_requested.emit("res://audio/sfx_overlord_beam.ogg", -3.0)
		_spawn_effect(global_position, "explosion", Color("#ff4088"), 2.6)

	if beam_active_timer > 0.0:
		beam_active_timer -= delta
		beam_angle += beam_sweep_dir * (0.85 if phase < 3 else 1.25) * delta
		var beam_dir := Vector2.RIGHT.rotated(beam_angle)
		var to_player := player_ref.global_position - global_position
		var proj := to_player.dot(beam_dir)
		if proj > 0.0 and proj < 780.0:
			var perp := absf(to_player.cross(beam_dir))
			if perp <= 34.0 and fmod(visual_time, 0.25) < delta:
				_hit_player(attack_damage * 0.45)

	if warning_timer > 0.0:
		warning_timer -= delta
		if warning_timer <= 0.0:
			_resolve_attack()
	else:
		var orbit := Vector2(cos(visual_time * 0.45) * 340.0, sin(visual_time * 0.55) * 230.0)
		var target_pt := player_ref.global_position + orbit
		target_pt.x = clampf(target_pt.x, 260.0, 2620.0)
		target_pt.y = clampf(target_pt.y, 230.0, 1390.0)
		global_position = global_position.move_toward(target_pt, (boss_speed + float(phase - 1) * 9.0) * delta)
		var desired_rot := (player_ref.global_position - global_position).angle() + PI * 0.5
		rotation = lerp_angle(rotation, desired_rot, minf(1.0, delta * 1.5))
		attack_timer -= delta
		if attack_timer <= 0.0:
			_begin_attack()

	queue_redraw()

func _begin_attack() -> void:
	if not is_instance_valid(player_ref):
		return
	warning_positions.clear()
	var pool: Array[String] = ["command_salvo", "control_pulse"]
	if phase >= 2:
		pool = ["command_salvo", "control_pulse", "pylon_beam", "overlord_storm"]
	warning_kind = pool[randi_range(0, pool.size() - 1)]
	sfx_requested.emit("res://audio/sfx_overlord_beam.ogg", -6.0)
	match warning_kind:
		"command_salvo":
			warning_timer = 0.95
			warning_radius = 65.0
			warning_positions.append(player_ref.global_position)
		"control_pulse":
			warning_timer = 1.25
			warning_radius = 115.0
			for i in range(3 if phase < 3 else 5):
				var angle := float(i) * TAU / float(3 if phase < 3 else 5)
				warning_positions.append(player_ref.global_position + Vector2.RIGHT.rotated(angle) * 140.0)
			warning_positions.append(player_ref.global_position)
		"pylon_beam":
			warning_timer = 1.15
			warning_radius = 90.0
			beam_angle = (player_ref.global_position - global_position).angle() - 0.55
			beam_sweep_dir = 1.0 if randf() < 0.5 else -1.0
			if beam_sweep_dir < 0.0:
				beam_angle = (player_ref.global_position - global_position).angle() + 0.55
			warning_positions.append(player_ref.global_position)
		"overlord_storm":
			warning_timer = 1.2
			warning_radius = 85.0
			for i in range(6):
				warning_positions.append(player_ref.global_position + Vector2(randf_range(-190, 190), randf_range(-190, 190)))

func _resolve_attack() -> void:
	if not is_instance_valid(player_ref):
		return
	match warning_kind:
		"command_salvo":
			var base_ang := (player_ref.global_position - global_position).angle()
			for i in range(-3, 4):
				_fire_energy_shot(base_ang + float(i) * 0.16, 470.0, attack_damage * 0.8, Color("#ff4788"))
			_spawn_effect(global_position, "muzzle", Color("#80e8ff"), 2.2)
		"control_pulse":
			for pt in warning_positions:
				_spawn_effect(pt, "lightning", Color("#ff4090"), 1.9)
				if player_ref.global_position.distance_to(pt) <= warning_radius:
					_hit_player(attack_damage)
		"pylon_beam":
			beam_active_timer = 1.65 if phase < 3 else 2.1
		"overlord_storm":
			for pt in warning_positions:
				_spawn_effect(pt, "explosion", Color("#7be8ff"), 1.6)
				if player_ref.global_position.distance_to(pt) <= warning_radius:
					_hit_player(attack_damage * 0.9)
			var ang := (player_ref.global_position - global_position).angle()
			for i in range(-1, 2):
				_fire_energy_shot(ang + float(i) * 0.25, 500.0, attack_damage * 0.75, Color("#7be8ff"))
	warning_kind = ""
	warning_positions.clear()
	attack_timer = 2.0 if phase == 1 else (1.6 if phase == 2 else 1.25)

func _fire_energy_shot(ang: float, spd: float, dmg: float, col: Color) -> void:
	if not get_parent():
		return
	var shot = EnemyCannonballScript.new()
	var dir := Vector2.RIGHT.rotated(ang)
	shot.global_position = global_position + dir * 88.0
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
	hp = maxf(0.0, hp - damage)
	hit_flash = 0.16
	if hp <= 0.0:
		defeat_remaining = 2.5
		collision_layer = 0
		collision_mask = 0
		sfx_requested.emit("res://audio/sfx_overlord_beam.ogg", -1.0)
		_spawn_effect(global_position, "explosion", Color("#7ef0ff"), 3.5)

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
	if warning_timer > 0.0:
		var pulse_a := 0.45 + 0.35 * sin(warning_pulse)
		if warning_kind == "pylon_beam":
			var end_pt := to_local(global_position + Vector2.RIGHT.rotated(beam_angle) * 760.0)
			draw_line(Vector2.ZERO, end_pt, Color(1.0, 0.25, 0.55, pulse_a * 0.55), 18.0)
		for wp in warning_positions:
			var lwp: Vector2 = to_local(wp)
			draw_circle(lwp, warning_radius, Color(0.95, 0.2, 0.55, pulse_a * 0.24))
			draw_arc(lwp, warning_radius, 0.0, TAU, 36, Color(0.5, 0.92, 1.0, pulse_a), 3.2)

	if beam_active_timer > 0.0:
		var b_end := to_local(global_position + Vector2.RIGHT.rotated(beam_angle) * 780.0)
		draw_line(Vector2.ZERO, b_end, Color(1.0, 0.22, 0.55, 0.78), 24.0)
		draw_line(Vector2.ZERO, b_end, Color(0.6, 0.95, 1.0, 0.92), 8.0)

	draw_circle(Vector2.ZERO, 165.0, Color(0.45, 0.85, 1.0, 0.08 + 0.04 * float(phase)))
	var tint := Color(0.85, 0.95, 1.0, 1.0) if hit_flash > 0.0 else Color.WHITE
	draw_texture_rect(BOSS_TEXTURE, Rect2(-180.0, -180.0, 360.0, 360.0), false, tint)

	# Control pylons glow
	var glow_r := 14.0 + sin(visual_time * 5.0) * 3.0
	draw_circle(Vector2(-30, 0), glow_r, Color(1.0, 0.25, 0.55, 0.45))
	draw_circle(Vector2(30, 0), glow_r, Color(0.45, 0.92, 1.0, 0.45))

	draw_set_transform(Vector2.ZERO, -rotation, Vector2.ONE)
	var bar_w := 210.0
	draw_rect(Rect2(-bar_w * 0.5, -196.0, bar_w, 13.0), Color("#140d1c"))
	draw_rect(Rect2(-bar_w * 0.5, -196.0, bar_w * clampf(hp / maxf(1.0, max_hp), 0.0, 1.0), 13.0), Color("#ff3b7d"))
	draw_rect(Rect2(-bar_w * 0.5, -196.0, bar_w, 13.0), Color("#80e8ff"), false, 1.5)
	draw_string(ThemeDB.fallback_font, Vector2(-120.0, -204.0), "КОРАБЛЬ-УПРАВИТЕЛЬ (Ф%d)" % phase, HORIZONTAL_ALIGNMENT_CENTER, 240.0, 13, Color("#bfefff"))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
