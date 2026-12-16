extends Node2D

var bob := 0.0
var draw_refresh_timer := 0.0

func _process(delta: float) -> void:
	bob += delta * 1.8
	draw_refresh_timer += delta
	if draw_refresh_timer >= (1.0 / 20.0 if OS.has_feature("mobile") else 1.0 / 60.0):
		draw_refresh_timer = 0.0
		queue_redraw()

func _draw() -> void:
	var ripple_r := 52.0 + sin(bob) * 3.5
	draw_arc(Vector2.ZERO, ripple_r, 0.0, TAU, 48, Color(0.76, 0.94, 0.96, 0.30), 2.0, true)
	draw_arc(Vector2.ZERO, ripple_r + 8.0, 0.0, TAU, 48, Color("#d6c39a", 0.24), 1.5, true)
	# Submerged shadow
	draw_colored_polygon(PackedVector2Array([Vector2(-42, -8), Vector2(-26, 26), Vector2(36, 22), Vector2(52, -4)]), Color(0.01, 0.05, 0.09, 0.38))
	# Broken wooden hull
	draw_colored_polygon(PackedVector2Array([Vector2(-46, -12), Vector2(-30, 22), Vector2(34, 18), Vector2(48, -8)]), Color("#4b3c34"))
	draw_colored_polygon(PackedVector2Array([Vector2(-38, -8), Vector2(-24, 15), Vector2(26, 12), Vector2(38, -5)]), Color("#675345"))
	# Broken ribs
	for x in [-22.0, -6.0, 10.0, 24.0]:
		draw_line(Vector2(x, -9), Vector2(x - 2, 13), Color("#362922"), 2.5)
	# Snapped mast & tattered sail
	draw_line(Vector2(-8, -10), Vector2(8, -48), Color("#9b8464"), 5.0)
	draw_colored_polygon(PackedVector2Array([Vector2(6, -46), Vector2(34, -22), Vector2(18, -14)]), Color("#dfd0ab", 0.85))
	# Floating barrel
	var by := sin(bob * 1.4) * 2.0
	draw_circle(Vector2(-48, 18 + by), 6.0, Color("#7c593c"))
	draw_arc(Vector2(-48, 18 + by), 6.0, 0.0, TAU, 16, Color("#3a2819"), 1.5)
