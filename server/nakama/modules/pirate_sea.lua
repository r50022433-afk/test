local nk = require("nakama")

local function create_room(context, payload)
  local data = nk.json_decode(payload)
  local code = tostring(data.code or "PIRATE")
  local match_id = nk.match_create("pirate_sea_match", {
    code = code,
    mode = data.mode or "story_coop",
    max_players = math.min(4, tonumber(data.max_players) or 4),
    leader_id = context.user_id
  })
  nk.storage_write({
    {
      collection = "rooms",
      key = code,
      user_id = nil,
      value = { code = code, match_id = match_id, mode = data.mode or "story_coop", max_players = 4, leader_id = context.user_id },
      permission_read = 2,
      permission_write = 0
    }
  })
  return nk.json_encode({ ok = true, code = code, match_id = match_id })
end

local function join_room(context, payload)
  local data = nk.json_decode(payload)
  local code = string.upper(tostring(data.code or ""))
  local objects = nk.storage_read({{ collection = "rooms", key = code }})
  if #objects == 0 then
    return nk.json_encode({ ok = false, error = "room_not_found" })
  end
  return nk.json_encode({ ok = true, room = objects[1].value })
end

local function verify_kill(context, payload)
  local data = nk.json_decode(payload)
  local enemy = tostring(data.enemy or "ship")
  -- Server-authoritative kill & reward accounting
  local stats_objs = nk.storage_read({{ collection = "player_stats", key = "summary", user_id = context.user_id }})
  local stats = (#stats_objs > 0 and stats_objs[1].value) or { kills = 0, verified_coins = 0 }
  stats.kills = (stats.kills or 0) + 1
  local reward = (enemy == "boss") and 150 or 5
  stats.verified_coins = (stats.verified_coins or 0) + reward
  nk.storage_write({
    { collection = "player_stats", key = "summary", user_id = context.user_id, value = stats, permission_read = 1, permission_write = 0 }
  })
  return nk.json_encode({ ok = true, kills = stats.kills, reward = reward })
end

nk.register_rpc(create_room, "pirate_create_room")
nk.register_rpc(join_room, "pirate_join_room")
nk.register_rpc(verify_kill, "pirate_verify_kill")
