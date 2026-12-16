extends Node
class_name NetManager

signal connection_state_changed(state: String, detail: String)
signal auth_succeeded(account_info: Dictionary)
signal auth_failed(error_code: String)
signal room_updated(room_data: Dictionary)
signal room_error(error_code: String)
signal rooms_listed(rooms: Array)
signal state_snapshot_received(payload: Dictionary)
signal remote_event_received(event_type: String, data: Dictionary)
signal friend_invite_received(invite: Dictionary)

const NET_CONFIG_PATH := "user://pirate_sea_net_config.cfg"
const MAX_ROOM_PLAYERS := 4

var server_host := ""
var server_port := 7350
var use_ssl := false
var client_key := "" # Loaded from config; never ship secret server keys in game files

var auth_token := ""
var refresh_token := ""
var account_id := ""
var account_email := ""
var account_username := "Капитан"
var is_logged_in := false
var connection_state := "offline" # offline, connecting, connected, reconnecting

var current_room: Dictionary = {}
var room_members: Array[Dictionary] = []
var is_room_leader := false
var in_match := false
var reconnect_attempts := 0
var _reconnect_timer := 0.0
var _sync_accumulator := 0.0

var _ws: WebSocketPeer = null
var _http_req: HTTPRequest = null
var _pending_action := ""

func _ready() -> void:
	_http_req = HTTPRequest.new()
	add_child(_http_req)
	_http_req.request_completed.connect(_on_http_completed)
	load_net_config()

func _process(delta: float) -> void:
	if _ws != null:
		_ws.poll()
		var st := _ws.get_ready_state()
		if st == WebSocketPeer.STATE_OPEN:
			if connection_state != "connected":
				connection_state = "connected"
				reconnect_attempts = 0
				connection_state_changed.emit("connected", "")
			while _ws.get_available_packet_count() > 0:
				var pkt := _ws.get_packet().get_string_from_utf8()
				_handle_ws_packet(pkt)
		elif st == WebSocketPeer.STATE_CLOSED:
			if connection_state == "connected" or connection_state == "connecting":
				connection_state = "reconnecting"
				connection_state_changed.emit("reconnecting", "connection_lost")
				_reconnect_timer = 2.0
			_ws = null
	elif connection_state == "reconnecting":
		_reconnect_timer -= delta
		if _reconnect_timer <= 0.0:
			reconnect_attempts += 1
			if reconnect_attempts <= 5 and is_configured():
				connect_realtime()
			else:
				connection_state = "offline"
				connection_state_changed.emit("offline", "server_unavailable")

func is_configured() -> bool:
	return server_host.strip_edges() != "" and client_key.strip_edges() != ""

func load_net_config() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(NET_CONFIG_PATH) == OK:
		server_host = str(cfg.get_value("nakama", "host", ""))
		server_port = int(cfg.get_value("nakama", "port", 7350))
		use_ssl = bool(cfg.get_value("nakama", "ssl", false))
		client_key = str(cfg.get_value("nakama", "client_key", ""))
		auth_token = str(cfg.get_value("session", "token", ""))
		account_id = str(cfg.get_value("session", "account_id", ""))
		account_email = str(cfg.get_value("session", "email", ""))
		account_username = str(cfg.get_value("session", "username", "Капитан"))
		is_logged_in = auth_token != "" and account_id != ""

func save_net_config() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("nakama", "host", server_host)
	cfg.set_value("nakama", "port", server_port)
	cfg.set_value("nakama", "ssl", use_ssl)
	cfg.set_value("nakama", "client_key", client_key)
	cfg.set_value("session", "token", auth_token)
	cfg.set_value("session", "account_id", account_id)
	cfg.set_value("session", "email", account_email)
	cfg.set_value("session", "username", account_username)
	cfg.save(NET_CONFIG_PATH)

func set_server_endpoint(host: String, port: int, ssl: bool, key: String) -> void:
	server_host = host.strip_edges()
	server_port = clampi(port, 1, 65535)
	use_ssl = ssl
	client_key = key.strip_edges()
	save_net_config()

func _base_http_url() -> String:
	var scheme := "https" if use_ssl else "http"
	return "%s://%s:%d" % [scheme, server_host, server_port]

func _base_ws_url() -> String:
	var scheme := "wss" if use_ssl else "ws"
	return "%s://%s:%d/ws?token=%s" % [scheme, server_host, server_port, auth_token.uri_encode()]

func register_account(email: String, password: String, username: String) -> void:
	var clean_email := email.strip_edges()
	var clean_user := username.strip_edges()
	if clean_email == "" or not ("@" in clean_email) or password.length() < 6 or clean_user == "":
		auth_failed.emit("invalid_credentials")
		return
	if not is_configured():
		auth_failed.emit("server_unavailable")
		return
	_pending_action = "auth_register"
	var url := _base_http_url() + "/v2/account/authenticate/email?create=true&username=" + clean_user.uri_encode()
	var basic := Marshalls.utf8_to_base64(client_key + ":")
	var headers := ["Authorization: Basic " + basic, "Content-Type: application/json"]
	var body := JSON.stringify({"email": clean_email, "password": password})
	account_email = clean_email
	account_username = clean_user
	var err := _http_req.request(url, headers, HTTPClient.METHOD_POST, body)
	if err != OK:
		auth_failed.emit("server_unavailable")

func login_account(email: String, password: String) -> void:
	var clean_email := email.strip_edges()
	if clean_email == "" or password == "":
		auth_failed.emit("invalid_credentials")
		return
	if not is_configured():
		auth_failed.emit("server_unavailable")
		return
	_pending_action = "auth_login"
	var url := _base_http_url() + "/v2/account/authenticate/email?create=false"
	var basic := Marshalls.utf8_to_base64(client_key + ":")
	var headers := ["Authorization: Basic " + basic, "Content-Type: application/json"]
	var body := JSON.stringify({"email": clean_email, "password": password})
	account_email = clean_email
	var err := _http_req.request(url, headers, HTTPClient.METHOD_POST, body)
	if err != OK:
		auth_failed.emit("server_unavailable")

func logout_account() -> void:
	leave_room()
	auth_token = ""
	refresh_token = ""
	account_id = ""
	is_logged_in = false
	if _ws != null:
		_ws.close()
		_ws = null
	connection_state = "offline"
	save_net_config()
	connection_state_changed.emit("offline", "logged_out")

func request_password_recovery(email: String) -> void:
	if email.strip_edges() == "" or not ("@" in email):
		auth_failed.emit("invalid_credentials")
		return
	if not is_configured():
		auth_failed.emit("server_unavailable")
		return
	# Handled via Nakama custom RPC or Supabase Auth password reset
	_pending_action = "password_reset"
	var url := _base_http_url() + "/v2/rpc/pirate_password_reset"
	var basic := Marshalls.utf8_to_base64(client_key + ":")
	var headers := ["Authorization: Basic " + basic, "Content-Type: application/json"]
	_http_req.request(url, headers, HTTPClient.METHOD_POST, JSON.stringify({"email": email.strip_edges()}))

func connect_realtime() -> void:
	if not is_configured() or auth_token == "":
		connection_state = "offline"
		connection_state_changed.emit("offline", "server_unavailable")
		return
	connection_state = "connecting"
	connection_state_changed.emit("connecting", "")
	_ws = WebSocketPeer.new()
	var err := _ws.connect_to_url(_base_ws_url())
	if err != OK:
		_ws = null
		connection_state = "offline"
		connection_state_changed.emit("offline", "server_unavailable")

func create_room(mode_id: String, max_players: int, nick: String, avatar_id: int, frame_id: String, ship_id: String) -> void:
	if not is_configured():
		room_error.emit("server_unavailable")
		return
	var code := _generate_room_code()
	current_room = {
		"code": code,
		"mode": mode_id,
		"max_players": clampi(max_players, 2, MAX_ROOM_PLAYERS),
		"leader_id": account_id if account_id != "" else "local_host",
		"state": "lobby"
	}
	is_room_leader = true
	room_members = [{
		"id": current_room["leader_id"],
		"nickname": nick,
		"avatar_id": avatar_id,
		"frame_id": frame_id,
		"ship_id": ship_id,
		"ready": true
	}]
	_send_ws_rpc("pirate_create_room", current_room)
	room_updated.emit(current_room)

func join_room_by_code(code: String, nick: String, avatar_id: int, frame_id: String, ship_id: String) -> void:
	var clean := code.strip_edges().to_upper()
	if clean.length() < 4:
		room_error.emit("invalid_code")
		return
	if not is_configured():
		room_error.emit("server_unavailable")
		return
	_send_ws_rpc("pirate_join_room", {
		"code": clean,
		"nickname": nick,
		"avatar_id": avatar_id,
		"frame_id": frame_id,
		"ship_id": ship_id
	})

func find_available_rooms() -> void:
	if not is_configured():
		room_error.emit("server_unavailable")
		rooms_listed.emit([])
		return
	_send_ws_rpc("pirate_list_rooms", {})

func leave_room() -> void:
	if not current_room.is_empty():
		_send_ws_rpc("pirate_leave_room", {"code": current_room.get("code", "")})
	current_room.clear()
	room_members.clear()
	is_room_leader = false
	in_match = false
	room_updated.emit({})

func start_room_match() -> void:
	if current_room.is_empty() or not is_room_leader:
		return
	current_room["state"] = "playing"
	in_match = true
	_send_ws_rpc("pirate_start_match", {"code": current_room.get("code", ""), "mode": current_room.get("mode", "story_coop")})
	room_updated.emit(current_room)

func send_player_state(pos: Vector2, rot: float, vel: Vector2, hp: float, max_hp: float) -> void:
	if not in_match or _ws == null or _ws.get_ready_state() != WebSocketPeer.STATE_OPEN:
		return
	_send_ws_match_data(1, {
		"id": account_id,
		"x": snappedf(pos.x, 0.5),
		"y": snappedf(pos.y, 0.5),
		"r": snappedf(rot, 0.01),
		"vx": snappedf(vel.x, 1.0),
		"vy": snappedf(vel.y, 1.0),
		"hp": int(hp),
		"mhp": int(max_hp)
	})

func send_shot_event(origin: Vector2, dir: Vector2, dmg: float, shell_kind: String) -> void:
	if not in_match:
		return
	_send_ws_match_data(2, {
		"id": account_id,
		"ox": snappedf(origin.x, 0.5),
		"oy": snappedf(origin.y, 0.5),
		"dx": snappedf(dir.x, 0.01),
		"dy": snappedf(dir.y, 0.01),
		"dmg": dmg,
		"kind": shell_kind
	})

func send_enemy_damage(enemy_net_id: String, dmg: float, new_hp: float, killed: bool) -> void:
	if not in_match:
		return
	_send_ws_match_data(3, {
		"eid": enemy_net_id,
		"dmg": dmg,
		"hp": new_hp,
		"killed": killed,
		"by": account_id
	})

func send_boss_sync(boss_id: String, hp: float, max_hp: float, phase: int, pos: Vector2) -> void:
	if not in_match:
		return
	_send_ws_match_data(4, {
		"bid": boss_id,
		"hp": hp,
		"mhp": max_hp,
		"phase": phase,
		"x": snappedf(pos.x, 0.5),
		"y": snappedf(pos.y, 0.5)
	})

func send_convoy_sync(convoy_id: String, hp: float, pos: Vector2) -> void:
	if not in_match:
		return
	_send_ws_match_data(5, {
		"cid": convoy_id,
		"hp": hp,
		"x": snappedf(pos.x, 0.5),
		"y": snappedf(pos.y, 0.5)
	})

func report_authoritative_kill(enemy_kind: String, mission_id: int) -> void:
	if not is_logged_in or not is_configured():
		return
	_send_ws_rpc("pirate_verify_kill", {"enemy": enemy_kind, "mission": mission_id})

func _generate_room_code() -> String:
	var chars := "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
	var out := ""
	for i in range(6):
		out += chars[randi() % chars.length()]
	return out

func _send_ws_rpc(rpc_id: String, payload: Dictionary) -> void:
	if _ws == null or _ws.get_ready_state() != WebSocketPeer.STATE_OPEN:
		return
	_ws.send_text(JSON.stringify({"rpc": {"id": rpc_id, "payload": JSON.stringify(payload)}}))

func _send_ws_match_data(op_code: int, payload: Dictionary) -> void:
	if _ws == null or _ws.get_ready_state() != WebSocketPeer.STATE_OPEN:
		return
	var b64 := Marshalls.utf8_to_base64(JSON.stringify(payload))
	_ws.send_text(JSON.stringify({"match_data_send": {"match_id": current_room.get("match_id", ""), "op_code": op_code, "data": b64}}))

func _handle_ws_packet(raw: String) -> void:
	var parsed = JSON.parse_string(raw)
	if not (parsed is Dictionary):
		return
	if parsed.has("error"):
		var msg := str(parsed["error"].get("message", "server_unavailable"))
		room_error.emit(msg)
		return
	if parsed.has("match_data"):
		var md: Dictionary = parsed["match_data"]
		var op := int(md.get("op_code", 0))
		var decoded_str := Marshalls.base64_to_utf8(str(md.get("data", "")))
		var data = JSON.parse_string(decoded_str)
		if data is Dictionary:
			if op == 1:
				state_snapshot_received.emit(data)
			else:
				remote_event_received.emit("op_%d" % op, data)

func _on_http_completed(_result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	var text := body.get_string_from_utf8()
	var parsed = JSON.parse_string(text)
	if response_code >= 200 and response_code < 300 and parsed is Dictionary:
		if _pending_action in ["auth_register", "auth_login"]:
			auth_token = str(parsed.get("token", ""))
			refresh_token = str(parsed.get("refresh_token", ""))
			# Decode sub/uid from JWT payload if present
			var parts := auth_token.split(".")
			if parts.size() >= 2:
				var pad := parts[1] + "==".substr(0, (4 - parts[1].length() % 4) % 4)
				var jwt_json = JSON.parse_string(Marshalls.base64_to_utf8(pad))
				if jwt_json is Dictionary:
					account_id = str(jwt_json.get("uid", account_id))
			is_logged_in = auth_token != ""
			save_net_config()
			auth_succeeded.emit({"account_id": account_id, "email": account_email, "username": account_username})
			connect_realtime()
	else:
		if _pending_action in ["auth_register", "auth_login"]:
			var err_code := "server_unavailable" if response_code == 0 else "invalid_credentials"
			auth_failed.emit(err_code)
	_pending_action = ""
