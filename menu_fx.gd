extends Control

var t := 0.0
var motes: Array[Dictionary] = []

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for i in range(28):
		motes.append({
			"x": randf(),
			"y": randf(),
			"vx": randf_range(0.008, 0.022),
			"vy": randf_range(-0.012, -0.003),
			"size": randf_range(1.4, 3.4),
			"phase": randf() * TAU,
			"warm": randf() < 0.65
		})

func _process(delta: float) -> void:
	t += delta
	for m in motes:
		m["x"] = fposmod(float(m["x"]) + float(m["vx"]) * delta, 1.0)
		m["y"] = fposmod(float(m["y"]) + float(m["vy"]) * delta, 1.0)
	queue_redraw()

func _draw() -> void:
	var sz := size
	if sz.x <= 1.0 or sz.y <= 1.0:
		return
	# Subtle warm/cool atmospheric motes drifting over the moonlit sea
	for m in motes:
		var px := float(m["x"]) * sz.x
		var py := float(m["y"]) * sz.y + sin(t * 1.4 + float(m["phase"])) * 6.0
		var pulse := 0.35 + 0.65 * (0.5 + 0.5 * sin(t * 2.0 + float(m["phase"])))
		var col := Color(1.0, 0.84, 0.45, 0.32 * pulse) if bool(m["warm"]) else Color(0.70, 0.92, 1.0, 0.22 * pulse)
		draw_circle(Vector2(px, py), float(m["size"]), col)
