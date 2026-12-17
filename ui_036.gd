extends RefCounted
class_name UI036

static func _card_style(bg := Color("#0d2238", 0.96), border := Color("#d4a853", 0.9), radius := 12) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.border_color = border
	s.set_border_width_all(2)
	s.set_corner_radius_all(radius)
	s.content_margin_left = 14
	s.content_margin_right = 14
	s.content_margin_top = 12
	s.content_margin_bottom = 12
	return s

static func build_avatar_with_frame(avatar_id: int, frame_id: String, box_size := 96.0) -> Control:
	var holder := Control.new()
	holder.custom_minimum_size = Vector2(box_size, box_size)
	var av_path := "res://textures/avatars/avatar_%02d.png" % clampi(avatar_id, 1, 32)
	var av_rect := TextureRect.new()
	av_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	av_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	var pad := box_size * 0.11
	av_rect.position = Vector2(pad, pad)
	av_rect.size = Vector2(box_size - pad * 2.0, box_size - pad * 2.0)
	if ResourceLoader.exists(av_path):
		av_rect.texture = load(av_path)
	holder.add_child(av_rect)
	if frame_id != "":
		var fr_path := "res://textures/frames/frame_%s.png" % frame_id
		if ResourceLoader.exists(fr_path):
			var fr_rect := TextureRect.new()
			fr_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			fr_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			fr_rect.position = Vector2.ZERO
			fr_rect.size = Vector2(box_size, box_size)
			fr_rect.texture = load(fr_path)
			holder.add_child(fr_rect)
	return holder

static func show_captain_profile(m: Node) -> void:
	m._clear_menu()
	var lang: String = m.language
	m._make_title(m._chapter2_text("ПРОФИЛЬ КАПИТАНА", "CAPTAIN PROFILE", "КАПИТАН ПРОФИЛІ"))

	var kills := int(m.total_kills)
	var cap_lvl := ProfileData.calculate_captain_level(kills)
	var next_req := ProfileData.next_level_requirement(cap_lvl)
	var prev_req := 0 if cap_lvl <= 0 else (1 << (cap_lvl - 1))
	var rank_name := ProfileData.rank_for_level(cap_lvl, lang)

	var header_panel := PanelContainer.new()
	header_panel.add_theme_stylebox_override("panel", _card_style(Color("#0b1d33", 0.96), Color("#deb35b", 0.95)))
	m.menu_content.add_child(header_panel)
	var hbox := HBoxContainer.new()
	hbox.add_theme_constant_override("separation", 16)
	header_panel.add_child(hbox)

	hbox.add_child(build_avatar_with_frame(m.selected_avatar_id, m.selected_frame_id, 112.0))

	var info_col := VBoxContainer.new()
	info_col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	info_col.add_theme_constant_override("separation", 4)
	hbox.add_child(info_col)

	var name_lbl := Label.new()
	name_lbl.text = "%s  •  %s" % [m._display_player_name(), rank_name]
	name_lbl.add_theme_font_size_override("font_size", 19)
	name_lbl.add_theme_color_override("font_color", Color("#ffe49e"))
	info_col.add_child(name_lbl)

	var lvl_lbl := Label.new()
	lvl_lbl.text = m._chapter2_text(
		"Уровень капитана: %d  |  Потоплено: %d / %d до след. уровня" % [cap_lvl, kills, next_req],
		"Captain Level: %d  |  Sunk: %d / %d to next level" % [cap_lvl, kills, next_req],
		"Капитан деңгейі: %d  |  Батырылған: %d / %d келесі деңгейге" % [cap_lvl, kills, next_req]
	)
	lvl_lbl.add_theme_font_size_override("font_size", 13)
	lvl_lbl.add_theme_color_override("font_color", Color("#bfe6ff"))
	info_col.add_child(lvl_lbl)

	var xp_bar := ProgressBar.new()
	xp_bar.min_value = float(prev_req)
	xp_bar.max_value = float(maxi(next_req, prev_req + 1))
	xp_bar.value = float(kills)
	xp_bar.show_percentage = false
	xp_bar.custom_minimum_size = Vector2(0, 12)
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color("#061322")
	bg.set_corner_radius_all(6)
	var fill := StyleBoxFlat.new()
	fill.bg_color = Color("#f0bc52")
	fill.set_corner_radius_all(6)
	xp_bar.add_theme_stylebox_override("background", bg)
	xp_bar.add_theme_stylebox_override("fill", fill)
	info_col.add_child(xp_bar)

	var date_lbl := Label.new()
	date_lbl.text = m._chapter2_text(
		"Дата создания профиля: %s  |  ID: %s" % [m.profile_created_at, m.friend_player_id],
		"Profile Created: %s  |  ID: %s" % [m.profile_created_at, m.friend_player_id],
		"Профиль құрылған күні: %s  |  ID: %s" % [m.profile_created_at, m.friend_player_id]
	)
	date_lbl.add_theme_font_size_override("font_size", 12)
	date_lbl.add_theme_color_override("font_color", Color("#9ec4d8"))
	info_col.add_child(date_lbl)

	# Nickname edit card
	var nick_panel := PanelContainer.new()
	nick_panel.add_theme_stylebox_override("panel", _card_style(Color("#0e243c", 0.92), Color("#5d84a6", 0.7)))
	m.menu_content.add_child(nick_panel)
	var nick_row := HBoxContainer.new()
	nick_row.add_theme_constant_override("separation", 10)
	nick_panel.add_child(nick_row)
	var nick_input := LineEdit.new()
	nick_input.text = m.player_nickname
	nick_input.placeholder_text = m._chapter2_text("Новый никнейм (2-20 символов)...", "New nickname (2-20 chars)...", "Жаңа лақап ат (2-20 таңба)...")
	nick_input.max_length = 20
	nick_input.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nick_row.add_child(nick_input)
	var save_nick_btn = m._create_styled_button(m._chapter2_text("СМЕНИТЬ НИК", "SAVE NAME", "АТТЫ САҚТАУ"), func(): m._save_profile_name_validated(nick_input.text), true, 38.0)
	save_nick_btn.custom_minimum_size = Vector2(160, 38)
	nick_row.add_child(save_nick_btn)

	# Navigation buttons for Avatars, Frames, Stats
	var nav_grid := GridContainer.new()
	nav_grid.columns = 2
	nav_grid.add_theme_constant_override("h_separation", 10)
	nav_grid.add_theme_constant_override("v_separation", 8)
	m.menu_content.add_child(nav_grid)
	nav_grid.add_child(m._create_styled_button(m._chapter2_text("АВАТАРКИ (32)", "AVATARS (32)", "АВАТАРЛАР (32)"), func(): show_avatar_picker(m), true, 44.0))
	nav_grid.add_child(m._create_styled_button(m._chapter2_text("КОЛЛЕКЦИЯ РАМОК", "FRAME COLLECTION", "ЖАҚТАУЛАР"), func(): show_frame_collection(m), true, 44.0))
	nav_grid.add_child(m._create_styled_button(m._t("stats"), func(): show_full_statistics(m), false, 44.0))
	nav_grid.add_child(m._create_styled_button(m._t("achievements"), m._show_achievements, false, 44.0))

	# Summary Card: Favorite Ship, Strongest Boss, Story Progress, Wins/Losses
	var sum_panel := PanelContainer.new()
	sum_panel.add_theme_stylebox_override("panel", _card_style(Color("#0b1d33", 0.94), Color("#c79d4b", 0.8)))
	m.menu_content.add_child(sum_panel)
	var sum_box := VBoxContainer.new()
	sum_box.add_theme_constant_override("separation", 5)
	sum_panel.add_child(sum_box)

	var fav_ship_id: String = m._get_favorite_ship_id()
	var fav_ship_name: String = m._ship_display_name(fav_ship_id)
	var boss_name := ProfileData.boss_display_name(m.strongest_defeated_boss, lang)
	var completed_missions := clampi(int(m.story_completed_missions) - 1, 0, 27)
	var cur_chapter := 1 if int(m.story_completed_missions) <= 10 else (2 if int(m.story_completed_missions) <= 19 else 3)
	var completed_chapters := (1 if completed_missions >= 10 else 0) + (1 if completed_missions >= 19 else 0) + (1 if completed_missions >= 27 else 0)

	var lines := [
		m._chapter2_text("Потоплено кораблей: %d  •  Побед: %d  •  Поражений: %d" % [kills, m.total_wins, m.total_losses],
			"Ships Sunk: %d  •  Wins: %d  •  Losses: %d" % [kills, m.total_wins, m.total_losses],
			"Батырылған кеме: %d  •  Жеңіс: %d  •  Жеңіліс: %d" % [kills, m.total_wins, m.total_losses]),
		m._chapter2_text("Сюжет: Глава %d  •  Пройдено миссий: %d / 27  •  Глав завершено: %d / 3" % [cur_chapter, completed_missions, completed_chapters],
			"Story: Chapter %d  •  Missions: %d / 27  •  Chapters Done: %d / 3" % [cur_chapter, completed_missions, completed_chapters],
			"Сюжет: %d-тарау  •  Өтілген миссия: %d / 27  •  Аяқталған тарау: %d / 3" % [cur_chapter, completed_missions, completed_chapters]),
		m._chapter2_text("Достижений: %d / 40  •  Любимый корабль: %s" % [m.unlocked.size(), fav_ship_name],
			"Achievements: %d / 40  •  Favorite Ship: %s" % [m.unlocked.size(), fav_ship_name],
			"Жетістіктер: %d / 40  •  Сүйікті кеме: %s" % [m.unlocked.size(), fav_ship_name]),
		m._chapter2_text("Сильнейший побеждённый босс: %s" % boss_name,
			"Strongest Defeated Boss: %s" % boss_name,
			"Жеңілген ең мықты босс: %s" % boss_name),
	]
	for line in lines:
		var l := Label.new()
		l.text = line
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.add_theme_font_size_override("font_size", 13)
		l.add_theme_color_override("font_color", Color("#e2eef6"))
		sum_box.add_child(l)

	m._add_menu_button(m._t("back"), m._show_profile_section)

static func show_avatar_picker(m: Node, preview_id := -1) -> void:
	m._clear_menu()
	var lang: String = m.language
	var active_preview: int = m.selected_avatar_id if preview_id < 1 else preview_id
	m._make_title(m._chapter2_text("ВЫБОР АВАТАРКИ (32)", "CHOOSE AVATAR (32)", "АВАТАР ТАҢДАУ (32)"))

	var prev_panel := PanelContainer.new()
	prev_panel.add_theme_stylebox_override("panel", _card_style(Color("#0b1d33", 0.96), Color("#deb35b", 0.95)))
	m.menu_content.add_child(prev_panel)
	var prev_row := HBoxContainer.new()
	prev_row.add_theme_constant_override("separation", 16)
	prev_panel.add_child(prev_row)
	prev_row.add_child(build_avatar_with_frame(active_preview, m.selected_frame_id, 118.0))

	var prev_col := VBoxContainer.new()
	prev_col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	prev_col.add_theme_constant_override("separation", 6)
	prev_row.add_child(prev_col)
	var av_unlocked := ProfileData.is_avatar_unlocked(active_preview, m.unlocked)
	var t_lbl := Label.new()
	t_lbl.text = "#%d — %s" % [active_preview, ProfileData.avatar_name(active_preview, lang)]
	t_lbl.add_theme_font_size_override("font_size", 17)
	t_lbl.add_theme_color_override("font_color", Color("#ffe49e"))
	prev_col.add_child(t_lbl)
	var h_lbl := Label.new()
	h_lbl.text = ProfileData.avatar_unlock_hint(active_preview, lang)
	h_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	h_lbl.add_theme_font_size_override("font_size", 13)
	h_lbl.add_theme_color_override("font_color", Color("#91e8c1") if av_unlocked else Color("#ff9b8a"))
	prev_col.add_child(h_lbl)
	var confirm_cb := func():
		if ProfileData.is_avatar_unlocked(active_preview, m.unlocked):
			m.selected_avatar_id = active_preview
			m._save_progress()
			UI036.show_captain_profile(m)
	var confirm_btn = m._create_styled_button(
		m._chapter2_text("УСТАНОВИТЬ АВАТАРКУ" if av_unlocked else "ЗАБЛОКИРОВАНО", "EQUIP AVATAR" if av_unlocked else "LOCKED", "ОРНАТУ" if av_unlocked else "ҚҰЛЫПТАУЛЫ"),
		confirm_cb,
		av_unlocked,
		38.0
	)
	confirm_btn.disabled = not av_unlocked
	prev_col.add_child(confirm_btn)

	var grid := GridContainer.new()
	grid.columns = 4
	grid.add_theme_constant_override("h_separation", 8)
	grid.add_theme_constant_override("v_separation", 8)
	m.menu_content.add_child(grid)

	for av in ProfileData.AVATARS:
		var aid := int(av["id"])
		var ok := ProfileData.is_avatar_unlocked(aid, m.unlocked)
		var cell := PanelContainer.new()
		var border := Color("#62e2a2") if aid == m.selected_avatar_id else (Color("#f0c65d") if aid == active_preview else Color("#355675"))
		cell.add_theme_stylebox_override("panel", _card_style(Color("#0e2238", 0.94), border, 8))
		grid.add_child(cell)
		var vbox := VBoxContainer.new()
		vbox.add_theme_constant_override("separation", 4)
		cell.add_child(vbox)
		vbox.add_child(build_avatar_with_frame(aid, "", 74.0))
		var b = m._create_styled_button(("#%d" % aid) if ok else ("🔒 #%d" % aid), func(): show_avatar_picker(m, aid), ok, 30.0)
		b.custom_minimum_size = Vector2(88, 30)
		vbox.add_child(b)

	m._add_menu_button(m._t("back"), func(): show_captain_profile(m))

static func show_frame_collection(m: Node) -> void:
	m._clear_menu()
	var lang: String = m.language
	m._make_title(m._chapter2_text("КОЛЛЕКЦИЯ РАМОК (%d / %d)" % [m.unlocked_frames.size(), ProfileData.FRAME_METADATA.size()], "FRAME COLLECTION (%d / %d)" % [m.unlocked_frames.size(), ProfileData.FRAME_METADATA.size()], "ЖАҚТАУЛАР (%d / %d)" % [m.unlocked_frames.size(), ProfileData.FRAME_METADATA.size()]))
	if m.selected_frame_id != "":
		m._add_menu_button(m._chapter2_text("СНЯТЬ ТЕКУЩУЮ РАМКУ", "UNEQUIP FRAME", "ЖАҚТАУДЫ ШЕШУ"), func():
			m.selected_frame_id = ""
			m._save_progress()
			show_frame_collection(m)
		)
	for key in ProfileData.FRAME_METADATA.keys():
		var meta: Dictionary = ProfileData.FRAME_METADATA[key]
		var has_frame: bool = m.unlocked_frames.has(key)
		var equipped: bool = m.selected_frame_id == key
		var card := PanelContainer.new()
		var border := Color("#62e2a2") if equipped else (Color("#deb35b") if has_frame else Color("#34495e"))
		card.add_theme_stylebox_override("panel", _card_style(Color("#0b1d33", 0.94), border, 10))
		m.menu_content.add_child(card)
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 12)
		card.add_child(row)
		row.add_child(build_avatar_with_frame(m.selected_avatar_id, key, 72.0))
		var col := VBoxContainer.new()
		col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		col.add_theme_constant_override("separation", 3)
		row.add_child(col)
		var title := Label.new()
		title.text = str(meta.get(lang, meta["ru"])) + ("  [✓]" if equipped else "")
		title.add_theme_font_size_override("font_size", 15)
		title.add_theme_color_override("font_color", Color("#ffe49e") if has_frame else Color("#95a5a6"))
		col.add_child(title)
		var desc := Label.new()
		var dk := "desc_" + lang if meta.has("desc_" + lang) else "desc_ru"
		desc.text = str(meta.get(dk, meta["desc_ru"]))
		desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		desc.add_theme_font_size_override("font_size", 12)
		desc.add_theme_color_override("font_color", Color("#d3e8ec"))
		col.add_child(desc)
		var act_cb := func():
			if m.unlocked_frames.has(key):
				m.selected_frame_id = key
				m._save_progress()
				UI036.show_frame_collection(m)
		var act = m._create_styled_button(
			m._chapter2_text("НАДЕТО" if equipped else ("НАДЕТЬ" if has_frame else "ЗАБЛОКИРОВАНО"), "EQUIPPED" if equipped else ("EQUIP" if has_frame else "LOCKED"), "ОРНАТЫЛДЫ" if equipped else ("ОРНАТУ" if has_frame else "ҚҰЛЫПТАУЛЫ")),
			act_cb,
			has_frame and not equipped,
			34.0
		)
		act.disabled = not has_frame or equipped
		act.custom_minimum_size = Vector2(130, 34)
		row.add_child(act)
	m._add_menu_button(m._t("back"), func(): show_captain_profile(m))

static func show_full_statistics(m: Node) -> void:
	m._clear_menu()
	var lang: String = m.language
	m._make_title(m._t("stats"))
	var hours := int(m.total_playtime / 3600.0)
	var minutes := int(fmod(m.total_playtime, 3600.0) / 60.0)
	var completed_missions := clampi(int(m.story_completed_missions) - 1, 0, 27)
	var fav_ship: String = m._ship_display_name(m._get_favorite_ship_id())
	var boss_name := ProfileData.boss_display_name(m.strongest_defeated_boss, lang)

	var mode_stats: Dictionary = m.new_mode_stats
	var rows := [
		m._chapter2_text("PvP: матчей %d • побед %d • потоплено %d" % [int(mode_stats.get("pvp_matches", 0)), int(mode_stats.get("pvp_wins", 0)), int(mode_stats.get("pvp_kills", 0))], "PvP: matches %d • wins %d • ships sunk %d" % [int(mode_stats.get("pvp_matches", 0)), int(mode_stats.get("pvp_wins", 0)), int(mode_stats.get("pvp_kills", 0))], "PvP: матч %d • жеңіс %d • кеме %d" % [int(mode_stats.get("pvp_matches", 0)), int(mode_stats.get("pvp_wins", 0)), int(mode_stats.get("pvp_kills", 0))]),
		m._chapter2_text("Охота: выходов %d • побед над чудовищами %d" % [int(mode_stats.get("hunt_runs", 0)), int(mode_stats.get("hunt_bosses", 0))], "Monster Hunts: runs %d • monsters defeated %d" % [int(mode_stats.get("hunt_runs", 0)), int(mode_stats.get("hunt_bosses", 0))], "Аңшылық: шығу %d • жеңілген құбыжық %d" % [int(mode_stats.get("hunt_runs", 0)), int(mode_stats.get("hunt_bosses", 0))]),
		m._chapter2_text("Последний капитан: матчей %d • побед %d" % [int(mode_stats.get("last_matches", 0)), int(mode_stats.get("last_wins", 0))], "Last Captain: matches %d • wins %d" % [int(mode_stats.get("last_matches", 0)), int(mode_stats.get("last_wins", 0))], "Соңғы капитан: матч %d • жеңіс %d" % [int(mode_stats.get("last_matches", 0)), int(mode_stats.get("last_wins", 0))]),
		m._chapter2_text("Всего потоплено кораблей: %d" % m.total_kills, "Total Ships Sunk: %d" % m.total_kills, "Барлығы батырылған кеме: %d" % m.total_kills),
		m._chapter2_text("Всего побеждено боссов: %d" % m.total_bosses_defeated, "Total Bosses Defeated: %d" % m.total_bosses_defeated, "Жеңілген босстар: %d" % m.total_bosses_defeated),
		m._chapter2_text("Пройдено сюжетных миссий: %d / 27" % completed_missions, "Story Missions Completed: %d / 27" % completed_missions, "Өтілген сюжеттік миссия: %d / 27" % completed_missions),
		m._chapter2_text("Всего побед: %d  |  Всего поражений: %d" % [m.total_wins, m.total_losses], "Total Wins: %d  |  Total Losses: %d" % [m.total_wins, m.total_losses], "Жеңістер: %d  |  Жеңілістер: %d" % [m.total_wins, m.total_losses]),
		m._chapter2_text("Сетевые матчи: %d  (Побед: %d / Поражений: %d)" % [m.net_matches_played, m.net_wins, m.net_losses], "Network Matches: %d  (Wins: %d / Losses: %d)" % [m.net_matches_played, m.net_wins, m.net_losses], "Желілік матчтар: %d  (Жеңіс: %d / Жеңіліс: %d)" % [m.net_matches_played, m.net_wins, m.net_losses]),
		m._chapter2_text("Потоплено в сетевой игре: %d" % m.net_kills, "Network Ships Sunk: %d" % m.net_kills, "Желіде батырылған кеме: %d" % m.net_kills),
		m._chapter2_text("Любимый корабль: %s" % fav_ship, "Favorite Ship: %s" % fav_ship, "Сүйікті кеме: %s" % fav_ship),
		m._chapter2_text("Самый сильный побеждённый босс: %s" % boss_name, "Strongest Defeated Boss: %s" % boss_name, "Ең мықты жеңілген босс: %s" % boss_name),
		m._chapter2_text("Время в игре: %02d:%02d  |  Лучшая волна: %d" % [hours, minutes, m.best_wave], "Playtime: %02d:%02d  |  Best Wave: %d" % [hours, minutes, m.best_wave], "Ойын уақыты: %02d:%02d  |  Үздік толқын: %d" % [hours, minutes, m.best_wave]),
	]
	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", _card_style(Color("#0b1d33", 0.95), Color("#d4a853", 0.85)))
	m.menu_content.add_child(panel)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 6)
	panel.add_child(box)
	for r in rows:
		var lbl := Label.new()
		lbl.text = "•  " + r
		lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		lbl.add_theme_font_size_override("font_size", 14)
		lbl.add_theme_color_override("font_color", Color("#e5f1f8"))
		box.add_child(lbl)
	m._add_menu_button(m._t("back"), func(): show_captain_profile(m))

static func show_remote_profile(m: Node, peer: Dictionary) -> void:
	m._clear_menu()
	var lang: String = m.language
	var nick := str(peer.get("nickname", "Капитан"))
	m._make_title(m._chapter2_text("ПРОФИЛЬ ИГРОКА: %s" % nick, "PLAYER PROFILE: %s" % nick, "ОЙЫНШЫ ПРОФИЛІ: %s" % nick))
	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", _card_style(Color("#0b1d33", 0.96), Color("#deb35b", 0.9)))
	m.menu_content.add_child(panel)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	panel.add_child(row)
	row.add_child(build_avatar_with_frame(int(peer.get("avatar_id", 1)), str(peer.get("frame_id", "")), 104.0))
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 4)
	row.add_child(col)
	var p_kills := int(peer.get("kills", 0))
	var p_lvl := ProfileData.calculate_captain_level(p_kills)
	for line in [
		"%s  •  %s" % [nick, ProfileData.rank_for_level(p_lvl, lang)],
		m._chapter2_text("Уровень: %d  |  Потоплено: %d" % [p_lvl, p_kills], "Level: %d  |  Sunk: %d" % [p_lvl, p_kills], "Деңгей: %d  |  Батырылған: %d" % [p_lvl, p_kills]),
		m._chapter2_text("Побед: %d  |  Поражений: %d" % [int(peer.get("wins", 0)), int(peer.get("losses", 0))], "Wins: %d  |  Losses: %d" % [int(peer.get("wins", 0)), int(peer.get("losses", 0))], "Жеңіс: %d  |  Жеңіліс: %d" % [int(peer.get("wins", 0)), int(peer.get("losses", 0))]),
		m._chapter2_text("Любимый корабль: %s" % m._ship_display_name(str(peer.get("ship_id", "standard"))), "Favorite Ship: %s" % m._ship_display_name(str(peer.get("ship_id", "standard"))), "Сүйікті кеме: %s" % m._ship_display_name(str(peer.get("ship_id", "standard")))),
	]:
		var l := Label.new()
		l.text = line
		l.add_theme_font_size_override("font_size", 14)
		l.add_theme_color_override("font_color", Color("#e5f1f8"))
		col.add_child(l)
	m._add_menu_button(m._t("back"), m._show_network_menu)

static func show_community_event_demo(m: Node) -> void:
	m._clear_menu()
	m._make_title(m._chapter2_text("СОБЫТИЕ СООБЩЕСТВА (НЕ СКОРО)", "COMMUNITY EVENT (NOT SOON)", "ҚАУЫМДАСТЫҚ ОҚИҒАСЫ (ЖАҚЫН АРАДА ЕМЕС)"))

	var card := PanelContainer.new()
	card.add_theme_stylebox_override("panel", _card_style(Color("#0b1d33", 0.96), Color("#deb35b", 0.95)))
	m.menu_content.add_child(card)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 8)
	card.add_child(box)

	var status_lbl := Label.new()
	status_lbl.text = m._chapter2_text("СТАТУС: НЕ СКОРО (ДЕМОНСТРАЦИЯ — НАГРАДЫ НЕАКТИВНЫ)", "STATUS: NOT SOON (PREVIEW — REWARDS LOCKED)", "МӘРТЕБЕСІ: ЖАҚЫН АРАДА ЕМЕС (КӨРСЕТІЛІМ)")
	status_lbl.add_theme_font_size_override("font_size", 14)
	status_lbl.add_theme_color_override("font_color", Color("#ffb86c"))
	box.add_child(status_lbl)

	var title_lbl := Label.new()
	title_lbl.text = m._chapter2_text("Еженедельное событие: «Охота на Чёрный флот»", "Weekly Event: 'Black Fleet Hunt'", "Апталық оқиға: «Қара флотқа аңшылық»")
	title_lbl.add_theme_font_size_override("font_size", 18)
	title_lbl.add_theme_color_override("font_color", Color("#ffe49e"))
	box.add_child(title_lbl)

	var desc_lbl := Label.new()
	desc_lbl.text = m._chapter2_text(
		"Капитаны всех морей объединяются, чтобы потопить 50 000 кораблей Чёрной короны. Период проведения: 7 дней (будет запущено после включения серверов).",
		"Captains across all seas unite to sink 50,000 Black Crown vessels. Duration: 7 days (launches once live servers are enabled).",
		"Барлық теңіз капитандары Қара тәждің 50 000 кемесін батыру үшін бірігеді. Ұзақтығы: 7 күн."
	)
	desc_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc_lbl.add_theme_font_size_override("font_size", 13)
	desc_lbl.add_theme_color_override("font_color", Color("#d6e7f2"))
	box.add_child(desc_lbl)

	var prog := ProgressBar.new()
	prog.min_value = 0.0
	prog.max_value = 50000.0
	prog.value = 0.0
	prog.show_percentage = false
	prog.custom_minimum_size = Vector2(0, 14)
	box.add_child(prog)

	var goal_lbl := Label.new()
	goal_lbl.text = m._chapter2_text("Общий прогресс: 0 / 50 000 (0%) — Личный вклад: 0", "Global Progress: 0 / 50,000 (0%) — Personal: 0", "Жалпы прогресс: 0 / 50 000 (0%)")
	goal_lbl.add_theme_font_size_override("font_size", 13)
	goal_lbl.add_theme_color_override("font_color", Color("#9fd8ff"))
	box.add_child(goal_lbl)

	# 5x scaled rewards preview
	var rew_title := Label.new()
	rew_title.text = m._chapter2_text("НАГРАДЫ ЭТАПОВ (УВЕЛИЧЕНЫ В 5 РАЗ):", "MILESTONE REWARDS (5X BOOSTED):", "КЕЗЕҢ МАРАПАТТАРЫ (5 ЕСЕ АРТТЫРЫЛҒАН):")
	rew_title.add_theme_font_size_override("font_size", 15)
	rew_title.add_theme_color_override("font_color", Color("#ffe49e"))
	box.add_child(rew_title)

	var rewards := [
		m._chapter2_text("25% цели — 500 монет (было 100)", "25% Goal — 500 Coins (was 100)", "25% мақсат — 500 тиын"),
		m._chapter2_text("50% цели — 5 сундуков наград (было 1)", "50% Goal — 5 Reward Chests (was 1)", "50% мақсат — 5 сандық"),
		m._chapter2_text("75% цели — 1 500 монет (было 300)", "75% Goal — 1,500 Coins (was 300)", "75% мақсат — 1 500 тиын"),
		m._chapter2_text("100% цели — 5 000 монет и 5 жетонов экипажа (было 1 000 и 1)", "100% Goal — 5,000 Coins & 5 Crew Tokens (was 1,000 & 1)", "100% мақсат — 5 000 тиын және 5 экипаж жетоны"),
	]
	for r in rewards:
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 10)
		box.add_child(row)
		var rl := Label.new()
		rl.text = "★  " + r
		rl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		rl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		rl.add_theme_font_size_override("font_size", 13)
		rl.add_theme_color_override("font_color", Color("#e5f1f8"))
		row.add_child(rl)
		var claim_cb := func():
			m._show_notification(m._chapter2_text("Событие сообщества пока не запущено!", "Community event has not started yet!", "Қауымдастық оқиғасы әлі басталған жоқ!"))
		var claim_btn = m._create_styled_button(m._chapter2_text("НЕ СКОРО", "NOT SOON", "ЖАҚЫН АРАДА ЕМЕС"), claim_cb, false, 32.0)
		claim_btn.custom_minimum_size = Vector2(130, 32)
		row.add_child(claim_btn)

	m._add_menu_button(m._t("back"), m._show_play_section)
