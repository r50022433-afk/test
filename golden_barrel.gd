extends Node2D

var t := 0.0
var fade_alpha := 0.0
var collected := false
var _redraw_timer := 0.0
var _is_mobile := false

func _ready() -> void:
	_is_mobile = OS.has_feature("mobile") or OS.has_feature("android") or OS.has_feature("ios")
	z_index = 5

func _process(delta: float) -> void:
	if collected:
		return
	t += delta
	fade_alpha = move_toward(fade_alpha, 1.0, delta * 1.8)
	if _is_mobile:
		_redraw_timer += delta
		if _redraw_timer < 0.04:
			return
		_redraw_timer = 0.0
	queue_redraw()

func _draw() -> void:
	if collected or fade_alpha <= 0.01:
		return
	var a := fade_alpha
	var bob := sin(t * 2.8) * 4.5
	var tilt := sin(t * 2.1) * 0.14
	var pulse := 0.85 + 0.15 * sin(t * 4.5)

	# Golden aura glow
	draw_circle(Vector2(0.0, bob), 44.0 * pulse, Color(1.0, 0.84, 0.22, 0.16 * a))
	draw_circle(Vector2(0.0, bob), 28.0 * pulse, Color(1.0, 0.90, 0.35, 0.28 * a))
	draw_arc(Vector2(0.0, bob), 34.0 + sin(t * 3.4) * 3.0, 0.0, TAU, 24, Color(1.0, 0.94, 0.55, 0.45 * a), 2.0, true)

	# Orbiting golden sparkles
	for i in range(4):
		var ang := t * 2.0 + float(i) * (TAU * 0.25)
		var sp := Vector2(cos(ang) * 26.0, bob + sin(ang) * 18.0)
		draw_circle(sp, 2.8, Color(1.0, 0.96, 0.68, 0.85 * a))

	# Barrel body
	draw_set_transform(Vector2(0.0, bob), tilt, Vector2.ONE)
	draw_rect(Rect2(-15.0, -18.0, 30.0, 36.0), Color(0.32, 0.20, 0.06, a))
	draw_rect(Rect2(-13.0, -16.0, 26.0, 32.0), Color(0.88, 0.64, 0.14, a))
	draw_rect(Rect2(-8.0, -14.0, 16.0, 28.0), Color(1.0, 0.82, 0.28, a))
	# Iron/gold bands
	draw_rect(Rect2(-14.0, -10.0, 28.0, 4.0), Color(0.98, 0.92, 0.58, a))
	draw_rect(Rect2(-14.0, 6.0, 28.0, 4.0), Color(0.98, 0.92, 0.58, a))
	draw_circle(Vector2.ZERO, 4.0, Color(1.0, 0.98, 0.78, a))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
