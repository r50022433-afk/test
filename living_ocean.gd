extends Node2D
## Lightweight ambient ocean life: capped fish and distant seabirds.

var _player: Node2D
var _elapsed := 0.0
var _redraw_timer := 0.0
var _fish: Array[Dictionary] = []
var _birds: Array[Dictionary] = []
var _rng := RandomNumberGenerator.new()
const FISH_COUNT := 12
const BIRD_COUNT := 3
const VIEW_RADIUS := 620.0

func _ready() -> void:
	_rng.randomize()
	_player = get_tree().get_first_node_in_group("player") as Node2D
	for i in range(FISH_COUNT):
		_fish.append({"pos": Vector2(_rng.randf_range(-VIEW_RADIUS, VIEW_RADIUS), _rng.randf_range(-VIEW_RADIUS, VIEW_RADIUS)), "speed": _rng.randf_range(12.0, 26.0), "size": _rng.randf_range(2.0, 4.0), "phase": _rng.randf_range(0.0, TAU)})
	for i in range(BIRD_COUNT):
		_birds.append({"pos": Vector2(_rng.randf_range(-VIEW_RADIUS, VIEW_RADIUS), _rng.randf_range(-VIEW_RADIUS, VIEW_RADIUS)), "speed": _rng.randf_range(20.0, 34.0), "phase": _rng.randf_range(0.0, TAU)})
	z_index = -20

func _process(delta: float) -> void:
	if not is_instance_valid(_player):
		_player = get_tree().get_first_node_in_group("player") as Node2D
		if not is_instance_valid(_player):
			return
	global_position = _player.global_position
	_elapsed += delta
	for fish in _fish:
		var p: Vector2 = fish["pos"]
		p.x += float(fish["speed"]) * delta
		p.y += sin(_elapsed * 1.4 + float(fish["phase"])) * delta * 5.0
		if p.x > VIEW_RADIUS:
			p.x = -VIEW_RADIUS
			p.y = _rng.randf_range(-VIEW_RADIUS, VIEW_RADIUS)
		fish["pos"] = p
	for bird in _birds:
		var p: Vector2 = bird["pos"]
		p.x += float(bird["speed"]) * delta
		p.y += sin(_elapsed * 0.8 + float(bird["phase"])) * delta * 9.0
		if p.x > VIEW_RADIUS:
			p.x = -VIEW_RADIUS
			p.y = _rng.randf_range(-VIEW_RADIUS, VIEW_RADIUS)
		bird["pos"] = p
	_redraw_timer += delta
	if _redraw_timer >= 0.08:
		_redraw_timer = 0.0
		queue_redraw()

func _draw() -> void:
	for fish in _fish:
		var p: Vector2 = fish["pos"]
		var s := float(fish["size"])
		var col := Color(0.48, 0.78, 0.80, 0.30)
		_draw_ellipse(p, Vector2(s * 1.7, s * 0.75), col)
		var tail := PackedVector2Array([p + Vector2(-s * 1.3, 0), p + Vector2(-s * 2.3, -s), p + Vector2(-s * 2.3, s)])
		draw_colored_polygon(tail, col)
	for bird in _birds:
		var p: Vector2 = bird["pos"]
		var flap := sin(_elapsed * 5.0 + float(bird["phase"])) * 3.0
		var col := Color(0.12, 0.20, 0.22, 0.45)
		draw_line(p + Vector2(-8, flap), p + Vector2(0, -2.0 - flap), col, 1.8, true)
		draw_line(p + Vector2(0, -2.0 - flap), p + Vector2(8, flap), col, 1.8, true)

func _draw_ellipse(center: Vector2, radii: Vector2, color: Color) -> void:
	var points := PackedVector2Array()
	for i in range(9):
		var angle := TAU * float(i) / 8.0
		points.append(center + Vector2(cos(angle) * radii.x, sin(angle) * radii.y))
	draw_colored_polygon(points, color)
