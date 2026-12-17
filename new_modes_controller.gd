extends Node

const KrakenBossScript = preload("res://kraken_boss.gd")

var game: Node2D
var participant_state: Dictionary = {}
var display_state: Array = []
var match_time_left := 240.0
var match_duration := 240.0
var storm_radius := 1120.0
var storm_start_radius := 1120.0
var storm_min_radius := 180.0
var storm_damage_timer := 0.0
var state_sync_timer := 0.0
var boss_sync_timer := 0.0
var target_refresh_timer := 0.0
var shot_timestamps: Dictionary = {}
var competitive_finished := false
var hunt_finished := false
var last_captain_ring: Line2D
var hunt_boss: Node2D
var started_with_players := 0

func _process(delta: float) -> void:
	if get_tree().paused:
		return
	process_mode_update(delta)

func begin(mode_id: String) -> void:
	participant_state.clear()
	display_state.clear()
	shot_timestamps.clear()
	competitive_finished = false
	hunt_finished = false
	match_duration = 180.0 if mode_id == "last_captain" else 240.0
	match_time_left = match_duration
	storm_radius = storm_start_radius
	storm_damage_timer = 0.0
	state_sync_timer = 0.0
	boss_sync_timer = 0.0
	target_refresh_timer = 0.0
	hunt_boss = null
	if is_instance_valid(last_captain_ring):
		last_captain_ring.queue_free()
	last_captain_ring = null
	started_with_players = 0
	if mode_id in ["pvp", "last_captain"] and _is_authority():
		_ensure_roster()
		started_with_players = participant_state.size()
	if mode_id == "last_captain":
		_create_last_captain_ring()
	_publish_state(true)

func process_mode_update(delta: float) -> void:
	if not is_instance_valid(game) or not bool(game.get("game_active")):
		return
	if bool(game.get("story_mode_active")):
		return
	var mode_id := str(game.get("game_mode_id"))
	if mode_id in ["pvp", "last_captain"]:
		if _is_authority() and not competitive_finished:
			_server_competitive_tick(delta, mode_id)
		_update_last_captain_ring()
	elif mode_id == "hunt":
		if _is_authority() and not hunt_finished:
			_server_hunt_tick(delta)

func request_player_shot(origin: Vector2, direction: Vector2, damage: float) -> void:
	if not is_instance_valid(game) or str(game.get("game_mode_id")) not in ["pvp", "last_captain"]:
		return
	var aim := direction.normalized()
	if aim.length_squared() < 0.5:
		return
	var safe_damage := clampf(damage, 5.0, 80.0)
	if _is_authority():
		_resolve_player_shot(1, origin, aim, safe_damage)
	elif bool(game.get("network_mode_enabled")):
		rpc_id(1, "_rpc_request_player_shot", origin, aim, safe_damage)

@rpc("any_peer", "call_remote", "reliable")
func _rpc_request_player_shot(origin: Vector2, direction: Vector2, damage: float) -> void:
	if not _is_authority() or str(game.get("game_mode_id")) not in ["pvp", "last_captain"] or competitive_finished:
		return
	var sender_id := multiplayer.get_remote_sender_id()
	if sender_id <= 1 or not participant_state.has(sender_id):
		return
	var remote_players: Dictionary = game.get("remote_players")
	var remote_state: Dictionary = remote_players.get(sender_id, {})
	var proxy = remote_state.get("node")
	if not is_instance_valid(proxy):
		return
	# The host validates that the claimed muzzle position is close to the sender's last synced ship position.
	if proxy.global_position.distance_to(origin) > 210.0:
		return
	if not _allow_peer_burst(sender_id):
		return
	_resolve_player_shot(sender_id, origin, direction.normalized(), clampf(damage, 5.0, 80.0))

func _allow_peer_burst(peer_id: int) -> bool:
	var now_ms := Time.get_ticks_msec()
	var record = shot_timestamps.get(peer_id, {})
	if not (record is Dictionary) or now_ms - int(record.get("start_ms", 0)) > 420:
		shot_timestamps[peer_id] = {"start_ms": now_ms, "count": 1}
		return true
	var count := int(record.get("count", 0))
	if count >= 5:
		return false
	record["count"] = count + 1
	shot_timestamps[peer_id] = record
	return true

func _resolve_player_shot(shooter_id: int, origin: Vector2, direction: Vector2, damage: float) -> void:
	var mode_id := str(game.get("game_mode_id"))
	if mode_id not in ["pvp", "last_captain"] or not participant_state.has(shooter_id):
		return
	var shooter: Dictionary = participant_state[shooter_id]
	if bool(shooter.get("eliminated", false)):
		return
	var best_target := -1
	var best_projection := INF
	for raw_id in participant_state.keys():
		var target_id := int(raw_id)
		if target_id == shooter_id:
			continue
		var target: Dictionary = participant_state[target_id]
		if bool(target.get("eliminated", false)) or float(target.get("hp", 0.0)) <= 0.0 or float(target.get("invulnerability", 0.0)) > 0.0:
			continue
		var target_position := _peer_position(target_id)
		if target_position == Vector2(-99999.0, -99999.0):
			continue
		var offset := target_position - origin
		var projection := offset.dot(direction)
		if projection < 28.0 or projection > 690.0:
			continue
		var perpendicular := absf(direction.cross(offset))
		if perpendicular > 52.0:
			continue
		if projection < best_projection:
			best_projection = projection
			best_target = target_id
	if best_target > 0:
		_damage_peer(best_target, shooter_id, damage)

func _damage_peer(target_id: int, attacker_id: int, amount: float) -> void:
	if not participant_state.has(target_id):
		return
	var target: Dictionary = participant_state[target_id]
	if bool(target.get("eliminated", false)):
		return
	target["hp"] = maxf(0.0, float(target.get("hp", 100.0)) - clampf(amount, 0.0, 100.0))
	var respawn := false
	var spawn_position := Vector2.ZERO
	if float(target["hp"]) <= 0.0:
		if attacker_id > 0 and attacker_id != target_id and participant_state.has(attacker_id):
			var attacker: Dictionary = participant_state[attacker_id]
			attacker["kills"] = int(attacker.get("kills", 0)) + 1
			participant_state[attacker_id] = attacker
		var mode_id := str(game.get("game_mode_id"))
		if mode_id == "pvp":
			target["lives"] = maxi(0, int(target.get("lives", 3)) - 1)
			if int(target["lives"]) > 0:
				target["hp"] = float(target.get("max_hp", 100.0))
				target["invulnerability"] = 2.0
				respawn = true
				spawn_position = _spawn_position(target_id)
			else:
				target["eliminated"] = true
		else:
			target["lives"] = 0
			target["eliminated"] = true
	participant_state[target_id] = target
	_apply_peer_locally_or_remotely(target_id, target, respawn, spawn_position)
	_publish_state(true)
	_check_competitive_end()

func _apply_peer_locally_or_remotely(peer_id: int, state: Dictionary, respawn: bool, spawn_position: Vector2) -> void:
	var hp: float = maxf(0.0, float(state.get("hp", 0.0)))
	var max_hp: float = maxf(1.0, float(state.get("max_hp", 100.0)))
	var lives: int = maxi(0, int(state.get("lives", 0)))
	var eliminated: bool = bool(state.get("eliminated", false))
	if peer_id == 1:
		var local_player = game.get("player")
		if is_instance_valid(local_player):
			local_player.set("hp", hp)
			local_player.set("max_hp", max_hp)
			local_player.set("movement_locked", eliminated)
			if respawn:
				local_player.global_position = spawn_position
				local_player.rotation = randf_range(-PI, PI)
				local_player.set("movement_locked", false)
			game.set("player_hp", hp)
	else:
		var remote_players: Dictionary = game.get("remote_players")
		var remote_state: Dictionary = remote_players.get(peer_id, {})
		var proxy = remote_state.get("node")
		remote_state["hp"] = hp
		remote_state["max_hp"] = max_hp
		if is_instance_valid(proxy):
			proxy.set("hp", hp)
			proxy.set("max_hp", max_hp)
			if respawn:
				proxy.global_position = spawn_position
		remote_players[peer_id] = remote_state
		if bool(game.get("network_mode_enabled")):
			rpc_id(peer_id, "_rpc_update_local_peer_state", hp, max_hp, lives, eliminated, spawn_position, respawn)

@rpc("authority", "call_remote", "reliable")
func _rpc_update_local_peer_state(hp: float, max_hp: float, lives: int, eliminated: bool, spawn_position: Vector2, respawn: bool) -> void:
	if not bool(game.get("network_mode_enabled")) or bool(game.get("network_is_server")):
		return
	var local_player = game.get("player")
	if not is_instance_valid(local_player):
		return
	local_player.set("max_hp", maxf(1.0, max_hp))
	local_player.set("hp", clampf(hp, 0.0, max_hp))
	local_player.set("movement_locked", eliminated)
	if respawn:
		local_player.global_position = spawn_position
		local_player.rotation = randf_range(-PI, PI)
		local_player.set("movement_locked", false)
	game.set("player_hp", clampf(hp, 0.0, max_hp))

func _ensure_roster() -> void:
	if not _is_authority():
		return
	var connected_ids: Array[int] = [1]
	if bool(game.get("network_mode_enabled")):
		for peer_id in multiplayer.get_peers():
			connected_ids.append(int(peer_id))
	for peer_id in connected_ids:
		if participant_state.has(peer_id):
			if peer_id > 1:
				var all_remotes: Dictionary = game.get("remote_players")
				var existing_remote: Dictionary = all_remotes.get(peer_id, {})
				var existing_max: float = maxf(1.0, float(existing_remote.get("max_hp", 100.0)))
				var existing_stats: Dictionary = participant_state[peer_id]
				if float(existing_stats.get("hp", 0.0)) >= float(existing_stats.get("max_hp", 100.0)) - 0.1:
					existing_stats["max_hp"] = existing_max
					existing_stats["hp"] = existing_max
					participant_state[peer_id] = existing_stats
			continue
		var max_hp := 100.0
		if peer_id == 1:
			var local_player = game.get("player")
			if is_instance_valid(local_player):
				max_hp = maxf(1.0, float(local_player.get("max_hp")))
		else:
			var remote_players: Dictionary = game.get("remote_players")
			var remote_state: Dictionary = remote_players.get(peer_id, {})
			max_hp = maxf(1.0, float(remote_state.get("max_hp", 100.0)))
		var mode_id := str(game.get("game_mode_id"))
		participant_state[peer_id] = {
			"hp": max_hp, "max_hp": max_hp, "kills": 0,
			"lives": 3 if mode_id == "pvp" else 1,
			"eliminated": false, "spawned": false, "invulnerability": 0.0
		}
	if bool(game.get("network_mode_enabled")):
		for raw_id in participant_state.keys():
			if not connected_ids.has(int(raw_id)):
				participant_state.erase(raw_id)
	# Give every ship a separate starting point once its network proxy is available.
	for raw_id in participant_state.keys():
		var peer_id := int(raw_id)
		var spawn_stats: Dictionary = participant_state[raw_id]
		if bool(spawn_stats.get("spawned", false)):
			continue
		var spawn_position := _spawn_position(peer_id)
		if peer_id == 1:
			var my_ship: Node2D = game.get("player") as Node2D
			if is_instance_valid(my_ship):
				my_ship.global_position = spawn_position
				my_ship.rotation = randf_range(-PI, PI)
				spawn_stats["spawned"] = true
		else:
			var available_remotes: Dictionary = game.get("remote_players")
			var available_state: Dictionary = available_remotes.get(peer_id, {})
			var available_proxy = available_state.get("node")
			if is_instance_valid(available_proxy):
				spawn_stats["spawned"] = true
				_apply_peer_locally_or_remotely(peer_id, spawn_stats, true, spawn_position)
		participant_state[peer_id] = spawn_stats
	# The host remains authoritative for competitive HP; client snapshots cannot heal or revive a ship.
	var remote: Dictionary = game.get("remote_players")
	for raw_id in remote.keys():
		var pid := int(raw_id)
		if participant_state.has(pid):
			var ps: Dictionary = participant_state[pid]
			var rstate: Dictionary = remote[raw_id]
			rstate["hp"] = float(ps.get("hp", 100.0))
			rstate["max_hp"] = float(ps.get("max_hp", 100.0))
			var node = rstate.get("node")
			if is_instance_valid(node):
				node.set("hp", rstate["hp"])
			remote[raw_id] = rstate

func _peer_position(peer_id: int) -> Vector2:
	if peer_id == 1:
		var local_player = game.get("player")
		return local_player.global_position if is_instance_valid(local_player) else Vector2(-99999.0, -99999.0)
	var remote_players: Dictionary = game.get("remote_players")
	var state: Dictionary = remote_players.get(peer_id, {})
	var node = state.get("node")
	return node.global_position if is_instance_valid(node) else Vector2(-99999.0, -99999.0)

func _spawn_position(peer_id: int) -> Vector2:
	var base: Array[Vector2] = [Vector2(1440.0, 810.0), Vector2(900.0, 670.0), Vector2(1980.0, 670.0), Vector2(1440.0, 1120.0)]
	var index: int = posmod(peer_id - 1, base.size())
	return base[index] + Vector2(randf_range(-90.0, 90.0), randf_range(-70.0, 70.0))

func _server_competitive_tick(delta: float, mode_id: String) -> void:
	_ensure_roster()
	if started_with_players >= 2 and participant_state.size() == 1:
		_finish_competitive(int(participant_state.keys()[0]))
		return
	for raw_id in participant_state.keys():
		var protected_state: Dictionary = participant_state[raw_id]
		protected_state["invulnerability"] = maxf(0.0, float(protected_state.get("invulnerability", 0.0)) - delta)
		participant_state[raw_id] = protected_state
	match_time_left = maxf(0.0, match_time_left - delta)
	if mode_id == "last_captain":
		var elapsed := match_duration - match_time_left
		storm_radius = maxf(storm_min_radius, storm_start_radius - elapsed * 5.15)
		storm_damage_timer += delta
		if storm_damage_timer >= 1.0:
			storm_damage_timer = 0.0
			for raw_id in participant_state.keys():
				var peer_id := int(raw_id)
				var state: Dictionary = participant_state[peer_id]
				if bool(state.get("eliminated", false)):
					continue
				var ppos := _peer_position(peer_id)
				if ppos != Vector2(-99999.0, -99999.0) and ppos.distance_to(Vector2(1440.0, 810.0)) > storm_radius:
					_damage_peer(peer_id, -1, 8.0)
	_check_competitive_end()
	state_sync_timer += delta
	if state_sync_timer >= 0.22:
		state_sync_timer = 0.0
		_publish_state(false)
	if match_time_left <= 0.0 and not competitive_finished:
		_finish_competitive(_choose_winner(mode_id))

func _check_competitive_end() -> void:
	if competitive_finished:
		return
	var mode_id := str(game.get("game_mode_id"))
	if mode_id == "pvp":
		for state in participant_state.values():
			if int(state.get("kills", 0)) >= 7:
				_finish_competitive(_choose_winner(mode_id))
				return
		var alive_count := 0
		for state in participant_state.values():
			if not bool(state.get("eliminated", false)):
				alive_count += 1
		if participant_state.size() >= 2 and alive_count <= 1:
			_finish_competitive(_choose_winner(mode_id))
	elif mode_id == "last_captain":
		var alive_lc_count: int = 0
		for state in participant_state.values():
			if not bool(state.get("eliminated", false)):
				alive_lc_count += 1
		if participant_state.size() >= 2 and alive_lc_count <= 1:
			_finish_competitive(_choose_winner(mode_id))

func _choose_winner(mode_id: String) -> int:
	if mode_id == "last_captain":
		var alive_ids: Array[int] = []
		for raw_id in participant_state.keys():
			var state: Dictionary = participant_state[raw_id]
			if not bool(state.get("eliminated", false)):
				alive_ids.append(int(raw_id))
		if alive_ids.size() == 1:
			return alive_ids[0]
		if alive_ids.is_empty():
			return -1
	var winner_id := -1
	var best_score := -INF
	for raw_id in participant_state.keys():
		var peer_id: int = int(raw_id)
		var cand_state: Dictionary = participant_state[raw_id]
		if mode_id == "last_captain" and bool(cand_state.get("eliminated", false)):
			continue
		var value: float = float(cand_state.get("kills", 0)) * 100.0 + float(cand_state.get("lives", 0)) * 10.0 + float(cand_state.get("hp", 0.0)) / maxf(1.0, float(cand_state.get("max_hp", 100.0)))
		if value > best_score:
			best_score = value
			winner_id = peer_id
	return winner_id

func _build_rows() -> Array:
	var rows: Array = []
	var ids := participant_state.keys()
	ids.sort()
	for raw_id in ids:
		var peer_id := int(raw_id)
		var state: Dictionary = participant_state[raw_id]
		var player_name := "Капитан %d" % peer_id
		if peer_id == 1:
			player_name = str(game.get("player_nickname"))
			if player_name.strip_edges() == "":
				player_name = "Капитан 1"
		else:
			var remote: Dictionary = game.get("remote_players")
			var remote_state: Dictionary = remote.get(peer_id, {})
			player_name = str(remote_state.get("nickname", player_name))
		rows.append({
			"id": peer_id, "name": player_name,
			"kills": int(state.get("kills", 0)),
			"lives": int(state.get("lives", 0)),
			"hp": float(state.get("hp", 0.0)),
			"max_hp": float(state.get("max_hp", 100.0)),
			"eliminated": bool(state.get("eliminated", false))
		})
	return rows

func _publish_state(force: bool) -> void:
	if not _is_authority():
		return
	display_state = _build_rows()
	if bool(game.get("network_mode_enabled")) and (force or not multiplayer.get_peers().is_empty()):
		rpc("_rpc_receive_competitive_state", display_state, match_time_left, storm_radius)

@rpc("authority", "call_remote", "unreliable")
func _rpc_receive_competitive_state(rows: Array, time_left: float, safe_radius: float) -> void:
	if not bool(game.get("network_mode_enabled")) or bool(game.get("network_is_server")):
		return
	display_state = rows.duplicate(true)
	match_time_left = maxf(0.0, time_left)
	storm_radius = clampf(safe_radius, storm_min_radius, storm_start_radius)
	_update_last_captain_ring()

func get_status_text() -> String:
	var mode_id := str(game.get("game_mode_id"))
	if mode_id not in ["pvp", "last_captain"]:
		return ""
	var lang := str(game.get("language"))
	var rows: Array = display_state if not display_state.is_empty() else _build_rows()
	var local_id: int = multiplayer.get_unique_id() if bool(game.get("network_mode_enabled")) else 1
	var own_text := ""
	var kills_word := "ПОТОПЛЕНИЙ" if lang == "ru" else ("KILLS" if lang == "en" else "БАТЫРЫЛҒАН КЕМЕ")
	for row in rows:
		if int(row.get("id", -1)) == local_id:
			own_text = "%s • %d %s • %d HP" % [str(row.get("name", "CAPTAIN")), int(row.get("kills", 0)), kills_word, int(row.get("hp", 0))]
	var lines: Array[String] = []
	var title_text := "PvP" if mode_id == "pvp" else ("ПОСЛЕДНИЙ КАПИТАН" if lang == "ru" else ("LAST CAPTAIN" if lang == "en" else "СОҢҒЫ КАПИТАН"))
	lines.append("%s • %02d:%02d" % [title_text, int(match_time_left / 60.0), int(fmod(match_time_left, 60.0))])
	if own_text != "":
		lines.append(own_text)
	for row in rows:
		var status: String = ("ПОТОПЛЕН" if lang == "ru" else ("ELIMINATED" if lang == "en" else "БАТТЫ")) if bool(row.get("eliminated", false)) else ("ЖИВ" if lang == "ru" else ("ALIVE" if lang == "en" else "ТІРІ"))
		lines.append("%s: %d / %d • %s" % [str(row.get("name", "CAPTAIN")), int(row.get("kills", 0)), int(row.get("lives", 0)), status])
	return "\n".join(lines)

func _finish_competitive(winner_id: int) -> void:
	if competitive_finished:
		return
	competitive_finished = true
	var rows := _build_rows()
	if bool(game.get("network_mode_enabled")):
		rpc("_rpc_mode_match_result", str(game.get("game_mode_id")), winner_id, rows)
	_apply_match_result(str(game.get("game_mode_id")), winner_id, rows)

@rpc("authority", "call_remote", "reliable")
func _rpc_mode_match_result(mode_id: String, winner_id: int, rows: Array) -> void:
	_apply_match_result(mode_id, winner_id, rows)

func _apply_match_result(mode_id: String, winner_id: int, rows: Array) -> void:
	competitive_finished = true
	display_state = rows.duplicate(true)
	if is_instance_valid(game):
		game.call("_on_new_mode_match_finished", mode_id, winner_id, rows)

func _create_last_captain_ring() -> void:
	var layer = game.get("game_layer") if is_instance_valid(game) else null
	if not is_instance_valid(layer):
		return
	last_captain_ring = Line2D.new()
	last_captain_ring.name = "LastCaptainStormBoundary"
	last_captain_ring.width = 7.0
	last_captain_ring.default_color = Color(0.95, 0.40, 0.25, 0.82)
	last_captain_ring.z_index = 3
	var points := PackedVector2Array()
	for i in range(97):
		var angle := TAU * float(i) / 96.0
		points.append(Vector2(cos(angle), sin(angle)) * storm_start_radius)
	last_captain_ring.points = points
	last_captain_ring.position = Vector2(1440.0, 810.0)
	layer.add_child(last_captain_ring)
	_update_last_captain_ring()

func _update_last_captain_ring() -> void:
	if not is_instance_valid(last_captain_ring):
		return
	last_captain_ring.scale = Vector2.ONE * (clampf(storm_radius, storm_min_radius, storm_start_radius) / storm_start_radius)

func register_hunt_boss(boss_node: Node2D) -> void:
	hunt_boss = boss_node
	if not is_instance_valid(hunt_boss) or not _is_authority():
		return
	var participant_count := 1
	if bool(game.get("network_mode_enabled")):
		participant_count += multiplayer.get_peers().size()
	var scaled_hp := float(hunt_boss.get("max_hp")) * (1.0 + 0.65 * float(maxi(0, participant_count - 1)))
	hunt_boss.set("hp", scaled_hp)
	hunt_boss.set("max_hp", scaled_hp)

func _server_hunt_tick(delta: float) -> void:
	if not is_instance_valid(hunt_boss):
		var candidate = game.get("kraken_boss")
		if is_instance_valid(candidate) and not bool(candidate.get("network_replica")):
			hunt_boss = candidate
	if not is_instance_valid(hunt_boss):
		return
	var any_team_member_alive := false
	var local_player = game.get("player")
	if is_instance_valid(local_player) and float(local_player.get("hp")) > 0.0:
		any_team_member_alive = true
	var remote_players_for_hunt: Dictionary = game.get("remote_players")
	for remote_state in remote_players_for_hunt.values():
		if remote_state is Dictionary and float(remote_state.get("hp", 0.0)) > 0.0:
			any_team_member_alive = true
			break
	if not any_team_member_alive and bool(game.get("network_mode_enabled")):
		complete_hunt(false)
		return
	target_refresh_timer += delta
	if target_refresh_timer >= 0.65:
		target_refresh_timer = 0.0
		var best_target: Node2D = null
		var best_distance: float = INF
		if is_instance_valid(local_player) and float(local_player.get("hp")) > 0.0:
			best_target = local_player as Node2D
			best_distance = hunt_boss.global_position.distance_squared_to(best_target.global_position)
		var remote_players: Dictionary = game.get("remote_players")
		for state in remote_players.values():
			if not (state is Dictionary) or float(state.get("hp", 0.0)) <= 0.0:
				continue
			var proxy: Node2D = state.get("node") as Node2D
			if not is_instance_valid(proxy):
				continue
			var distance: float = hunt_boss.global_position.distance_squared_to(proxy.global_position)
			if distance < best_distance:
				best_distance = distance
				best_target = proxy
		if is_instance_valid(best_target):
			hunt_boss.set("player_ref", best_target)
	boss_sync_timer += delta
	if bool(game.get("network_mode_enabled")) and boss_sync_timer >= 0.12:
		boss_sync_timer = 0.0
		_broadcast_hunt_boss_state()

func _broadcast_hunt_boss_state() -> void:
	if not is_instance_valid(hunt_boss):
		return
	rpc("_rpc_sync_hunt_boss_state", hunt_boss.global_position, float(hunt_boss.get("hp")), float(hunt_boss.get("max_hp")), int(hunt_boss.get("phase")), hunt_boss.get("tentacle_alive").duplicate(), hunt_boss.get("tentacle_health").duplicate(), float(hunt_boss.get("attack_warning_timer")), hunt_boss.get("attack_warning_position"), str(hunt_boss.get("attack_kind")), int(hunt_boss.get("attacking_tentacle_index")), bool(hunt_boss.get("retreating")), float(hunt_boss.get("visual_time")))

@rpc("authority", "call_remote", "unreliable")
func _rpc_sync_hunt_boss_state(world_position: Vector2, hp: float, max_hp: float, phase: int, alive_values: Array, health_values: Array, warning_time: float, warning_position: Vector2, warning_type: String, warning_index: int, retreating: bool, synced_visual_time: float) -> void:
	if not bool(game.get("network_mode_enabled")) or bool(game.get("network_is_server")) or str(game.get("game_mode_id")) != "hunt":
		return
	if not is_instance_valid(hunt_boss):
		var local_player = game.get("player")
		if not is_instance_valid(local_player):
			return
		hunt_boss = KrakenBossScript.new()
		hunt_boss.call("setup", local_player)
		hunt_boss.set("network_replica", true)
		hunt_boss.connect("hit_requested", Callable(self, "_on_replica_boss_hit_requested"))
		var layer = game.get("game_layer")
		if not is_instance_valid(layer):
			return
		layer.add_child(hunt_boss)
		game.set("kraken_boss", hunt_boss)
		game.set("kraken_boss_spawned", true)
	if hunt_boss.has_method("apply_network_state"):
		hunt_boss.call("apply_network_state", world_position, hp, max_hp, phase, alive_values, health_values, warning_time, warning_position, warning_type, warning_index, retreating, synced_visual_time)
	game.set("kraken_defeated", hp <= 0.0 or retreating)

func _on_replica_boss_hit_requested(damage: float, tentacle_index: int) -> void:
	if bool(game.get("network_mode_enabled")) and not bool(game.get("network_is_server")):
		rpc_id(1, "_rpc_request_hunt_boss_hit", clampf(damage, 1.0, 80.0), tentacle_index)

@rpc("any_peer", "call_remote", "reliable")
func _rpc_request_hunt_boss_hit(damage: float, tentacle_index: int) -> void:
	if not _is_authority() or str(game.get("game_mode_id")) != "hunt" or hunt_finished or not is_instance_valid(hunt_boss):
		return
	var sender_id := multiplayer.get_remote_sender_id()
	if sender_id <= 1:
		return
	var remote_players: Dictionary = game.get("remote_players")
	var remote_state: Dictionary = remote_players.get(sender_id, {})
	var proxy = remote_state.get("node")
	if not is_instance_valid(proxy) or float(remote_state.get("hp", 0.0)) <= 0.0:
		return
	if proxy.global_position.distance_to(hunt_boss.global_position) > 920.0:
		return
	if not _allow_peer_burst(sender_id):
		return
	var safe_damage := clampf(damage, 1.0, 80.0)
	if tentacle_index >= 0:
		hunt_boss.call("take_tentacle_hit", clampi(tentacle_index, 0, 7), safe_damage)
	else:
		hunt_boss.call("take_hit", safe_damage)

func complete_hunt(success: bool = true) -> void:
	if hunt_finished:
		return
	hunt_finished = true
	if bool(game.get("network_mode_enabled")) and _is_authority():
		rpc("_rpc_hunt_result", success)
	_apply_hunt_result(success)

@rpc("authority", "call_remote", "reliable")
func _rpc_hunt_result(success: bool) -> void:
	_apply_hunt_result(success)

func _apply_hunt_result(success: bool) -> void:
	hunt_finished = true
	if is_instance_valid(game):
		game.call("_on_new_mode_match_finished", "hunt", 0 if success else -1, [])

func _is_authority() -> bool:
	return not bool(game.get("network_mode_enabled")) or bool(game.get("network_is_server"))
