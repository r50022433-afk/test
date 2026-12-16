extends Node2D

var effect_type := "splash"
var age := 0.0
var duration := 0.45
var effect_color := Color(0.85, 0.96, 1.0, 1.0)
var effect_scale := 1.0
var sparks: Array[Dictionary] = []
var draw_refresh_timer := 0.0

func _ready() -> void:
	z_index = 12
	add_to_group("sea_effects")
	var cap := 48 if OS.has_feature("mobile") else 100
	var active_effects := get_tree().get_nodes_in_group("sea_effects")
	if active_effects.size() > cap:
		var oldest: Node = null
		var oldest_age := -1.0
		for candidate in active_effects:
			if candidate == self or not is_instance_valid(candidate):
				continue
			var candidate_age := float(candidate.get("age"))
			if candidate_age > oldest_age:
				oldest_age = candidate_age
				oldest = candidate
		if is_instance_valid(oldest):
			oldest.queue_free()
	match effect_type:
		"splash":
			duration = 0.50
			for i in range(6):
				var ang := (TAU / 6.0) * float(i) + randf_range(-0.25, 0.25)
				sparks.append({"dir": Vector2.from_angle(ang), "speed": randf_range(26.0, 52.0), "size": randf_range(1.6, 2.8)})
		"muzzle":
			duration = 0.24
			for i in range(5):
				var ang := randf_range(-0.6, 0.6)
				sparks.append({"dir": Vector2.from_angle(ang), "speed": randf_range(40.0, 85.0), "size": randf_range(2.2, 4.0)})
		"hit":
			duration = 0.30
			for i in range(7):
				var ang := randf_range(0.0, TAU)
				sparks.append({"dir": Vector2.from_angle(ang), "speed": randf_range(45.0, 110.0), "size": randf_range(2.0, 3.6)})
		"explosion":
			duration = 0.68
			for i in range(16):
				var ang := (TAU / 16.0) * float(i) + randf_range(-0.2, 0.2)
				sparks.append({"dir": Vector2.from_angle(ang), "speed": randf_range(55.0, 165.0), "size": randf_range(2.8, 6.0)})
		"treasure_burst":
			duration = 0.72
			for i in range(14):
				var ang := (TAU / 14.0) * float(i) + randf_range(-0.22, 0.22)
				sparks.append({"dir": Vector2.from_angle(ang), "speed": randf_range(40.0, 120.0), "size": randf_range(2.6, 4.8)})
		"lightning":
			duration = 0.34
		"harpoon":
			duration = 0.55
		"powerup_burst":
			duration = 0.60
			for i in range(12):
				var ang := (TAU / 12.0) * float(i) + randf_range(-0.18, 0.18)
				sparks.append({"dir": Vector2.from_angle(ang), "speed": randf_range(45.0, 115.0), "size": randf_range(2.4, 4.5)})

func _process(delta: float) -> void:
	age += delta
	if age >= duration:
		queue_free()
		return
	draw_refresh_timer += delta
	var draw_interval := 1.0 / 30.0 if OS.has_feature("mobile") else 1.0 / 60.0
	if draw_refresh_timer >= draw_interval:
		draw_refresh_timer = 0.0
		queue_redraw()

func _draw() -> void:
	var t := clampf(age / maxf(0.01, duration), 0.0, 1.0)
	var inv := 1.0 - t
	match effect_type:
		"splash":
			var r1 := (8.0 + 26.0 * t) * effect_scale
			var r2 := (4.0 + 16.0 * t) * effect_scale
			draw_arc(Vector2.ZERO, r1, 0.0, TAU, 28, Color(0.76, 0.94, 1.0, 0.62 * inv), 2.2 * effect_scale, true)
			draw_arc(Vector2.ZERO, r2, 0.0, TAU, 24, Color(0.95, 0.99, 1.0, 0.78 * inv), 1.6 * effect_scale, true)
			for s in sparks:
				var p: Vector2 = s["dir"] * float(s["speed"]) * t * effect_scale
				draw_circle(p, float(s["size"]) * inv * effect_scale, Color(0.88, 0.97, 1.0, 0.7 * inv))
		"muzzle":
			var flash_r := (12.0 * (1.0 - t * 0.65)) * effect_scale
			draw_circle(Vector2.ZERO, flash_r, Color(1.0, 0.78, 0.32, 0.72 * inv))
			draw_circle(Vector2.ZERO, flash_r * 0.55, Color(1.0, 0.96, 0.82, 0.9 * inv))
			for s in sparks:
				var p: Vector2 = s["dir"] * float(s["speed"]) * t * effect_scale
				draw_circle(p, (float(s["size"]) + 4.0 * t) * effect_scale, Color(0.75, 0.78, 0.82, 0.42 * inv))
		"hit":
			draw_circle(Vector2.ZERO, (14.0 * (0.4 + 0.6 * t)) * effect_scale, Color(effect_color.r, effect_color.g, effect_color.b, 0.45 * inv))
			for s in sparks:
				var p: Vector2 = s["dir"] * float(s["speed"]) * t * effect_scale
				draw_circle(p, float(s["size"]) * inv * effect_scale, Color(1.0, 0.84, 0.42, 0.88 * inv))
		"explosion":
			var blast_r := (16.0 + 58.0 * sqrt(t)) * effect_scale
			draw_circle(Vector2.ZERO, blast_r * 0.80, Color(1.0, 0.42, 0.12, 0.44 * inv))
			draw_circle(Vector2.ZERO, blast_r * 0.48, Color(1.0, 0.86, 0.42, 0.75 * inv))
			draw_circle(Vector2.ZERO, blast_r * 0.22, Color(1.0, 0.98, 0.88, 0.85 * inv * inv))
			draw_arc(Vector2.ZERO, blast_r, 0.0, TAU, 36, Color(0.88, 0.95, 1.0, 0.56 * inv), 3.2 * inv, true)
			for s in sparks:
				var p: Vector2 = s["dir"] * float(s["speed"]) * t * effect_scale
				var col := Color(1.0, 0.68, 0.24, 0.9 * inv) if float(s["size"]) > 3.8 else Color(0.38, 0.35, 0.34, 0.62 * inv)
				draw_circle(p, float(s["size"]) * (0.6 + 0.5 * inv) * effect_scale, col)
		"treasure_burst":
			var ring_r := (10.0 + 46.0 * sqrt(t)) * effect_scale
			draw_arc(Vector2.ZERO, ring_r, 0.0, TAU, 36, Color(1.0, 0.88, 0.38, 0.82 * inv), 3.0 * inv, true)
			draw_circle(Vector2.ZERO, ring_r * 0.45, Color(1.0, 0.84, 0.30, 0.28 * inv))
			for s in sparks:
				var p: Vector2 = s["dir"] * float(s["speed"]) * t * effect_scale
				p.y -= 18.0 * t
				draw_circle(p, float(s["size"]) * inv * effect_scale, Color("#96621a", 0.8 * inv))
				draw_circle(p, float(s["size"]) * 0.72 * inv * effect_scale, Color("#ffe373", 0.95 * inv))
		"harpoon":
			var alpha := 1.0 - t
			draw_line(Vector2(-56, 0), Vector2(56, 0), Color(0.30, 0.34, 0.38, 0.82 * alpha), 5.0 * inv, true)
			draw_line(Vector2(-56, 0), Vector2(56, 0), Color(0.82, 0.89, 0.94, 0.95 * alpha), 2.0 * inv, true)
			for x in [-34.0, -10.0, 14.0, 38.0]:
				draw_line(Vector2(x, -4), Vector2(x + 8, 7), Color(0.94, 0.72, 0.42, alpha), 2.0, true)
		"lightning":
			var alpha := 1.0 - t
			var bolt := PackedVector2Array([Vector2(-10, -150), Vector2(12, -108), Vector2(-5, -76), Vector2(20, -42), Vector2(0, 0)])
			draw_polyline(bolt, Color(0.54, 0.78, 1.0, 0.45 * alpha), 12.0 * effect_scale, true)
			draw_polyline(bolt, Color(0.88, 0.96, 1.0, alpha), 4.0 * effect_scale, true)
			draw_circle(Vector2.ZERO, 34.0 * (1.0 - t * 0.6), Color(0.62, 0.82, 1.0, 0.25 * alpha))
		"powerup_burst":
			var ring_r := (10.0 + 44.0 * sqrt(t)) * effect_scale
			draw_arc(Vector2.ZERO, ring_r, 0.0, TAU, 36, Color(effect_color.r, effect_color.g, effect_color.b, 0.85 * inv), 3.2 * inv, true)
			draw_arc(Vector2.ZERO, ring_r * 0.65, 0.0, TAU, 32, Color(1.0, 1.0, 1.0, 0.55 * inv), 1.8 * inv, true)
			for s in sparks:
				var p: Vector2 = s["dir"] * float(s["speed"]) * t * effect_scale
				draw_circle(p, float(s["size"]) * inv * effect_scale, Color(effect_color.r, effect_color.g, effect_color.b, 0.92 * inv))
				draw_circle(p, float(s["size"]) * 0.45 * inv * effect_scale, Color(1.0, 1.0, 1.0, 0.9 * inv))
