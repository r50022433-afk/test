extends CanvasLayer

const RARITIES := {
	"first": "common",
	"five": "common",
	"ten": "common",
	"wave_1": "common",
	"wave_5": "common",
	"wave_10": "common",
	"story_first_mission": "common",
	"first_powerup": "common",
	"anti_first": "common",
	"convoy_1": "common",
	"convoy_3": "common",
	"sink_100": "rare",
	"sink_250": "rare",
	"wave_25": "rare",
	"wave_50": "rare",
	"max_ship_upgrades": "rare",
	"all_crew_collected": "rare",
	"story_chapter1_level10": "rare",
	"all_powerups": "rare",
	"anti_all": "rare",
	"new_fleet": "rare",
	"sea_events": "rare",
	"convoy_5": "rare",
	"convoy_10": "rare",
	"sink_500": "special",
	"sink_1000": "special",
	"wave_100": "special",
	"wave_250": "special",
	"wave_500": "special",
	"story_chapter1_complete": "special",
	"secret_cove": "special",
	"kraken_slayer": "special",
	"convoy_25": "special",
	"pvp_first_battle": "common", "hunt_first_boss": "common", "last_first_win": "common",
	"pvp_first_win": "rare", "pvp_25_kills": "rare", "hunt_3_bosses": "rare", "last_3_wins": "rare",
	"pvp_10_wins": "epic", "hunt_10_bosses": "epic", "hunt_abyssal_legend": "epic", "last_10_wins": "epic", "last_25_wins": "legendary",
}

var _queue: Array[Dictionary] = []
var _active_card: PanelContainer
var _showing := false

func _ready() -> void:
	layer = 95
	process_mode = Node.PROCESS_MODE_ALWAYS

static func get_rarity(key: String) -> String:
	return str(RARITIES.get(key, "common"))

static func get_icon_texture(key: String) -> Texture2D:
	var p := "res://textures/achievements/ach_%s.png" % key
	if ResourceLoader.exists(p):
		return load(p) as Texture2D
	return null

static func rarity_colors(rarity: String) -> Dictionary:
	match rarity:
		"rare":
			return {"bg": Color(0.04, 0.14, 0.24, 0.96), "border": Color("#48c9ff"), "tag": Color("#7de3ff"), "title": Color("#d8f6ff")}
		"special":
			return {"bg": Color(0.15, 0.10, 0.03, 0.97), "border": Color("#ffd44d"), "tag": Color("#ffe57f"), "title": Color("#fff3c4")}
		_:
			return {"bg": Color(0.05, 0.12, 0.18, 0.95), "border": Color("#8aa0b4"), "tag": Color("#b4c6d6"), "title": Color("#eef6ff")}

static func rarity_label(rarity: String, lang: String) -> String:
	match rarity:
		"rare":
			return "РЕДКОЕ ДОСТИЖЕНИЕ" if lang == "ru" else ("СИРЕК ЖЕТІСТІК" if lang == "kk" else "RARE ACHIEVEMENT")
		"special":
			return "ОСОБОЕ ДОСТИЖЕНИЕ" if lang == "ru" else ("ЕРЕКШЕ ЖЕТІСТІК" if lang == "kk" else "SPECIAL ACHIEVEMENT")
		_:
			return "ДОСТИЖЕНИЕ" if lang == "ru" else ("ЖЕТІСТІК" if lang == "kk" else "ACHIEVEMENT")

func enqueue(key: String, title_text: String, desc_text: String, lang: String, font: Font = null) -> void:
	_queue.append({
		"key": key,
		"title": title_text,
		"desc": desc_text,
		"rarity": get_rarity(key),
		"lang": lang,
		"font": font,
	})
	if not _showing:
		_show_next()

func _show_next() -> void:
	if _queue.is_empty():
		_showing = false
		return
	_showing = true
	var item: Dictionary = _queue.pop_front()
	if is_instance_valid(_active_card):
		_active_card.queue_free()

	var vp_size := get_viewport().get_visible_rect().size
	var is_mobile := OS.has_feature("mobile") or OS.has_feature("android") or OS.has_feature("ios")
	var card_w := clampf(vp_size.x * (0.44 if is_mobile else 0.34), 290.0, 380.0)
	var card_h := 88.0
	var rarity := str(item["rarity"])
	var cols := rarity_colors(rarity)

	var card := PanelContainer.new()
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.custom_minimum_size = Vector2(card_w, card_h)
	card.size = Vector2(card_w, card_h)
	var style := StyleBoxFlat.new()
	style.bg_color = cols["bg"]
	style.border_color = cols["border"]
	style.set_border_width_all(3 if rarity == "special" else 2)
	style.set_corner_radius_all(10)
	style.content_margin_left = 10
	style.content_margin_right = 12
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	style.shadow_color = Color(0, 0, 0, 0.45)
	style.shadow_size = 8
	card.add_theme_stylebox_override("panel", style)

	var row := HBoxContainer.new()
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_theme_constant_override("separation", 10)
	card.add_child(row)

	var icon_rect := TextureRect.new()
	icon_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	icon_rect.texture = get_icon_texture(str(item["key"]))
	icon_rect.custom_minimum_size = Vector2(60, 60)
	icon_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	row.add_child(icon_rect)

	var col := VBoxContainer.new()
	col.mouse_filter = Control.MOUSE_FILTER_IGNORE
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 2)
	row.add_child(col)

	var tag_lbl := Label.new()
	tag_lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tag_lbl.text = "★ " + rarity_label(rarity, str(item["lang"]))
	if item["font"] != null:
		tag_lbl.add_theme_font_override("font", item["font"])
	tag_lbl.add_theme_font_size_override("font_size", 10)
	tag_lbl.add_theme_color_override("font_color", cols["tag"])
	col.add_child(tag_lbl)

	var title_lbl := Label.new()
	title_lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	title_lbl.text = str(item["title"])
	if item["font"] != null:
		title_lbl.add_theme_font_override("font", item["font"])
	title_lbl.add_theme_font_size_override("font_size", 14)
	title_lbl.add_theme_color_override("font_color", cols["title"])
	title_lbl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	col.add_child(title_lbl)

	var desc_lbl := Label.new()
	desc_lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	desc_lbl.text = str(item["desc"])
	if item["font"] != null:
		desc_lbl.add_theme_font_override("font", item["font"])
	desc_lbl.add_theme_font_size_override("font_size", 11)
	desc_lbl.add_theme_color_override("font_color", Color("#cde2ef"))
	desc_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc_lbl.max_lines_visible = 2
	col.add_child(desc_lbl)

	add_child(card)
	_active_card = card

	var target_x := vp_size.x - card_w - 16.0
	var start_x := vp_size.x + 24.0
	var y_pos := vp_size.y - card_h - 18.0 if not is_mobile else 18.0
	card.position = Vector2(start_x, y_pos)
	card.modulate = Color(1, 1, 1, 0.0)

	var tw := create_tween()
	tw.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tw.set_parallel(false)
	tw.tween_property(card, "position:x", target_x, 0.38).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.parallel().tween_property(card, "modulate:a", 1.0, 0.22)
	tw.tween_interval(8.0)
	tw.tween_property(card, "modulate:a", 0.0, 0.45)
	tw.parallel().tween_property(card, "position:x", target_x + 32.0, 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tw.tween_callback(func():
		if is_instance_valid(card):
			card.queue_free()
		if _active_card == card:
			_active_card = null
		_show_next()
	)
