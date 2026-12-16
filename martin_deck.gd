extends Node2D

var idle_phase := 0.0
var anim_state := "idle" # "idle", "talk", "blueprint"

func _ready() -> void:
	z_index = 7
	set_process(true)

func _process(delta: float) -> void:
	idle_phase += delta
	if idle_phase > TAU:
		idle_phase = fposmod(idle_phase, TAU)
	queue_redraw()

func _draw() -> void:
	var speed_mult := 2.4 if anim_state == "talk" else (1.8 if anim_state == "blueprint" else 1.3)
	var sway := sin(idle_phase * speed_mult) * (1.8 if anim_state == "talk" else 1.1)
	# Shadow
	draw_colored_polygon(PackedVector2Array([Vector2(-9, 17), Vector2(-6, 14), Vector2(6, 14), Vector2(9, 17), Vector2(6, 20), Vector2(-6, 20)]), Color(0.02, 0.04, 0.05, 0.34))
	# Heavy artillery boots and dark trousers
	draw_rect(Rect2(-5, 8 + sway * 0.5, 4, 8), Color("#262b30"))
	draw_rect(Rect2(1, 8 - sway * 0.5, 4, 8), Color("#262b30"))
	draw_rect(Rect2(-7, 14, 7, 3.5), Color("#3b2319"))
	draw_rect(Rect2(0, 14, 7, 3.5), Color("#3b2319"))
	# Crimson-brown artillery coat & leather apron
	draw_colored_polygon(PackedVector2Array([Vector2(-9, -3 + sway), Vector2(8, -3 - sway), Vector2(9, 11), Vector2(-8, 11)]), Color("#7c2926"))
	draw_colored_polygon(PackedVector2Array([Vector2(-5, 0 + sway * 0.5), Vector2(5, 0 - sway * 0.5), Vector2(6, 11), Vector2(-6, 11)]), Color("#4b3426"))
	# Tool belt with brass buckle and gunner strap
	draw_line(Vector2(-8, 5 + sway * 0.4), Vector2(8, 5 - sway * 0.4), Color("#d4a44d"), 2.2)
	draw_line(Vector2(-6, -2 + sway), Vector2(6, 6 - sway), Color("#5c3a21"), 2.0)
	# Gloves
	draw_circle(Vector2(-9, 4 + sway), 2.5, Color("#2f221b"))
	draw_circle(Vector2(9, 4 - sway), 2.5, Color("#2f221b"))
	# Head, auburn hair, brass gunner goggles on forehead
	draw_circle(Vector2(0, -10 + sway), 6.2, Color("#dba880"))
	draw_colored_polygon(PackedVector2Array([Vector2(-7, -11 + sway), Vector2(-5, -18 + sway), Vector2(4, -18 + sway), Vector2(7, -10 + sway), Vector2(3, -13 + sway), Vector2(-3, -13 + sway)]), Color("#763f26"))
	# Brass goggles
	draw_circle(Vector2(-3, -13 + sway), 2.3, Color("#49b8c8"))
	draw_circle(Vector2(3, -13 + sway), 2.3, Color("#49b8c8"))
	draw_arc(Vector2(-3, -13 + sway), 2.3, 0.0, TAU, 12, Color("#d6a545"), 1.2)
	draw_arc(Vector2(3, -13 + sway), 2.3, 0.0, TAU, 12, Color("#d6a545"), 1.2)
	# Personal detail: rolled cannon blueprint or brass calipers
	if anim_state == "blueprint":
		draw_rect(Rect2(7, -4 - sway, 10, 7), Color("#205c9c"))
		draw_rect(Rect2(7, -4 - sway, 10, 7), Color("#9fd8ff"), false, 1.2)
		draw_line(Vector2(9, -1 - sway), Vector2(15, -1 - sway), Color("#ffffff"), 1.0)
	else:
		draw_rect(Rect2(8, -2 - sway, 4, 8), Color("#d8e8f8"))
		draw_line(Vector2(10, -2 - sway), Vector2(10, 6 - sway), Color("#3b78b8"), 1.4)
