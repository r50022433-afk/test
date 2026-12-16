extends Node2D

var base_radius := 44.0
var phase_offset := 0.0
var t := 0.0
var _anim_timer := 0.0
var _is_mobile := false

static var _lagoon_tex: Texture2D = null
static var _foam_tex: Texture2D = null

var _lagoon_sprite: Sprite2D = null
var _foam_sprites: Array[Sprite2D] = []

static func _ensure_textures() -> void:
	if _lagoon_tex != null and _foam_tex != null:
		return
	var sz := 128
	var half := 63.5
	var lagoon_img := Image.create(sz, sz, false, Image.FORMAT_RGBA8)
	var foam_img := Image.create(sz, sz, false, Image.FORMAT_RGBA8)
	for y in range(sz):
		for x in range(sz):
			var dx := (float(x) - half) / half
			var dy := (float(y) - half) / half
			var d := sqrt(dx * dx + dy * dy)
			if d <= 1.0:
				var a := 0.14 if d > 0.86 else 0.24
				var edge := clampf((1.0 - d) * 7.0, 0.0, 1.0)
				lagoon_img.set_pixel(x, y, Color(0.14, 0.64, 0.70, a * edge))
			var ring_dist := absf(d - 0.90)
			if ring_dist < 0.08:
				var ring_a := (1.0 - ring_dist / 0.08) * 0.42
				foam_img.set_pixel(x, y, Color(0.86, 0.98, 1.0, ring_a))
	_lagoon_tex = ImageTexture.create_from_image(lagoon_img)
	_foam_tex = ImageTexture.create_from_image(foam_img)

func _ready() -> void:
	phase_offset = randf() * TAU
	_is_mobile = OS.has_feature("android") or OS.has_feature("ios") or OS.has_feature("mobile")
	_ensure_textures()
	_lagoon_sprite = Sprite2D.new()
	_lagoon_sprite.texture = _lagoon_tex
	var lagoon_scale := (base_radius * 1.48) / 64.0
	_lagoon_sprite.scale = Vector2.ONE * lagoon_scale
	add_child(_lagoon_sprite)
	var ring_count := 1 if _is_mobile else 2
	for i in range(ring_count):
		var foam := Sprite2D.new()
		foam.texture = _foam_tex
		add_child(foam)
		_foam_sprites.append(foam)
	_update_foam()

func _process(delta: float) -> void:
	t += delta
	_anim_timer += delta
	var interval := 0.08 if _is_mobile else 0.016
	if _anim_timer >= interval:
		_anim_timer = 0.0
		_update_foam()

func _update_foam() -> void:
	for i in range(_foam_sprites.size()):
		var wave_t := fposmod(t * 0.42 + float(i) * 0.5 + phase_offset * 0.1, 1.0)
		var r := base_radius * (1.02 + 0.34 * wave_t)
		var s := r / (64.0 * 0.90)
		_foam_sprites[i].scale = Vector2.ONE * s
		_foam_sprites[i].modulate.a = sin(wave_t * PI)
