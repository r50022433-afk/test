extends Area2D

const SeaEffectScript = preload("res://sea_effect.gd")

var direction := Vector2.DOWN
var speed := 330.0
var damage := 50.0
var lifetime := 2.4
var visual_only := false
var size_multiplier := 1.0
var shell_color := Color("#b43c35")
var age := 0.0
var draw_refresh_timer := 0.0

func _ready() -> void:
	add_to_group("enemy_projectiles")
	var cap := 48 if OS.has_feature("mobile") else 120
	var active_projectiles := get_tree().get_nodes_in_group("enemy_projectiles")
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
		monitoring = false
		monitorable = false
		return
	collision_layer = 4
	collision_mask = 1
	monitoring = true
	monitorable = false
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 9.0 * clampf(size_multiplier, 1.0, 3.0)
	shape.shape = circle
	add_child(shape)
	body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	age += delta
	global_position += direction.normalized() * speed * delta
	lifetime -= delta
	if global_position.x < -120.0 or global_position.x > 3000.0 or global_position.y < -120.0 or global_position.y > 1740.0:
		queue_free()
		return
	if lifetime <= 0.0:
		if get_parent():
			var splash := SeaEffectScript.new()
			splash.effect_type = "splash"
			splash.effect_scale = 0.75
			splash.position = global_position
			get_parent().add_child(splash)
		queue_free()
		return
	draw_refresh_timer += delta
	var draw_interval := 1.0 / 30.0 if OS.has_feature("mobile") else 1.0 / 60.0
	if draw_refresh_timer >= draw_interval:
		draw_refresh_timer = 0.0
		queue_redraw()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") or body.is_in_group("convoy_ships"):
		if get_parent():
			var hit := SeaEffectScript.new()
			hit.effect_type = "hit"
			hit.effect_color = shell_color
			hit.position = global_position
			get_parent().add_child(hit)
		if body.has_method("take_damage"):
			body.take_damage(damage)
		else:
			body.set("hp", maxf(0.0, float(body.get("hp")) - damage))
		queue_free()

func _draw() -> void:
	var back := -direction.normalized()
	var scale_value := clampf(size_multiplier, 1.0, 3.0)
	draw_line(Vector2.ZERO, back * 18.0 * scale_value, Color(shell_color.r, shell_color.g, shell_color.b, 0.34), 5.0 * scale_value, true)
	draw_line(Vector2.ZERO, back * 10.0 * scale_value, Color(1.0, 0.90, 0.72, 0.45), 2.5 * scale_value, true)
	draw_circle(Vector2(2.0, 3.0) * scale_value, 8.0 * scale_value, Color(0.01, 0.04, 0.08, 0.28))
	draw_circle(Vector2.ZERO, 9.0 * scale_value, Color("#1f1e24"))
	draw_circle(Vector2.ZERO, 7.0 * scale_value, shell_color)
	draw_circle(Vector2(-2.2, -2.2) * scale_value, 3.0 * scale_value, Color("#fff0d0"))
