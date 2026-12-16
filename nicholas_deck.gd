extends Node2D

var idle_phase := 0.0

func _ready() -> void:
	z_index = 7
	set_process(true)

func _process(delta: float) -> void:
	idle_phase += delta
	if idle_phase > TAU:
		idle_phase = fposmod(idle_phase, TAU)
	queue_redraw()

func _draw() -> void:
	var sway := sin(idle_phase * 1.4) * 1.2
	# Shadow, boots, dark trousers and work coat.
	draw_colored_polygon(PackedVector2Array([Vector2(-8, 16), Vector2(-5, 13), Vector2(5, 13), Vector2(8, 16), Vector2(5, 19), Vector2(-5, 19)]), Color(0.02, 0.04, 0.05, 0.32))
	draw_rect(Rect2(-5, 8 + sway, 4, 8), Color("#343b40"))
	draw_rect(Rect2(1, 8 - sway, 4, 8), Color("#343b40"))
	draw_rect(Rect2(-7, 14, 7, 3), Color("#30271f"))
	draw_rect(Rect2(0, 14, 7, 3), Color("#30271f"))
	draw_colored_polygon(PackedVector2Array([Vector2(-8, -3 + sway), Vector2(7, -3 - sway), Vector2(8, 10), Vector2(-7, 10)]), Color("#9b673d"))
	draw_line(Vector2(-7, 1 + sway), Vector2(7, 1 - sway), Color("#d2a06a"), 2.0)
	# Head, dark hair and goggles/eyewear.
	draw_circle(Vector2(0, -10 + sway), 6.2, Color("#d4a27a"))
	draw_colored_polygon(PackedVector2Array([Vector2(-7, -11 + sway), Vector2(-5, -17 + sway), Vector2(4, -17 + sway), Vector2(7, -10 + sway), Vector2(3, -12 + sway), Vector2(-3, -12 + sway)]), Color("#49352c"))
	draw_line(Vector2(-5, -10 + sway), Vector2(5, -10 + sway), Color("#2c3437"), 2.0)
	# Small tool belt and wrench signal his mechanic role.
	draw_line(Vector2(-7, 5 + sway), Vector2(7, 5 - sway), Color("#d5b06d"), 2.0)
	draw_line(Vector2(8, -1 - sway), Vector2(13, -7 - sway), Color("#b5c2bd"), 2.0)
	draw_line(Vector2(10, -8 - sway), Vector2(15, -8 - sway), Color("#b5c2bd"), 2.0)
