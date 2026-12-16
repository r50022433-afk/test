extends Node2D

var decor_type := "sandbar"
var decor_size := Vector2(120.0, 60.0)
var decor_color := Color(0.82, 0.74, 0.52, 0.24)
var phase := 0.0
var t := 0.0
var _redraw_timer := 0.0
var _is_mobile := false

func _ready() -> void:
	phase = randf() * TAU
	_is_mobile = OS.has_feature("android") or OS.has_feature("ios") or OS.has_feature("mobile")

func _process(delta: float) -> void:
	t += delta
	if decor_type in ["lighthouse", "signal_fire", "buoy", "floating_crates", "seagulls", "kelp_patch"]:
		if _is_mobile:
			_redraw_timer += delta
			if _redraw_timer < 0.08:
				return
			_redraw_timer = 0.0
		queue_redraw()

func _draw() -> void:
	match decor_type:
		"sandbar":
			draw_set_transform(Vector2.ZERO, rotation, Vector2(1.0, decor_size.y / maxf(1.0, decor_size.x)))
			draw_circle(Vector2.ZERO, decor_size.x, Color(decor_color.r, decor_color.g, decor_color.b, 0.16))
			draw_circle(Vector2(6.0, -4.0), decor_size.x * 0.72, Color(decor_color.r, decor_color.g, decor_color.b, 0.24))
			draw_circle(Vector2(-8.0, 4.0), decor_size.x * 0.44, Color(0.95, 0.88, 0.68, 0.22))
			draw_arc(Vector2.ZERO, decor_size.x * 0.94, 0.2, 2.4, 18, Color(0.86, 0.97, 1.0, 0.18), 2.5, true)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		"reef_line":
			var half := decor_size.x * 0.5
			draw_line(Vector2(-half, 0.0), Vector2(half, 0.0), Color(0.14, 0.24, 0.28, 0.55), decor_size.y, true)
			var steps := maxi(4, int(decor_size.x / 65.0))
			for i in range(steps + 1):
				var rx := -half + decor_size.x * float(i) / float(steps)
				var ry := sin(float(i) * 1.9 + phase) * (decor_size.y * 0.25)
				var rr := 8.0 + fmod(absf(sin(float(i) * 3.1 + phase)) * 9.0, 9.0)
				draw_circle(Vector2(rx, ry), rr + 3.0, Color(0.78, 0.94, 0.98, 0.18))
				draw_circle(Vector2(rx, ry), rr, Color(0.24, 0.29, 0.34, 0.88))
				draw_circle(Vector2(rx - 2.0, ry - 2.0), rr * 0.45, Color(0.40, 0.46, 0.50, 0.65))
		"breakwater":
			var w := decor_size.x
			var h := decor_size.y
			draw_rect(Rect2(-w * 0.5, -h * 0.5, w, h), Color(0.24, 0.26, 0.30, 0.95))
			var segs := maxi(3, int(w / 32.0))
			for i in range(segs):
				var sx := -w * 0.5 + 3.0 + float(i) * (w - 6.0) / float(segs)
				var sw := (w - 6.0) / float(segs) - 3.0
				draw_rect(Rect2(sx, -h * 0.5 + 3.0, sw, h - 6.0), Color(0.42, 0.45, 0.49, 0.88))
			draw_arc(Vector2.ZERO, maxf(w, h) * 0.56, 0.0, TAU, 24, Color(0.84, 0.96, 1.0, 0.24), 2.5, true)
		"signal_fire":
			var pulse := 0.82 + 0.18 * sin(t * 7.5 + phase)
			draw_circle(Vector2.ZERO, 68.0 * pulse, Color(1.0, 0.46, 0.12, 0.14))
			draw_circle(Vector2.ZERO, 36.0 * pulse, Color(1.0, 0.62, 0.18, 0.28))
			draw_circle(Vector2.ZERO, 15.0, Color(0.28, 0.22, 0.18, 0.95))
			draw_arc(Vector2.ZERO, 15.0, 0.0, TAU, 14, Color(0.55, 0.46, 0.36, 0.9), 2.5, true)
			draw_circle(Vector2(0.0, -2.0), 8.5 * pulse, Color(1.0, 0.82, 0.28, 0.95))
			draw_circle(Vector2(1.0, -4.0), 4.5 * pulse, Color(1.0, 0.96, 0.72, 0.95))
		"lighthouse":
			var beam_angle := t * 0.75 + phase
			var beam_len := 420.0
			var cone := PackedVector2Array([
				Vector2.ZERO,
				Vector2.RIGHT.rotated(beam_angle - 0.18) * beam_len,
				Vector2.RIGHT.rotated(beam_angle + 0.18) * beam_len
			])
			draw_colored_polygon(cone, Color(1.0, 0.92, 0.55, 0.16))
			draw_circle(Vector2.ZERO, 34.0, Color(0.75, 0.92, 0.96, 0.18))
			draw_circle(Vector2.ZERO, 28.0, Color(0.20, 0.22, 0.26, 0.95))
			draw_circle(Vector2.ZERO, 20.0, Color(0.86, 0.82, 0.74, 0.95))
			draw_circle(Vector2.ZERO, 14.0, Color(0.68, 0.22, 0.18, 0.92))
			draw_circle(Vector2.ZERO, 8.5, Color(1.0, 0.90, 0.45, 1.0))
		"wreck_shadow":
			var hull := PackedVector2Array([
				Vector2(-52, -15), Vector2(36, -18), Vector2(58, 0),
				Vector2(36, 18), Vector2(-52, 15)
			])
			draw_colored_polygon(hull, Color(0.04, 0.09, 0.13, 0.48))
			var deck := PackedVector2Array([
				Vector2(-44, -10), Vector2(30, -12), Vector2(46, 0),
				Vector2(30, 12), Vector2(-44, 10)
			])
			draw_colored_polygon(deck, Color(0.24, 0.16, 0.11, 0.55))
			for rib_x in [-30.0, -14.0, 2.0, 18.0]:
				draw_line(Vector2(rib_x, -12.0), Vector2(rib_x, 12.0), Color(0.36, 0.24, 0.16, 0.65), 3.0, true)
			draw_line(Vector2(-10, -30), Vector2(-4, 28), Color(0.32, 0.22, 0.14, 0.72), 4.5, true)
			draw_arc(Vector2(6, 0), 54.0, -0.4, 0.4, 12, Color(0.82, 0.96, 1.0, 0.18), 2.0, true)
		"buoy":
			var bob := sin(t * 3.0 + phase) * 2.5
			draw_circle(Vector2(0.0, bob), 16.0, Color(0.80, 0.95, 1.0, 0.18))
			draw_circle(Vector2(0.0, bob), 11.0, Color(0.45, 0.28, 0.14, 0.95))
			draw_circle(Vector2(0.0, bob), 7.5, Color(0.84, 0.24, 0.18, 0.95))
			draw_circle(Vector2(0.0, bob - 2.0), 3.2, Color(1.0, 0.88, 0.48, 0.98))
		"fishing_net":
			var span := decor_size.x * 0.5
			draw_line(Vector2(-span, 0.0), Vector2(span, 0.0), Color(0.68, 0.58, 0.42, 0.65), 3.0, true)
			draw_line(Vector2(-span * 0.85, 10.0), Vector2(span * 0.85, 10.0), Color(0.62, 0.52, 0.38, 0.45), 2.0, true)
			for i in range(-3, 4):
				var px := span * float(i) / 3.0
				draw_line(Vector2(px, 0.0), Vector2(px * 0.85, 10.0), Color(0.62, 0.52, 0.38, 0.45), 1.5, true)
				draw_circle(Vector2(px, 0.0), 4.5, Color(0.45, 0.30, 0.18, 0.95))
		"floating_crates":
			var bob1 := sin(t * 2.6 + phase) * 2.5
			var bob2 := cos(t * 2.2 + phase) * 2.2
			# Crate
			draw_arc(Vector2(-14.0, bob1), 16.0, 0.0, TAU, 16, Color(0.82, 0.95, 1.0, 0.16), 2.0, true)
			draw_rect(Rect2(-24.0, bob1 - 10.0, 20.0, 20.0), Color(0.42, 0.26, 0.14, 0.95))
			draw_rect(Rect2(-22.0, bob1 - 8.0, 16.0, 16.0), Color(0.62, 0.40, 0.22, 0.95))
			draw_line(Vector2(-22.0, bob1 - 8.0), Vector2(-6.0, bob1 + 8.0), Color(0.36, 0.22, 0.12, 0.9), 2.0)
			# Barrel
			draw_arc(Vector2(15.0, bob2 + 4.0), 13.0, 0.0, TAU, 16, Color(0.82, 0.95, 1.0, 0.16), 2.0, true)
			draw_circle(Vector2(15.0, bob2 + 4.0), 9.0, Color(0.46, 0.28, 0.14, 0.95))
			draw_arc(Vector2(15.0, bob2 + 4.0), 9.0, 0.0, TAU, 14, Color(0.24, 0.26, 0.30, 0.95), 2.0)
		"sea_rocks":
			draw_circle(Vector2(0.0, 0.0), 26.0, Color(0.76, 0.93, 0.98, 0.20))
			var rock1 := PackedVector2Array([Vector2(-20, 6), Vector2(-12, -14), Vector2(4, -18), Vector2(18, -4), Vector2(14, 14), Vector2(-8, 16)])
			draw_colored_polygon(rock1, Color(0.22, 0.26, 0.30, 0.92))
			var rock2 := PackedVector2Array([Vector2(-10, 2), Vector2(-4, -10), Vector2(8, -8), Vector2(10, 6), Vector2(-2, 10)])
			draw_colored_polygon(rock2, Color(0.36, 0.41, 0.46, 0.88))
			draw_circle(Vector2(20.0, 12.0), 8.0, Color(0.25, 0.29, 0.33, 0.88))
		"kelp_patch":
			for i in range(4):
				var bx := -18.0 + float(i) * 12.0
				var sway := sin(t * 2.0 + phase + float(i) * 0.9) * 5.0
				draw_line(Vector2(bx, 12.0), Vector2(bx + sway, -14.0), Color(0.12, 0.42, 0.28, 0.48), 5.0, true)
				draw_circle(Vector2(bx + sway, -14.0), 3.5, Color(0.16, 0.52, 0.34, 0.52))
		"seagulls":
			var gx := sin(t * 0.7 + phase) * 28.0
			var gy := cos(t * 0.9 + phase) * 18.0
			var flap := sin(t * 6.0 + phase) * 4.0
			for s_off in [Vector2.ZERO, Vector2(22.0, -14.0)]:
				var p = Vector2(gx, gy) + s_off
				draw_line(p + Vector2(-9.0, flap), p, Color(0.95, 0.97, 1.0, 0.78), 2.2, true)
				draw_line(p, p + Vector2(9.0, flap), Color(0.95, 0.97, 1.0, 0.78), 2.2, true)
