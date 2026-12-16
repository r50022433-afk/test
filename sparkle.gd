extends Node2D

const SPARKLE_TEXTURE: Texture2D = preload("res://textures/sparkle.png")

var life := 0.75
var duration := 0.75
var age := 0.0
var draw_refresh_timer := 0.0

func _ready() -> void:
	add_to_group("pickup_sparkles")
	var cap := 18 if OS.has_feature("mobile") else 40
	var active_sparkles := get_tree().get_nodes_in_group("pickup_sparkles")
	if active_sparkles.size() > cap:
		var oldest: Node = null
		var oldest_age := -1.0
		for candidate in active_sparkles:
			if candidate == self or not is_instance_valid(candidate):
				continue
			var candidate_age := float(candidate.get("age"))
			if candidate_age > oldest_age:
				oldest_age = candidate_age
				oldest = candidate
		if is_instance_valid(oldest):
			oldest.queue_free()

func _process(delta: float) -> void:
	age += delta
	life -= delta
	if life <= 0.0:
		queue_free()
		return
	var progress := 1.0 - life / duration
	scale = Vector2.ONE * (0.55 + progress * 1.05)
	rotation = progress * 0.9
	modulate.a = clampf(life / duration, 0.0, 1.0)
	draw_refresh_timer += delta
	var draw_interval := 1.0 / 20.0 if OS.has_feature("mobile") else 1.0 / 60.0
	if draw_refresh_timer >= draw_interval:
		draw_refresh_timer = 0.0
		queue_redraw()

func _draw() -> void:
	draw_arc(Vector2.ZERO, 24.0, 0.0, TAU, 32, Color(1.0, 0.92, 0.52, 0.55), 2.0, true)
	draw_texture_rect(SPARKLE_TEXTURE, Rect2(-34, -34, 68, 68), false)
