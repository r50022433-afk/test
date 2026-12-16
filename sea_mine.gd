extends Area2D

signal detonated(world_position: Vector2)

const SeaEffectScript = preload("res://sea_effect.gd")

var damage := 38.0
var blast_radius := 82.0
var lifetime := 14.0
var arm_time := 0.85
var bob_phase := 0.0
var exploded := false
var network_id := 0
var network_replica := false
var draw_refresh_timer := 0.0

func _ready() -> void:
	collision_layer = 2
	collision_mask = 1
	monitoring = not network_replica
	monitorable = not network_replica
	z_index = 6
	add_to_group("sea_mines")
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 24.0
	shape.shape = circle
	add_child(shape)
	if network_replica:
		collision_layer = 0
		collision_mask = 0
	else:
		body_entered.connect(_on_body_entered)
	var splash := SeaEffectScript.new()
	splash.effect_type = "splash"
	splash.effect_scale = 0.85
	splash.position = global_position
	if get_parent():
		get_parent().add_child(splash)

func _process(delta: float) -> void:
	if exploded:
		return
	bob_phase += delta * 4.5
	if network_replica:
		draw_refresh_timer += delta
		if draw_refresh_timer >= (1.0 / 20.0 if OS.has_feature("mobile") else 1.0 / 60.0):
			draw_refresh_timer = 0.0
			queue_redraw()
		return
	arm_time = maxf(0.0, arm_time - delta)
	lifetime -= delta
	if lifetime <= 0.0:
		_detonate(false)
		return
	draw_refresh_timer += delta
	if draw_refresh_timer >= (1.0 / 20.0 if OS.has_feature("mobile") else 1.0 / 60.0):
		draw_refresh_timer = 0.0
		queue_redraw()

func _on_body_entered(body: Node2D) -> void:
	if exploded or arm_time > 0.0:
		return
	if body.is_in_group("player"):
		_detonate(false)

func apply_network_state(world_position: Vector2, remaining_life: float, remaining_arm: float) -> void:
	global_position = world_position
	lifetime = remaining_life
	arm_time = remaining_arm
	queue_redraw()

func take_hit(_amount: float) -> void:
	if exploded:
		return
	_detonate(true)

func _detonate(shot_by_player: bool) -> void:
	if exploded:
		return
	exploded = true
	detonated.emit(global_position)
	var parent := get_parent()
	if parent:
		var boom := SeaEffectScript.new()
		boom.effect_type = "explosion"
		boom.effect_scale = 1.25
		boom.position = global_position
		parent.add_child(boom)
		var splash := SeaEffectScript.new()
		splash.effect_type = "splash"
		splash.effect_scale = 1.45
		splash.position = global_position
		parent.add_child(splash)
	for p in get_tree().get_nodes_in_group("player"):
		if is_instance_valid(p) and p.global_position.distance_to(global_position) <= blast_radius:
			if p.has_method("take_damage"):
				p.take_damage(damage * (0.55 if shot_by_player else 1.0))
	if shot_by_player:
		for e in get_tree().get_nodes_in_group("enemy_ships"):
			if is_instance_valid(e) and e.global_position.distance_to(global_position) <= blast_radius * 1.15:
				if e.has_method("take_hit"):
					e.take_hit(45.0)
	queue_free()

func _draw() -> void:
	var bob_y := sin(bob_phase) * 2.0
	var armed := arm_time <= 0.0
	var urgent := lifetime < 3.5
	var pulse := 0.5 + 0.5 * sin(bob_phase * (3.2 if urgent else 1.4))
	# Water ripple & danger aura
	var ring_col := Color(1.0, 0.35, 0.22, (0.28 + 0.28 * pulse) if armed else 0.14)
	draw_arc(Vector2(0, bob_y), 24.0 + pulse * 3.0, 0.0, TAU, 28, ring_col, 2.0, true)
	draw_circle(Vector2(3, 4 + bob_y), 13.0, Color(0.01, 0.04, 0.08, 0.35))
	# Spikes
	for i in range(8):
		var ang := (TAU / 8.0) * float(i) + bob_phase * 0.08
		var p1 := Vector2.from_angle(ang) * 9.0 + Vector2(0, bob_y)
		var p2 := Vector2.from_angle(ang) * 16.0 + Vector2(0, bob_y)
		draw_line(p1, p2, Color("#c89d54"), 3.0)
	# Iron body
	draw_circle(Vector2(0, bob_y), 11.5, Color("#1f242b"))
	draw_circle(Vector2(-2, -2 + bob_y), 8.5, Color("#37414d"))
	# Glowing fuse core
	var core_col := Color(1.0, 0.30, 0.15, 0.75 + 0.25 * pulse) if armed else Color(0.9, 0.7, 0.25, 0.6)
	draw_circle(Vector2(0, bob_y), 4.2, core_col)
	draw_circle(Vector2(-1, -1 + bob_y), 1.8, Color("#ffe8b0"))
