extends Node2D

var radius := 245.0
var t := 0.0
var fade_alpha := 0.0
var _closing := false
var _redraw_timer := 0.0
var _is_mobile := false

func _ready() -> void:
	_is_mobile = OS.has_feature("mobile") or OS.has_feature("android") or OS.has_feature("ios")
	z_index = 2

func start_closing() -> void:
	_closing = true

func _process(delta: float) -> void:
	t += delta
	if _closing:
		fade_alpha = move_toward(fade_alpha, 0.0, delta * 1.4)
		if fade_alpha <= 0.01:
			queue_free()
			return
	else:
		fade_alpha = move_toward(fade_alpha, 1.0, delta * 1.2)
	if _is_mobile:
		_redraw_timer += delta
		if _redraw_timer < 0.04:
			return
		_redraw_timer = 0.0
	queue_redraw()

func _draw() -> void:
	if fade_alpha <= 0.01:
		return
	var a := fade_alpha
	# Outer danger ring
	draw_circle(Vector2.ZERO, radius, Color(0.03, 0.22, 0.30, 0.16 * a))
	draw_arc(Vector2.ZERO, radius, 0.0, TAU, 40, Color(0.55, 0.92, 0.98, 0.28 * a), 2.5, true)
	# Rotating spiral water arms
	var arm_count := 4
	for arm in range(arm_count):
		var base_ang := t * 2.1 + float(arm) * (TAU / float(arm_count))
		var pts := PackedVector2Array()
		for step in range(14):
			var frac := float(step) / 13.0
			var r := lerpf(radius * 0.92, 18.0, frac)
			var ang := base_ang + frac * 3.1
			pts.append(Vector2(cos(ang), sin(ang)) * r)
		draw_polyline(pts, Color(0.70, 0.96, 1.0, (0.36 - 0.14 * float(arm % 2)) * a), 4.0, true)
	# Inner dark vortex eye
	draw_circle(Vector2.ZERO, 64.0, Color(0.01, 0.10, 0.16, 0.55 * a))
	draw_circle(Vector2.ZERO, 34.0, Color(0.005, 0.05, 0.09, 0.80 * a))
	draw_arc(Vector2.ZERO, 44.0 + sin(t * 5.0) * 4.0, t * 3.0, t * 3.0 + 4.2, 20, Color(0.82, 0.98, 1.0, 0.48 * a), 2.5, true)
