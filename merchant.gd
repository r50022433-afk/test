extends Node2D

const SHIP_TEXTURE: Texture2D = preload("res://textures/ships/merchant_ship.png")

var bob := 0.0
var draw_refresh_timer := 0.0

func _process(delta: float) -> void:
	bob += delta * 2.0
	draw_refresh_timer += delta
	if draw_refresh_timer >= (1.0 / 20.0 if OS.has_feature("mobile") else 1.0 / 60.0):
		draw_refresh_timer = 0.0
		queue_redraw()

func _draw() -> void:
	var y := sin(bob) * 3.0
	var ripple := 54.0 + sin(bob * 1.3) * 3.0
	draw_arc(Vector2.ZERO, ripple, 0.0, TAU, 48, Color("#f5d887", 0.45), 2.2, true)
	draw_arc(Vector2.ZERO, ripple + 7.0, 0.0, TAU, 48, Color(0.75, 0.95, 1.0, 0.20), 1.5, true)
	draw_texture_rect(SHIP_TEXTURE, Rect2(-64.0 + 7.0, -52.0 + y + 9.0, 128.0, 104.0), false, Color(0.01, 0.04, 0.08, 0.36))
	draw_texture_rect(SHIP_TEXTURE, Rect2(-64.0, -52.0 + y, 128.0, 104.0), false)
