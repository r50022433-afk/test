extends Area2D

const SeaEffectScript = preload("res://sea_effect.gd")

var direction := Vector2.UP
var speed := 560.0
var lifetime := 1.8
var size_multiplier := 1.0
var damage_multiplier := 1.0
var frost_slow_duration := 0.0
var visual_only := false
var shell_color := Color("#42d7c9")
var shell_type := "standard"
var ricochet_enabled := false
var ricochets_remaining := 0
var hit_target_ids: Array[int] = []
var ricochet_range := 460.0
var age := 0.0
var draw_refresh_timer := 0.0

func _ready() -> void:
	add_to_group("player_projectiles")
	var cap := 36 if OS.has_feature("mobile") else 96
	var active_projectiles := get_tree().get_nodes_in_group("player_projectiles")
	if active_projectiles.size() > cap:
		var oldest: Node = null
		var oldest_age := -1.0
		for candidate in active_projectiles:
			if candidate == self or not is_instance_valid(candidate):
				continue
			var candidate_age := float(candidate.get("age"))
			if candidate_age > oldest_age:
				oldest_age = candidate_age
				oldest = candidate
		if is_instance_valid(oldest):
			oldest.queue_free()
	if visual_only:
		collision_layer = 0
		collision_mask = 0
		return
	collision_layer = 4
	collision_mask = 2
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 8.0 * size_multiplier
	shape.shape = circle
	add_child(shape)
	area_entered.connect(_on_area_entered)

func _process(delta: float) -> void:
	age += delta
	global_position += direction * speed * delta
	lifetime -= delta
	if global_position.x < -120.0 or global_position.x > 3000.0 or global_position.y < -120.0 or global_position.y > 1740.0:
		queue_free()
		return
	if lifetime <= 0.0:
		if get_parent():
			var splash := SeaEffectScript.new()
			splash.effect_type = "splash"
			splash.effect_scale = 0.72 * size_multiplier
			splash.position = global_position
			get_parent().add_child(splash)
		queue_free()
		return
	draw_refresh_timer += delta
	var draw_interval := 1.0 / 30.0 if OS.has_feature("mobile") else 1.0 / 60.0
	if draw_refresh_timer >= draw_interval:
		draw_refresh_timer = 0.0
		queue_redraw()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy_ships") or area.is_in_group("kraken_tentacles"):
		var target_id := area.get_instance_id()
		if hit_target_ids.has(target_id):
			return
		hit_target_ids.append(target_id)
		var base_damage := 25.0 * damage_multiplier
		if area.has_method("take_hit"):
			area.take_hit(base_damage)
		if shell_type == "electric":
			_apply_electric_chain(area, base_damage)
		elif shell_type == "explosive":
			_apply_explosive_splash(area, base_damage)
		elif shell_type == "smoke":
			_apply_smoke_cloud(area)
		if frost_slow_duration > 0.0 and area.has_method("apply_frost"):
			area.apply_frost(frost_slow_duration, false)
		if ricochet_enabled and ricochets_remaining > 0:
			_seek_next_target(area)
		else:
			queue_free()
	elif area.is_in_group("sea_mines"):
		area.take_hit(25.0 * damage_multiplier)
		queue_free()

func _apply_electric_chain(primary: Node2D, base_damage: float) -> void:
	var targets: Array = []
	for candidate in get_tree().get_nodes_in_group("enemy_ships"):
		if not is_instance_valid(candidate) or candidate == primary or not candidate.has_method("take_hit"):
			continue
		if global_position.distance_to(candidate.global_position) <= 220.0:
			targets.append(candidate)
	targets.sort_custom(func(a, b): return global_position.distance_squared_to(a.global_position) < global_position.distance_squared_to(b.global_position))
	for index in range(mini(2, targets.size())):
		var target: Node2D = targets[index]
		if not is_instance_valid(target):
			continue
		target.call("take_hit", base_damage * 0.45)
		if target.has_method("apply_frost"):
			target.call("apply_frost", 0.65, false)
		if get_parent():
			var bolt := SeaEffectScript.new()
			bolt.effect_type = "lightning"
			bolt.effect_color = Color("#74dcff")
			bolt.effect_scale = 1.1
			bolt.global_position = target.global_position
			get_parent().add_child(bolt)

func _apply_explosive_splash(primary: Node2D, base_damage: float) -> void:
	for candidate in get_tree().get_nodes_in_group("enemy_ships"):
		if not is_instance_valid(candidate) or candidate == primary or not candidate.has_method("take_hit"):
			continue
		if global_position.distance_to(candidate.global_position) <= 148.0:
			candidate.call("take_hit", base_damage * 0.65)
	if get_parent():
		var blast := SeaEffectScript.new()
		blast.effect_type = "explosion"
		blast.effect_color = Color("#ff9a4e")
		blast.effect_scale = 1.12
		blast.global_position = global_position
		get_parent().add_child(blast)

func _apply_smoke_cloud(primary: Node2D) -> void:
	for candidate in get_tree().get_nodes_in_group("enemy_ships"):
		if not is_instance_valid(candidate) or not candidate.has_method("apply_frost"):
			continue
		if global_position.distance_to(candidate.global_position) <= 175.0:
			candidate.call("apply_frost", 2.4 if candidate == primary else 1.7, false)
	if get_parent():
		var smoke_fx := SeaEffectScript.new()
		smoke_fx.effect_type = "powerup_burst"
		smoke_fx.effect_color = Color("#aeb9b5")
		smoke_fx.effect_scale = 1.35
		smoke_fx.global_position = global_position
		get_parent().add_child(smoke_fx)

func _seek_next_target(previous_target: Node2D) -> void:
	ricochets_remaining -= 1
	damage_multiplier *= 0.60
	var nearest: Node2D = null
	var nearest_distance := ricochet_range
	for candidate in get_tree().get_nodes_in_group("enemy_ships"):
		if not is_instance_valid(candidate) or candidate == previous_target:
			continue
		if hit_target_ids.has(candidate.get_instance_id()):
			continue
		var distance := global_position.distance_to(candidate.global_position)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest = candidate
	if nearest == null:
		queue_free()
		return
	if get_parent():
		var ric_fx := SeaEffectScript.new()
		ric_fx.effect_type = "lightning"
		ric_fx.effect_color = Color("#4acfff")
		ric_fx.effect_scale = 0.95
		ric_fx.global_position = global_position
		get_parent().add_child(ric_fx)
	direction = (nearest.global_position - global_position).normalized()
	speed = 650.0
	lifetime = minf(lifetime, 1.0)
	shell_color = Color("#4acfff")
	queue_redraw()

func _draw() -> void:
	var back := -direction.normalized()
	draw_line(Vector2.ZERO, back * 18.0 * size_multiplier, Color(shell_color.r, shell_color.g, shell_color.b, 0.34), 4.6 * size_multiplier, true)
	draw_line(Vector2.ZERO, back * 10.0 * size_multiplier, Color(1.0, 0.94, 0.76, 0.50), 2.4 * size_multiplier, true)
	draw_circle(Vector2(2.0, 3.0) * size_multiplier, 6.5 * size_multiplier, Color(0.01, 0.04, 0.08, 0.28))
	draw_circle(Vector2.ZERO, 7.2 * size_multiplier, Color("#1f1e24"))
	draw_circle(Vector2.ZERO, 5.8 * size_multiplier, shell_color)
	draw_circle(Vector2(-2.0, -2.0) * size_multiplier, 2.2 * size_multiplier, Color("#fff6da"))
