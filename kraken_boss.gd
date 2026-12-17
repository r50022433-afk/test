extends Area2D

signal defeated
signal player_hit(amount: float)
signal hit_requested(damage: float, tentacle_index: int)

const TentacleHitboxScript = preload("res://kraken_tentacle_hitbox.gd")

var hp := 7000.0
var max_hp := 7000.0
var enemy_type := 15
var network_id := 900001
var phase_remaining := 0.0
var player_ref: Node2D
var phase := 1
var last_phase := 1
var tentacle_health: Array[float] = []
var tentacle_max_health := 560.0
var tentacle_alive: Array[bool] = []
var tentacle_hitboxes: Array[Area2D] = []
var visual_time := 0.0
var spawn_intro_timer := 1.4
var attack_timer := 2.4
var attack_warning_timer := 0.0
var attack_warning_position := Vector2.ZERO
var attack_kind := "slam"
var attack_damage := 14.0
var retreating := false
var retreat_timer := 0.0
var defeated_sent := false
var attacking_tentacle_index := -1
var hit_flash := 0.0
var tentacle_contact_cooldown := 0.0
var splash_rings: Array[Dictionary] = []
var mobile_update_accumulator := 0.0
var network_replica := false

func setup(target: Node2D) -> void:
	player_ref = target
	hp = 7000.0
	max_hp = hp
	spawn_intro_timer = 1.4
	tentacle_health.clear()
	tentacle_alive.clear()
	tentacle_hitboxes.clear()
	for i in range(8):
		tentacle_health.append(tentacle_max_health)
		tentacle_alive.append(true)

func apply_network_state(world_position: Vector2, new_hp: float, new_max_hp: float, new_phase: int, alive_values: Array, health_values: Array, warning_time: float, warning_position: Vector2, warning_type: String, warning_index: int, is_retreating: bool, synced_visual_time: float) -> void:
	global_position = world_position
	visual_time = synced_visual_time
	hp = maxf(0.0, new_hp)
	max_hp = maxf(1.0, new_max_hp)
	phase = clampi(new_phase, 1, 3)
	last_phase = phase
	attack_warning_timer = maxf(0.0, warning_time)
	attack_warning_position = warning_position
	attack_kind = warning_type
	attacking_tentacle_index = warning_index
	retreating = is_retreating
	for i in range(mini(8, alive_values.size())):
		tentacle_alive[i] = bool(alive_values[i])
		if i < health_values.size():
			tentacle_health[i] = maxf(0.0, float(health_values[i]))
		if i < tentacle_hitboxes.size() and is_instance_valid(tentacle_hitboxes[i]):
			tentacle_hitboxes[i].visible = tentacle_alive[i] and not retreating
			tentacle_hitboxes[i].collision_layer = 2 if tentacle_alive[i] and not retreating else 0
	if retreating:
		collision_layer = 0
	modulate.a = 0.25 if retreating else 1.0
	queue_redraw()

func _update_replica_visuals(delta: float) -> void:
	visual_time += delta
	hit_flash = maxf(0.0, hit_flash - delta)
	for i in range(tentacle_hitboxes.size()):
		if not is_instance_valid(tentacle_hitboxes[i]):
			continue
		var angle := float(i) * TAU / 8.0 + sin(visual_time * 0.78 + float(i)) * 0.22
		var radius := 158.0 + sin(visual_time * 1.55 + float(i) * 1.7) * 20.0
		if attack_warning_timer > 0.0 and i == attacking_tentacle_index:
			angle = (attack_warning_position - global_position).angle()
			radius = 196.0
		tentacle_hitboxes[i].position = Vector2.from_angle(angle) * radius
		tentacle_hitboxes[i].visible = tentacle_alive[i] and not retreating
		tentacle_hitboxes[i].collision_layer = 2 if tentacle_alive[i] and not retreating else 0
	queue_redraw()

func _ready() -> void:
	collision_layer = 2
	collision_mask = 0
	add_to_group("enemy_ships")
	var body_shape := CollisionShape2D.new()
	var body_circle := CircleShape2D.new()
	body_circle.radius = 74.0
	body_shape.shape = body_circle
	add_child(body_shape)
	for i in range(8):
		var hitbox: Area2D = TentacleHitboxScript.new()
		hitbox.set("boss_ref", self)
		hitbox.set("tentacle_index", i)
		add_child(hitbox)
		tentacle_hitboxes.append(hitbox)

func _process(delta: float) -> void:
	if OS.has_feature("mobile"):
		mobile_update_accumulator += delta
		if mobile_update_accumulator < 1.0 / 30.0:
			return
		delta = mobile_update_accumulator
		mobile_update_accumulator = 0.0
	if network_replica:
		_update_replica_visuals(delta)
		return
	visual_time += delta
	hit_flash = maxf(0.0, hit_flash - delta)
	tentacle_contact_cooldown = maxf(0.0, tentacle_contact_cooldown - delta)
	for idx in range(splash_rings.size() - 1, -1, -1):
		splash_rings[idx]["t"] = float(splash_rings[idx]["t"]) + delta
		if float(splash_rings[idx]["t"]) >= float(splash_rings[idx]["dur"]):
			splash_rings.remove_at(idx)

	if spawn_intro_timer > 0.0:
		spawn_intro_timer = maxf(0.0, spawn_intro_timer - delta)
		var prog := 1.0 - spawn_intro_timer / 1.4
		scale = Vector2.ONE * (0.45 + 0.55 * prog)
		modulate.a = clampf(prog * 1.25, 0.0, 1.0)
		if int(floor(prog * 4.0)) != int(floor((prog - delta / 1.4) * 4.0)):
			splash_rings.append({"pos": Vector2.ZERO, "t": 0.0, "dur": 0.9, "r": 175.0, "col": Color("#74f2ce")})
		queue_redraw()
		return
	scale = Vector2.ONE

	if retreating:
		retreat_timer += delta
		position.y += delta * 42.0
		modulate.a = clampf(1.0 - retreat_timer / 2.6, 0.0, 1.0)
		scale = Vector2.ONE * (1.0 - 0.22 * clampf(retreat_timer / 2.6, 0.0, 1.0))
		queue_redraw()
		if retreat_timer >= 2.6 and not defeated_sent:
			defeated_sent = true
			defeated.emit()
			queue_free()
		return
	if not is_instance_valid(player_ref):
		return
	modulate.a = 1.0
	phase = 1 if hp / max_hp > 0.70 else (2 if hp / max_hp > 0.30 else 3)
	if phase > last_phase:
		last_phase = phase
		_regrow_tentacles()
		splash_rings.append({"pos": Vector2.ZERO, "t": 0.0, "dur": 1.1, "r": 230.0, "col": Color("#ff5b7e")})

	var orbit_x := cos(visual_time * 0.42) * 55.0
	var follow_x := player_ref.global_position.x + 245.0 + orbit_x
	var follow_y := player_ref.global_position.y - 28.0 + sin(visual_time * 0.85) * 38.0
	var move_spd := 185.0 + float(phase - 1) * 28.0
	global_position.x = move_toward(global_position.x, clampf(follow_x, 220.0, 2660.0), delta * move_spd)
	global_position.y = move_toward(global_position.y, clampf(follow_y, 220.0, 1400.0), delta * (move_spd * 0.82))

	for i in range(tentacle_hitboxes.size()):
		var angle := float(i) * TAU / 8.0 + sin(visual_time * 0.78 + float(i)) * 0.22
		var radius := 158.0 + sin(visual_time * 1.55 + float(i) * 1.7) * 20.0
		if attack_warning_timer > 0.0 and i == attacking_tentacle_index:
			angle = (attack_warning_position - global_position).angle()
			radius = 196.0
		tentacle_hitboxes[i].position = Vector2.from_angle(angle) * radius
		tentacle_hitboxes[i].visible = tentacle_alive[i] and not retreating
		tentacle_hitboxes[i].collision_layer = 2 if tentacle_alive[i] else 0
		if tentacle_alive[i] and tentacle_contact_cooldown <= 0.0:
			if player_ref.global_position.distance_to(tentacle_hitboxes[i].global_position) <= 44.0:
				tentacle_contact_cooldown = 1.1
				player_ref.call("take_damage", 6.0)
				player_hit.emit(6.0)
				splash_rings.append({"pos": tentacle_hitboxes[i].position, "t": 0.0, "dur": 0.55, "r": 64.0, "col": Color("#ff9d5c")})

	if attack_warning_timer > 0.0:
		attack_warning_timer -= delta
		if attack_kind == "whirlpool" and player_ref.global_position.distance_to(attack_warning_position) <= 220.0:
			var pull_dir := (attack_warning_position - player_ref.global_position).normalized()
			player_ref.global_position += pull_dir * 65.0 * delta
		if attack_warning_timer <= 0.0:
			_resolve_attack()
			attacking_tentacle_index = -1
			attack_timer = [3.4, 2.55, 1.95][phase - 1]
	else:
		attack_timer -= delta
		if attack_timer <= 0.0 and alive_tentacle_count() > 0:
			_begin_attack()
	queue_redraw()

func _regrow_tentacles() -> void:
	for i in range(tentacle_alive.size()):
		tentacle_alive[i] = true
		tentacle_health[i] = tentacle_max_health
		if i < tentacle_hitboxes.size() and is_instance_valid(tentacle_hitboxes[i]):
			tentacle_hitboxes[i].visible = true
			tentacle_hitboxes[i].collision_layer = 2
	hit_flash = 0.25

func take_hit(damage: float) -> void:
	if retreating or damage <= 0.0 or spawn_intro_timer > 0.0:
		return
	if network_replica:
		hit_requested.emit(clampf(damage, 0.0, 100.0), -1)
		return
	hp = maxf(0.0, hp - damage)
	hit_flash = 0.16
	if hp <= 0.0:
		_begin_retreat()
	queue_redraw()

func try_lightning_hit(world_position: Vector2, radius: float, damage: float) -> bool:
	if retreating or spawn_intro_timer > 0.0:
		return false
	var scaled_damage := damage * 5.0
	if global_position.distance_to(world_position) <= radius + 70.0:
		take_hit(scaled_damage)
		return true
	for i in range(tentacle_hitboxes.size()):
		if tentacle_alive[i] and tentacle_hitboxes[i].global_position.distance_to(world_position) <= radius:
			take_tentacle_hit(i, scaled_damage)
			return true
	return false

func take_tentacle_hit(index: int, damage: float) -> void:
	if retreating or spawn_intro_timer > 0.0 or index < 0 or index >= tentacle_health.size() or not tentacle_alive[index]:
		return
	if network_replica:
		hit_requested.emit(clampf(damage, 0.0, 100.0), index)
		return
	tentacle_health[index] = maxf(0.0, tentacle_health[index] - damage)
	hp = maxf(0.0, hp - damage * 0.40)
	hit_flash = 0.12
	if tentacle_health[index] <= 0.0:
		tentacle_alive[index] = false
		tentacle_hitboxes[index].collision_layer = 0
		tentacle_hitboxes[index].visible = false
		splash_rings.append({"pos": tentacle_hitboxes[index].position, "t": 0.0, "dur": 0.7, "r": 78.0, "col": Color("#8ff7d4")})
	if hp <= 0.0:
		_begin_retreat()
	queue_redraw()

func alive_tentacle_count() -> int:
	var count := 0
	for alive in tentacle_alive:
		if alive:
			count += 1
	return count

func _begin_attack() -> void:
	if not is_instance_valid(player_ref):
		return
	var alive_indices: Array[int] = []
	for i in range(tentacle_alive.size()):
		if tentacle_alive[i]:
			alive_indices.append(i)
	if alive_indices.is_empty():
		return
	var chosen_index: int = alive_indices[randi_range(0, alive_indices.size() - 1)]
	attack_kind = ["slam", "grab", "whirlpool", "ink_wave"][randi_range(0, 3)]
	var offset := Vector2(randf_range(-135.0, 135.0), randf_range(-95.0, 95.0))
	if attack_kind == "grab":
		offset *= 0.55
	elif attack_kind == "ink_wave":
		offset = Vector2.ZERO
	attack_warning_position = (global_position if attack_kind == "ink_wave" else player_ref.global_position + offset)
	attack_damage = 16.0 if phase == 3 else (13.0 if phase == 2 else 10.0)
	attack_warning_timer = 0.85 if phase == 1 else 0.70
	attack_timer = 99.0
	attacking_tentacle_index = chosen_index

func _resolve_attack() -> void:
	if not is_instance_valid(player_ref) or retreating:
		return
	var radius := 92.0 if attack_kind == "slam" else (78.0 if attack_kind == "grab" else (118.0 if attack_kind == "whirlpool" else 210.0))
	var splash_col := Color("#8c44ff") if attack_kind == "ink_wave" else (Color("#5ee2ff") if attack_kind == "whirlpool" else Color("#ff8a54"))
	splash_rings.append({"pos": attack_warning_position - global_position, "t": 0.0, "dur": 0.65, "r": radius * 1.15, "col": splash_col})
	var distance := player_ref.global_position.distance_to(attack_warning_position)
	if distance <= radius:
		player_ref.call("take_damage", attack_damage)
		if attack_kind in ["grab", "whirlpool", "ink_wave"] and player_ref.has_method("apply_harpoon_slow"):
			player_ref.call("apply_harpoon_slow", 1.3 if attack_kind == "grab" else 0.9)
		player_hit.emit(attack_damage)

func _begin_retreat() -> void:
	if retreating:
		return
	retreating = true
	attack_warning_timer = 0.0
	collision_layer = 0
	attacking_tentacle_index = -1
	splash_rings.append({"pos": Vector2.ZERO, "t": 0.0, "dur": 1.3, "r": 260.0, "col": Color("#74f2ce")})
	for hitbox in tentacle_hitboxes:
		hitbox.collision_layer = 0
		hitbox.visible = false

func _draw() -> void:
	var pulse := sin(visual_time * 2.1) * 4.0
	var phase_glow := Color("#74f2ce") if phase == 1 else (Color("#ff9d5c") if phase == 2 else Color("#ff4c75"))
	var body_base := Color("#39204d") if phase == 1 else (Color("#511f48") if phase == 2 else Color("#661936"))
	var body_highlight := Color("#663c7a") if phase == 1 else (Color("#823363") if phase == 2 else Color("#9c2b4f"))
	if hit_flash > 0.0:
		body_base = Color("#b46482")
		body_highlight = Color("#e59db5")

	# Animated abyssal water ripples under the Kraken
	for r_i in range(3):
		var wave := fposmod(visual_time * 0.45 + float(r_i) * 0.33, 1.0)
		var ring_r := 92.0 + wave * 76.0
		var ring_a := sin(wave * PI) * 0.30
		draw_arc(Vector2(0.0, 10.0), ring_r, 0.0, TAU, 36, Color(phase_glow.r, phase_glow.g, phase_glow.b, ring_a), 3.0, true)

	# Expanding splash / ink shockwaves
	for s in splash_rings:
		var prog := clampf(float(s["t"]) / float(s["dur"]), 0.0, 1.0)
		var sr := lerpf(24.0, float(s["r"]), prog)
		var sc: Color = s["col"]
		draw_arc(s["pos"], sr, 0.0, TAU, 40, Color(sc.r, sc.g, sc.b, (1.0 - prog) * 0.85), 5.0 * (1.0 - prog * 0.6), true)

	# Articulated tentacles with outline, suckers, and glowing tips
	for i in range(8):
		if not tentacle_alive[i]:
			continue
		var angle := float(i) * TAU / 8.0 + sin(visual_time * 0.78 + float(i)) * 0.22
		var length := 158.0 + sin(visual_time * 1.55 + float(i) * 1.7) * 20.0
		var is_attacking := attack_warning_timer > 0.0 and i == attacking_tentacle_index
		if is_attacking:
			angle = (attack_warning_position - global_position).angle()
			length = 196.0
		var side := Vector2.from_angle(angle + PI / 2.0)
		var end_point := Vector2.from_angle(angle) * length
		var p1 := Vector2.from_angle(angle) * (length * 0.34) + side * sin(visual_time * 1.65 + float(i)) * 22.0
		var p2 := Vector2.from_angle(angle) * (length * 0.70) - side * sin(visual_time * 1.25 + float(i) * 0.8) * 18.0

		draw_line(Vector2.ZERO, p1, Color("#12091d"), 34.0, true)
		draw_line(p1, p2, Color("#12091d"), 27.0, true)
		draw_line(p2, end_point, Color("#12091d"), 19.0, true)

		var arm_c := Color("#ff6e54") if is_attacking else body_base
		var tip_c := Color("#ffb482") if is_attacking else body_highlight
		draw_line(Vector2.ZERO, p1, arm_c, 26.0, true)
		draw_line(p1, p2, tip_c, 20.0, true)
		draw_line(p2, end_point, tip_c.lightened(0.18), 12.0, true)

		for sucker_index in range(1, 7):
			var t := float(sucker_index) / 7.0
			var sucker_pos := Vector2.ZERO.lerp(p2, t) if t < 0.7 else p1.lerp(end_point, (t - 0.3) / 0.7)
			draw_circle(sucker_pos + side * 4.5, 4.0, Color("#ffd1e0", 0.92))
			draw_circle(sucker_pos + side * 4.5, 2.0, Color(phase_glow.r, phase_glow.g, phase_glow.b, 0.9))
		draw_circle(end_point, 8.5, tip_c)
		draw_circle(end_point, 4.0, phase_glow)

	# Deep shadow beneath mantle
	draw_eclipse(Vector2(10.0, 20.0), Vector2(106.0, 80.0), Color(0.01, 0.02, 0.04, 0.44))

	# Dorsal mantle fins
	var fin_sway := sin(visual_time * 2.4) * 8.0
	var left_fin := PackedVector2Array([Vector2(-38.0, -48.0), Vector2(-96.0, -98.0 + fin_sway), Vector2(-62.0, -28.0)])
	var right_fin := PackedVector2Array([Vector2(38.0, -48.0), Vector2(96.0, -98.0 - fin_sway), Vector2(62.0, -28.0)])
	draw_colored_polygon(left_fin, body_base.darkened(0.2))
	draw_colored_polygon(right_fin, body_base.darkened(0.2))

	# Main armored mantle & head dome
	draw_eclipse(Vector2(0.0, 0.0), Vector2(94.0 + pulse, 72.0 + pulse * 0.55), Color("#150b21"))
	draw_eclipse(Vector2(0.0, 0.0), Vector2(88.0 + pulse, 66.0 + pulse * 0.55), body_base)
	draw_eclipse(Vector2(0.0, -22.0), Vector2(72.0, 54.0), body_highlight)
	draw_eclipse(Vector2(0.0, -30.0), Vector2(46.0, 32.0), body_highlight.lightened(0.14))

	# Bioluminescent mantle markings
	for s_i in range(-2, 3):
		var sx := float(s_i) * 18.0
		draw_circle(Vector2(sx, -36.0 + absf(sx) * 0.16), 4.5, Color(phase_glow.r, phase_glow.g, phase_glow.b, 0.60))

	# Heavy brow ridges & 4 glowing abyssal eyes
	draw_line(Vector2(-46.0, -20.0), Vector2(-14.0, -8.0), Color("#170d22"), 7.0, true)
	draw_line(Vector2(46.0, -20.0), Vector2(14.0, -8.0), Color("#170d22"), 7.0, true)
	for eye_x in [-28.0, 28.0]:
		draw_circle(Vector2(eye_x, -6.0), 12.0, Color(phase_glow.r, phase_glow.g, phase_glow.b, 0.30))
		draw_circle(Vector2(eye_x, -6.0), 8.5, Color("#ffe99c"))
		draw_line(Vector2(eye_x, -12.0), Vector2(eye_x, 0.0), Color("#170d22"), 3.2, true)
	for eye_x2 in [-46.0, 46.0]:
		draw_circle(Vector2(eye_x2, 4.0), 4.5, phase_glow)
		draw_circle(Vector2(eye_x2, 4.0), 2.0, Color("#170d22"))

	# Menacing beak & maw
	draw_eclipse(Vector2(0.0, 22.0), Vector2(26.0, 15.0), Color("#1a0c1e"))
	draw_arc(Vector2(0.0, 22.0), 22.0, 0.15, PI - 0.15, 20, Color("#e39ab2"), 3.0, true)
	var beak := PackedVector2Array([Vector2(-9.0, 18.0), Vector2(0.0, 32.0), Vector2(9.0, 18.0)])
	draw_colored_polygon(beak, Color("#f2d6b3"))

	# Attack warning indicator
	if attack_warning_timer > 0.0:
		var local_warning := attack_warning_position - global_position
		var warning_pulse := 0.78 + 0.22 * sin(visual_time * 17.0)
		var warning_radius := 210.0 if attack_kind == "ink_wave" else (116.0 if attack_kind == "whirlpool" else 78.0)
		var warning_color := Color(0.65, 0.32, 1.0, 0.95) if attack_kind == "ink_wave" else (Color(0.25, 0.78, 1.0, 0.95) if attack_kind == "whirlpool" else Color(1.0, 0.53, 0.27, 0.95))
		draw_circle(local_warning, warning_radius, Color(warning_color.r, warning_color.g, warning_color.b, 0.12 * warning_pulse))
		draw_arc(local_warning, warning_radius, 0.0, TAU, 48, warning_color, 3.5, true)
		if attack_kind == "whirlpool":
			draw_arc(local_warning, 92.0 + sin(visual_time * 10.0) * 5.0, visual_time, visual_time + PI * 1.55, 40, Color(0.55, 0.88, 1.0, 0.82), 4.0, true)
			draw_arc(local_warning, 52.0, -visual_time * 1.4, -visual_time * 1.4 + PI * 1.3, 28, Color(0.75, 0.94, 1.0, 0.75), 3.0, true)

func draw_eclipse(center: Vector2, radii: Vector2, color: Color) -> void:
	var points := PackedVector2Array()
	for i in range(32):
		var angle := TAU * float(i) / 32.0
		points.append(center + Vector2(cos(angle) * radii.x, sin(angle) * radii.y))
	draw_colored_polygon(points, color)
