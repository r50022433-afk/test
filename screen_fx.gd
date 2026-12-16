extends Control

var storm_strength := 0.0
var lightning_flash := 0.0
var fog_strength := 0.0
var t := 0.0
var raindrops: Array[Dictionary] = []
var draw_refresh_timer := 0.0
var _had_fx := false
var _fog_tex: GradientTexture2D = null

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_ensure_fog_texture()
	for i in range(32 if OS.has_feature("mobile") else 65):
		raindrops.append({
			"x": randf(),
			"y": randf(),
			"len": randf_range(16.0, 34.0),
			"speed": randf_range(1.1, 1.8)
		})

func _ensure_fog_texture() -> void:
	if _fog_tex != null:
		return
	var grad := Gradient.new()
	grad.offsets = PackedFloat32Array([0.0, 0.22, 0.45, 0.70, 1.0])
	grad.colors = PackedColorArray([
		Color(0.68, 0.78, 0.84, 0.0),
		Color(0.68, 0.78, 0.84, 0.05),
		Color(0.68, 0.78, 0.84, 0.46),
		Color(0.66, 0.76, 0.82, 0.80),
		Color(0.64, 0.74, 0.80, 0.90),
	])
	_fog_tex = GradientTexture2D.new()
	_fog_tex.width = 256
	_fog_tex.height = 256
	_fog_tex.fill = GradientTexture2D.FILL_RADIAL
	_fog_tex.fill_from = Vector2(0.5, 0.5)
	_fog_tex.fill_to = Vector2(1.0, 1.0)
	_fog_tex.gradient = grad

func _process(delta: float) -> void:
	t += delta
	if storm_strength > 0.01:
		for d in raindrops:
			d["x"] = fposmod(float(d["x"]) - 0.35 * float(d["speed"]) * delta, 1.0)
			d["y"] = fposmod(float(d["y"]) + 1.25 * float(d["speed"]) * delta, 1.0)
	var has_fx := storm_strength > 0.02 or lightning_flash > 0.01 or fog_strength > 0.02
	if has_fx:
		_had_fx = true
		draw_refresh_timer += delta
		var draw_interval := 1.0 / 24.0 if OS.has_feature("mobile") else 1.0 / 60.0
		if draw_refresh_timer >= draw_interval:
			draw_refresh_timer = 0.0
			queue_redraw()
	elif _had_fx:
		_had_fx = false
		draw_refresh_timer = 0.0
		queue_redraw()

func _draw() -> void:
	var sz := size
	if sz.x <= 1.0 or sz.y <= 1.0:
		return
	# Dense fog covering 100% of the screen to all corners/edges while keeping center around the ship clear
	if fog_strength > 0.02:
		_ensure_fog_texture()
		draw_texture_rect(_fog_tex, Rect2(Vector2.ZERO, sz), false, Color(1.0, 1.0, 1.0, clampf(fog_strength, 0.0, 1.0)))
		var wisp_r := maxf(sz.x, sz.y) * 0.22
		for w_idx in range(6):
			var wx := fposmod(t * (0.035 + float(w_idx) * 0.010) + float(w_idx) * 0.21, 1.35) - 0.175
			var wy := 0.10 + float(w_idx) * 0.16 + sin(t * 0.65 + float(w_idx)) * 0.05
			draw_circle(Vector2(wx * sz.x, wy * sz.y), wisp_r, Color(0.76, 0.85, 0.90, 0.12 * fog_strength))
	# Storm rain streaks
	if storm_strength > 0.02:
		var rain_col := Color(0.75, 0.90, 1.0, 0.28 * storm_strength)
		for d in raindrops:
			var px := float(d["x"]) * sz.x
			var py := float(d["y"]) * sz.y
			var l := float(d["len"])
			draw_line(Vector2(px, py), Vector2(px - l * 0.28, py + l), rain_col, 1.4, true)
	# Lightning flash across the screen
	if lightning_flash > 0.01:
		draw_rect(Rect2(Vector2.ZERO, sz), Color(0.84, 0.94, 1.0, clampf(lightning_flash, 0.0, 0.38)))
