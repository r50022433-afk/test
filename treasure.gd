extends Area2D

signal collected(position: Vector2)
signal pickup_requested(treasure_id: int)

const CHEST_TEXTURE: Texture2D = preload("res://textures/treasure_chest.png")
const SeaEffectScript = preload("res://sea_effect.gd")

var bob := 0.0
var was_collected := false
var network_id := 0
var network_replica := false
var draw_refresh_timer := 0.0

func _ready() -> void:
	collision_layer = 8
	collision_mask = 1
	monitoring = true
	monitorable = false
	bob = randf() * TAU
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 20.0
	shape.shape = circle
	add_child(shape)
	body_entered.connect(_on_body_entered)
	add_to_group("treasures")

func _process(delta: float) -> void:
	bob += delta * 3.1
	draw_refresh_timer += delta
	var draw_interval := 1.0 / 20.0 if OS.has_feature("mobile") else 1.0 / 60.0
	if draw_refresh_timer >= draw_interval:
		draw_refresh_timer = 0.0
		queue_redraw()

func _on_body_entered(body: Node2D) -> void:
	if was_collected or not body.is_in_group("player"):
		return
	# The remote ship is only a host-side visual proxy; its own client reports pickup.
	if body.get("network_remote") == true:
		return
	was_collected = true
	if get_parent():
		var burst := SeaEffectScript.new()
		burst.effect_type = "treasure_burst"
		burst.position = global_position
		get_parent().add_child(burst)
	if network_replica:
		pickup_requested.emit(network_id)
	else:
		collected.emit(global_position)
	queue_free()

func pull_toward(target_position: Vector2, delta: float) -> void:
	if was_collected:
		return
	var distance := global_position.distance_to(target_position)
	if distance < 185.0 and distance > 24.0:
		global_position = global_position.move_toward(target_position, 300.0 * delta)

func _draw() -> void:
	var y := sin(bob) * 3.0
	var glow := 0.5 + 0.5 * sin(bob * 1.4)
	# Animated water ripple around chest
	var rip := 24.0 + fposmod(bob * 4.5, 12.0)
	draw_arc(Vector2(0, 4), rip, 0.0, TAU, 32, Color(0.78, 0.95, 1.0, 0.25 * (1.0 - (rip - 24.0) / 12.0)), 1.6, true)
	# Rotating golden shimmer rays
	draw_circle(Vector2(0, y + 2), 30.0, Color(1.0, 0.80, 0.30, 0.14 + glow * 0.10))
	for i in range(4):
		var ang := bob * 0.35 + (TAU / 4.0) * float(i)
		var ray_dir := Vector2.from_angle(ang)
		draw_line(Vector2(0, y) - ray_dir * 26.0, Vector2(0, y) + ray_dir * 26.0, Color(1.0, 0.90, 0.45, 0.14 + glow * 0.08), 2.5, true)
	# Floating golden sparkles
	for i in range(3):
		var sp_ang := bob * 0.9 + float(i) * 2.1
		var sp_pos := Vector2(cos(sp_ang) * 24.0, sin(sp_ang * 1.3) * 14.0 + y - 4.0)
		draw_circle(sp_pos, 1.8 + glow * 0.8, Color(1.0, 0.94, 0.58, 0.65))
	# Soft water shadow + high-res painted chest
	draw_texture_rect(CHEST_TEXTURE, Rect2(-26 + 4, -26 + y + 6, 54, 54), false, Color(0.01, 0.04, 0.08, 0.35))
	draw_texture_rect(CHEST_TEXTURE, Rect2(-27, -27 + y, 54, 54), false)
