extends CharacterBody2D

signal remote_damage_requested(amount: float)
signal ability_activated(variant: String)
signal barrier_hit(remaining_hp: float)
signal barrier_broken()

const SHIP_TEXTURE: Texture2D = preload("res://textures/ships/player_ship.png")
const CORSAIR_TEXTURE: Texture2D = preload("res://textures/ships/ally_corsair.png")
const IRONCLAD_TEXTURE: Texture2D = preload("res://textures/ships/ally_ironclad.png")
const STORMCALLER_TEXTURE: Texture2D = preload("res://textures/ships/ally_stormcaller.png")
const SUNFORGED_TEXTURE: Texture2D = preload("res://textures/ships/ally_sunforged.png")
const PHANTOM_TEXTURE: Texture2D = preload("res://textures/ships/ally_phantom.png")
const SEA_HAWK_TEXTURE: Texture2D = preload("res://textures/ships/ally_sea_hawk.png")
const ROYAL_FRIGATE_TEXTURE: Texture2D = preload("res://textures/ships/ally_royal_frigate.png")
const GOLDEN_WANDERER_TEXTURE: Texture2D = preload("res://textures/ships/ally_golden_wanderer.png")
const ICE_BLADE_TEXTURE: Texture2D = preload("res://textures/ships/ally_ice_blade.png")
const WAVE_LORD_TEXTURE: Texture2D = preload("res://textures/ships/ally_wave_lord.png")

var speed := 220.0
var ship_variant := "standard"
var corsair_charge := 0.0
var sunforged_heal_timer := 12.0
var phantom_phase_cooldown := 0.0
var phantom_phase_flash := 0.0
var harpoon_slow_remaining := 0.0
var bulwark_cooldown := 0.0
var bulwark_flash := 0.0
var ability_cooldown := 0.0
var ability_max_cooldown := 0.0
var ability_active_timer := 0.0
var ability_flash := 0.0
var ability_flash_color := Color("#6ef3ff")
var ability_ring_radius := 180.0
var starter_boat := false
var hp := 100.0
var max_hp := 100.0
var armor_reduction := 0.0
var external_drift := Vector2.ZERO
var wake_phase := 0.0
var headwind_direction := Vector2.ZERO
var network_remote := false
var movement_locked := false
var network_target_position := Vector2.ZERO
var network_target_rotation := 0.0
var network_state_received := false
var invincible := false
var can_collect_double_cannon := true
var can_collect_triple_cannon := false
var can_collect_big_shells := true
var can_collect_ricochet_core := true
var mobile_auto_aim_active := false
var mobile_move_vector := Vector2.ZERO
var mobile_firing_active := false
var chapter2_upgrade_levels: Dictionary = {}
var maneuverability_multiplier := 1.0
var auto_repair_level := 0
var broadside_guns_installed := false
var emergency_barrier_installed := false
var steam_booster_installed := false
var barrier_active_timer := 0.0
var barrier_hp := 0.0
var barrier_max_hp := 180.0
var barrier_hit_flash := 0.0
var steam_active_timer := 0.0
var steam_speed_mult := 1.0
var broadside_flash := 0.0

func _ready() -> void:
	collision_layer = 1
	collision_mask = 1
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 17.0
	shape.shape = circle
	add_child(shape)
	add_to_group("player")

func has_active_ability() -> bool:
	return ship_variant in ["sea_hawk", "royal_frigate", "golden_wanderer", "ice_blade", "wave_lord"]

func get_ability_cooldown_duration() -> float:
	match ship_variant:
		"sea_hawk": return 20.0
		"royal_frigate": return 25.0
		"golden_wanderer": return 30.0
		"ice_blade": return 25.0
		"wave_lord": return 35.0
	return 0.0

func trigger_ability() -> bool:
	if network_remote or not has_active_ability() or ability_cooldown > 0.0:
		return false
	ability_max_cooldown = get_ability_cooldown_duration()
	ability_cooldown = ability_max_cooldown
	match ship_variant:
		"sea_hawk":
			ability_active_timer = 5.0
			ability_flash = 0.65
			ability_flash_color = Color("#5ce8ff")
			ability_ring_radius = 95.0
		"royal_frigate":
			ability_active_timer = 5.0
			ability_flash = 0.70
			ability_flash_color = Color("#ff7648")
			ability_ring_radius = 110.0
		"golden_wanderer":
			hp = minf(max_hp, hp + 30.0)
			ability_active_timer = 0.0
			ability_flash = 0.85
			ability_flash_color = Color("#ffd84d")
			ability_ring_radius = 105.0
		"ice_blade":
			ability_active_timer = 0.0
			ability_flash = 0.85
			ability_flash_color = Color("#8ef6ff")
			ability_ring_radius = 180.0
		"wave_lord":
			ability_active_timer = 0.0
			ability_flash = 0.90
			ability_flash_color = Color("#46f0c8")
			ability_ring_radius = 220.0
	ability_activated.emit(ship_variant)
	queue_redraw()
	return true

func trigger_ability_visual(variant: String) -> void:
	match variant:
		"sea_hawk":
			ability_flash = 0.65; ability_flash_color = Color("#5ce8ff"); ability_ring_radius = 95.0
		"royal_frigate":
			ability_flash = 0.70; ability_flash_color = Color("#ff7648"); ability_ring_radius = 110.0
		"golden_wanderer":
			ability_flash = 0.85; ability_flash_color = Color("#ffd84d"); ability_ring_radius = 105.0
		"ice_blade":
			ability_flash = 0.85; ability_flash_color = Color("#8ef6ff"); ability_ring_radius = 180.0
		"wave_lord":
			ability_flash = 0.90; ability_flash_color = Color("#46f0c8"); ability_ring_radius = 220.0
	queue_redraw()

func _physics_process(delta: float) -> void:
	wake_phase += delta * 7.0
	bulwark_cooldown = maxf(0.0, bulwark_cooldown - delta)
	bulwark_flash = maxf(0.0, bulwark_flash - delta)
	phantom_phase_cooldown = maxf(0.0, phantom_phase_cooldown - delta)
	phantom_phase_flash = maxf(0.0, phantom_phase_flash - delta)
	harpoon_slow_remaining = maxf(0.0, harpoon_slow_remaining - delta)
	ability_cooldown = maxf(0.0, ability_cooldown - delta)
	ability_active_timer = maxf(0.0, ability_active_timer - delta)
	ability_flash = maxf(0.0, ability_flash - delta)
	barrier_hit_flash = maxf(0.0, barrier_hit_flash - delta * 2.5)
	broadside_flash = maxf(0.0, broadside_flash - delta * 3.0)
	if not network_remote and ship_variant == "sunforged":
		sunforged_heal_timer -= delta
		if sunforged_heal_timer <= 0.0:
			sunforged_heal_timer = 12.0
			hp = minf(max_hp, hp + 8.0)
	else:
		sunforged_heal_timer = 12.0 if ship_variant != "sunforged" else sunforged_heal_timer
	if network_remote:
		if network_state_received:
			var blend := minf(1.0, delta * 16.0)
			global_position = global_position.lerp(network_target_position, blend)
			rotation = lerp_angle(rotation, network_target_rotation, blend)
		velocity = Vector2.ZERO
		queue_redraw()
		return
	if movement_locked:
		velocity = Vector2.ZERO
		move_and_slide()
		queue_redraw()
		return
	var input_dir := mobile_move_vector if mobile_move_vector.length_squared() > 0.01 else Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	)
	if ship_variant == "corsair":
		if input_dir.length_squared() > 0.01:
			corsair_charge = move_toward(corsair_charge, 1.0, delta * 0.50)
		else:
			corsair_charge = move_toward(corsair_charge, 0.0, delta * 0.85)
	else:
		corsair_charge = 0.0
	var movement_speed := speed * (1.0 + 0.18 * corsair_charge if ship_variant == "corsair" else 1.0)
	if ship_variant == "phantom":
		movement_speed *= 1.08
	if ship_variant == "sea_hawk" and ability_active_timer > 0.0:
		movement_speed *= 1.45
	if steam_active_timer > 0.0:
		movement_speed *= steam_speed_mult
	if harpoon_slow_remaining > 0.0:
		movement_speed *= 0.68
	if headwind_direction.length_squared() > 0.01:
		var permitted_direction := headwind_direction.normalized()
		if input_dir.length_squared() > 0.01 and input_dir.normalized().dot(permitted_direction) > 0.20:
			velocity = permitted_direction * movement_speed
		else:
			velocity = Vector2.ZERO
	else:
		velocity = input_dir.normalized() * movement_speed
	velocity += external_drift
	move_and_slide()
	position.x = clampf(position.x, 38.0, 2842.0)
	position.y = clampf(position.y, 38.0, 1582.0)
	if not mobile_auto_aim_active:
		var mouse_direction := get_global_mouse_position() - global_position
		if mouse_direction.length() > 2.0:
			var target_rotation := mouse_direction.angle() + PI / 2.0
			rotation = lerp_angle(rotation, target_rotation, minf(1.0, delta * 18.0 * maneuverability_multiplier))
	elif not mobile_firing_active and mobile_move_vector.length_squared() > 0.01:
		rotation = lerp_angle(rotation, mobile_move_vector.angle() + PI / 2.0, minf(1.0, delta * 12.0 * maneuverability_multiplier))
	queue_redraw()

func apply_network_state(world_position: Vector2, world_rotation: float) -> void:
	if not network_state_received:
		global_position = world_position
		rotation = world_rotation
		network_state_received = true
	network_target_position = world_position
	network_target_rotation = world_rotation

func apply_harpoon_slow(duration: float) -> void:
	harpoon_slow_remaining = maxf(harpoon_slow_remaining, duration)
	queue_redraw()

func take_damage(amount: float) -> void:
	if network_remote:
		remote_damage_requested.emit(amount)
		return
	if invincible:
		return
	if barrier_active_timer > 0.0 and barrier_hp > 0.0:
		barrier_hp = maxf(0.0, barrier_hp - amount)
		barrier_hit_flash = 1.0
		barrier_hit.emit(barrier_hp)
		if barrier_hp <= 0.0:
			barrier_active_timer = 0.0
			barrier_broken.emit()
		queue_redraw()
		return
	if ship_variant == "phantom" and phantom_phase_cooldown <= 0.0:
		phantom_phase_cooldown = 16.0
		phantom_phase_flash = 0.75
		return
	if ship_variant == "ironclad" and bulwark_cooldown <= 0.0 and amount >= 10.0:
		amount *= 0.35
		bulwark_cooldown = 18.0
		bulwark_flash = 0.75
	var reduction := clampf(armor_reduction, 0.0, 0.85)
	hp = maxf(0.0, hp - amount * (1.0 - reduction))

func _draw() -> void:
	var moving := velocity.length() > 15.0
	var wake_len := 1.0 if moving else 0.45
	var pulse := sin(wake_phase) * 2.5
	var sway := sin(wake_phase * 0.42) * 1.4
	draw_line(Vector2(-10, 34), Vector2(-19 * wake_len - 4, 58 * wake_len + pulse), Color(0.68, 0.92, 0.95, 0.46), 3.4, true)
	draw_line(Vector2(10, 34), Vector2(19 * wake_len + 4, 58 * wake_len - pulse), Color(0.68, 0.92, 0.95, 0.46), 3.4, true)
	draw_line(Vector2(-5, 44), Vector2(-11 * wake_len - 2, 68 * wake_len + pulse), Color(0.84, 0.97, 0.98, 0.30), 2.2, true)
	draw_line(Vector2(5, 44), Vector2(11 * wake_len + 2, 68 * wake_len - pulse), Color(0.84, 0.97, 0.98, 0.30), 2.2, true)
	if moving:
		var ripple_r := 10.0 + fposmod(wake_phase * 3.0, 14.0)
		draw_arc(Vector2(0, 52), ripple_r, 0.25, PI - 0.25, 18, Color(0.85, 0.98, 1.0, 0.26 * (1.0 - ripple_r / 26.0)), 1.6, true)
	if invincible:
		var shield_alpha := 0.42 + (0.5 + 0.5 * sin(wake_phase * 1.5)) * 0.28
		draw_arc(Vector2.ZERO, 57.0, 0.0, TAU, 64, Color(0.42, 0.91, 1.0, shield_alpha), 4.0)
		draw_arc(Vector2.ZERO, 63.0, 0.0, TAU, 64, Color(0.75, 0.98, 1.0, shield_alpha * 0.45), 2.0)
	if bulwark_flash > 0.0:
		draw_arc(Vector2.ZERO, 62.0, 0.0, TAU, 64, Color(0.72, 0.86, 0.94, bulwark_flash), 5.0, true)
	if ability_flash > 0.0:
		var prog := 1.0 - clampf(ability_flash / 0.85, 0.0, 1.0)
		var ring_r := lerpf(32.0, ability_ring_radius, prog)
		draw_arc(Vector2.ZERO, ring_r, 0.0, TAU, 48, Color(ability_flash_color.r, ability_flash_color.g, ability_flash_color.b, ability_flash * 0.9), 5.0, true)
		draw_circle(Vector2.ZERO, ring_r * 0.85, Color(ability_flash_color.r, ability_flash_color.g, ability_flash_color.b, ability_flash * 0.14))
	if ability_active_timer > 0.0:
		var aura_col := Color("#5ce8ff") if ship_variant == "sea_hawk" else Color("#ff8a48")
		draw_arc(Vector2.ZERO, 62.0, 0.0, TAU, 48, Color(aura_col.r, aura_col.g, aura_col.b, 0.55 + 0.25 * sin(wake_phase * 2.0)), 3.0, true)
	if starter_boat:
		var dinghy := PackedVector2Array([Vector2(-24, -35 + sway), Vector2(24, -35 + sway), Vector2(19, 30 + sway), Vector2(0, 43 + sway), Vector2(-19, 30 + sway)])
		draw_colored_polygon(dinghy, Color(0.035, 0.055, 0.07, 0.35))
		draw_colored_polygon(dinghy, Color("#76502f"))
		draw_polyline(PackedVector2Array([Vector2(-20, -27 + sway), Vector2(20, -27 + sway), Vector2(15, 25 + sway), Vector2(0, 36 + sway), Vector2(-15, 25 + sway), Vector2(-20, -27 + sway)]), Color("#d2a16b"), 3.0, true)
		draw_line(Vector2(0, 20 + sway), Vector2(0, -48 + sway), Color("#493322"), 3.0, true)
		draw_colored_polygon(PackedVector2Array([Vector2(3, -43 + sway), Vector2(3, 5 + sway), Vector2(30, 2 + sway)]), Color("#e9dfc5"))
		draw_line(Vector2(-15, -12 + sway), Vector2(15, -12 + sway), Color("#d6b17c"), 2.0, true)
	elif ship_variant == "standard":
		# Keep the ship texture's original 2:3 aspect ratio instead of stretching it into a square.
		var ship_rect := Rect2(-50.0, -76.0 + sway, 100.0, 152.0)
		draw_texture_rect(SHIP_TEXTURE, Rect2(ship_rect.position + Vector2(5.0, 7.0), ship_rect.size), false, Color(0.01, 0.04, 0.08, 0.42))
		draw_texture_rect(SHIP_TEXTURE, ship_rect, false)
	else:
		_draw_special_ship(sway)
	_draw_chapter2_upgrades(sway)
	_draw_damage_state()

func _draw_damage_state() -> void:
	if max_hp <= 0.0:
		return
	var damage_ratio := clampf(1.0 - hp / max_hp, 0.0, 1.0)
	if damage_ratio < 0.20:
		return
	var crack_alpha := clampf((damage_ratio - 0.15) / 0.65, 0.0, 0.82)
	var crack_color := Color(0.12, 0.07, 0.045, crack_alpha)
	if damage_ratio >= 0.20:
		draw_polyline(PackedVector2Array([Vector2(-20, -8), Vector2(-13, -1), Vector2(-17, 7), Vector2(-8, 15)]), crack_color, 2.2, true)
	if damage_ratio >= 0.38:
		draw_polyline(PackedVector2Array([Vector2(18, 8), Vector2(10, 14), Vector2(14, 23), Vector2(5, 29)]), crack_color, 2.4, true)
		draw_polyline(PackedVector2Array([Vector2(5, -31), Vector2(0, -23), Vector2(7, -16)]), crack_color, 1.8, true)
	if damage_ratio >= 0.58:
		draw_polyline(PackedVector2Array([Vector2(-9, 20), Vector2(-2, 26), Vector2(-6, 34)]), crack_color, 2.8, true)
		draw_line(Vector2(-27, 4), Vector2(-19, 10), crack_color, 2.0, true)
	if damage_ratio >= 0.72:
		var smoke_alpha := clampf((damage_ratio - 0.68) / 0.32, 0.0, 0.42)
		for i in range(3):
			var phase := wake_phase * 0.55 + float(i) * 2.1
			var smoke_pos := Vector2(10.0 + sin(phase) * 5.0, -35.0 - fposmod(phase * 7.0, 18.0))
			var smoke_radius := 4.0 + float(i) * 1.5
			draw_circle(smoke_pos, smoke_radius, Color(0.22, 0.24, 0.26, smoke_alpha * (1.0 - float(i) * 0.18)))

func _draw_chapter2_upgrades(sway: float) -> void:
	var hull_level := clampi(int(chapter2_upgrade_levels.get("hull", 0)), 0, 5)
	var cannon_level := clampi(int(chapter2_upgrade_levels.get("cannons", 0)), 0, 5)
	var sail_level := clampi(int(chapter2_upgrade_levels.get("sails", 0)), 0, 5)
	var reload_level := clampi(int(chapter2_upgrade_levels.get("reload", 0)), 0, 5)
	var maneuver_level := clampi(int(chapter2_upgrade_levels.get("maneuverability", 0)), 0, 5)

	# 1. HULL: Layered wooden bulwarks, riveted iron/bronze armor strakes & reinforced bow ram
	if hull_level > 0:
		var wood_trim := Color("#6a4326")
		var plate_col := Color("#5b6b76") if hull_level < 3 else (Color("#7e8f99") if hull_level < 5 else Color("#d2a854"))
		var rivet_col := Color("#e9cf8b") if hull_level >= 3 else Color("#9db0ba")
		# Reinforced wooden + metal gunwale rails along port & starboard
		for side in [-1.0, 1.0]:
			var rail_poly := PackedVector2Array([
				Vector2(side * 19.0, -40.0 + sway),
				Vector2(side * 27.0, -18.0 + sway),
				Vector2(side * 25.0, 22.0 + sway),
				Vector2(side * 17.0, 34.0 + sway),
				Vector2(side * 13.0, 28.0 + sway),
				Vector2(side * 20.0, 18.0 + sway),
				Vector2(side * 21.0, -16.0 + sway),
				Vector2(side * 14.0, -34.0 + sway),
			])
			draw_colored_polygon(rail_poly, wood_trim)
			draw_polyline(rail_poly, Color("#1b130e"), 1.4, true)
		# Layered riveted armor strakes scaling with hull_level
		for plate_index in range(hull_level):
			var py := -30.0 + float(plate_index) * 13.0 + sway
			var hull_w := 24.0 - absf(py - sway) * 0.14
			for side in [-1.0, 1.0]:
				var strake := PackedVector2Array([
					Vector2(side * (hull_w - 4.0), py - 4.0),
					Vector2(side * (hull_w + 3.5), py - 2.5),
					Vector2(side * (hull_w + 2.5), py + 6.5),
					Vector2(side * (hull_w - 5.0), py + 5.0),
				])
				draw_colored_polygon(strake, plate_col)
				draw_polyline(strake, Color("#202930"), 1.2, true)
				draw_circle(Vector2(side * (hull_w - 0.5), py + 0.5), 1.3, rivet_col)
				draw_circle(Vector2(side * (hull_w - 1.2), py + 3.5), 1.1, rivet_col)
		# Bow armored prow / iron ram at level 2+
		if hull_level >= 2:
			var prow_len := 50.0 + float(hull_level) * 2.5
			var prow := PackedVector2Array([
				Vector2(-10.0, -38.0 + sway),
				Vector2(0.0, -prow_len + sway),
				Vector2(10.0, -38.0 + sway),
				Vector2(0.0, -43.0 + sway),
			])
			draw_colored_polygon(prow, plate_col)
			draw_polyline(prow, rivet_col, 1.5, true)

	# 2. CANNONS: Detailed wooden gun-carriages, trunnions & flared bronze/iron barrels
	if cannon_level > 0:
		var cannon_count := 1 + int(ceil(float(cannon_level) / 2.0))
		var barrel_col := Color("#303840") if cannon_level < 3 else (Color("#485560") if cannon_level < 5 else Color("#7d6234"))
		var band_col := Color("#c6984d") if cannon_level >= 2 else Color("#7e8a92")
		var barrel_len := 13.0 + float(cannon_level) * 1.4
		for cannon_index in range(cannon_count):
			var cy := -26.0 + float(cannon_index) * 22.0 + sway
			for side in [-1.0, 1.0]:
				var base_x = side * 21.0
				# Wooden gun carriage
				var carriage := PackedVector2Array([
					Vector2(base_x - side * 5.0, cy - 4.5),
					Vector2(base_x + side * 4.0, cy - 3.5),
					Vector2(base_x + side * 4.0, cy + 3.5),
					Vector2(base_x - side * 5.0, cy + 4.5),
				])
				draw_colored_polygon(carriage, Color("#5a3820"))
				draw_polyline(carriage, Color("#24150c"), 1.0, true)
				# Tapered cannon barrel
				var muzzle_x = base_x + side * barrel_len
				var barrel := PackedVector2Array([
					Vector2(base_x - side * 2.0, cy - 3.2),
					Vector2(muzzle_x, cy - 2.1),
					Vector2(muzzle_x + side * 1.5, cy - 2.7),
					Vector2(muzzle_x + side * 1.5, cy + 2.7),
					Vector2(muzzle_x, cy + 2.1),
					Vector2(base_x - side * 2.0, cy + 3.2),
				])
				draw_colored_polygon(barrel, barrel_col)
				draw_polyline(barrel, Color("#15191e"), 1.0, true)
				# Brass breech ring & muzzle ring
				draw_line(Vector2(base_x + side * 1.5, cy - 3.0), Vector2(base_x + side * 1.5, cy + 3.0), band_col, 1.8, true)
				draw_circle(Vector2(muzzle_x + side * 1.2, cy), 1.6, Color("#0d1014"))

	# 3. SAILS: Multi-panel billowing canvas sails with yardarms, reefing seams & rigging stays
	if sail_level > 0:
		var sail_fill := Color("#efe4c8") if sail_level < 4 else Color("#fff4d8")
		var sail_shade := Color("#cbb78c")
		var trim_col := Color("#b48947") if sail_level < 3 else Color("#e6be63")
		var span := 24.0 + float(sail_level) * 2.6
		# Fore & main wooden yardarms
		draw_line(Vector2(-span * 0.82, -32.0 + sway), Vector2(span * 0.82, -32.0 + sway), Color("#4c3221"), 2.8, true)
		draw_line(Vector2(-span, -4.0 + sway), Vector2(span, -4.0 + sway), Color("#4c3221"), 3.2, true)
		# Billowing main sail polygon
		var billow := 5.0 + float(sail_level) * 1.1
		var main_sail := PackedVector2Array([
			Vector2(-span * 0.92, -3.0 + sway),
			Vector2(span * 0.92, -3.0 + sway),
			Vector2(span * 0.78, 12.0 + sway + billow * 0.4),
			Vector2(0.0, 16.0 + sway + billow),
			Vector2(-span * 0.78, 12.0 + sway + billow * 0.4),
		])
		draw_colored_polygon(main_sail, sail_fill)
		draw_polyline(main_sail, trim_col, 1.6, true)
		# Reefing stitch lines
		draw_line(Vector2(-span * 0.72, 4.0 + sway), Vector2(span * 0.72, 4.0 + sway), sail_shade, 1.2, true)
		# Upper fore sail at level 2+
		if sail_level >= 2:
			var fore_sail := PackedVector2Array([
				Vector2(-span * 0.72, -31.0 + sway),
				Vector2(span * 0.72, -31.0 + sway),
				Vector2(span * 0.58, -19.0 + sway + billow * 0.3),
				Vector2(0.0, -16.0 + sway + billow * 0.6),
				Vector2(-span * 0.58, -19.0 + sway + billow * 0.3),
			])
			draw_colored_polygon(fore_sail, sail_fill)
			draw_polyline(fore_sail, trim_col, 1.4, true)
		# Rigging stays & emblem at level 4+
		draw_line(Vector2(0.0, -48.0 + sway), Vector2(-span * 0.75, -32.0 + sway), Color(0.82, 0.74, 0.58, 0.55), 1.0, true)
		draw_line(Vector2(0.0, -48.0 + sway), Vector2(span * 0.75, -32.0 + sway), Color(0.82, 0.74, 0.58, 0.55), 1.0, true)
		if sail_level >= 4:
			draw_circle(Vector2(0.0, 6.0 + sway), 4.2, Color("#d4a442"))
			draw_circle(Vector2(0.0, 6.0 + sway), 2.1, Color("#1b2b44"))

	# 4. RELOAD MECHANISM: Brass ammo hoist & rotating gear assembly
	if reload_level > 0:
		var gear_center := Vector2(0.0, 17.0 + sway)
		var gear_r := 5.0 + float(reload_level) * 0.8
		draw_circle(gear_center, gear_r + 2.0, Color("#2b363e"))
		draw_circle(gear_center, gear_r, Color("#d1a658"))
		draw_circle(gear_center, 2.4, Color("#1c242a"))
		var rot_off := wake_phase * 0.8
		for tooth in range(6 + reload_level):
			var angle := rot_off + TAU * float(tooth) / float(6 + reload_level)
			var inner := gear_center + Vector2.RIGHT.rotated(angle) * gear_r
			var outer := gear_center + Vector2.RIGHT.rotated(angle) * (gear_r + 2.6)
			draw_line(inner, outer, Color("#f1d48a"), 2.0, true)

	# 5. MANEUVERABILITY: Reinforced bronze rudder & stern twin stabilizer fins
	if maneuver_level > 0:
		var fin_len := 44.0 + float(maneuver_level) * 2.2
		var rudder := PackedVector2Array([Vector2(-6.0, 31.0 + sway), Vector2(0.0, fin_len + sway), Vector2(6.0, 31.0 + sway)])
		draw_colored_polygon(rudder, Color("#98b2b8"))
		draw_polyline(rudder, Color("#d9b465"), 1.5, true)
		if maneuver_level >= 3:
			draw_arc(Vector2(0.0, 27.0 + sway), 16.0, PI * 0.12, PI * 0.88, 16, Color("#7ae0cd", 0.85), 2.0, true)

	# 6. NICHOLAS AUTO-REPAIR MODULE: Copper-and-brass stern repair crane & animated wrench arm
	if auto_repair_level > 0:
		var ar_pos := Vector2(-12.0, 24.0 + sway)
		draw_circle(ar_pos, 5.5, Color("#2f3c42"))
		draw_circle(ar_pos, 3.8, Color("#56d9a8"))
		var arm_ang := sin(wake_phase * 1.4) * 0.35 - PI * 0.3
		var arm_tip := ar_pos + Vector2.RIGHT.rotated(arm_ang) * 10.0
		draw_line(ar_pos, arm_tip, Color("#e4be6d"), 2.4, true)
		draw_circle(arm_tip, 2.2, Color("#8cf5ce"))

	# 7. NICHOLAS BROADSIDE GUNS: Armored triple gunports with bronze-ringed cannon muzzles
	if broadside_guns_installed:
		for side_x in [-1.0, 1.0]:
			for gun_y in [-14.0, 3.0, 20.0]:
				var gx = side_x * 23.0
				var gy = gun_y + sway
				var port := PackedVector2Array([
					Vector2(gx - side_x * 3.0, gy - 4.2),
					Vector2(gx + side_x * 4.0, gy - 3.6),
					Vector2(gx + side_x * 4.0, gy + 3.6),
					Vector2(gx - side_x * 3.0, gy + 4.2),
				])
				draw_colored_polygon(port, Color("#3a4852"))
				draw_polyline(port, Color("#d4a454"), 1.2, true)
				var m_tip = gx + side_x * 12.5
				var brl := PackedVector2Array([
					Vector2(gx, gy - 2.4),
					Vector2(m_tip, gy - 1.7),
					Vector2(m_tip, gy + 1.7),
					Vector2(gx, gy + 2.4),
				])
				draw_colored_polygon(brl, Color("#242c33"))
				draw_line(Vector2(m_tip, gy - 2.1), Vector2(m_tip, gy + 2.1), Color("#e2b45e"), 1.8, true)
				if broadside_flash > 0.0:
					draw_circle(Vector2(m_tip + side_x * 3.5, gy), 6.2 * broadside_flash, Color(1.0, 0.82, 0.35, broadside_flash * 0.92))

	# 8. NICHOLAS STEAM BOOSTER: Twin stern brass boilers & animated exhaust plumes
	if steam_booster_installed:
		var engine_glow := Color(1.0, 0.62, 0.22, 0.95) if steam_active_timer > 0.0 else Color("#4a5d66")
		var boiler_poly := PackedVector2Array([
			Vector2(-13.0, 27.0 + sway), Vector2(13.0, 27.0 + sway),
			Vector2(11.0, 40.0 + sway), Vector2(-11.0, 40.0 + sway)
		])
		draw_colored_polygon(boiler_poly, Color("#323d45"))
		draw_polyline(boiler_poly, Color("#c79b52"), 1.5, true)
		draw_circle(Vector2(-6.5, 34.0 + sway), 4.0, Color("#c99848"))
		draw_circle(Vector2(6.5, 34.0 + sway), 4.0, Color("#c99848"))
		draw_circle(Vector2(-6.5, 41.5 + sway), 3.6, engine_glow)
		draw_circle(Vector2(6.5, 41.5 + sway), 3.6, engine_glow)
		if steam_active_timer > 0.0:
			var jet_len := 16.0 + 8.0 * sin(wake_phase * 5.5)
			draw_line(Vector2(-6.5, 43.0 + sway), Vector2(-10.0, 43.0 + jet_len + sway), Color(0.84, 0.96, 1.0, 0.82), 5.0, true)
			draw_line(Vector2(6.5, 43.0 + sway), Vector2(10.0, 43.0 + jet_len + sway), Color(0.84, 0.96, 1.0, 0.82), 5.0, true)
			draw_circle(Vector2(-10.5, 45.0 + jet_len + sway), 4.5, Color(0.92, 0.98, 1.0, 0.42))
			draw_circle(Vector2(10.5, 45.0 + jet_len + sway), 4.5, Color(0.92, 0.98, 1.0, 0.42))

	# 9. NICHOLAS EMERGENCY BARRIER EMITTERS (always visible on hull when installed)
	if emergency_barrier_installed:
		for ep_base in [Vector2(-19.0, -24.0), Vector2(19.0, -24.0), Vector2(-18.0, 22.0), Vector2(18.0, 22.0)]:
			var ep = ep_base + Vector2(0.0, sway)
			draw_circle(ep, 3.6, Color("#263946"))
			draw_circle(ep, 2.0, Color("#66ecff") if barrier_active_timer > 0.0 else Color("#3c8da3"))

	if barrier_active_timer > 0.0 and barrier_hp > 0.0:
		var b_ratio := clampf(barrier_hp / maxf(1.0, barrier_max_hp), 0.15, 1.0)
		var b_pulse := 0.5 + 0.5 * sin(wake_phase * 2.2)
		var b_r := 64.0 + barrier_hit_flash * 4.5
		var dome_col := Color(0.28, 0.86, 1.0, 0.14 + barrier_hit_flash * 0.18)
		draw_circle(Vector2.ZERO, b_r, dome_col)
		draw_arc(Vector2.ZERO, b_r, 0.0, TAU, 56, Color(0.45, 0.92, 1.0, (0.55 + 0.25 * b_pulse) * b_ratio + barrier_hit_flash * 0.3), 3.2, true)
		draw_arc(Vector2.ZERO, b_r - 7.0, wake_phase * 0.35, wake_phase * 0.35 + PI * 1.35, 32, Color(0.72, 0.98, 1.0, 0.45), 1.8, true)
		for emitter_ang in [PI * 0.25, PI * 0.75, PI * 1.25, PI * 1.75]:
			var ep := Vector2.RIGHT.rotated(emitter_ang) * (b_r - 3.0)
			draw_circle(ep, 4.0, Color("#2b414f"))
			draw_circle(ep, 2.3, Color("#80f3ff"))
		if barrier_hit_flash > 0.0:
			draw_arc(Vector2.ZERO, b_r + (1.0 - barrier_hit_flash) * 16.0, 0.0, TAU, 48, Color(0.82, 0.98, 1.0, barrier_hit_flash * 0.85), 3.0, true)

func _draw_special_ship(sway: float) -> void:
	var texture: Texture2D = SHIP_TEXTURE
	match ship_variant:
		"corsair": texture = CORSAIR_TEXTURE
		"ironclad": texture = IRONCLAD_TEXTURE
		"stormcaller": texture = STORMCALLER_TEXTURE
		"sunforged": texture = SUNFORGED_TEXTURE
		"phantom": texture = PHANTOM_TEXTURE
		"sea_hawk": texture = SEA_HAWK_TEXTURE
		"royal_frigate": texture = ROYAL_FRIGATE_TEXTURE
		"golden_wanderer": texture = GOLDEN_WANDERER_TEXTURE
		"ice_blade": texture = ICE_BLADE_TEXTURE
		"wave_lord": texture = WAVE_LORD_TEXTURE
	var rect := Rect2(-64.0, -58.0 + sway, 128.0, 116.0)
	var shadow_rect := Rect2(rect.position + Vector2(5.0, 7.0), rect.size)
	draw_texture_rect(texture, shadow_rect, false, Color(0.01, 0.04, 0.08, 0.38))
	draw_texture_rect(texture, rect, false)
	if ship_variant == "corsair" and corsair_charge > 0.82:
		draw_arc(Vector2.ZERO, 62.0, -PI * 0.72, -PI * 0.28, 28, Color(0.54, 0.91, 1.0, 0.75), 2.4, true)
	elif ship_variant == "ironclad" and bulwark_flash > 0.0:
		draw_arc(Vector2.ZERO, 63.0, 0.0, TAU, 64, Color(0.82, 0.90, 0.96, bulwark_flash), 5.0, true)
	elif ship_variant == "stormcaller":
		var glow := 0.40 + 0.25 * sin(wake_phase * 2.0)
		draw_circle(Vector2(0, -10 + sway), 4.0, Color(0.36, 0.92, 1.0, glow))
	elif ship_variant == "sunforged":
		draw_arc(Vector2.ZERO, 62.0, 0.0, TAU, 64, Color(1.0, 0.78, 0.29, 0.48), 2.4, true)
	elif ship_variant == "wave_lord":
		draw_arc(Vector2.ZERO, 64.0, 0.0, TAU, 48, Color(0.30, 0.94, 0.80, 0.42 + 0.20 * sin(wake_phase)), 2.4, true)
	elif ship_variant == "phantom" and phantom_phase_flash > 0.0:
		modulate.a = 0.42
	else:
		modulate.a = 1.0
