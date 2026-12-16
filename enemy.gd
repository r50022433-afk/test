extends Area2D

signal killed(position: Vector2, enemy_type: int)
signal hit_requested(enemy_id: int, damage: float)
signal projectile_fired(start_position: Vector2, direction: Vector2, damage: float, shot_color: Color)
signal storm_strike(target_position: Vector2, damage: float)
signal mine_spawned(mine: Node2D)
signal hit_visual(world_position: Vector2)
signal slow_hit_requested(target_ship: Node2D, duration: float)
signal reinforcement_requested(world_position: Vector2)

const EnemyShotScript = preload("res://enemy_cannonball.gd")
const SeaMineScript = preload("res://sea_mine.gd")
const SeaEffectScript = preload("res://sea_effect.gd")
const SHIP_TEXTURES = [
	preload("res://textures/ships/enemy_0.png"),
	preload("res://textures/ships/enemy_1.png"),
	preload("res://textures/ships/enemy_2.png"),
	preload("res://textures/ships/enemy_3.png"),
	preload("res://textures/ships/enemy_4.png"),
	preload("res://textures/ships/enemy_5.png"),
	preload("res://textures/ships/enemy_6.png"),
	preload("res://textures/ships/enemy_7.png"),
	preload("res://textures/ships/enemy_8.png"),
	preload("res://textures/ships/enemy_9.png"),
	preload("res://textures/ships/enemy_10.png"),
	preload("res://textures/ships/enemy_11.png"),
	preload("res://textures/ships/enemy_12.png"),
	preload("res://textures/ships/enemy_13.png"),
	preload("res://textures/ships/enemy_14.png"),
	preload("res://textures/ships/enemy_14.png"), # 15 reserved for Kraken
	preload("res://textures/ships/enemy_thunderer.png"),   # 16
	preload("res://textures/ships/enemy_sea_hunter.png"),  # 17
	preload("res://textures/ships/enemy_bone.png"),        # 18
	preload("res://textures/ships/enemy_iron_sail.png"),   # 19
	preload("res://textures/ships/enemy_admiral.png"),     # 20
	preload("res://textures/ships/enemy_ashen.png"),       # 21
	preload("res://textures/ships/enemy_storm.png"),       # 22
	preload("res://textures/ships/enemy_nautilus.png"),    # 23
	preload("res://textures/ships/enemy_corsair.png"),     # 24
	preload("res://textures/ships/enemy_black_crown.png"), # 25
	preload("res://textures/ships/boss_abyss_admiral.png"),    # 26 Endless Boss 1
	preload("res://textures/ships/boss_fire_leviathan.png"),   # 27 Endless Boss 2
	preload("res://textures/ships/boss_iron_dreadnought.png"), # 28 Endless Boss 3
	preload("res://textures/ships/enemy_crimson_executioner.png") # 29 Багровый палач
]
const SHOT_COLORS = [
	Color("#f16a52"), Color("#68b7ff"), Color("#aab6c8"),
	Color("#ff9638"), Color("#bd8cff"), Color("#78f1f5"),
	Color("#ffd166"), Color("#ffcf57"), Color("#6ea4d8"),
	Color("#ff7b3a"), Color("#8cd6ff"), Color("#ff8b52"), Color("#b98cff"),
	Color("#bc79ff"), Color("#ff8a32"), Color("#e24f58"),
	Color("#66e3ff"), Color("#ff5b5b"), Color("#7bffb8"), Color("#b6c6d9"),
	Color("#ffd84d"), Color("#ff6a2b"), Color("#56d2ff"), Color("#e6b655"),
	Color("#ff4d4d"), Color("#f2c14e"), Color("#64f0ff"), Color("#ff5d2e"), Color("#d6e2ef"), Color("#e03140")
]

var enemy_type := 0
var phase_remaining := 0.0
var hp := 30.0
var _killed_emitted := false
var speed := 75.0
var attack_cooldown := 0.0
var mine_cooldown := 1.8
var special_cooldown := 3.0
var strafe_dir := 1.0
var bob_phase := 0.0
var wake_phase := 0.0
var is_moving := false
var player_ref: Node2D
var flash := 0.0
var ram_damage := 0.0
var shot_damage := 50.0
var stop_distance := 78.0
var ship_scale := 1.0
var max_hp := 1.0
var network_id := 0
var network_replica := false
var remote_target_ref: Node2D
var current_target_ref: Node2D
var network_target_position := Vector2.ZERO
var network_target_rotation := 0.0
var network_state_received := false
var convoy_mode := false
var mobile_ai_accumulator := 0.0
var freeze_timer := 0.0
var frost_slow_timer := 0.0
var submerged := false
var submerge_timer := 0.0
var summon_count := 0
var is_endless_boss := false
var boss_phase_index := 0
var hazard_zones: Array[Dictionary] = []
var homing_skulls: Array[Dictionary] = []
var crimson_volley_prep := 0.0
var crimson_charge_prep := 0.0
var crimson_charge_timer := 0.0
var crimson_recover_timer := 0.0
var crimson_charge_dir := Vector2.ZERO

func setup(kind: int, target: Node2D, wave: int = 1) -> void:
	enemy_type = clampi(kind, 0, SHIP_TEXTURES.size() - 1)
	if enemy_type == 15:
		enemy_type = 16
	player_ref = target
	strafe_dir = -1.0 if randf() < 0.5 else 1.0
	bob_phase = randf() * TAU
	wake_phase = randf() * TAU
	match enemy_type:
		0:
			hp = 45.0; speed = 78.0; ram_damage = 20.0; stop_distance = 78.0
		1:
			hp = 85.0; speed = 54.0; ram_damage = 35.0; stop_distance = 88.0
		2:
			hp = 145.0; speed = 38.0; shot_damage = 50.0; stop_distance = 360.0
		3:
			hp = 32.0 + float(maxi(0, wave - 5)) * 2.0
			speed = 142.0 + float(maxi(0, wave - 5)) * 2.0
			stop_distance = 34.0
		4:
			hp = 435.0; speed = 25.0; shot_damage = 75.0; stop_distance = 520.0; ship_scale = 2.7
		5:
			hp = 115.0; speed = 62.0; shot_damage = 32.0; stop_distance = 390.0
		6:
			hp = 215.0; speed = 31.0; ram_damage = 38.0; stop_distance = 92.0
		7:
			hp = 48.0; speed = 126.0; ram_damage = 18.0; stop_distance = 72.0
		8:
			hp = 285.0; speed = 27.0; shot_damage = 64.0; stop_distance = 470.0
		9:
			hp = 165.0 + float(maxi(0, wave - 4)) * 6.0; speed = 68.0; stop_distance = 225.0; mine_cooldown = 1.6
		10:
			hp = 310.0 + float(maxi(0, wave - 8)) * 8.0; speed = 24.0; shot_damage = 38.0; stop_distance = 410.0; ship_scale = 1.65
		11:
			hp = 145.0 + float(maxi(0, wave - 10)) * 5.0; speed = 94.0; shot_damage = 28.0; stop_distance = 265.0
		12:
			hp = 135.0 + float(maxi(0, wave - 12)) * 5.0; speed = 76.0; shot_damage = 24.0; stop_distance = 245.0; special_cooldown = 4.8
		13:
			hp = 205.0 + float(maxi(0, wave - 12)) * 6.0; speed = 28.0; shot_damage = 32.0; stop_distance = 430.0; special_cooldown = 3.6
		14:
			hp = 175.0 + float(maxi(0, wave - 12)) * 5.0; speed = 64.0; shot_damage = 26.0; stop_distance = 190.0; special_cooldown = 4.2
		16: # Громовержец
			hp = 165.0 + float(maxi(0, wave - 3)) * 5.0; speed = 52.0; shot_damage = 7.0; stop_distance = 340.0; special_cooldown = 3.2
			ship_scale = 1.24
		17: # Морской охотник
			hp = 72.0 + float(maxi(0, wave - 2)) * 3.0; speed = 118.4; ram_damage = 18.0; stop_distance = 62.0; special_cooldown = 3.5
			ship_scale = 0.96
		18: # Костяной
			hp = 155.0 + float(maxi(0, wave - 4)) * 5.0; speed = 58.0; shot_damage = 16.0; stop_distance = 320.0; special_cooldown = 3.8
			ship_scale = 1.22
		19: # Железный парус
			hp = 340.0 + float(maxi(0, wave - 5)) * 10.0; speed = 32.0; ram_damage = 26.0; stop_distance = 82.0
			ship_scale = 1.42
		20: # Адмирал
			hp = 240.0 + float(maxi(0, wave - 6)) * 8.0; speed = 44.0; shot_damage = 16.0; stop_distance = 360.0
			ship_scale = 1.45
		21: # Пепельный
			hp = 175.0 + float(maxi(0, wave - 5)) * 5.0; speed = 52.0; shot_damage = 14.0; stop_distance = 310.0; special_cooldown = 3.8
			ship_scale = 1.26
		22: # Штормовой
			hp = 185.0 + float(maxi(0, wave - 6)) * 6.0; speed = 56.0; shot_damage = 15.0; stop_distance = 330.0; special_cooldown = 4.2
			ship_scale = 1.28
		23: # Наутилус
			hp = 210.0 + float(maxi(0, wave - 7)) * 6.0; speed = 64.0; shot_damage = 18.0; stop_distance = 250.0; special_cooldown = 4.5
			ship_scale = 1.25
		24: # Корсар
			hp = 165.0 + float(maxi(0, wave - 5)) * 5.0; speed = 74.0; shot_damage = 18.0; stop_distance = 225.0; mine_cooldown = 2.0
			ship_scale = 1.20
		25: # Чёрная корона (элитный)
			hp = 460.0 + float(maxi(0, wave - 8)) * 14.0; speed = 46.0; shot_damage = 22.0; stop_distance = 350.0; special_cooldown = 6.5
			ship_scale = 1.60
		26: # Босс: Адмирал Бездны
			hp = 1600.0 + float(maxi(0, wave - 8)) * 45.0; speed = 48.0; shot_damage = 18.0; stop_distance = 340.0; special_cooldown = 3.2
			ship_scale = 2.35; is_endless_boss = true
		27: # Босс: Огненный Левиафан
			hp = 2100.0 + float(maxi(0, wave - 12)) * 50.0; speed = 44.0; shot_damage = 20.0; stop_distance = 360.0; special_cooldown = 3.4
			ship_scale = 2.45; is_endless_boss = true
		28: # Босс: Железный Дредноут
			hp = 2600.0 + float(maxi(0, wave - 16)) * 60.0; speed = 38.0; shot_damage = 24.0; ram_damage = 30.0; stop_distance = 290.0; special_cooldown = 4.0
			ship_scale = 2.55; is_endless_boss = true
		29: # Багровый палач (элитный)
			hp = 460.0 + float(maxi(0, wave - 4)) * 12.0; speed = 66.0; shot_damage = 38.0; ram_damage = 42.0; stop_distance = 210.0; special_cooldown = 3.8
			ship_scale = 1.65
	max_hp = hp

func _ready() -> void:
	collision_layer = 2
	collision_mask = 4
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	var rad := 23.0
	if enemy_type == 4 or is_endless_boss:
		rad = 54.0
	elif enemy_type == 3 or enemy_type == 17:
		rad = 18.0
	elif enemy_type == 29:
		rad = 38.0
	elif enemy_type in [8, 10, 13, 19, 20, 25]:
		rad = 32.0
	elif enemy_type in [2, 5, 9, 12, 14, 16, 18, 21, 22, 23, 24]:
		rad = 27.0
	circle.radius = rad
	shape.shape = circle
	add_child(shape)
	add_to_group("enemy_ships")

func apply_frost(duration: float, full_freeze: bool) -> void:
	if full_freeze:
		freeze_timer = maxf(freeze_timer, duration)
	else:
		frost_slow_timer = maxf(frost_slow_timer, duration)
	queue_redraw()

func apply_knockback(impulse: Vector2) -> void:
	global_position += impulse
	global_position.x = clampf(global_position.x, 45.0, 2835.0)
	global_position.y = clampf(global_position.y, 45.0, 1575.0)

func _process(delta: float) -> void:
	if OS.has_feature("mobile"):
		mobile_ai_accumulator += delta
		var ai_interval := 1.0 / 30.0
		if is_instance_valid(player_ref) and global_position.distance_squared_to(player_ref.global_position) > 900.0 * 900.0:
			ai_interval = 1.0 / 15.0
		if mobile_ai_accumulator < ai_interval:
			return
		delta = mobile_ai_accumulator
		mobile_ai_accumulator = 0.0
	flash = maxf(0.0, flash - delta)
	bob_phase += delta * 2.6
	wake_phase += delta * 6.5
	freeze_timer = maxf(0.0, freeze_timer - delta)
	frost_slow_timer = maxf(0.0, frost_slow_timer - delta)

	_process_hazards_and_skulls(delta)

	if network_replica:
		if network_state_received:
			var blend := minf(1.0, delta * 13.0)
			is_moving = global_position.distance_to(network_target_position) > 1.5
			global_position = global_position.lerp(network_target_position, blend)
			global_rotation = lerp_angle(global_rotation, network_target_rotation, blend)
		queue_redraw()
		return
	if not is_instance_valid(player_ref):
		return

	if freeze_timer > 0.0:
		is_moving = false
		queue_redraw()
		return

	var slow_mult := 0.55 if frost_slow_timer > 0.0 else 1.0
	var admiral_boost := 1.0
	if enemy_type != 20:
		for ally in get_tree().get_nodes_in_group("enemy_ships"):
			if is_instance_valid(ally) and ally != self and int(ally.get("enemy_type")) == 20 and ally.global_position.distance_to(global_position) <= 280.0:
				admiral_boost = 1.25
				break

	var eff_delta := delta * slow_mult
	var eff_speed := speed * slow_mult * admiral_boost

	attack_cooldown = maxf(0.0, attack_cooldown - eff_delta)
	special_cooldown = maxf(0.0, special_cooldown - eff_delta)
	mine_cooldown = maxf(0.0, mine_cooldown - eff_delta)
	phase_remaining = maxf(0.0, phase_remaining - delta)
	if phase_remaining <= 0.0 and not submerged:
		modulate.a = 1.0
		collision_layer = 2

	current_target_ref = player_ref
	if convoy_mode:
		var nearest_convoy: Node2D = null
		var nearest_convoy_distance := INF
		for convoy_ship in get_tree().get_nodes_in_group("convoy_ships"):
			if is_instance_valid(convoy_ship) and not bool(convoy_ship.get("finished")) and float(convoy_ship.get("hp")) > 0.0:
				var convoy_distance := global_position.distance_squared_to(convoy_ship.global_position)
				if convoy_distance < nearest_convoy_distance:
					nearest_convoy_distance = convoy_distance
					nearest_convoy = convoy_ship
		if is_instance_valid(nearest_convoy):
			current_target_ref = nearest_convoy
	elif is_instance_valid(remote_target_ref) and remote_target_ref.global_position.distance_squared_to(global_position) < player_ref.global_position.distance_squared_to(global_position):
		current_target_ref = remote_target_ref

	var direction := current_target_ref.global_position - global_position
	var distance := direction.length()
	var dir_norm := direction.normalized() if distance > 1.0 else Vector2.UP

	if enemy_type == 29: # Багровый палач
		var rage := hp < max_hp * 0.25
		var rage_speed := 1.28 if rage else 1.0
		var rage_cd := 0.75 if rage else 1.0
		if crimson_recover_timer > 0.0:
			crimson_recover_timer = maxf(0.0, crimson_recover_timer - delta)
			global_position += dir_norm * (eff_speed * 0.35) * delta
			rotation = direction.angle() + PI / 2.0
			is_moving = true
		elif crimson_charge_prep > 0.0:
			crimson_charge_prep = maxf(0.0, crimson_charge_prep - delta)
			rotation = direction.angle() + PI / 2.0
			is_moving = false
			if crimson_charge_prep <= 0.0:
				crimson_charge_timer = 0.85
				crimson_charge_dir = dir_norm
		elif crimson_charge_timer > 0.0:
			crimson_charge_timer = maxf(0.0, crimson_charge_timer - delta)
			global_position += crimson_charge_dir * (eff_speed * 2.35 * rage_speed) * delta
			rotation = crimson_charge_dir.angle() + PI / 2.0
			is_moving = true
			if distance < 86.0:
				_ram_player(ram_damage)
				crimson_charge_timer = 0.0
				crimson_recover_timer = 1.35
			elif crimson_charge_timer <= 0.0:
				crimson_recover_timer = 1.0
		elif crimson_volley_prep > 0.0:
			crimson_volley_prep = maxf(0.0, crimson_volley_prep - delta)
			rotation = direction.angle() + PI / 2.0
			is_moving = false
			if crimson_volley_prep <= 0.0:
				var side_vec := dir_norm.rotated(PI * 0.5)
				for s_sign in [-1.0, 1.0]:
					var s_pos = global_position + side_vec * (s_sign * 30.0) + dir_norm * 24.0
					var c_shot = EnemyShotScript.new()
					c_shot.global_position = s_pos
					c_shot.direction = (current_target_ref.global_position - s_pos).normalized()
					c_shot.speed = 420.0
					c_shot.damage = shot_damage
					c_shot.shell_color = Color("#ff4d2e")
					c_shot.z_index = 9
					if get_parent() != null:
						get_parent().add_child(c_shot)
						projectile_fired.emit(s_pos, c_shot.direction, shot_damage, c_shot.shell_color)
				attack_cooldown = 2.2 * rage_cd
		else:
			is_moving = distance > stop_distance
			if is_moving:
				global_position += dir_norm * (eff_speed * rage_speed) * delta
			rotation = direction.angle() + PI / 2.0
			if special_cooldown <= 0.0 and distance < 420.0 and distance > 110.0:
				special_cooldown = 5.4 * rage_cd
				crimson_charge_prep = 0.72
			elif attack_cooldown <= 0.0 and distance < 520.0:
				crimson_volley_prep = 0.45
				attack_cooldown = 2.2 * rage_cd
	elif enemy_type == 9 or enemy_type == 24:
		var mine_tangent := dir_norm.rotated(PI * 0.5 * strafe_dir)
		var radial_weight := 0.75 if distance > stop_distance + 45.0 else (-0.65 if distance < stop_distance - 45.0 else 0.0)
		var mine_move_vec := (dir_norm * radial_weight + mine_tangent).normalized()
		global_position += mine_move_vec * eff_speed * delta
		rotation = mine_move_vec.angle() + PI / 2.0
		is_moving = true
		if mine_cooldown <= 0.0 and distance < 560.0:
			_drop_mine(mine_move_vec)
			if enemy_type == 24:
				_drop_mine(mine_move_vec.rotated(0.45))
		if enemy_type == 24 and distance < 420.0 and attack_cooldown <= 0.0:
			_fire_at_player(dir_norm)
	elif enemy_type == 11:
		var raider_tangent := dir_norm.rotated(PI * 0.5 * strafe_dir)
		var approach := 0.55 if distance > stop_distance + 35.0 else (-0.35 if distance < stop_distance - 35.0 else 0.0)
		var raider_move_vec := (dir_norm * approach + raider_tangent).normalized()
		global_position += raider_move_vec * eff_speed * delta
		rotation = direction.angle() + PI / 2.0
		is_moving = true
		if distance < 620.0 and attack_cooldown <= 0.0:
			_fire_broadside(dir_norm)
	elif enemy_type == 12:
		is_moving = true
		if special_cooldown <= 0.0 and distance < 620.0:
			special_cooldown = 5.8
			phase_remaining = 0.72
			modulate.a = 0.24
			collision_layer = 0
			global_position += dir_norm * 205.0
		else:
			global_position += dir_norm * eff_speed * delta if distance > 1.0 else Vector2.ZERO
		rotation = direction.angle() + PI / 2.0
		if distance < 360.0 and attack_cooldown <= 0.0:
			_fire_at_player(dir_norm)
	elif enemy_type == 13:
		is_moving = distance > stop_distance
		if is_moving and distance > 1.0:
			global_position += dir_norm * eff_speed * delta
		rotation = direction.angle() + PI / 2.0
		if distance < 720.0 and special_cooldown <= 0.0:
			_fire_incendiary_spread(dir_norm)
	elif enemy_type == 14:
		is_moving = distance > stop_distance
		if is_moving and distance > 1.0:
			global_position += dir_norm * eff_speed * delta
		rotation = direction.angle() + PI / 2.0
		if distance < 290.0 and special_cooldown <= 0.0:
			special_cooldown = 4.6
			attack_cooldown = 1.0
			var chain := SeaEffectScript.new()
			chain.effect_type = "harpoon"
			chain.position = (global_position + current_target_ref.global_position) * 0.5
			chain.rotation = direction.angle()
			if get_parent() != null:
				get_parent().add_child(chain)
			slow_hit_requested.emit(current_target_ref, 2.4)
			if current_target_ref.has_method("take_damage"):
				current_target_ref.take_damage(shot_damage)
	elif enemy_type == 16: # Громовержец: электрические удары с предупреждением
		is_moving = distance > stop_distance
		if is_moving:
			global_position += dir_norm * eff_speed * delta
		rotation = direction.angle() + PI / 2.0
		if distance < 680.0 and special_cooldown <= 0.0:
			special_cooldown = 3.8
			var target_pos := current_target_ref.global_position + Vector2(randf_range(-42.0, 42.0), randf_range(-42.0, 42.0))
			hazard_zones.append({"kind": "lightning", "pos": target_pos, "warn": 0.88, "active": 0.25, "r": 58.0, "dmg": 7.0, "hit": false})
	elif enemy_type == 17: # Морской охотник: стремительный таран
		is_moving = true
		var lunge := 1.55 if (special_cooldown <= 0.0 and distance < 320.0) else 1.0
		if lunge > 1.0 and distance < 90.0:
			special_cooldown = 3.6
		global_position += dir_norm * eff_speed * lunge * delta
		rotation = direction.angle() + PI / 2.0
		if distance < stop_distance and attack_cooldown <= 0.0:
			_ram_player(ram_damage)
	elif enemy_type == 18: # Костяной: призрачные самонаводящиеся черепа
		is_moving = distance > stop_distance
		if is_moving:
			global_position += dir_norm * eff_speed * delta
		rotation = direction.angle() + PI / 2.0
		if distance < 640.0 and special_cooldown <= 0.0:
			special_cooldown = 4.2
			for ang in [-0.35, 0.35]:
				homing_skulls.append({"pos": global_position + dir_norm * 26.0, "dir": dir_norm.rotated(ang), "life": 4.2, "dmg": 14.0})
	elif enemy_type == 21: # Пепельный: горящие участки воды с предупреждением
		is_moving = distance > stop_distance
		if is_moving:
			global_position += dir_norm * eff_speed * delta
		rotation = direction.angle() + PI / 2.0
		if distance < 600.0 and special_cooldown <= 0.0:
			special_cooldown = 4.4
			var fire_pos := current_target_ref.global_position + Vector2(randf_range(-65.0, 65.0), randf_range(-65.0, 65.0))
			hazard_zones.append({"kind": "fire", "pos": fire_pos, "warn": 0.85, "active": 4.5, "r": 68.0, "dmg": 6.0, "tick": 0.0})
	elif enemy_type == 22: # Штормовой: водовороты, мешающие движению
		is_moving = distance > stop_distance
		if is_moving:
			global_position += dir_norm * eff_speed * delta
		rotation = direction.angle() + PI / 2.0
		if distance < 620.0 and special_cooldown <= 0.0:
			special_cooldown = 4.8
			var whirl_pos := current_target_ref.global_position + Vector2(randf_range(-70.0, 70.0), randf_range(-70.0, 70.0))
			hazard_zones.append({"kind": "whirlpool", "pos": whirl_pos, "warn": 0.75, "active": 4.2, "r": 105.0, "dmg": 5.0, "tick": 0.0})
	elif enemy_type == 23: # Наутилус: погружается под воду и атакует из-под воды
		if submerged:
			submerge_timer -= delta
			global_position += dir_norm * eff_speed * 1.35 * delta
			rotation = direction.angle() + PI / 2.0
			is_moving = true
			if submerge_timer <= 0.0:
				submerged = false
				modulate.a = 1.0
				collision_layer = 2
				special_cooldown = 5.5
				_spawn_splash(global_position, 1.3)
				_fire_at_player(dir_norm)
		else:
			is_moving = distance > stop_distance
			if is_moving:
				global_position += dir_norm * eff_speed * delta
			rotation = direction.angle() + PI / 2.0
			if special_cooldown <= 0.0 and distance < 540.0:
				submerged = true
				submerge_timer = 2.4
				modulate.a = 0.28
				collision_layer = 0
				_spawn_splash(global_position, 1.1)
			elif distance < 520.0 and attack_cooldown <= 0.0:
				_fire_at_player(dir_norm)
	elif enemy_type == 25: # Чёрная корона: элита с вызовом подкрепления
		is_moving = distance > stop_distance
		if is_moving:
			global_position += dir_norm * eff_speed * delta
		rotation = direction.angle() + PI / 2.0
		if distance < 720.0 and attack_cooldown <= 0.0:
			_fire_broadside(dir_norm)
		if special_cooldown <= 0.0 and summon_count < 2 and hp < max_hp * 0.85:
			special_cooldown = 9.0
			summon_count += 1
			reinforcement_requested.emit(global_position)
	elif is_endless_boss:
		_process_endless_boss(eff_delta, eff_speed, dir_norm, distance)
	else:
		is_moving = distance > stop_distance
		if is_moving:
			global_position += dir_norm * eff_speed * delta
		if distance > 1.0:
			rotation = direction.angle() + PI / 2.0
		if enemy_type == 3:
			if distance <= stop_distance and attack_cooldown <= 0.0:
				_explode_on_player()
		elif enemy_type in [0, 1, 6, 7, 19]:
			if distance < stop_distance and attack_cooldown <= 0.0:
				_ram_player(ram_damage)
		elif enemy_type in [2, 4, 5, 8, 10, 20] and distance < 900.0 and attack_cooldown <= 0.0:
			_fire_at_player(dir_norm)

	global_position.x = clampf(global_position.x, 45.0, 2835.0)
	global_position.y = clampf(global_position.y, 45.0, 1575.0)
	queue_redraw()

func _process_endless_boss(delta: float, eff_speed: float, dir_norm: Vector2, distance: float) -> void:
	var tangent := dir_norm.rotated(PI * 0.5 * strafe_dir)
	var approach := 0.7 if distance > stop_distance else (-0.4 if distance < stop_distance * 0.65 else 0.0)
	var move_vec := (dir_norm * approach + tangent * 0.65).normalized()
	global_position += move_vec * eff_speed * delta
	rotation = dir_norm.angle() + PI / 2.0
	is_moving = true
	if attack_cooldown <= 0.0 and distance < 860.0:
		_fire_broadside(dir_norm)
		attack_cooldown = 3.2
	if special_cooldown <= 0.0 and distance < 780.0:
		special_cooldown = 3.8
		boss_phase_index = (boss_phase_index + 1) % 2
		if enemy_type == 26: # Адмирал Бездны
			if boss_phase_index == 0:
				for ang in [-0.4, 0.0, 0.4]:
					homing_skulls.append({"pos": global_position + dir_norm * 45.0, "dir": dir_norm.rotated(ang), "life": 4.8, "dmg": 15.0})
			else:
				hazard_zones.append({"kind": "whirlpool", "pos": current_target_ref.global_position, "warn": 0.8, "active": 4.0, "r": 120.0, "dmg": 7.0, "tick": 0.0})
		elif enemy_type == 27: # Огненный Левиафан
			if boss_phase_index == 0:
				_fire_incendiary_spread(dir_norm)
			else:
				for off in [Vector2(-85, 0), Vector2(85, 0)]:
					hazard_zones.append({"kind": "fire", "pos": current_target_ref.global_position + off, "warn": 0.9, "active": 4.8, "r": 76.0, "dmg": 7.0, "tick": 0.0})
		elif enemy_type == 28: # Железный Дредноут
			if boss_phase_index == 0:
				_drop_mine(dir_norm)
				_drop_mine(dir_norm.rotated(0.6))
			else:
				hazard_zones.append({"kind": "lightning", "pos": current_target_ref.global_position, "warn": 0.9, "active": 0.3, "r": 78.0, "dmg": 18.0, "hit": false})

func _process_hazards_and_skulls(delta: float) -> void:
	for idx in range(hazard_zones.size() - 1, -1, -1):
		var hz := hazard_zones[idx]
		var w := float(hz["warn"])
		if w > 0.0:
			hz["warn"] = w - delta
		else:
			hz["active"] = float(hz["active"]) - delta
			if is_instance_valid(player_ref):
				var dist := player_ref.global_position.distance_to(hz["pos"])
				var rad := float(hz["r"])
				if hz["kind"] == "lightning" and not bool(hz.get("hit", false)):
					hz["hit"] = true
					if dist <= rad:
						player_ref.call("take_damage", float(hz["dmg"]))
				elif hz["kind"] == "fire" and dist <= rad:
					hz["tick"] = float(hz.get("tick", 0.0)) - delta
					if float(hz["tick"]) <= 0.0:
						hz["tick"] = 0.6
						player_ref.call("take_damage", float(hz["dmg"]))
				elif hz["kind"] == "whirlpool" and dist <= rad * 1.4:
					var pull = (hz["pos"] - player_ref.global_position).normalized()
					player_ref.global_position += pull * 72.0 * delta
					if dist <= rad * 0.55 and player_ref.has_method("apply_harpoon_slow"):
						player_ref.call("apply_harpoon_slow", 0.6)
			if float(hz["active"]) <= 0.0:
				hazard_zones.remove_at(idx)

	for idx in range(homing_skulls.size() - 1, -1, -1):
		var sk := homing_skulls[idx]
		sk["life"] = float(sk["life"]) - delta
		if is_instance_valid(player_ref):
			var want = (player_ref.global_position - sk["pos"]).normalized()
			var cur: Vector2 = sk["dir"]
			sk["dir"] = cur.lerp(want, minf(1.0, delta * 2.2)).normalized()
			sk["pos"] = sk["pos"] + sk["dir"] * 210.0 * delta
			if sk["pos"].distance_to(player_ref.global_position) <= 24.0:
				player_ref.call("take_damage", float(sk["dmg"]))
				homing_skulls.remove_at(idx)
				continue
		if float(sk["life"]) <= 0.0:
			homing_skulls.remove_at(idx)

func _spawn_splash(pos: Vector2, sc: float) -> void:
	if get_parent():
		var splash := SeaEffectScript.new()
		splash.effect_type = "splash"
		splash.effect_scale = sc
		splash.position = pos
		if get_parent() != null:
			get_parent().add_child(splash)

func _fire_incendiary_spread(direction: Vector2) -> void:
	special_cooldown = 4.0
	attack_cooldown = 3.0
	for spread in [-0.30, 0.0, 0.30]:
		var shot_dir := direction.rotated(spread).normalized()
		var shot_start := global_position + shot_dir * 36.0
		var shot := EnemyShotScript.new()
		shot.direction = shot_dir
		shot.damage = shot_damage
		shot.shell_color = Color("#ff7b32")
		shot.speed = 275.0
		if get_parent() != null:
			get_parent().add_child(shot)
		shot.global_position = shot_start
		projectile_fired.emit(shot_start, shot_dir, shot_damage, shot.shell_color)

func _drop_mine(forward_dir: Vector2) -> void:
	mine_cooldown = 3.4
	var mine_limit := 8 if OS.has_feature("mobile") else 14
	if get_tree().get_nodes_in_group("sea_mines").size() >= mine_limit:
		return
	if get_parent():
		var mine := SeaMineScript.new()
		mine.network_id = int(mine.get_instance_id())
		mine.position = global_position - forward_dir.normalized() * 44.0
		if get_parent() != null:
			get_parent().add_child(mine)
		mine_spawned.emit(mine)

func _fire_broadside(direction: Vector2) -> void:
	attack_cooldown = 5.2
	var side := direction.rotated(PI / 2.0)
	for spread in [-0.24, 0.0, 0.24]:
		var shot_dir := direction.rotated(spread).normalized()
		var shot_start := global_position + shot_dir * 34.0 + side * 9.0
		var shot = EnemyShotScript.new()
		shot.direction = shot_dir
		shot.damage = shot_damage
		shot.shell_color = SHOT_COLORS[clampi(enemy_type, 0, SHOT_COLORS.size() - 1)]
		if get_parent() != null:
			get_parent().add_child(shot)
		shot.global_position = shot_start
		projectile_fired.emit(shot_start, shot_dir, shot_damage, shot.shell_color)

func _ram_player(damage: float) -> void:
	attack_cooldown = 2.0
	if is_instance_valid(current_target_ref):
		if current_target_ref.has_method("take_damage"):
			current_target_ref.take_damage(damage)
		else:
			current_target_ref.set("hp", maxf(0.0, float(current_target_ref.get("hp")) - damage))

func _explode_on_player() -> void:
	attack_cooldown = 999.0
	if get_parent():
		var boom := SeaEffectScript.new()
		boom.effect_type = "explosion"
		boom.position = global_position
		if get_parent() != null:
			get_parent().add_child(boom)
	if is_instance_valid(current_target_ref):
		if current_target_ref.has_method("take_damage"):
			current_target_ref.take_damage(10.0)
		else:
			current_target_ref.set("hp", maxf(0.0, float(current_target_ref.get("hp")) - 10.0))
	if not _killed_emitted:
		_killed_emitted = true
		killed.emit(global_position, enemy_type)
	queue_free()

func _fire_at_player(direction: Vector2) -> void:
	attack_cooldown = 2.0
	var shot_start := global_position + direction * (40.0 if enemy_type == 4 or is_endless_boss else 34.0)
	var shot = EnemyShotScript.new()
	shot.direction = direction.normalized()
	shot.damage = shot_damage
	shot.shell_color = SHOT_COLORS[clampi(enemy_type, 0, SHOT_COLORS.size() - 1)]
	var parent_node := get_parent()
	if parent_node == null:
		shot.queue_free()
		return
	parent_node.add_child(shot)
	shot.global_position = shot_start
	var muzzle := SeaEffectScript.new()
	muzzle.effect_type = "muzzle"
	muzzle.effect_scale = 1.2 if enemy_type == 4 or is_endless_boss else 0.85
	muzzle.position = shot_start
	muzzle.rotation = direction.angle()
	parent_node.add_child(muzzle)
	projectile_fired.emit(shot_start, direction.normalized(), shot_damage, shot.shell_color)

func take_hit(amount: float) -> void:
	if network_replica:
		hit_requested.emit(network_id, amount)
		return
	apply_authoritative_hit(amount)

func apply_authoritative_hit(amount: float) -> void:
	if (enemy_type == 12 and phase_remaining > 0.0) or submerged:
		return
	if enemy_type == 29:
		amount *= 0.78
	elif enemy_type == 6 or enemy_type == 19 or enemy_type == 28:
		amount *= 0.60
	elif enemy_type != 10:
		for ally in get_tree().get_nodes_in_group("enemy_ships"):
			if is_instance_valid(ally) and ally != self:
				var atype := int(ally.get("enemy_type"))
				if (atype == 10 or atype == 20) and ally.global_position.distance_to(global_position) <= 275.0:
					amount *= 0.74
					break
	hp = maxf(0.0, hp - amount)
	flash = 0.12
	hit_visual.emit(global_position)
	if get_parent():
		var hit := SeaEffectScript.new()
		hit.effect_type = "hit"
		hit.position = global_position
		if get_parent() != null:
			get_parent().add_child(hit)
	if hp <= 0.0:
		if get_parent():
			var boom := SeaEffectScript.new()
			boom.effect_type = "explosion"
			boom.effect_scale = 1.8 if (enemy_type == 4 or is_endless_boss) else (1.65 if enemy_type == 29 else 1.0)
			boom.position = global_position
			if get_parent() != null:
				get_parent().add_child(boom)
		if not _killed_emitted:
			_killed_emitted = true
			killed.emit(global_position, enemy_type)
		queue_free()

func apply_network_state(world_position: Vector2, world_rotation: float, current_hp: float, health_max: float) -> void:
	if not network_state_received:
		global_position = world_position
		global_rotation = world_rotation
		network_state_received = true
	network_target_position = world_position
	network_target_rotation = world_rotation
	max_hp = maxf(1.0, health_max)
	hp = clampf(current_hp, 0.0, max_hp)
	queue_redraw()

func _draw() -> void:
	# Draw world-space hazards & homing skulls in local coordinates
	for hz in hazard_zones:
		var lpos: Vector2 = to_local(hz["pos"])
		var rad := float(hz["r"])
		if float(hz["warn"]) > 0.0:
			var wcol := Color("#66e3ff") if hz["kind"] == "lightning" else (Color("#ff6a2b") if hz["kind"] == "fire" else Color("#56d2ff"))
			draw_circle(lpos, rad, Color(wcol.r, wcol.g, wcol.b, 0.14))
			draw_arc(lpos, rad, 0.0, TAU, 32, Color(wcol.r, wcol.g, wcol.b, 0.90), 3.0, true)
		else:
			if hz["kind"] == "lightning":
				draw_circle(lpos, rad, Color(0.65, 0.92, 1.0, 0.42))
				draw_line(lpos + Vector2(-12, -85), lpos, Color("#ffffff"), 4.0, true)
			elif hz["kind"] == "fire":
				draw_circle(lpos, rad, Color(1.0, 0.36, 0.10, 0.28 + 0.08 * sin(wake_phase * 2.0)))
				draw_arc(lpos, rad, 0.0, TAU, 28, Color("#ff7a29", 0.85), 3.0, true)
			elif hz["kind"] == "whirlpool":
				draw_arc(lpos, rad * 0.85, wake_phase, wake_phase + PI * 1.4, 28, Color("#70e4ff", 0.80), 3.5, true)
				draw_arc(lpos, rad * 0.45, -wake_phase * 1.3, -wake_phase * 1.3 + PI * 1.3, 20, Color("#b5f4ff", 0.75), 2.5, true)
	for sk in homing_skulls:
		var spos: Vector2 = to_local(sk["pos"])
		draw_circle(spos, 10.0, Color("#5cffb0", 0.35))
		draw_circle(spos, 6.5, Color("#d4ffea"))
		draw_circle(spos + Vector2(-2, -1), 1.5, Color("#0a1c16"))
		draw_circle(spos + Vector2(2, -1), 1.5, Color("#0a1c16"))

	var size_factor := ship_scale
	if enemy_type == 2: size_factor = 1.35
	elif enemy_type == 3 or enemy_type == 7: size_factor = 0.82
	elif enemy_type == 8: size_factor = 1.65
	elif enemy_type == 6: size_factor = 1.25
	elif enemy_type == 9: size_factor = 1.22
	elif enemy_type == 10: size_factor = 1.72
	elif enemy_type == 11: size_factor = 1.12
	elif enemy_type == 12: size_factor = 1.18
	elif enemy_type == 13: size_factor = 1.52
	elif enemy_type == 14: size_factor = 1.22

	var sway := sin(bob_phase) * 1.3
	if is_moving and not submerged:
		var pulse := sin(wake_phase) * 2.0
		draw_line(Vector2(-8, 30) * size_factor, Vector2(-15, 48 + pulse) * size_factor, Color(0.68, 0.92, 0.95, 0.36), 2.5 * size_factor, true)
		draw_line(Vector2(8, 30) * size_factor, Vector2(15, 48 - pulse) * size_factor, Color(0.68, 0.92, 0.95, 0.36), 2.5 * size_factor, true)

	if enemy_type == 20:
		draw_arc(Vector2.ZERO, 130.0, 0.0, TAU, 48, Color(1.0, 0.85, 0.30, 0.25), 3.0, true)
	elif enemy_type == 16:
		draw_arc(Vector2.ZERO, 52.0 * size_factor, 0.0, TAU, 36, Color(0.42, 0.88, 1.0, 0.28), 2.5, true)
	elif enemy_type == 29:
		var rage_a := 0.55 if hp < max_hp * 0.25 else 0.26
		draw_arc(Vector2.ZERO, 54.0 * size_factor, 0.0, TAU, 40, Color(0.92, 0.14, 0.22, rage_a), 3.0, true)
		if crimson_charge_prep > 0.0:
			draw_circle(Vector2(0, -48.0 * size_factor), 16.0, Color(1.0, 0.22, 0.14, 0.75))
		if crimson_volley_prep > 0.0:
			draw_circle(Vector2(-32.0, 0.0), 10.0, Color(1.0, 0.45, 0.15, 0.8))
			draw_circle(Vector2(32.0, 0.0), 10.0, Color(1.0, 0.45, 0.15, 0.8))
	elif enemy_type == 25 or is_endless_boss:
		draw_arc(Vector2.ZERO, 60.0 * size_factor, 0.0, TAU, 44, Color(1.0, 0.72, 0.22, 0.32), 3.2, true)

	var ship_texture: Texture2D = SHIP_TEXTURES[clampi(enemy_type, 0, SHIP_TEXTURES.size() - 1)]
	var ship_width := 78.0 * size_factor
	var ship_height := 92.0 * size_factor
	var tint := Color.WHITE if flash <= 0.0 else Color(1.8, 1.8, 1.8, 1.0)
	if freeze_timer > 0.0:
		tint = Color(0.55, 0.92, 1.4, 1.0)
	elif frost_slow_timer > 0.0:
		tint = Color(0.75, 0.95, 1.2, 1.0)
	draw_texture_rect(ship_texture, Rect2(-ship_width * 0.5 + 6.0, -ship_height * 0.5 + sway + 8.0, ship_width, ship_height), false, Color(0.01, 0.04, 0.08, 0.36))
	draw_texture_rect(ship_texture, Rect2(-ship_width * 0.5, -ship_height * 0.5 + sway, ship_width, ship_height), false, tint)
	if freeze_timer > 0.0:
		draw_arc(Vector2.ZERO, 44.0 * size_factor, 0.0, TAU, 32, Color("#8ef6ff", 0.85), 3.5, true)

	var bar_width := 96.0 if (enemy_type == 4 or is_endless_boss) else (72.0 if enemy_type == 29 else 48.0)
	var bar_y := -54.0 * size_factor
	var ratio := clampf(hp / maxf(1.0, max_hp), 0.0, 1.0)
	var bar_col := Color("#68d48a") if ratio > 0.55 else (Color("#f0b849") if ratio > 0.25 else Color("#eb5e55"))
	draw_rect(Rect2(-bar_width / 2.0 - 1.0, bar_y - 1.0, bar_width + 2.0, 7.0), Color("#151419", 0.92))
	draw_rect(Rect2(-bar_width / 2.0, bar_y, bar_width * ratio, 5.0), bar_col)
