extends Node
class_name SupabaseClient

signal query_completed(table_name: String, data: Variant)
signal query_failed(table_name: String, error_msg: String)

const NET_CONFIG_PATH := "user://pirate_sea_net_config.cfg"

var project_url := ""
var anon_key := ""
var _http: HTTPRequest = null
var _active_table := ""

func _ready() -> void:
	_http = HTTPRequest.new()
	add_child(_http)
	_http.request_completed.connect(_on_request_completed)
	load_config()

func load_config() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(NET_CONFIG_PATH) == OK:
		project_url = str(cfg.get_value("supabase", "url", "")).strip_edges()
		anon_key = str(cfg.get_value("supabase", "anon_key", "")).strip_edges()

func save_config(url: String, key: String) -> void:
	project_url = url.strip_edges().trim_suffix("/")
	anon_key = key.strip_edges()
	var cfg := ConfigFile.new()
	cfg.load(NET_CONFIG_PATH)
	cfg.set_value("supabase", "url", project_url)
	cfg.set_value("supabase", "anon_key", anon_key)
	cfg.save(NET_CONFIG_PATH)

func is_configured() -> bool:
	return project_url != "" and anon_key != ""

func _headers(user_jwt: String = "") -> PackedStringArray:
	var bearer := user_jwt if user_jwt != "" else anon_key
	return PackedStringArray([
		"apikey: " + anon_key,
		"Authorization: Bearer " + bearer,
		"Content-Type: application/json",
		"Prefer: return=representation"
	])

func upsert_player_profile(player_id: String, nickname: String, stats: Dictionary, achievements: Dictionary, user_jwt: String = "") -> void:
	if not is_configured():
		query_failed.emit("Players", "not_configured")
		return
	_active_table = "Players"
	var url := project_url + "/rest/v1/Players?on_conflict=id"
	var payload := {
		"id": player_id,
		"nickname": nickname,
		"stats": stats,
		"achievements": achievements
	}
	_http.request(url, _headers(user_jwt), HTTPClient.METHOD_POST, JSON.stringify(payload))

func fetch_leaderboard(period: String = "weekly", limit: int = 20) -> void:
	if not is_configured():
		query_failed.emit("Leaderboards", "not_configured")
		return
	_active_table = "Leaderboards"
	var url := "%s/rest/v1/Leaderboards?period=eq.%s&order=score.desc&limit=%d" % [project_url, period.uri_encode(), limit]
	_http.request(url, _headers(), HTTPClient.METHOD_GET)

func fetch_world_state() -> void:
	if not is_configured():
		query_failed.emit("WorldState", "not_configured")
		return
	_active_table = "WorldState"
	var url := "%s/rest/v1/WorldState?select=*" % project_url
	_http.request(url, _headers(), HTTPClient.METHOD_GET)

func fetch_event_archive() -> void:
	if not is_configured():
		query_failed.emit("EventArchive", "not_configured")
		return
	_active_table = "EventArchive"
	var url := "%s/rest/v1/EventArchive?order=ended_at.desc&limit=20" % project_url
	_http.request(url, _headers(), HTTPClient.METHOD_GET)

func _on_request_completed(_result: int, code: int, _headers_out: PackedStringArray, body: PackedByteArray) -> void:
	var text := body.get_string_from_utf8()
	var parsed = JSON.parse_string(text)
	if code >= 200 and code < 300:
		query_completed.emit(_active_table, parsed)
	else:
		query_failed.emit(_active_table, "HTTP %d" % code)
	_active_table = ""
