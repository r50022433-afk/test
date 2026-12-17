extends Node2D

const PlayerScript = preload("res://player.gd")
const TreasureScript = preload("res://treasure.gd")
const PowerupScript = preload("res://powerup.gd")
const SparkleScript = preload("res://sparkle.gd")
const EnemyScript = preload("res://enemy.gd")
const ConvoyShipScript = preload("res://convoy_ship.gd")
const KrakenBossScript = preload("res://kraken_boss.gd")
const IronKingBossScript = preload("res://iron_king_boss.gd")
const SeaEffectScript = preload("res://sea_effect.gd")
const ShorelineFxScript = preload("res://shoreline_fx.gd")
const MapDecorScript = preload("res://map_decor.gd")
const MenuFxScript = preload("res://menu_fx.gd")
const LivingOceanScript = preload("res://living_ocean.gd")
const WhirlpoolEventScript = preload("res://whirlpool_event.gd")
const GoldenBarrelScript = preload("res://golden_barrel.gd")
const AchievementToastScript = preload("res://achievement_toast.gd")
const NewModesControllerScript = preload("res://new_modes_controller.gd")
const TouchScrollScript = preload("res://touch_scroll.gd")
const VirtualJoystickScript = preload("res://virtual_joystick.gd")
const ScreenFxScript = preload("res://screen_fx.gd")
const CannonballScript = preload("res://cannonball.gd")
const EnemyCannonballScript = preload("res://enemy_cannonball.gd")
const OCEAN_TEXTURE: Texture2D = preload("res://textures/ocean_tile.png")
const ISLAND_A: Texture2D = preload("res://textures/island_tropical.png")
const ISLAND_B: Texture2D = preload("res://textures/island_rocky.png")
const ISLAND_C: Texture2D = preload("res://textures/island_palm.png")
const STORY_ISLAND: Texture2D = preload("res://textures/story_island.png")
const SECRET_COVE: Texture2D = preload("res://textures/secret_cove.png")
const SECRET_COVE_POSITION := Vector2(300.0, 210.0)
const PIER_TEXTURE: Texture2D = preload("res://textures/pier.png")
const STORY_START_PIER_TEXTURE: Texture2D = preload("res://textures/story_start_pier.png")
const MENU_BACKGROUND: Texture2D = preload("res://textures/menu_background.png")
const BTN_TEX_NORMAL: Texture2D = preload("res://textures/ui_btn_normal.png")
const BTN_TEX_HOVER: Texture2D = preload("res://textures/ui_btn_hover.png")
const BTN_TEX_PRESSED: Texture2D = preload("res://textures/ui_btn_pressed.png")
const BTN_TEX_PRI_NORMAL: Texture2D = preload("res://textures/ui_btn_primary_normal.png")
const BTN_TEX_PRI_HOVER: Texture2D = preload("res://textures/ui_btn_primary_hover.png")
const BTN_TEX_PRI_PRESSED: Texture2D = preload("res://textures/ui_btn_primary_pressed.png")
const MENU_MUSIC: AudioStream = preload("res://audio/menu_theme.ogg")
const SEA_MUSIC: AudioStream = preload("res://audio/sea_theme.ogg")
const SAVE_PATH := "user://pirate_sea_alpha05_save.cfg"
const SAVE_BACKUP_PATH := "user://pirate_sea_pre_024_backup.cfg"
const SAVE_FORMAT_VERSION := "0.24.0"
const MerchantScript = preload("res://merchant.gd")
const SeaMineScript = preload("res://sea_mine.gd")
const WreckScript = preload("res://wreck.gd")
const Chapter2SetpieceScript = preload("res://chapter2_setpiece.gd")
const StoryMarkerScript = preload("res://story_marker.gd")
const NicholasDeckScript = preload("res://nicholas_deck.gd")
const Chapter3Data = preload("res://chapter3_data.gd")
const ProfileData = preload("res://profile_data.gd")
const UI036 = preload("res://ui_036.gd")
const NetManagerScript = preload("res://net_manager.gd")
const SupabaseClientScript = preload("res://supabase_client.gd")
const MartinDeckScript = preload("res://martin_deck.gd")
const IronKingV2BossScript = preload("res://iron_king_v2_boss.gd")
const OverlordBossScript = preload("res://overlord_boss.gd")
const CH3_STORY_MUSIC: AudioStream = preload("res://audio/ch3_story.ogg")
const CH3_BATTLE_MUSIC: AudioStream = preload("res://audio/ch3_battle.ogg")
const CH3_IK2_MUSIC: AudioStream = preload("res://audio/ch3_iron_king_v2.ogg")
const CH3_OVERLORD_MUSIC: AudioStream = preload("res://audio/ch3_overlord.ogg")
const BP_DOUBLE_CANNON_TEX: Texture2D = preload("res://textures/blueprints/bp_double_cannon.png")
const BP_RICOCHET_TEX: Texture2D = preload("res://textures/blueprints/bp_ricochet.png")
const BP_AUTO_REPAIR_TEX: Texture2D = preload("res://textures/blueprints/bp_auto_repair.png")
const BP_LOCKED_TEX: Texture2D = preload("res://textures/blueprints/bp_locked.png")
const UPGRADE_KEYS := ["hull", "cannons", "sails", "reload", "armor"]
const UPGRADE_NAMES := {"hull":"Укреплённый корпус", "cannons":"Улучшенные пушки", "sails":"Быстрые паруса", "reload":"Быстрая перезарядка", "armor":"Броня"}
const UPGRADE_COSTS := {"hull":500, "cannons":600, "sails":400, "reload":700, "armor":800}
const CH2_UPGRADE_KEYS := ["hull", "cannons", "sails", "reload", "maneuverability"]
const CH2_UPGRADE_NAMES := {"hull":"Корпус", "cannons":"Пушки", "sails":"Паруса", "reload":"Перезарядка", "maneuverability":"Манёвренность"}
const CH2_UPGRADE_BASE_COSTS := {"hull":500, "cannons":600, "sails":400, "reload":700, "maneuverability":500}
const CH2_UPGRADE_PER_LEVEL := {"hull":26, "cannons":5, "sails":5, "reload":5, "maneuverability":5}
const UI_FONT: FontFile = preload("res://fonts/DejaVuSans.ttf")
const RESOLUTION_OPTIONS := ["960x540", "1280x720", "1600x900", "1920x1080"]
const ALMANAC_SHIP_TEXTURES := {
	"res://textures/ships/player_ship.png": preload("res://textures/ships/player_ship.png"),
	"res://textures/ships/ally_corsair.png": preload("res://textures/ships/ally_corsair.png"),
	"res://textures/ships/ally_ironclad.png": preload("res://textures/ships/ally_ironclad.png"),
	"res://textures/ships/ally_stormcaller.png": preload("res://textures/ships/ally_stormcaller.png"),
	"res://textures/ships/ally_sunforged.png": preload("res://textures/ships/ally_sunforged.png"),
	"res://textures/ships/ally_phantom.png": preload("res://textures/ships/ally_phantom.png"),
	"res://textures/ships/enemy_0.png": preload("res://textures/ships/enemy_0.png"),
	"res://textures/ships/enemy_1.png": preload("res://textures/ships/enemy_1.png"),
	"res://textures/ships/enemy_2.png": preload("res://textures/ships/enemy_2.png"),
	"res://textures/ships/enemy_3.png": preload("res://textures/ships/enemy_3.png"),
	"res://textures/ships/enemy_4.png": preload("res://textures/ships/enemy_4.png"),
	"res://textures/ships/enemy_5.png": preload("res://textures/ships/enemy_5.png"),
	"res://textures/ships/enemy_6.png": preload("res://textures/ships/enemy_6.png"),
	"res://textures/ships/enemy_7.png": preload("res://textures/ships/enemy_7.png"),
	"res://textures/ships/enemy_8.png": preload("res://textures/ships/enemy_8.png"),
	"res://textures/ships/enemy_9.png": preload("res://textures/ships/enemy_9.png"),
	"res://textures/ships/enemy_10.png": preload("res://textures/ships/enemy_10.png"),
	"res://textures/ships/enemy_11.png": preload("res://textures/ships/enemy_11.png"),
	"res://textures/ships/enemy_12.png": preload("res://textures/ships/enemy_12.png"),
	"res://textures/ships/enemy_13.png": preload("res://textures/ships/enemy_13.png"),
	"res://textures/ships/enemy_14.png": preload("res://textures/ships/enemy_14.png"),
	"res://textures/ships/enemy_crimson_executioner.png": preload("res://textures/ships/enemy_crimson_executioner.png")
}

const TEXT := {
	"en": {
		"play":"PLAY", "achievements":"ACHIEVEMENTS", "settings":"SETTINGS", "exit":"EXIT",
		"language":"LANGUAGE", "back":"BACK", "english":"ENGLISH", "russian":"RUSSIAN",
		"treasures":"Treasures", "kills":"Kills", "record":"Best", "voyage":"VOYAGE", "wave":"WAVE", "resolution":"SCREEN RESOLUTION", "fps_limit":"FPS LIMIT",
		"controls":"WASD — sail | mouse — aim | SPACE/LMB — fire | E — trade | ESC — pause",
		"first":"First Victory — sink 1 enemy ship", "five":"Sea Hunter — sink 5 enemy ships", "ten":"Fleet Breaker — sink 10 enemy ships",
		"sink_100":"Harbor Raider — sink 100 ships", "sink_250":"Fleet Commander — sink 250 ships", "sink_500":"Sea Conqueror — sink 500 ships", "sink_1000":"Legend of the Deep — sink 1,000 ships",
		"wave_1":"First Wave — survive 1 wave", "wave_5":"Wave Rider — survive 5 waves", "wave_10":"Storm Captain — survive 10 waves", "wave_25":"Wave Master — survive 25 waves", "wave_50":"Immortal Corsair — survive 50 waves", "wave_100":"Lord of the Abyss — survive 100 waves", "wave_250":"Ocean Sovereign — survive 250 waves", "wave_500":"Eternal Captain — survive 500 waves", "max_ship_upgrades":"Absolute Ship — max out all ship upgrades", "all_crew_collected":"Absolute Crew — collect the entire crew", "story_first_mission":"Start of the Voyage — complete Story Level 1", "story_chapter1_level10":"Scourge of the Deep — complete Chapter 1 Level 10", "story_chapter1_complete":"This Is Only the Beginning — complete Story Chapter 1",
		"unlocked":"UNLOCKED", "locked":"LOCKED", "best_score":"PERSONAL RECORD",
		"sound":"SOUND EFFECTS", "music":"MUSIC", "on":"ON", "off":"OFF",
		"tagline":"SAIL BEYOND THE HORIZON", "found":"TREASURE DISCOVERED!",
		"ukrainian":"UKRAINIAN", "belarusian":"BELARUSIAN", "kazakh":"KAZAKH",
		"first_powerup":"First Boost — pick up your first power-up", "all_powerups":"Power Collector — collect all 8 regular boost types", "new_fleet":"New Fleet — sink an armored ship, scout and battleship", "sea_events":"Sea Explorer — experience all 4 sea events", "secret_cove":"Hidden Cove — discover the secret cave island",
		"boosts":"ACTIVE BOOSTS", "boost_wind":"Wind", "boost_magnet":"Treasure Magnet", "boost_lucky":"Lucky Charm", "boost_chest":"Chest speed", "boost_double_cannon":"Double Cannon", "boost_big_shells":"Big Cannonballs", "boost_double_coins":"Double Coins", "boost_triple_cannon":"Triple Shot", "boost_invincibility":"Invincibility", "boost_core":"Powerful Core", "wind_direction":"WIND DIRECTION",
		"anti_first":"Rough Seas — collect your first hindrance", "anti_all":"Storm Survivor — collect all 4 hindrances",
		"anti_anchor":"Heavy Anchor", "anti_headwind":"Headwind", "anti_fog":"Sea Fog", "hindrances":"ACTIVE HINDRANCES", "effects":"ACTIVE EFFECTS",
		"language_name":"English", "chest_menu":"CHESTS", "chest_tier_common":"COMMON", "chest_tier_uncommon":"UNCOMMON", "chest_tier_rare":"RARE", "chest_tier_epic":"EPIC", "chest_tier_legendary":"LEGENDARY", "chest_tier_special":"SPECIAL", "chest_preview_bag":"Coin pouch", "chest_preview_purse":"Sailor's purse", "chest_preview_trade":"Trade supplies", "chest_preview_captain":"Captain's chest", "chest_preview_gold":"Golden treasure", "chest_preview_upgrade":"Upgrade voucher", "chests_title":"CAPTAIN'S CHESTS", "kraken_trophies":"Kraken trophies", "kraken_objective":"FINAL BOSS: KRAKEN • DESTROY ITS TENTACLES AND ATTACK THE BODY!", "kraken_waiting":"FLEET SUNK. SOMETHING IS RISING FROM THE DEEP...", "kraken_emerges":"THE KRAKEN AWAKENS! THUNDER SHAKES THE REEFS!", "kraken_retreats":"THE KRAKEN RETREATS INTO THE DEEP! +250 COINS • KRAKEN TROPHY EARNED", "kraken_health":"KRAKEN • PHASE %d • %d / %d HP", "kraken_achievement":"DEPTHS CONQUEROR", "convoy_status_title":"MERCHANT CONVOY", "convoy_status_lost":"LOST", "convoy_status_arrived":"DELIVERED", "convoy_courier":"FAST COURIER", "convoy_barge":"MERCHANT BARGE", "convoy_galleon":"CARGO GALLEON", "convoy_repair_instruction":"R — repair nearby (+180 HP)", "chests_balance":"Your coins: %d", "chests_price":"Price per chest: %d coins", "chests_select":"Choose 1, 3, 5 or 10 chests. All reels spin together; each result is revealed separately.", "chests_rewards":"Drop odds: 84% — exactly 100 coins, 10% — crew member, 4% — new ship, 1% — Wave Lord, 1% — ship upgrade. The common coin reward is always 100.", "chests_opened":"Chests opened: %d", "chests_open_one":"OPEN %d CHEST — %d COINS", "chests_open_many":"OPEN %d CHESTS — %d COINS", "chests_no_coins":"NOT ENOUGH COINS. NEED %d • HAVE %d", "chests_spinning":"OPENING %d CHEST(S)...", "chest_roll_box":"CHEST %02d • SPIN: %s", "chest_upgrade":"UPGRADE VOUCHER — %s +1 LEVEL", "chest_coins":"+%d COINS", "chest_result":"CHEST %02d • %s • %s", "chests_summary":"DONE! Spent: %d • Coins won: %d • Balance: %d", "chests_upgrades":"UPGRADES", "kraken_slayer":"Kraken Slayer — survive the Kraken and force it back into the deep", "shop":"SHIPYARD", "stats":"STATISTICS & RECORDS", "coins":"Coins", "buy":"UPGRADE", "max_level":"MAX LEVEL", "runs":"Voyages", "total_kills":"Total ships sunk", "total_chests":"Chests found", "playtime":"Time at sea", "best_wave":"Best wave", "best_kills":"Best kills", "event_storm":"SEA STORM", "storm_warning":"LIGHTNING STRIKE INCOMING!", "event_ghost":"GHOST SHIP", "event_wreck":"SHIPWRECK", "event_trader":"TRADING SHIP", "trade_hint":"Press E to trade: 50 coins for 35 HP", "not_enough":"Not enough coins", "trade_done":"Trade complete", "boost_shield":"Protective Hull", "boost_reload":"Rapid Reload", "boost_ricochet":"Ricochet Core", "anti_reload_curse":"Reload Curse",
		"pause":"PAUSED",
		"resume":"RESUME",
		"pause_settings":"SETTINGS",
		"controls_title":"CONTROLS",
		"main_menu":"MAIN MENU",
		"network_game":"NETWORK GAME (P2P)",
		"host_game":"CREATE ROOM",
		"join_game":"JOIN ROOM",
		"address":"HOST IP ADDRESS",
		"network_waiting":"WAITING FOR A PLAYER...",
		"network_connecting":"CONNECTING...",
		"network_enter_room_code":"ENTER A SIX-DIGIT ROOM CODE OR ACCEPT A FRIEND INVITE.",
		"network_connected":"PLAYER CONNECTED",
		"network_disconnected":"CONNECTION LOST",
		"network_host_created":"ROOM CREATED — UDP PORT 24567",
		"network_error":"NETWORK ERROR",
		"network_hint":"HOTSPOT / SAME WI-FI: connect both devices to the same network. The host creates a room; the guest enters the host LAN IP below. If room-code discovery fails, use the IP address. For different networks, use a VPN.",
		"cancel":"CANCEL",
		"version_title":"PIRATE SEA 0.46.0 PRE-RELEASE 4 — ACHIEVEMENT AND EVENT", "convoy_1":"First Escort — play Convoy Escort 1 time", "convoy_3":"Caravan Guard — play Convoy Escort 3 times", "convoy_5":"Sea Defender — play Convoy Escort 5 times", "convoy_10":"Convoy Veteran — play Convoy Escort 10 times", "convoy_25":"Master of the Trade Strait — play Convoy Escort 25 times", "pvp_first_battle":"First Duel — complete 1 PvP match", "pvp_first_win":"Broadside Champion — win your first PvP match", "pvp_10_wins":"Admiral of the Arena — win 10 PvP matches", "pvp_25_kills":"Fleet Breaker — sink 25 ships in PvP", "hunt_first_boss":"Abyss Hunter — defeat your first sea monster", "hunt_3_bosses":"Tidebreaker — defeat 3 sea monsters", "hunt_10_bosses":"Kraken Bane — defeat 10 sea monsters", "hunt_abyssal_legend":"Abyssal Legend — defeat 25 sea monsters", "last_first_win":"Last Flag — win Last Captain once", "last_3_wins":"Crimson Survivor — win Last Captain 3 times", "last_10_wins":"Survivor King — win Last Captain 10 times", "last_25_wins":"Lord of the Last Sea — win Last Captain 25 times",
		"last_run":"Last voyage — wave %d, ships %d, chests %d, coins %d",
		"upgrade_hull":"Reinforced Hull",
		"upgrade_cannons":"Improved Cannons",
		"upgrade_sails":"Fast Sails",
		"upgrade_reload":"Rapid Reload",
		"upgrade_armor":"Armor Plating",
		"desc_hull":"+15 maximum HP per level",
		"desc_cannons":"+10% cannon damage per level",
		"desc_sails":"+5% sailing speed per level",
		"desc_reload":"-8% reload time per level",
		"desc_armor":"-5% incoming damage per level",
		"network_local_address":"HOST LOCAL IP: %s",
		"profile":"PLAYER PROFILE",
		"play_section":"PLAY", "ship_section":"SHIP", "profile_section":"PROFILE", "settings_section":"SETTINGS", "story_game":"STORY MODE", "mode_select":"SELECT GAME MODE", "mode_voyage":"VOYAGE", "mode_convoy":"CONVOY ESCORT", "weekly_event_locked":"🔒 WEEKLY EVENT — SOON...", "weekly_event_hint":"The weekly event will be available in a later part of the update.", "what_new":"WHATS NEW?", "convoy_objective":"CONVOY ESCORT: delivered %d/%d • lost %d", "convoy_repair_status":"REPAIRS R: %d", "seconds_short":"s",
		"profile_name":"YOUR NICKNAME",
		"profile_hint":"Leave the field empty to use a random sea nickname.",
		"profile_save":"SAVE PROFILE",
		"room_code":"ROOM CODE",
		"room_code_hint":"For a phone hotspot, connect the guest to the host hotspot, then enter the host LAN IP below. Room-code broadcast may be blocked by some hotspots. For remote play, use a VPN.",
		"room_code_not_found":"ROOM NOT FOUND ON THIS NETWORK",
		"network_code_unavailable":"Room-code discovery is unavailable; use the host IP.",
		"teammate":"CREWMATE",
		"health":"HEALTH",
		"buffs":"BOOSTS",
		"no_effects":"None",
		"nick_captain":"Ship Captain",
		"nick_sea_wolf":"Sea Wolf",
		"nick_sea_storm":"Storm of the Seas",
		"nick_wave_lord":"Lord of the Waves",
		"network_port":"Port: %d",
		"network_player_joined":"A PLAYER HAS JOINED THE ROOM",
		"network_wait_host":"CONNECTED — WAITING FOR THE HOST TO START",
		"start_game":"START GAME",
		"promo_codes":"PROMO CODES",
		"promo_title":"ENTER PROMO CODE",
		"promo_activate":"REDEEM",
		"promo_success":"PROMO CODE ACTIVATED.",
		"promo_invalid":"INVALID PROMO CODE.",
		"promo_used":"THIS CODE HAS ALREADY BEEN USED OR HAS NO USES LEFT.",
		"friends":"FRIENDS", "friend_id":"YOUR PLAYER ID", "friend_search":"SEARCH BY NICKNAME", "friend_search_placeholder":"Enter player nickname", "friend_search_by_id":"FIND PLAYER BY ID", "friend_search_id_placeholder":"Paste ID, e.g. PS-727F020D (or 727F020D)", "friend_search_id_button":"SEARCH BY ID", "friend_id_invalid":"Enter a valid player ID: PS- plus 8 letters or numbers.", "friend_incoming":"INCOMING REQUESTS", "friend_list":"YOUR FRIENDS", "friend_invites":"ROOM INVITATIONS", "friend_no_results":"No players found.", "friend_no_requests":"No incoming requests.", "friend_no_friends":"Your friends list is empty.", "friend_no_invites":"No room invitations.", "friend_online":"ONLINE", "friend_offline":"OFFLINE", "friend_add":"ADD FRIEND", "friend_accept":"ACCEPT", "friend_decline":"DECLINE", "friend_invite":"INVITE TO ROOM", "friend_invite_sent":"Invitation sent.", "friend_invite_received":"Room invitation received from %s", "friend_join":"JOIN ROOM", "friend_room_only_host":"Create a room before inviting friends.", "friend_joining":"Connecting to your friend's room...", "friend_request_sent":"Friend request sent.", "friend_request_done":"Friend list updated.",
		"almanac":"SHIP ALMANAC", "almanac_ships":"DISCOVERED SHIPS", "almanac_boosts":"BOOSTS & HINDRANCES", "almanac_ship_hint":"Sink a new ship to unlock its entry.", "almanac_empty":"No new ships discovered yet.", "almanac_description":"Description:", "almanac_damage":"Damage", "almanac_speed":"Speed", "almanac_mechanic":"Mechanic:", "almanac_regular":"REGULAR BOOSTS", "almanac_anti":"HINDRANCES", "tab_upgrades":"UPGRADE SHIP", "tab_buy_ships":"BUY SHIPS", "ships":"AVAILABLE SHIPS", "ship_standard":"STANDARD SHIP", "ship_corsair":"SEA FALCON", "ship_ironclad":"IRONCLAD", "ship_stormcaller":"STORMCALLER", "ship_sunforged":"SUNFORGED FRIGATE", "ship_phantom":"PHANTOM CORSAIR", "ship_standard_desc":"Balanced ship with no special modifiers.", "ship_corsair_desc":"Momentum sails: after 2 seconds of sailing, gain up to +18% speed; +10% reload, but -10% maximum HP.", "ship_ironclad_desc":"Armored hull: +35% maximum HP, +12% damage resistance, and every 18 seconds reduces one heavy hit by 65%; -18% speed.", "ship_stormcaller_desc":"Storm cannons: +20% cannon damage; every 4th volley chains lightning to up to 2 nearby enemies.", "ship_sunforged_desc":"Solar plating repairs 8 HP every 12 seconds.", "ship_phantom_desc":"Ghost wake avoids one hit every 16 seconds and grants +8% speed.", "ship_sea_hawk":"Sea Hawk", "ship_sea_hawk_desc":"Very fast; low HP. [R]: +speed for 5s.", "ship_royal_frigate":"Royal Frigate", "ship_royal_frigate_desc":"High HP & armor; slow. [R]: +damage for 5s.", "ship_golden_wanderer":"Golden Wanderer", "ship_golden_wanderer_desc":"Balanced stats. [R]: 3s invulnerability.", "ship_ice_blade":"Ice Blade", "ship_ice_blade_desc":"Arctic hull. [R]: Freezes & slows enemies 4s.", "ship_wave_lord":"Wave Lord", "ship_wave_lord_desc":"Chest exclusive (1%). [R]: Tidal knockback wave.", "ship_selected":"SELECTED", "ship_select":"SELECT SHIP", "ship_buy":"BUY SHIP", "friend_refresh":"REFRESH FRIENDS", "friend_add_id":"ADD BY ID", "friend_lan_hint":"Friend discovery and room invitations work on the same local network or VPN. No friends server or URL is needed.", "friend_id_placeholder":"Enter friend ID: PS-1234ABCD", "friend_bad_id":"Enter a valid ID in the format PS-XXXXXXXX.", "friend_self_id":"That ID is invalid or belongs to you.", "friend_already_added":"This player is already your friend.", "friend_request_sent_local":"Friend request sent. Your friend must be online on the same LAN/VPN and accept it.", "friend_request_failed_local":"Could not send the request. Check that your friend is on the same LAN/VPN network.", "friend_request_received_local":"Friend request from %s [%s]", "friend_added_local":"Player %s added to your friends.", "friend_request_declined_local":"Player %s declined your friend request.", "friend_list_empty_local":"Your friends list is empty. Enter an ID above.", "friend_requests_empty_local":"No incoming requests.", "friend_invites_empty_local":"No lobby invitations.", "friend_room_invite_local":"%s invited you to room %s", "friend_room_accept_local":"ACCEPT AND JOIN", "friend_room_decline_local":"DECLINE", "friend_invite_ready_local":"Invitation sent.", "friend_invite_failed_local":"Could not send invitation. Your friend must be on the same LAN/VPN network.", "friend_room_needed_local":"Create an open lobby first.", "friend_add_first_local":"Add this player by ID in Profile → Friends first."
	},
	"ru": {
		"play":"ИГРАТЬ", "achievements":"ДОСТИЖЕНИЯ", "settings":"НАСТРОЙКИ", "exit":"ВЫХОД",
		"language":"ЯЗЫК", "back":"НАЗАД", "english":"АНГЛИЙСКИЙ", "russian":"РУССКИЙ",
		"treasures":"Сокровища", "kills":"Убийства", "record":"Рекорд", "voyage":"ПУТЕШЕСТВИЕ", "wave":"ВОЛНА", "resolution":"РАЗРЕШЕНИЕ ЭКРАНА", "fps_limit":"ЛИМИТ FPS",
		"controls":"WASD — движение | мышь — прицел | ПРОБЕЛ/ЛКМ — огонь | E — торговля | ESC — пауза",
		"first":"Первая победа — потопить 1 вражеский корабль", "five":"Морской охотник — потопить 5 кораблей", "ten":"Гроза флота — потопить 10 кораблей",
		"sink_100":"Морской разбойник — потопить 100 кораблей", "sink_250":"Командир флота — потопить 250 кораблей", "sink_500":"Покоритель морей — потопить 500 кораблей", "sink_1000":"Легенда глубин — потопить 1000 кораблей",
		"wave_1":"Первая волна — пережить 1 волну", "wave_5":"Морской волк — пережить 5 волн", "wave_10":"Штормовой капитан — пережить 10 волн", "wave_25":"Властелин волн — пережить 25 волн", "wave_50":"Бессмертный корсар — пережить 50 волн", "wave_100":"Владыка бездны — пережить 100 волн", "wave_250":"Владыка океана — дожить до 250 волны", "wave_500":"Вечный капитан — дожить до 500 волны", "max_ship_upgrades":"Абсолютный корабль — прокачать все улучшения на максимум", "all_crew_collected":"Абсолютный экипаж — собрать весь экипаж", "story_first_mission":"Начало плавания — пройти 1 уровень сюжета", "story_chapter1_level10":"Гроза глубин — пройти 10 уровень 1 главы", "story_chapter1_complete":"Это еще только начало — пройти первую главу",
		"unlocked":"ОТКРЫТО", "locked":"ЗАКРЫТО", "best_score":"ЛИЧНЫЙ РЕКОРД",
		"sound":"ЗВУКОВЫЕ ЭФФЕКТЫ", "music":"МУЗЫКА", "on":"ВКЛЮЧЕНО", "off":"ВЫКЛЮЧЕНО",
		"tagline":"НАВСТРЕЧУ ЗА ГОРИЗОНТ", "found":"СОКРОВИЩЕ НАЙДЕНО!",
		"ukrainian":"УКРАИНСКИЙ", "belarusian":"БЕЛОРУССКИЙ", "kazakh":"КАЗАХСКИЙ",
		"first_powerup":"Первое усиление — подобрать первое усиление", "all_powerups":"Коллекционер — собрать все 8 видов усилений", "new_fleet":"Новый флот — потопить броненосец, разведчика и линкор", "sea_events":"Морской исследователь — увидеть все 4 морских события", "secret_cove":"Тайная бухта — найти секретный остров с пещерой",
		"boosts":"АКТИВНЫЕ УСИЛЕНИЯ", "boost_wind":"Попутный ветер", "boost_magnet":"Магнит сокровищ", "boost_lucky":"Удача", "boost_chest":"Ускорение от сундука", "boost_double_cannon":"Двойная пушка", "boost_big_shells":"Крупные ядра", "boost_double_coins":"x2 монеты", "boost_triple_cannon":"Тройной выстрел", "boost_invincibility":"Бессмертие", "boost_core":"Мощное ядро", "wind_direction":"НАПРАВЛЕНИЕ ВЕТРА",
		"anti_first":"Непростое море — подобрать первое антиусиление", "anti_all":"Покоритель шторма — собрать все 4 вида антиусилений",
		"anti_anchor":"Тяжёлый якорь", "anti_headwind":"Встречный ветер", "anti_fog":"Морской туман", "hindrances":"АНТИУСИЛЕНИЯ", "effects":"АКТИВНЫЕ ЭФФЕКТЫ",
		"language_name":"Русский", "chest_menu":"СУНДУКИ", "chest_tier_common":"ОБЫЧНЫЙ", "chest_tier_uncommon":"НЕОБЫЧНЫЙ", "chest_tier_rare":"РЕДКИЙ", "chest_tier_epic":"ЭПИЧЕСКИЙ", "chest_tier_legendary":"ЛЕГЕНДАРНЫЙ", "chest_tier_special":"ОСОБЫЙ", "chest_preview_bag":"Мешочек монет", "chest_preview_purse":"Кошель моряка", "chest_preview_trade":"Торговый запас", "chest_preview_captain":"Сундук капитана", "chest_preview_gold":"Золотой клад", "chest_preview_upgrade":"Купон улучшения", "chests_title":"СУНДУКИ КАПИТАНА", "kraken_trophies":"Трофеи Кракена", "kraken_objective":"ФИНАЛЬНЫЙ БОСС: КРАКЕН • УНИЧТОЖАЙ ЩУПАЛЬЦА И АТАКУЙ ТЕЛО!", "kraken_waiting":"ФЛОТ ПОТОПЛЕН. ЧТО-ТО ПОДНИМАЕТСЯ ИЗ ГЛУБИН...", "kraken_emerges":"КРАКЕН ПРОБУЖДАЕТСЯ! НЕБО НАД РИФАМИ РАСКАЛОЛОСЬ ОТ ГРОМА!", "kraken_retreats":"КРАКЕН СКРЫЛСЯ В ГЛУБИНЕ! +250 МОНЕТ • ПОЛУЧЕН ТРОФЕЙ КРАКЕНА", "kraken_health":"КРАКЕН • ФАЗА %d • %d / %d HP", "kraken_achievement":"ПОКОРИТЕЛЬ ГЛУБИН", "convoy_status_title":"ТОРГОВЫЙ КОНВОЙ", "convoy_status_lost":"ПОТЕРЯН", "convoy_status_arrived":"ДОСТАВЛЕН", "convoy_courier":"БЫСТРЫЙ КУРЬЕР", "convoy_barge":"ТОРГОВЫЙ БАРКАС", "convoy_galleon":"ГРУЗОВОЙ ГАЛЕОН", "convoy_repair_instruction":"R — ремонт рядом (+180 HP)", "chests_balance":"Твои монеты: %d", "chests_price":"Цена одного сундука: %d монет", "chests_select":"Выбери 1, 3, 5 или 10 сундуков. Все крутятся одновременно, каждая награда показывается отдельно.", "chests_rewards":"Шансы: 84% — ровно 100 монет, 10% — член экипажа, 4% — новый корабль, 1% — Повелитель волн, 1% — улучшение корабля. Обычная награда в монетах всегда составляет 100.", "chests_opened":"Открыто сундуков: %d", "chests_open_one":"ОТКРЫТЬ %d СУНДУК — %d МОНЕТ", "chests_open_many":"ОТКРЫТЬ %d СУНДУКОВ — %d МОНЕТ", "chests_no_coins":"НЕ ХВАТАЕТ МОНЕТ. НУЖНО %d • ЕСТЬ %d", "chests_spinning":"ОТКРЫВАЕМ %d СУНДУК(ОВ)...", "chest_roll_box":"СУНДУК %02d • КРУТКА: %s", "chest_upgrade":"КУПОН УЛУЧШЕНИЯ — %s +1 УРОВЕНЬ", "chest_coins":"+%d МОНЕТ", "chest_result":"СУНДУК %02d • %s • %s", "chests_summary":"ГОТОВО! Потрачено: %d • Получено монет: %d • Баланс: %d", "chests_upgrades":"УЛУЧШЕНИЯ", "kraken_slayer":"Покоритель глубин — заставить Кракена уйти обратно в глубину", "shop":"ПРОКАЧКА КОРАБЛЯ", "stats":"СТАТИСТИКА И РЕКОРДЫ", "coins":"Монеты", "buy":"УЛУЧШИТЬ", "max_level":"МАКСИМУМ", "runs":"Заплывов", "total_kills":"Всего потоплено кораблей", "total_chests":"Найдено сундуков", "playtime":"Время в море", "best_wave":"Лучшая волна", "best_kills":"Лучший результат по убийствам", "event_storm":"МОРСКАЯ БУРЯ", "storm_warning":"МОЛНИЯ! УЙДИТЕ ИЗ ОТМЕЧЕННОЙ ЗОНЫ!", "event_ghost":"КОРАБЛЬ-ПРИЗРАК", "event_wreck":"ЗАТОПЛЕННЫЙ КОРАБЛЬ", "event_trader":"ТОРГОВЫЙ КОРАБЛЬ", "trade_hint":"Нажми E: обменять 50 монет на 35 HP", "not_enough":"Недостаточно монет", "trade_done":"Обмен завершён", "boost_shield":"Защитный корпус", "boost_reload":"Быстрая перезарядка", "boost_ricochet":"Рикошетное ядро", "anti_reload_curse":"Проклятие перезарядки",
		"pause":"ПАУЗА",
		"resume":"ПРОДОЛЖИТЬ",
		"pause_settings":"НАСТРОЙКИ",
		"controls_title":"УПРАВЛЕНИЕ",
		"main_menu":"В ГЛАВНОЕ МЕНЮ",
		"network_game":"СЕТЕВАЯ ИГРА (P2P)",
		"host_game":"СОЗДАТЬ КОМНАТУ",
		"join_game":"ПОДКЛЮЧИТЬСЯ К КОМНАТЕ",
		"address":"IP-АДРЕС ХОСТА",
		"network_waiting":"ОЖИДАНИЕ ИГРОКА...",
		"network_connecting":"ПОДКЛЮЧЕНИЕ...",
		"network_enter_room_code":"ВВЕДИ ШЕСТИЗНАЧНЫЙ КОД КОМНАТЫ ИЛИ ПРИНЯТЬ ПРИГЛАШЕНИЕ ДРУГА.",
		"network_connected":"ИГРОК ПОДКЛЮЧЁН",
		"network_disconnected":"СОЕДИНЕНИЕ ПРЕРВАНО",
		"network_host_created":"КОМНАТА СОЗДАНА — UDP-ПОРТ 24567",
		"network_error":"ОШИБКА СЕТИ",
		"network_hint":"ТОЧКА ДОСТУПА / ОДИН WI-FI: подключи оба устройства к одной сети. Хост создаёт комнату, второй игрок вводит локальный IP хоста ниже. Если поиск по коду не сработал, используй IP. Для разных сетей нужен VPN.",
		"cancel":"ОТМЕНА",
		"version_title":"PIRATE SEA 0.46.0 PRE-RELEASE 4 — ACHIEVEMENT AND EVENT", "convoy_1":"Первый эскорт — сыграть в Охрану конвоя 1 раз", "convoy_3":"Страж каравана — сыграть в Охрану конвоя 3 раза", "convoy_5":"Защитник морей — сыграть в Охрану конвоя 5 раз", "convoy_10":"Ветеран конвоя — сыграть в Охрану конвоя 10 раз", "convoy_25":"Мастер торгового пролива — сыграть в Охрану конвоя 25 раз", "pvp_first_battle":"Первый вызов — завершить 1 PvP-матч", "pvp_first_win":"Мастер залпа — одержать первую победу в PvP", "pvp_10_wins":"Адмирал арены — одержать 10 побед в PvP", "pvp_25_kills":"Разрушитель флота — потопить 25 кораблей в PvP", "hunt_first_boss":"Охотник на бездну — победить первое морское чудовище", "hunt_3_bosses":"Покоритель приливов — победить 3 морских чудовища", "hunt_10_bosses":"Гроза Кракена — победить 10 морских чудовищ", "hunt_abyssal_legend":"Легенда бездны — победить 25 морских чудовищ", "last_first_win":"Последний флаг — победить в режиме «Последний капитан» 1 раз", "last_3_wins":"Багровый выживший — победить в режиме «Последний капитан» 3 раза", "last_10_wins":"Король выживших — победить в режиме «Последний капитан» 10 раз", "last_25_wins":"Владыка последнего моря — победить в режиме «Последний капитан» 25 раз",
		"last_run":"Последний заплыв — волна %d, кораблей %d, сундуков %d, монет %d",
		"upgrade_hull":"Укреплённый корпус",
		"upgrade_cannons":"Улучшенные пушки",
		"upgrade_sails":"Быстрые паруса",
		"upgrade_reload":"Быстрая перезарядка",
		"upgrade_armor":"Броня",
		"desc_hull":"+15 к максимальному здоровью за уровень",
		"desc_cannons":"+10% урона пушек за уровень",
		"desc_sails":"+5% скорости за уровень",
		"desc_reload":"−8% времени перезарядки за уровень",
		"desc_armor":"−5% входящего урона за уровень",
		"network_local_address":"ЛОКАЛЬНЫЙ IP ХОСТА: %s",
		"profile":"ПРОФИЛЬ ИГРОКА",
		"play_section":"ИГРАТЬ", "ship_section":"КОРАБЛЬ", "profile_section":"ПРОФИЛЬ", "settings_section":"НАСТРОЙКИ", "story_game":"СЮЖЕТНАЯ ИГРА", "mode_select":"ВЫБОР РЕЖИМА", "mode_voyage":"ПУТЕШЕСТВИЕ", "mode_convoy":"ОХРАНА КОНВОЯ", "weekly_event_locked":"🔒 ЕЖЕНЕДЕЛЬНОЕ СОБЫТИЕ — SOON...", "weekly_event_hint":"Еженедельное событие появится в следующей части обновления.", "what_new":"ЧТО НОВОГО?", "convoy_objective":"ОХРАНА КОНВОЯ: дошло %d/%d • потеряно %d", "convoy_repair_status":"РЕМОНТ R: %d", "seconds_short":"с",
		"profile_name":"ТВОЙ НИКНЕЙМ",
		"profile_hint":"Оставь поле пустым, чтобы получить случайное морское прозвище.",
		"profile_save":"СОХРАНИТЬ ПРОФИЛЬ",
		"room_code":"КОД КОМНАТЫ",
		"room_code_hint":"Для точки доступа на телефоне подключи второго игрока к точке доступа хоста и введи локальный IP хоста ниже. На некоторых точках доступа поиск по коду блокируется. Для игры на расстоянии нужен VPN.",
		"room_code_not_found":"КОМНАТА С ТАКИМ КОДОМ НЕ НАЙДЕНА В СЕТИ",
		"network_code_unavailable":"Поиск по коду недоступен — используй IP хоста.",
		"teammate":"НАПАРНИК",
		"health":"ЗДОРОВЬЕ",
		"buffs":"УСИЛЕНИЯ",
		"no_effects":"Нет",
		"nick_captain":"Капитан корабля",
		"nick_sea_wolf":"Морской волк",
		"nick_sea_storm":"Гроза морей",
		"nick_wave_lord":"Повелитель волн",
		"network_port":"Порт: %d",
		"network_player_joined":"ИГРОК ЗАШЁЛ В КОМНАТУ",
		"network_wait_host":"ПОДКЛЮЧЕНИЕ УСТАНОВЛЕНО — ОЖИДАЕМ, ПОКА ХОСТ НАЖМЁТ «ИГРАТЬ»",
		"start_game":"ИГРАТЬ",
		"promo_codes":"ПРОМОКОДЫ",
		"promo_title":"ВВЕДИ ПРОМОКОД",
		"promo_activate":"АКТИВИРОВАТЬ",
		"promo_success":"ПРОМОКОД АКТИВИРОВАН.",
		"promo_invalid":"НЕВЕРНЫЙ ПРОМОКОД.",
		"promo_used":"КОД УЖЕ ИСПОЛЬЗОВАН ИЛИ ЗАКОНЧИЛИСЬ АКТИВАЦИИ.",
		"friends":"ДРУЗЬЯ", "friend_id":"ТВОЙ ID ИГРОКА", "friend_search":"ПОИСК ПО НИКНЕЙМУ", "friend_search_placeholder":"Введи никнейм игрока", "friend_search_by_id":"ПОИСК ИГРОКА ПО ID", "friend_search_id_placeholder":"Вставь ID, например PS-727F020D (или 727F020D)", "friend_search_id_button":"НАЙТИ ПО ID", "friend_id_invalid":"Введи правильный ID: PS- и 8 букв или цифр.", "friend_incoming":"ВХОДЯЩИЕ ЗАЯВКИ", "friend_list":"ТВОИ ДРУЗЬЯ", "friend_invites":"ПРИГЛАШЕНИЯ В КОМНАТУ", "friend_no_results":"Игроки не найдены.", "friend_no_requests":"Входящих заявок нет.", "friend_no_friends":"Список друзей пока пуст.", "friend_no_invites":"Приглашений в комнату нет.", "friend_online":"В СЕТИ", "friend_offline":"НЕ В СЕТИ", "friend_add":"ДОБАВИТЬ В ДРУЗЬЯ", "friend_accept":"ПРИНЯТЬ", "friend_decline":"ОТКЛОНИТЬ", "friend_invite":"ПРИГЛАСИТЬ В КОМНАТУ", "friend_invite_sent":"Приглашение отправлено.", "friend_invite_received":"Приглашение в комнату от игрока %s", "friend_join":"ПОДКЛЮЧИТЬСЯ", "friend_room_only_host":"Сначала создай комнату, чтобы приглашать друзей.", "friend_joining":"Подключаемся к комнате друга...", "friend_request_sent":"Заявка в друзья отправлена.", "friend_request_done":"Список друзей обновлён.",
		"almanac":"АЛЬМАНАХ КОРАБЛЕЙ", "almanac_ships":"ОТКРЫТЫЕ КОРАБЛИ", "almanac_boosts":"УСИЛЕНИЯ И АНТИУСИЛЕНИЯ", "almanac_ship_hint":"Потопи новый корабль, чтобы открыть его запись.", "almanac_empty":"Новые корабли ещё не обнаружены.", "almanac_description":"Описание:", "almanac_damage":"Урон", "almanac_speed":"Скорость", "almanac_mechanic":"Механика:", "almanac_regular":"ОБЫЧНЫЕ УСИЛЕНИЯ", "almanac_anti":"АНТИУСИЛЕНИЯ", "tab_upgrades":"ПРОКАЧКА КОРАБЛЯ", "tab_buy_ships":"ПОКУПКА КОРАБЛЕЙ", "ships":"ДОСТУПНЫЕ КОРАБЛИ", "ship_standard":"СТАНДАРТНЫЙ КОРАБЛЬ", "ship_corsair":"МОРСКОЙ СОКОЛ", "ship_ironclad":"ЖЕЛЕЗНЫЙ БРОНЕНОСЕЦ", "ship_stormcaller":"ПОВЕЛИТЕЛЬ ШТОРМА", "ship_sunforged":"СОЛНЕЧНЫЙ ФРЕГАТ", "ship_phantom":"ПРИЗРАЧНЫЙ КОРСАР", "ship_standard_desc":"Сбалансированный корабль без особых модификаторов.", "ship_corsair_desc":"Паруса инерции: через 2 секунды движения скорость постепенно вырастает до +18%; перезарядка +10%, но максимум HP −10%.", "ship_ironclad_desc":"Бронекорпус: максимум HP +35%, сопротивление урону +12%, а каждые 18 секунд один сильный удар ослабляется на 65%; скорость −18%.", "ship_stormcaller_desc":"Штормовые пушки: урон +20%; каждый 4-й залп бьёт молнией ещё по 2 ближайшим врагам.", "ship_sunforged_desc":"Солнечная броня восстанавливает 8 HP каждые 12 секунд.", "ship_phantom_desc":"Призрачный след раз в 16 секунд позволяет избежать одного попадания; скорость +8%.", "ship_sea_hawk":"Морской ястреб", "ship_sea_hawk_desc":"Очень высокая скорость, мало HP. [R]: Ускорение на 5 с.", "ship_royal_frigate":"Королевский фрегат", "ship_royal_frigate_desc":"Высокое HP и броня, медленный. [R]: Усиление урона на 5 с.", "ship_golden_wanderer":"Золотой странник", "ship_golden_wanderer_desc":"Сбалансированный корабль. [R]: Неуязвимость на 3 с.", "ship_ice_blade":"Ледяной клинок", "ship_ice_blade_desc":"Ледяной корпус. [R]: Заморозка и замедление врагов на 4 с.", "ship_wave_lord":"Повелитель волн", "ship_wave_lord_desc":"Только из сундуков (1%). [R]: Мощная волна отбрасывает врагов.", "ship_selected":"ВЫБРАН", "ship_select":"ВЫБРАТЬ КОРАБЛЬ", "ship_buy":"КУПИТЬ КОРАБЛЬ", "friend_refresh":"ОБНОВИТЬ ДРУЗЕЙ", "friend_add_id":"ДОБАВИТЬ ПО ID", "friend_lan_hint":"Поиск друзей и приглашения работают в одной локальной сети или VPN-сети. Сервер и адрес не нужны.", "friend_id_placeholder":"Введи ID друга: PS-1234ABCD", "friend_bad_id":"Введи правильный ID в формате PS-XXXXXXXX.", "friend_self_id":"Неверный ID или это твой собственный ID.", "friend_already_added":"Этот игрок уже в списке друзей.", "friend_request_sent_local":"Заявка отправлена. Друг должен быть онлайн в той же LAN/VPN-сети и принять её.", "friend_request_failed_local":"Не удалось отправить заявку. Проверь, что друг подключён к той же LAN/VPN-сети.", "friend_request_received_local":"Заявка в друзья от %s [%s]", "friend_added_local":"Игрок %s добавлен в друзья.", "friend_request_declined_local":"Игрок %s отклонил заявку в друзья.", "friend_list_empty_local":"Список друзей пуст. Введи ID выше.", "friend_requests_empty_local":"Входящих заявок нет.", "friend_invites_empty_local":"Приглашений в лобби нет.", "friend_room_invite_local":"%s приглашает в комнату %s", "friend_room_accept_local":"ПРИНЯТЬ И ПОДКЛЮЧИТЬСЯ", "friend_room_decline_local":"ОТКЛОНИТЬ", "friend_invite_ready_local":"Приглашение отправлено.", "friend_invite_failed_local":"Не удалось отправить приглашение: друг должен быть в той же LAN/VPN-сети.", "friend_room_needed_local":"Сначала создай свободное лобби.", "friend_add_first_local":"Сначала добавь игрока по ID в разделе Профиль → Друзья."
	},
	"uk": {
		"play":"ГРАТИ", "achievements":"ДОСЯГНЕННЯ", "settings":"НАЛАШТУВАННЯ", "exit":"ВИХІД",
		"language":"МОВА", "back":"НАЗАД", "english":"АНГЛІЙСЬКА", "russian":"РОСІЙСЬКА",
		"treasures":"Скарби", "kills":"Знищені кораблі", "record":"Рекорд", "voyage":"ПОДОРОЖ", "wave":"ХВИЛЯ", "resolution":"РОЗДІЛЬНА ЗДАТНІСТЬ ЕКРАНА", "fps_limit":"ЛІМІТ FPS",
		"controls":"WASD — рух | миша — приціл | ПРОБІЛ/ЛІВА КНОПКА — вогонь | E — торгівля | ESC — пауза",
		"first":"Перша перемога — потопити 1 ворожий корабель", "five":"Морський мисливець — потопити 5 кораблів", "ten":"Гроза флоту — потопити 10 кораблів",
		"sink_100":"Морський розбійник — потопити 100 кораблів", "sink_250":"Командир флоту — потопити 250 кораблів", "sink_500":"Підкорювач морів — потопити 500 кораблів", "sink_1000":"Легенда глибин — потопити 1000 кораблів",
		"wave_1":"Перша хвиля — пережити 1 хвилю", "wave_5":"Морський вовк — пережити 5 хвиль", "wave_10":"Штормовий капітан — пережити 10 хвиль", "wave_25":"Володар хвиль — пережити 25 хвиль", "wave_50":"Безсмертний корсар — пережити 50 хвиль", "wave_100":"Володар безодні — пережити 100 хвиль", "wave_250":"Володар океану — дожити до 250 хвилі", "wave_500":"Вічний капітан — дожити до 500 хвилі", "max_ship_upgrades":"Абсолютний корабель — прокачати всі покращення на максимум", "all_crew_collected":"Абсолютний екіпаж — зібрати весь екіпаж", "story_first_mission":"Початок плавання — пройти 1 рівень сюжету", "story_chapter1_level10":"Гроза глибин — пройти 10 рівень 1 розділу", "story_chapter1_complete":"Це ще тільки початок — пройти перший розділ",
		"unlocked":"ВІДКРИТО", "locked":"ЗАБЛОКОВАНО", "best_score":"ОСОБИСТИЙ РЕКОРД",
		"sound":"ЗВУКОВІ ЕФЕКТИ", "music":"МУЗИКА", "on":"УВІМКНЕНО", "off":"ВИМКНЕНО",
		"tagline":"ПЛИВИ ЗА ГОРИЗОНТ", "found":"СКАРБ ЗНАЙДЕНО!",
		"ukrainian":"УКРАЇНСЬКА", "belarusian":"БЕЛАРУСКАЯ", "kazakh":"ҚАЗАҚША",
		"first_powerup":"Перше підсилення — підібрати перше підсилення", "all_powerups":"Колекціонер — зібрати всі 8 видів підсилень", "secret_cove":"Таємна бухта — знайти секретний острів із печерою",
		"boosts":"АКТИВНІ ПІДСИЛЕННЯ", "boost_wind":"Попутний вітер", "boost_magnet":"Магніт скарбів", "boost_lucky":"Удача", "boost_chest":"Прискорення від скрині", "boost_double_cannon":"Подвійна гармата", "boost_big_shells":"Великі ядра", "boost_double_coins":"x2 монети", "boost_triple_cannon":"Потрійний постріл", "boost_invincibility":"Невразливість", "boost_core":"Потужне ядро", "wind_direction":"НАПРЯМОК ВІТРУ", "anti_first":"Неспокійне море — підібрати перше анти-підсилення", "anti_all":"Підкорювач шторму — зібрати всі 4 види перешкод",
		"anti_anchor":"Важкий якір", "anti_headwind":"Зустрічний вітер", "anti_fog":"Морський туман", "hindrances":"АКТИВНІ ПЕРЕШКОДИ", "effects":"АКТИВНІ ЕФЕКТИ",
		"language_name":"Українська"
	},
	"be": {
		"play":"ГУЛЬНЯЦЬ", "achievements":"ДАСЯГНЕННІ", "settings":"НАЛАДЫ", "exit":"ВЫЙСЦІ",
		"language":"МОВА", "back":"НАЗАД", "english":"АНГЛІЙСКАЯ", "russian":"РУСКАЯ",
		"treasures":"Скарбы", "kills":"Знішчаныя караблі", "record":"Рэкорд", "voyage":"ПАДАРОЖЖА", "wave":"ХВАЛЯ", "resolution":"РАЗДЗЯЛЬНАСЦЬ ЭКРАНА", "fps_limit":"ЛІМІТ FPS",
		"controls":"WASD — рух | мыш — прыцэл | ПРАБЕЛ/ЛКМ — агонь | E — гандаль | ESC — паўза",
		"first":"Першая перамога — патапіць 1 варожы карабель", "five":"Марскі паляўнічы — патапіць 5 караблёў", "ten":"Навальніца флоту — патапіць 10 караблёў",
		"sink_100":"Марскі разбойнік — патапіць 100 караблёў", "sink_250":"Камандзір флоту — патапіць 250 караблёў", "sink_500":"Пакарыцель мораў — патапіць 500 караблёў", "sink_1000":"Легенда глыбінь — патапіць 1000 караблёў",
		"wave_1":"Першая хваля — перажыць 1 хвалю", "wave_5":"Марскі воўк — перажыць 5 хваль", "wave_10":"Штармавы капітан — перажыць 10 хваль", "wave_25":"Уладар хваль — перажыць 25 хваль", "wave_50":"Несмяротны карсар — перажыць 50 хваль", "wave_100":"Уладар бездані — перажыць 100 хваль", "wave_250":"Уладар акіяна — дажыць да 250 хвалі", "wave_500":"Вечны капітан — дажыць да 500 хвалі", "max_ship_upgrades":"Абсалютны карабель — прапампаваць усе паляпшэнні на максімум", "all_crew_collected":"Абсалютны экіпаж — сабраць увесь экіпаж", "story_first_mission":"Пачатак плавання — прайсці 1 узровень сюжэта", "story_chapter1_level10":"Навальніца глыбінь — прайсці 10 узровень 1 раздзела", "story_chapter1_complete":"Гэта яшчэ толькі пачатак — прайсці першы раздзел",
		"unlocked":"АДКРЫТА", "locked":"ЗАБЛАКАВАНА", "best_score":"АСАБІСТЫ РЭКОРД",
		"sound":"ГУКАВЫЯ ЭФЕКТЫ", "music":"МУЗЫКА", "on":"УКЛЮЧАНА", "off":"ВЫКЛЮЧАНА",
		"tagline":"ПЛЫВІ ЗА ГАРЫЗОНТ", "found":"СКАРБ ЗНОЙДЗЕНЫ!",
		"ukrainian":"УКРАІНСКАЯ", "belarusian":"БЕЛАРУСКАЯ", "kazakh":"КАЗАХСКАЯ",
		"first_powerup":"Першае ўзмацненне — падабраць першае ўзмацненне", "all_powerups":"Калекцыянер — сабраць усе 8 відаў узмацненняў", "secret_cove":"Таемная бухта — знайсці сакрэтны востраў з пячорай",
		"boosts":"АКТЫЎНЫЯ ЎЗМАЦНЕННІ", "boost_wind":"Спадарожны вецер", "boost_magnet":"Магніт скарбаў", "boost_lucky":"Удача", "boost_chest":"Паскарэнне ад куфра", "boost_double_cannon":"Падвойная гармата", "boost_big_shells":"Вялікія ядры", "boost_double_coins":"x2 манеты", "boost_triple_cannon":"Патройны стрэл", "boost_invincibility":"Неўразлівасць", "boost_core":"Магутнае ядро", "wind_direction":"КІРУНАК ВЕТРУ", "anti_first":"Неспакойнае мора — падабраць першае антыўзмацненне", "anti_all":"Пакарыцель шторму — сабраць усе 4 віды антыўзмацненняў",
		"anti_anchor":"Цяжкі якар", "anti_headwind":"Сустрэчны вецер", "anti_fog":"Марскі туман", "hindrances":"АКТЫЎНЫЯ ПЕРАШКОДЫ", "effects":"АКТЫЎНЫЯ ЭФЕКТЫ",
		"language_name":"Беларуская"
	},
	"kk": {
		"play":"ОЙНАУ", "achievements":"ЖЕТІСТІКТЕР", "settings":"БАПТАУЛАР", "exit":"ШЫҒУ",
		"language":"ТІЛ", "back":"АРТҚА", "english":"АҒЫЛШЫНША", "russian":"ОРЫСША",
		"treasures":"Қазыналар", "kills":"Жойылған кемелер", "record":"Рекорд", "voyage":"САЯХАТ", "wave":"ТОЛҚЫН", "resolution":"ЭКРАН АЖЫРАТЫМДЫЛЫҒЫ", "fps_limit":"FPS ШЕГІ",
		"controls":"WASD — жүзу | тінтуір — нысана | ПРОБЕЛ/тышқанның сол жақ батырмасы — ату | E — сауда | ESC — үзіліс",
		"first":"Алғашқы жеңіс — 1 жау кемесін батыру", "five":"Теңіз аңшысы — 5 кемені батыру", "ten":"Флот жойғыш — 10 кемені батыру",
		"sink_100":"Теңіз қарақшысы — 100 кемені батыру", "sink_250":"Флот қолбасшысы — 250 кемені батыру", "sink_500":"Теңізді бағындырушы — 500 кемені батыру", "sink_1000":"Тереңдік аңызы — 1000 кемені батыру",
		"wave_1":"Бірінші толқын — 1 толқыннан аман өту", "wave_5":"Теңіз қасқыры — 5 толқыннан аман өту", "wave_10":"Дауыл капитаны — 10 толқыннан аман өту", "wave_25":"Толқын әміршісі — 25 толқыннан аман өту", "wave_50":"Өлмес қарақшы — 50 толқыннан аман өту", "wave_100":"Тұңғиық әміршісі — 100 толқыннан аман өту", "wave_250":"Мұхит билеушісі — 250 толқынға дейін жету", "wave_500":"Мәңгілік капитан — 500 толқынға дейін жету", "max_ship_upgrades":"Абсолютті кеме — барлық жақсартуды максимумға жеткізу", "all_crew_collected":"Абсолютті экипаж — бүкіл экипажды жинау", "story_first_mission":"Жүзудің басы — сюжеттің 1-деңгейін өту", "story_chapter1_level10":"Тереңдік дауылы — 1-тараудың 10-деңгейін өту", "story_chapter1_complete":"Бұл әлі басы ғана — бірінші тарауды өту",
		"unlocked":"АШЫҚ", "locked":"ЖАБЫҚ", "best_score":"ЖЕКЕ РЕКОРД",
		"sound":"ДЫБЫС ӘСЕРЛЕРІ", "music":"МУЗЫКА", "on":"ҚОСУЛЫ", "off":"ӨШІРУЛІ",
		"tagline":"КӨКЖИЕККЕ ҚАРАЙ ЖҮЗ", "found":"ҚАЗЫНА ТАБЫЛДЫ!",
		"ukrainian":"УКРАИНША", "belarusian":"БЕЛАРУСША", "kazakh":"ҚАЗАҚША",
		"first_powerup":"Алғашқы күшейткіш — бірінші күшейткішті алу", "all_powerups":"Жинаушы — күшейткіштердің барлық 8 түрін жинау", "secret_cove":"Құпия шығанақ — үңгірі бар құпия аралды табу",
		"boosts":"БЕЛСЕНДІ КҮШЕЙТКІШТЕР", "boost_wind":"Жел көмегі", "boost_magnet":"Қазына магниті", "boost_lucky":"Сәттілік", "boost_chest":"Сандық жылдамдығы", "boost_double_cannon":"Қос зеңбірек", "boost_big_shells":"Үлкен ядролар", "boost_double_coins":"x2 тиын", "boost_triple_cannon":"Үштік ату", "boost_invincibility":"Жеңілмеушілік", "boost_core":"Қуатты ядро", "wind_direction":"ЖЕЛ БАҒЫТЫ", "anti_first":"Дауылды теңіз — алғашқы кері әсерді алу", "anti_all":"Дауыл жеңімпазы — кері әсердің 4 түрін жинау",
		"anti_anchor":"Ауыр зәкір", "anti_headwind":"Қарсы жел", "anti_fog":"Теңіз тұманы", "hindrances":"БЕЛСЕНДІ КЕДЕРГІЛЕР", "effects":"БЕЛСЕНДІ ӘСЕРЛЕР",
		"language_name":"Қазақша", "chest_menu":"САНДЫҚТАР", "chest_tier_common":"ҚАРАПАЙЫМ", "chest_tier_uncommon":"ЕРЕКШЕ", "chest_tier_rare":"СИРЕК", "chest_tier_epic":"ЭПИКАЛЫҚ", "chest_tier_legendary":"АҢЫЗДЫҚ", "chest_tier_special":"АРНАЙЫ", "chest_preview_bag":"Тиын салынған дорба", "chest_preview_purse":"Теңізшінің әмияны", "chest_preview_trade":"Сауда қоры", "chest_preview_captain":"Капитан сандығы", "chest_preview_gold":"Алтын қазына", "chest_preview_upgrade":"Жақсарту купоны", "chests_title":"КАПИТАН САНДЫҚТАРЫ", "kraken_trophies":"Кракен олжалары", "kraken_objective":"СОҢҒЫ БОСС: КРАКЕН • ҚАРМАҚТАРЫН ЖОЙЫП, ДЕНЕСІНЕ ШАБУЫЛ ЖАСА!", "kraken_waiting":"ФЛОТ СУҒА КЕТТІ. ТЕРЕҢДІКТЕН БІР НӘРСЕ КӨТЕРІЛУДЕ...", "kraken_emerges":"КРАКЕН ОЯНДЫ! РИФТЕР ҮСТІНДЕ НАЙЗАҒАЙ ОЙНАП ТҰР!", "kraken_retreats":"КРАКЕН ТЕРЕҢДІККЕ ҚАЙТА КЕТТІ! +250 ТИЫН • КРАКЕН ТРОФЕЙІ АЛЫНДЫ", "kraken_health":"КРАКЕН • %d-ФАЗА • %d / %d HP", "kraken_achievement":"ТЕРЕҢДІКТІ ЖЕҢУШІ", "convoy_status_title":"САУДА КОНВОЙЫ", "convoy_status_lost":"ЖОҒАЛДЫ", "convoy_status_arrived":"ЖЕТКІЗІЛДІ", "convoy_courier":"ЖЫЛДАМ КУРЬЕР", "convoy_barge":"САУДА БАРКАСЫ", "convoy_galleon":"ЖҮК ГАЛЕОНЫ", "convoy_repair_instruction":"R — жақын кемені жөндеу (+180 HP)", "chests_balance":"Тиындарың: %d", "chests_price":"Бір сандықтың бағасы: %d тиын", "chests_select":"1, 3, 5 немесе 10 сандық таңда. Барлығы бірге айналады, әр сыйлық бөлек көрсетіледі.", "chests_rewards":"Мүмкіндік: 84% — дәл 100 тиын, 10% — экипаж мүшесі, 4% — жаңа кеме, 1% — Толқын Әміршісі, 1% — кеме жаңартуы. Қарапайым тиын сыйлығы әрқашан 100 болады.", "chests_opened":"Ашылған сандықтар: %d", "chests_open_one":"%d САНДЫҚТЫ АШУ — %d ТИЫН", "chests_open_many":"%d САНДЫҚТЫ АШУ — %d ТИЫН", "chests_no_coins":"ТИЫН ЖЕТКІЛІКСІЗ. КЕРЕК %d • БАРЫ %d", "chests_spinning":"%d САНДЫҚ АШЫЛУДА...", "chest_roll_box":"%02d САНДЫҚ • АЙНАЛУ: %s", "chest_upgrade":"ЖАҚСАРТУ КУПОНЫ — %s +1 ДЕҢГЕЙ", "chest_coins":"+%d ТИЫН", "chest_result":"%02d САНДЫҚ • %s • %s", "chests_summary":"ДАЙЫН! Жұмсалды: %d • Алынған тиын: %d • Қалдық: %d", "chests_upgrades":"ЖАҚСАРТУЛАР", "kraken_slayer":"Тереңдік жеңімпазы — Кракенді қайтадан тереңдікке қуу", 
		"new_fleet":"Жаңа флот — брондалған кемені, барлаушыны және линкорды батыру",
		"sea_events":"Теңіз зерттеушісі — теңіздегі 4 оқиғаның барлығын көру",
		"shop":"КЕМЕ ЖАСАУ ШЕБЕРХАНАСЫ",
		"stats":"СТАТИСТИКА ЖӘНЕ РЕКОРДТАР",
		"coins":"Тиындар",
		"buy":"ЖАҚСАРТУ",
		"max_level":"ЕҢ ЖОҒАРЫ ДЕҢГЕЙ",
		"runs":"Теңіз сапарлары",
		"total_kills":"Батырылған кемелер саны",
		"total_chests":"Табылған сандықтар",
		"playtime":"Теңіздегі уақыт",
		"best_wave":"Үздік толқын",
		"best_kills":"Ең көп батырылған кеме",
		"event_storm":"ТЕҢІЗ ДАУЫЛЫ",
		"storm_warning":"НАЙЗАҒАЙ! БЕЛГІЛЕНГЕН АЙМАҚТАН ШЫҒЫҢЫЗ!",
		"event_ghost":"ЕЛЕС КЕМЕ",
		"event_wreck":"ҚИРАҒАН КЕМЕ",
		"event_trader":"САУДА КЕМЕСІ",
		"trade_hint":"Сауда жасау үшін E бас: 50 тиынға 35 HP ал",
		"not_enough":"Тиын жеткіліксіз",
		"trade_done":"Сауда аяқталды",
		"boost_shield":"Қорғаныс корпусы",
		"boost_reload":"Жылдам қайта оқтау",
		"boost_ricochet":"Рикошет ядросы",
		"anti_reload_curse":"Қайта оқтау қарғысы",
		"pause":"ҮЗІЛІС",
		"resume":"ЖАЛҒАСТЫРУ",
		"pause_settings":"БАПТАУЛАР",
		"controls_title":"БАСҚАРУ",
		"main_menu":"НЕГІЗГІ МӘЗІР",
		"network_game":"ЖЕЛІЛІК ОЙЫН (P2P)",
		"host_game":"БӨЛМЕ ҚҰРУ",
		"join_game":"БӨЛМЕГЕ ҚОСЫЛУ",
		"address":"ХОСТЫҢ IP МЕКЕНЖАЙЫ",
		"network_waiting":"ОЙЫНШЫНЫ КҮТУ...",
		"network_connecting":"ҚОСЫЛУ...",
		"network_enter_room_code":"АЛТЫ ТАҢБАЛЫ БӨЛМЕ КОДЫН ЕНГІЗ НЕМЕСЕ ДОС ШАҚЫРУЫН ҚАБЫЛДА.",
		"network_connected":"ОЙЫНШЫ ҚОСЫЛДЫ",
		"network_disconnected":"БАЙЛАНЫС ҮЗІЛДІ",
		"network_host_created":"БӨЛМЕ ҚҰРЫЛДЫ — UDP ПОРТЫ 24567",
		"network_error":"ЖЕЛІ ҚАТЕСІ",
		"network_hint":"КІРУ НҮКТЕСІ / БІР WI-FI: екі құрылғыны бір желіге қос. Хост бөлме ашады, екінші ойыншы төменде хосттың жергілікті IP-ін енгізеді. Код бойынша табу істемесе, IP қолдан. Басқа желілер үшін VPN қажет.",
		"cancel":"БАС ТАРТУ",
		"version_title":"PIRATE SEA 0.46.0 PRE-RELEASE 4 — ACHIEVEMENT AND EVENT", "convoy_1":"Алғашқы эскорт — Конвойды қорғауда 1 рет ойнау", "convoy_3":"Керуен күзетшісі — Конвойды қорғауда 3 рет ойнау", "convoy_5":"Теңіз қорғаушысы — Конвойды қорғауда 5 рет ойнау", "convoy_10":"Конвой ардагері — Конвойды қорғауда 10 рет ойнау", "convoy_25":"Сауда бұғазының шебері — Конвойды қорғауда 25 рет ойнау", "pvp_first_battle":"Алғашқы шақыру — PvP матчында 1 рет ойнау", "pvp_first_win":"Дүркін шебері — PvP режимінде алғаш рет жеңу", "pvp_10_wins":"Арена адмиралы — PvP режимінде 10 рет жеңу", "pvp_25_kills":"Флотты талқандаушы — PvP режимінде 25 кеме батыр", "hunt_first_boss":"Тұңғиық аңшысы — алғашқы теңіз құбыжығын жеңу", "hunt_3_bosses":"Толқын бағындырушы — 3 теңіз құбыжығын жеңу", "hunt_10_bosses":"Кракен жауы — 10 теңіз құбыжығын жеңу", "hunt_abyssal_legend":"Тұңғиық аңызы — 25 теңіз құбыжығын жеңу", "last_first_win":"Соңғы ту — «Соңғы капитан» режимінде 1 рет жеңу", "last_3_wins":"Қызыл тірі қалған — «Соңғы капитан» режимінде 3 рет жеңу", "last_10_wins":"Тірі қалғандар патшасы — «Соңғы капитан» режимінде 10 рет жеңу", "last_25_wins":"Соңғы теңіз әміршісі — «Соңғы капитан» режимінде 25 рет жеңу",
		"last_run":"Соңғы сапар — толқын %d, кеме %d, сандық %d, тиын %d",
		"upgrade_hull":"Бекітілген корпус",
		"upgrade_cannons":"Жақсартылған зеңбіректер",
		"upgrade_sails":"Жылдам желкендер",
		"upgrade_reload":"Жылдам қайта оқтау",
		"upgrade_armor":"Сауыт",
		"desc_hull":"Әр деңгейде ең көп HP +15",
		"desc_cannons":"Әр деңгейде зеңбірек зияны +10%",
		"desc_sails":"Әр деңгейде жылдамдық +5%",
		"desc_reload":"Әр деңгейде қайта оқтау уақыты −8%",
		"desc_armor":"Әр деңгейде келетін зиян −5%",
		"network_local_address":"ХОСТЫҢ ЖЕРГІЛІКТІ IP-МЕКЕНЖАЙЫ: %s",
		"profile":"ОЙЫНШЫ ПРОФИЛІ",
		"play_section":"ОЙНАУ", "ship_section":"КЕМЕ", "profile_section":"ПРОФИЛЬ", "settings_section":"БАПТАУЛАР", "story_game":"ОҚИҒАЛЫ РЕЖИМ", "mode_select":"ОЙЫН РЕЖИМІН ТАҢДАУ", "mode_voyage":"САЯХАТ", "mode_convoy":"КОНВОЙДЫ ҚОРҒАУ", "weekly_event_locked":"🔒 АПТАЛЫҚ ОҚИҒА — SOON...", "weekly_event_hint":"Апталық оқиға жаңартудың келесі бөлігінде қолжетімді болады.", "what_new":"НЕ ЖАҢАЛЫҚ?", "convoy_objective":"КОНВОЙДЫ ҚОРҒАУ: жетті %d/%d • жоғалды %d", "convoy_repair_status":"ЖӨНДЕУ R: %d", "seconds_short":"с",
		"profile_name":"СЕНІҢ ЛАҚАП АТЫҢ",
		"profile_hint":"Кездейсоқ теңіз лақап атын алу үшін өрісті бос қалдыр.",
		"profile_save":"ПРОФИЛЬДІ САҚТАУ",
		"room_code":"БӨЛМЕ КОДЫ",
		"room_code_hint":"Телефон кіру нүктесі (Hotspot) арқылы ойнау үшін екінші ойыншыны хосттың кіру нүктесіне қосып, төменде хосттың жергілікті IP-ін енгіз. Қашықтан ойнау үшін VPN қажет.",
		"room_code_not_found":"МҰНДАЙ КОДЫ БАР БӨЛМЕ ЖЕЛІДЕН ТАБЫЛМАДЫ",
		"network_code_unavailable":"Код бойынша іздеу қолжетімсіз — хосттың IP-мекенжайын қолдан.",
		"teammate":"СЕРІКТЕС",
		"health":"ДЕНСАУЛЫҚ",
		"buffs":"КҮШЕЙТКІШТЕР",
		"no_effects":"Жоқ",
		"nick_captain":"Кеме капитаны",
		"nick_sea_wolf":"Теңіз қасқыры",
		"nick_sea_storm":"Теңіз дауылы",
		"nick_wave_lord":"Толқын әміршісі",
		"network_port":"Порт: %d",
		"network_player_joined":"ОЙЫНШЫ БӨЛМЕГЕ ҚОСЫЛДЫ",
		"network_wait_host":"ҚОСЫЛДЫ — ХОСТТЫҢ ОЙЫНДЫ БАСТАУЫН КҮТІП ТҰР",
		"start_game":"ОЙЫНДЫ БАСТАУ",
		"promo_codes":"ПРОМОКОДТАР",
		"promo_title":"ПРОМОКОДТЫ ЕНГІЗ",
		"promo_activate":"БЕЛСЕНДІРУ",
		"promo_success":"ПРОМОКОД БЕЛСЕНДІРІЛДІ.",
		"promo_invalid":"ПРОМОКОД ҚАТЕ.",
		"promo_used":"КОД ҚОЛДАНЫЛҒАН НЕМЕСЕ БЕЛСЕНДІРУ САНЫ АЯҚТАЛҒАН.",
		"friends":"ДОСТАР", "friend_id":"ОЙЫНШЫ ID-І", "friend_search":"ЛАҚАП АТ БОЙЫНША ІЗДЕУ", "friend_search_placeholder":"Ойыншының лақап атын енгіз", "friend_search_by_id":"ОЙЫНШЫНЫ ID БОЙЫНША ІЗДЕУ", "friend_search_id_placeholder":"ID енгіз, мысалы PS-727F020D", "friend_search_id_button":"ID БОЙЫНША ІЗДЕУ", "friend_id_invalid":"PS- және 8 таңбадан тұратын дұрыс ID енгіз.", "friend_incoming":"КЕЛГЕН СҰРАУЛАР", "friend_list":"ДОСТАРЫҢ", "friend_invites":"ЛОББИГЕ ШАҚЫРУЛАР", "friend_no_results":"Ойыншылар табылмады.", "friend_no_requests":"Келген сұраулар жоқ.", "friend_no_friends":"Достар тізімі әзірге бос.", "friend_no_invites":"Лоббиге шақырулар жоқ.", "friend_online":"ЖЕЛІДЕ", "friend_offline":"ЖЕЛІДЕ ЕМЕС", "friend_add":"ДОСҚА ҚОСУ", "friend_accept":"ҚАБЫЛДАУ", "friend_decline":"ҚАБЫЛДАМАУ", "friend_invite":"ЛОББИГЕ ШАҚЫРУ", "friend_invite_sent":"Шақыру жіберілді.", "friend_invite_received":"%s ойыншысынан шақыру", "friend_join":"ҚОСЫЛУ", "friend_room_only_host":"Достарды шақыру үшін алдымен лобби құр.", "friend_joining":"Досыңның лоббиіне қосылуда...", "friend_request_sent":"Достық сұрауы жіберілді.", "friend_request_done":"Достар тізімі жаңартылды.", "friend_refresh":"ДОСТАРДЫ ЖАҢАРТУ", "friend_add_id":"ID БОЙЫНША ҚОСУ", "friend_lan_hint":"Достарды іздеу және шақыру бір жергілікті желіде немесе VPN желісінде жұмыс істейді. Сервер мен мекенжай қажет емес.", "friend_id_placeholder":"Досыңның ID-ін енгіз: PS-1234ABCD", "friend_bad_id":"PS-XXXXXXXX пішіміндегі дұрыс ID енгіз.", "friend_self_id":"ID қате немесе бұл өз ID-ің.", "friend_already_added":"Бұл ойыншы достар тізімінде бар.", "friend_request_sent_local":"Сұрау жіберілді. Досың бір LAN/VPN желісінде онлайн болып, оны қабылдауы керек.", "friend_request_failed_local":"Сұрауды жіберу мүмкін болмады. Досыңның сол LAN/VPN желісінде екенін тексер.", "friend_request_received_local":"%s ойыншысынан достық сұрауы [%s]", "friend_added_local":"%s ойыншысы достарға қосылды.", "friend_request_declined_local":"%s ойыншысы достық сұрауын қабылдамады.", "friend_list_empty_local":"Достар тізімі бос. Жоғарыға ID енгіз.", "friend_requests_empty_local":"Келген сұраулар жоқ.", "friend_invites_empty_local":"Лоббиге шақырулар жоқ.", "friend_room_invite_local":"%s сені %s бөлмесіне шақырды", "friend_room_accept_local":"ҚАБЫЛДАУ ЖӘНЕ ҚОСЫЛУ", "friend_room_decline_local":"ҚАБЫЛДАМАУ", "friend_invite_ready_local":"Шақыру жіберілді.", "friend_invite_failed_local":"Шақыру жіберілмеді: досың сол LAN/VPN желісінде болуы керек.", "friend_room_needed_local":"Алдымен ашық лобби құр.", "friend_add_first_local":"Алдымен Профиль → Достар бөлімінде ID бойынша қос.",
		"ships":"ҚОЛЖЕТІМДІ КЕМЕЛЕР", "ship_standard":"СТАНДАРТТЫ КЕМЕ", "ship_corsair":"ТЕҢІЗ СҰҢҚАРЫ", "ship_ironclad":"ТЕМІР САУЫТТЫ КЕМЕ", "ship_stormcaller":"ДАУЫЛ ШАҚЫРУШЫ", "ship_sunforged":"КҮН ФРЕГАТЫ", "ship_phantom":"ЕЛЕС КОРСАРЫ", "ship_standard_desc":"Арнайы артықшылықтары жоқ теңгерімді кеме.", "ship_corsair_desc":"Инерциялық желкендер: 2 секунд жүрген соң жылдамдық +18%-ға дейін өседі; қайта оқтау +10%, бірақ ең көп HP −10%.", "ship_ironclad_desc":"Сауытты корпус: ең көп HP +35%, зиянға төзімділік +12%, әр 18 секунд сайын бір күшті соққыны 65%-ға азайтады; жылдамдық −18%.", "ship_stormcaller_desc":"Дауыл зеңбіректері: зеңбірек зияны +20%; әр 4-ші дүркін ату 2 жақын жауға найзағай түсіреді.", "ship_sunforged_desc":"Күн сауыты әр 12 секунд сайын 8 HP қалпына келтіреді.", "ship_phantom_desc":"Елес ізі әр 16 секунд сайын бір соққыдан қорғайды; жылдамдық +8%.", "ship_sea_hawk":"Теңіз сұңқары", "ship_sea_hawk_desc":"Өте жылдам, HP аз. [R]: 5 с жылдамдық.", "ship_royal_frigate":"Корольдік фрегат", "ship_royal_frigate_desc":"Жоғары HP, баяу. [R]: 5 с шабуыл күші.", "ship_golden_wanderer":"Алтын кезбе", "ship_golden_wanderer_desc":"Теңгерімді кеме. [R]: 3 с қалқан.", "ship_ice_blade":"Мұз жүзі", "ship_ice_blade_desc":"Арктикалық кеме. [R]: 4 с мұздату.", "ship_wave_lord":"Толқын Әміршісі", "ship_wave_lord_desc":"Тек сандықтан (1%). [R]: Толқынмен итеру.", "ship_selected":"ТАҢДАЛДЫ", "ship_select":"КЕМЕНІ ТАҢДАУ", "ship_buy":"КЕМЕНІ САТЫП АЛУ"
	}
}

var player: CharacterBody2D
var score := 0
var high_score := 0
var spawn_timer := 0.0
var enemy_spawn_timer := 0.0
var enemy_spawn_index := 0
var player_hp := 100.0
var powerup_spawn_timer := 0.0
var powerup_spawn_index := 0
var anti_fog_active := false
var headwind_direction := Vector2.ZERO
var island_data: Array[Dictionary] = []
var secret_cove_chests_spawned := false
var active_powerups: Dictionary = {}
var permanent_boosts: Dictionary = {}
var found_powerups: Dictionary = {}
var found_anti_powerups: Dictionary = {}
var secret_cove_found := false
var sea_time := 0.0
var coins := 0
var upgrade_levels: Dictionary = {"hull":0, "cannons":0, "sails":0, "reload":0, "armor":0}
var owned_ships: Array = ["standard"]
var selected_ship_id := "standard"
var stormcaller_volley_count := 0
var friend_player_id := ""
var friend_screen_open := false
var friend_active_tab := "friends"
var friend_id_search_query := ""
var friend_ids: Array[String] = []
var friend_pending_outgoing: Array[String] = []
var friend_incoming_requests: Array[Dictionary] = []
var friend_room_invites: Array[Dictionary] = []
var friend_udp_socket: PacketPeerUDP
var friend_udp_ready := false
var friend_udp_announce_timer := 0.0
var friend_presence_seen: Dictionary = {}
var friend_profiles: Dictionary = {}
var network_lobby_profiles: Dictionary = {}
var network_guest_run_coins_spent := 0
var remote_player_id := ""
var remote_player_coins_available := 0
var total_runs := 0
var convoy_games_played := 0
var total_kills := 0
var total_chests := 0
var total_playtime := 0.0
var best_wave := 1
var best_run_kills := 0
var last_run_kills := 0
var last_run_chests := 0
var last_run_wave := 1
var last_run_coins := 0
var run_kills := 0
var run_chests := 0
var reward_chests_opened := 0
var chest_opening_active := false
var chest_roll_elapsed := 0.0
var chest_roll_step_timer := 0.0
var chest_roll_results: Array[Dictionary] = []
var chest_roll_labels: Array[Label] = []
var chest_roll_summary: Label
var chest_results_container: VBoxContainer
var chest_open_buttons: Array[Button] = []
var chest_back_button: Button
var chest_reel_banner: Label
var chest_pity_label: Label
var chest_pity_counter := 0
var chest_reveal_index := 0
const REWARD_CHEST_COST := 250
var fog_visibility_refresh_timer := 0.0
var fog_visibility_applied := false
var _had_world_overlay := false

const CREW_MAX_ACTIVE := 4
const CREW_MAX_LEVEL := 5
const CREW_ORDER := ["first_mate", "boatswain", "gunner", "navigator", "lookout", "shipwright", "quartermaster", "doctor", "cook"]
const CREW_ROLES := {
	"first_mate": {"icon": "⚔", "hire_cost": 500, "ru": "Старпом", "en": "First Mate", "kk": "Бас көмекші", "desc_ru": "+6% к урону пушек за ур. (до +30%)", "desc_en": "+6% cannon damage per lvl (up to +30%)", "desc_kk": "Зеңбірек зақымы деңгей сайын +6%"},
	"boatswain": {"icon": "⛵", "hire_cost": 450, "ru": "Боцман", "en": "Boatswain", "kk": "Боцман", "desc_ru": "+5% скорости и -12% штрафа ветра за ур.", "desc_en": "+5% speed & -12% headwind penalty per lvl", "desc_kk": "Жылдамдық +5% және қарсы жел -12%"},
	"gunner": {"icon": "💥", "hire_cost": 550, "ru": "Канонир", "en": "Gunner", "kk": "Зеңбірекші", "desc_ru": "-5% к перезарядке пушек за ур. (до -25%)", "desc_en": "-5% reload cooldown per lvl (up to -25%)", "desc_kk": "Қайта оқтау уақыты -5% деңгей сайын"},
	"navigator": {"icon": "🧭", "hire_cost": 500, "ru": "Штурман", "en": "Navigator", "kk": "Штурман", "desc_ru": "+12% длит. бонусов и +35 радиус магнита за ур.", "desc_en": "+12% boost duration & +35 magnet range per lvl", "desc_kk": "Бонус ұзақтығы +12% және магнит +35"},
	"lookout": {"icon": "🔭", "hire_cost": 450, "ru": "Вперёдсмотрящий", "en": "Lookout", "kk": "Бақылаушы", "desc_ru": "+5% шанс x2 монет с врага за ур.", "desc_en": "+5% chance for x2 coins per kill per lvl", "desc_kk": "Жаудан x2 тиын мүмкіндігі +5%"},
	"shipwright": {"icon": "🔨", "hire_cost": 650, "ru": "Плотник", "en": "Shipwright", "kk": "Ағаш шебері", "desc_ru": "+8% макс. HP и +30 HP ремонта конвоя за ур.", "desc_en": "+8% max HP & +30 convoy repair HP per lvl", "desc_kk": "Макс. HP +8% және конвой жөндеуі +30 HP"},
	"quartermaster": {"icon": "💰", "hire_cost": 700, "ru": "Квартирмейстер", "en": "Quartermaster", "kk": "Квартирмейстер", "desc_ru": "+10% монет и -6% цены торговца за ур.", "desc_en": "+10% coins & -6% merchant price per lvl", "desc_kk": "Тиындар +10% және саудагер жеңілдігі 6%"},
	"doctor": {"icon": "➕", "hire_cost": 800, "ru": "Врач", "en": "Ship Doctor", "kk": "Кеме дәрігері", "desc_ru": "+0.8 HP/сек регенерации корпуса в бою за ур.", "desc_en": "+0.8 HP/sec passive hull regen per lvl", "desc_kk": "Шайқаста секундына +0.8 HP қалпына келтіру"},
	"cook": {"icon": "🍲", "hire_cost": 600, "ru": "Кок", "en": "Ship Cook", "kk": "Аспаз", "desc_ru": "+4% брони за ур. и +1 ремонт конвоя в бою", "desc_en": "+4% armor per lvl & +1 convoy repair charge", "desc_kk": "Сауыт +4% және конвойға +1 жөндеу"}
}
var crew_levels: Dictionary = {}
var crew_active_ids: Array[String] = []
var run_time := 0.0
var run_earned_coins := 0
var run_finished := false
var found_new_ships: Dictionary = {}
var shipyard_tab := "upgrades"
var almanac_tab := "ships"
var almanac_fleet_side := "enemy"
var almanac_page := 0
var almanac_selected_ship_id := "enemy_0"
var seen_events: Dictionary = {}
var fire_cooldown := 0.0
var sea_event_timer := 38.0
var active_event := ""
var event_remaining := 0.0
var storm_direction := Vector2.ZERO
var storm_next_strike := 0.0
var storm_warning_remaining := 0.0
var storm_target_type := ""
var storm_target_position := Vector2.ZERO
var storm_target_enemy: Node2D
var lightning_flash_remaining := 0.0
var lightning_flash_position := Vector2.ZERO
var merchant_ref: Node2D
var merchant_used := false
var merchant_traded_peers: Dictionary = {}
var event_label: Label
var treasure_hint: Label
var hud: Label
var voyage_label: Label
var boost_label: Label
var wind_indicator: Label
var fog_overlay: ColorRect
var fog_material: ShaderMaterial
var ocean_material: ShaderMaterial
var storm_visual_strength := 0.0
var camera_ref: Camera2D
var camera_shake := 0.0
var screen_fx_node: Control
var achievement_label: Label
var achievement_panel: ColorRect
var achievement_timer := 0.0
var achievement_toast: Node
var whirlpool_node: Node2D
var whirlpool_damage_cd := 0.0
var golden_barrel_node: Node2D
var fog_visual_strength := 0.0
var unlocked: Dictionary = {}
var voyage := 1
var language := "ru"
var game_active := false
var game_layer: Node2D
var ui_layer: CanvasLayer
var menu_root: Control
var menu_content: VBoxContainer
var battle_ui: Control
var mobile_controls: Control
var mobile_ability_button: Button
var mobile_trade_button: Button = null
var mobile_joystick: Control
var mobile_fire_held := false
var mobile_aim_timer := 0.0
var hud_sync_timer := 0.0
var mobile_button_scale := 1.0
var mobile_button_scale_label: Label
var mobile_auto_attack_enabled := true
const MOBILE_DIRECTION_ACTIONS := ["ui_left", "ui_right", "ui_up", "ui_down"]
var music_player: AudioStreamPlayer
var music_enabled := true
var sfx_enabled := true
var music_volume := 1.0
var sfx_volume := 1.0
var music_volume_label: Label
var sfx_volume_label: Label
var screen_resolution := "1280x720"
var target_fps := 60
var fps_value_label: Label
var current_music: AudioStream
var interface_theme: Theme
var pause_overlay: Control
var defeat_overlay: Control
var ability_status_label: Label
var bonus_chests := 0
var run_bosses_killed := 0
var last_endless_boss_wave := 0
var active_endless_boss: Node2D = null
var chest_reward_popup: Control = null
var loser_confirm_overlay: Control = null
var network_status_label: Label
var network_address_input: LineEdit
var network_room_code_input: LineEdit
var network_peer: ENetMultiplayerPeer
var network_discovery_socket: PacketPeerUDP
var network_room_code := ""
var network_peer_connected := false
var network_room_code_label: Label
var network_notification_panel: ColorRect
var promo_imba_redeemed := false
var promo_many_money_uses := 0
# Story campaign state. Progress is stored separately from endless-voyage records.
var story_mode_active := false
var game_mode_id := "voyage" # voyage | convoy | pvp | hunt | last_captain
var new_modes_controller: Node
var new_mode_results_overlay: Control
var new_mode_stats: Dictionary = {
	"pvp_matches": 0,
	"pvp_wins": 0,
	"pvp_kills": 0,
	"hunt_runs": 0,
	"hunt_bosses": 0,
	"last_matches": 0,
	"last_wins": 0
}
var network_selected_mode := "voyage"
var network_mode_option: OptionButton
var network_story_mission_option: OptionButton
var network_selected_story_mission_id := 0
var convoy_completed := 0
var convoy_lost := 0
var convoy_game_finished := false
var convoy_repairs_remaining := 3
var convoy_repair_cooldown := 0.0
const CONVOY_SHIP_COUNT := 3
const CONVOY_REPAIR_AMOUNT := 180.0
const CONVOY_REPAIR_COOLDOWN := 12.0
var convoy_status_label: Label
var convoy_status_panel: ColorRect
var kraken_boss
var iron_king_boss
var iron_king_defeated := false
var iron_king_finale_started := false
var kraken_boss_spawned := false
var kraken_defeated := false
var kraken_health_panel: ColorRect
var kraken_health_fill: ColorRect
var kraken_health_label: Label
var kraken_lightning_timer := 0.0
var kraken_lightning_warning_remaining := 0.0
var kraken_lightning_flash_remaining := 0.0
var kraken_lightning_position := Vector2.ZERO
var kraken_lightning_warning_active := false
var kraken_trophy_count := 0
var story_mission_id := 0
var story_completed_missions := 0
var story_completion_panel: Control
var story_objective_label: Label
var story_mission_complete := false
var story_enemy_kill_counts: Dictionary = {}
var story_bonus_completed := false
var story_bonus_reward := 0
var story_spawn_queue: Array[int] = []
var story_dialogue_panel: Control
var story_dialogue_lines: Array[Dictionary] = []
var story_dialogue_index := 0
var story_dialogue_speaker_label: Label
var story_dialogue_text_label: Label
var story_dialogue_button: Button
var story_dialogue_active := false
var nicholas_recruited := false
var chapter2_mission1_stage := 0
var chapter2_upgrade_levels: Dictionary = {"hull":0, "cannons":0, "sails":0, "reload":0, "maneuverability":0}
var chapter2_spawn_center := Vector2(1450.0, 810.0)
var chapter2_dialogue_next_action := ""
var chapter2_join_panel: Control
var chapter2_interact_button: Button
var chapter2_regen_collected := false
var chapter2_general_mission_id := -1
var chapter2_general_mission_stage := 0
var selected_shell_type := "standard"
var shell_selector: OptionButton
var chapter2_nicholas_deck: Node2D
var chapter2_island_actor: Node2D
var martin_recruited := false
var martin_double_cannon_unlocked := false
var martin_ricochet_unlocked := false

# --- Nicholas's 3 Active Inventions Balance Settings ---
const NICHOLAS_INVENTION_COST := 2000
const NICHOLAS_BROADSIDE_DAMAGE := 65.0
const NICHOLAS_BROADSIDE_SHOTS_PER_SIDE := 3
const NICHOLAS_BROADSIDE_SPEED := 640.0
const NICHOLAS_BROADSIDE_COOLDOWN := 10.0

const NICHOLAS_BARRIER_DURATION := 5.0
const NICHOLAS_BARRIER_SHIELD_HP := 180.0
const NICHOLAS_BARRIER_COOLDOWN := 14.0

const NICHOLAS_STEAM_DURATION := 4.0
const NICHOLAS_STEAM_SPEED_MULT := 1.65
const NICHOLAS_STEAM_COOLDOWN := 11.0

var nicholas_broadside_unlocked := false
var nicholas_barrier_unlocked := false
var nicholas_steam_unlocked := false
var nicholas_broadside_cd := 0.0
var nicholas_barrier_active := 0.0
var nicholas_barrier_cd := 0.0
var nicholas_steam_active := 0.0
var nicholas_steam_cd := 0.0
var nicholas_steam_trail_timer := 0.0
var nicholas_hud_broadside_btn: Button
var nicholas_hud_barrier_btn: Button
var nicholas_hud_steam_btn: Button
var nicholas_auto_repair_level := 0
var nicholas_auto_repair_timer := 0.0
var chapter3_martin_deck: Node2D
var chapter3_martin_actor: Node2D
var chapter3_martin_stage := 0
var chapter3_iron_king_v2_boss: Node2D
var chapter3_iron_king_v2_spawned := false
var chapter3_iron_king_v2_defeated := false
var chapter3_overlord_boss: Node2D
var chapter3_overlord_defeated := false
var chapter3_convoy_total := 0
var chapter3_convoy_completed := 0
var chapter3_convoy_lost := 0
var chapter3_convoy_target := 0
var chapter3_dialogue_portrait: TextureRect
var chapter3_martin_choice_panel: Control
var chapter3_pending_research_dialogue := -1
var chapter3_mid_scene_shown := false
var chapter3_ik2_phase_scene_shown := false
var chapter3_overlord_phase_scene_shown := false
var network_join_code := ""
var network_discovery_pending := false
var network_discovery_timer := 0.0
var network_discovery_retry_timer := 0.0
var network_world_sync_timer := 0.0
var next_network_enemy_id := 1
var next_network_treasure_id := 1
var next_network_powerup_id := 1
var network_replica_mines: Dictionary = {}
var network_replica_enemies: Dictionary = {}
var network_replica_treasures: Dictionary = {}
var network_replica_powerups: Dictionary = {}
var next_network_mine_id := 1
var network_event_visual: Node2D
var network_event_visual_type := ""
var wreck_ref: Node2D
var player_nickname := ""
var selected_avatar_id := 1
var selected_frame_id := ""
var unlocked_frames: Dictionary = {}
var profile_created_at := ""
var total_wins := 0
var total_losses := 0
var total_bosses_defeated := 0
var net_matches_played := 0
var net_wins := 0
var net_losses := 0
var net_kills := 0
var ship_playtime_seconds: Dictionary = {}
var strongest_defeated_boss := "none"
var captain_level := 0
var nicholas_workshop_tab := "all"
var net_manager: Node = null
var supabase_client: Node = null
var player_nickname_key := "captain"
var remote_player_nickname := ""
var remote_player_custom_nickname := ""
var remote_player_nickname_key := "captain"
var remote_player_hp := 100.0
var remote_player_max_hp := 100.0
var remote_player_boosts: Array = []
var remote_ship_label: Label
var player_name_label: Label
var teammate_panel: ColorRect
var teammate_info_label: Label
const AUTO_NICKNAME_KEYS := ["captain", "sea_wolf", "sea_storm", "wave_lord"]
var network_mode_enabled := false
var network_is_server := false
var network_status_text := ""
var network_sync_timer := 0.0
var remote_ship_node: Node2D
var remote_players: Dictionary = {}
const NETWORK_PORT := 24567
const DISCOVERY_PORT := 24568
const FRIEND_PORT := 24569
const ROOM_CODE_ALPHABET := "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
const SHIP_ORDER := ["standard", "corsair", "ironclad", "stormcaller", "sunforged", "phantom", "sea_hawk", "royal_frigate", "golden_wanderer", "ice_blade", "wave_lord"]
const SHIP_PRICES := {"standard":0, "corsair":1500, "ironclad":2400, "stormcaller":3200, "sunforged":4100, "phantom":4600, "sea_hawk":4800, "royal_frigate":5400, "golden_wanderer":5800, "ice_blade":6200, "wave_lord":-1}
const SHIP_STATS := {
	"standard":{"speed":1.0, "hp":1.0, "armor":0.0, "reload":1.0, "damage":1.0},
	"corsair":{"speed":1.0, "hp":0.90, "armor":0.0, "reload":0.90, "damage":1.0},
	"ironclad":{"speed":0.82, "hp":1.35, "armor":0.12, "reload":1.0, "damage":1.0},
	"stormcaller":{"speed":1.0, "hp":1.0, "armor":0.0, "reload":1.0, "damage":1.20},
	"sunforged":{"speed":1.04, "hp":1.08, "armor":0.02, "reload":1.0, "damage":1.0},
	"phantom":{"speed":1.08, "hp":0.92, "armor":0.0, "reload":0.94, "damage":1.08},
	"sea_hawk":{"speed":1.24, "hp":0.72, "armor":0.0, "reload":0.92, "damage":0.96},
	"royal_frigate":{"speed":0.88, "hp":0.96, "armor":0.14, "reload":1.06, "damage":1.12},
	"golden_wanderer":{"speed":1.06, "hp":0.80, "armor":0.03, "reload":0.95, "damage":1.05},
	"ice_blade":{"speed":1.04, "hp":0.84, "armor":0.04, "reload":0.96, "damage":1.08},
	"wave_lord":{"speed":1.12, "hp":0.88, "armor":0.08, "reload":0.90, "damage":1.15}
}
const CREW_RARITY := {
	"boatswain":"common", "lookout":"common",
	"gunner":"uncommon", "cook":"uncommon",
	"first_mate":"rare", "navigator":"rare",
	"shipwright":"epic", "quartermaster":"epic",
	"doctor":"legendary"
}

func _is_mobile_platform() -> bool:
	return OS.has_feature("mobile") or OS.has_feature("android") or OS.has_feature("ios")

func _ready() -> void:
	net_manager = NetManagerScript.new()
	add_child(net_manager)
	supabase_client = SupabaseClientScript.new()
	add_child(supabase_client)
	process_mode = Node.PROCESS_MODE_ALWAYS
	randomize()
	if not InputMap.has_action("interact"):
		InputMap.add_action("interact")
	var interact_key := InputEventKey.new()
	interact_key.physical_keycode = KEY_E
	InputMap.action_add_event("interact", interact_key)
	if not InputMap.has_action("repair_convoy"):
		InputMap.add_action("repair_convoy")
	var repair_key := InputEventKey.new()
	repair_key.physical_keycode = KEY_R
	InputMap.action_add_event("repair_convoy", repair_key)
	_load_progress()
	if _is_mobile_platform():
		# A stable 60 FPS cap is a reasonable default for phones and avoids wasting battery.
		target_fps = 60
	_ensure_friend_identity()
	_ensure_friend_udp_socket()
	_apply_screen_resolution()
	_apply_target_fps()
	game_layer = Node2D.new()
	game_layer.name = "GameLayer"
	game_layer.visible = false
	add_child(game_layer)
	var living_ocean := LivingOceanScript.new()
	living_ocean.name = "LivingOcean"
	game_layer.add_child(living_ocean)
	achievement_toast = AchievementToastScript.new()
	achievement_toast.name = "AchievementToast"
	add_child(achievement_toast)
	ui_layer = CanvasLayer.new()
	interface_theme = Theme.new()
	interface_theme.default_font = UI_FONT
	add_child(ui_layer)
	game_layer.process_mode = Node.PROCESS_MODE_PAUSABLE
	ui_layer.process_mode = Node.PROCESS_MODE_ALWAYS
	_setup_audio()
	multiplayer.peer_connected.connect(_on_network_peer_connected)
	multiplayer.peer_disconnected.connect(_on_network_peer_disconnected)
	multiplayer.connected_to_server.connect(_on_network_connected_to_server)
	multiplayer.connection_failed.connect(_on_network_connection_failed)
	multiplayer.server_disconnected.connect(_on_network_server_disconnected)
	new_modes_controller = NewModesControllerScript.new()
	new_modes_controller.name = "NewModesController"
	new_modes_controller.set("game", self)
	add_child(new_modes_controller)
	_show_main_menu()

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		_release_mobile_inputs()

func _process(delta: float) -> void:
	_process_friend_packets()
	friend_udp_announce_timer += delta
	if friend_udp_announce_timer >= 8.0:
		friend_udp_announce_timer = 0.0
		_announce_friend_presence()
	_poll_room_discovery(delta)
	if get_tree().paused:
		return
	_process_reward_chest_roll(delta)
	if not game_active:
		return
	sea_time += delta
	run_time += delta
	if game_mode_id == "convoy":
		convoy_repair_cooldown = maxf(0.0, convoy_repair_cooldown - delta)
	_check_story_objective()
	if game_mode_id == "convoy" and (not network_mode_enabled or network_is_server):
		if convoy_completed + convoy_lost >= CONVOY_SHIP_COUNT:
			_finish_convoy_mode(convoy_completed >= 2)
	if achievement_timer > 0.0:
		achievement_timer = maxf(0.0, achievement_timer - delta)
		if achievement_timer <= 0.0:
			if is_instance_valid(achievement_panel):
				achievement_panel.visible = false
			if is_instance_valid(achievement_label):
				achievement_label.visible = false
	if story_mission_complete or convoy_game_finished:
		return
	if story_mode_active and story_mission_id == 9 and kraken_boss_spawned and not kraken_defeated:
		_process_kraken_weather(delta)
	var kraken_storm_active := story_mode_active and story_mission_id == 9 and kraken_boss_spawned and not kraken_defeated
	storm_visual_strength = move_toward(storm_visual_strength, 1.0 if active_event == "storm" or kraken_storm_active else 0.0, delta * 0.65)
	fog_visual_strength = move_toward(fog_visual_strength, 1.0 if active_event == "fog" else 0.0, delta * 0.55)
	if is_instance_valid(ocean_material):
		ocean_material.set_shader_parameter("u_time", sea_time)
		ocean_material.set_shader_parameter("u_storm", storm_visual_strength)
	if is_instance_valid(screen_fx_node):
		screen_fx_node.set("storm_strength", storm_visual_strength)
		screen_fx_node.set("fog_strength", fog_visual_strength)
		screen_fx_node.set("lightning_flash", clampf(lightning_flash_remaining / 0.22, 0.0, 1.0) * 0.35)
	_process_new_sea_events(delta)
	if is_instance_valid(camera_ref):
		if camera_shake > 0.05:
			camera_ref.offset = Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)) * camera_shake
			camera_shake = maxf(0.0, camera_shake - delta * 28.0)
		else:
			camera_shake = 0.0
			camera_ref.offset = Vector2.ZERO
	fire_cooldown = maxf(0.0, fire_cooldown - delta)
	if mobile_fire_held and mobile_auto_attack_enabled and is_instance_valid(player):
		mobile_aim_timer -= delta
		if mobile_aim_timer <= 0.0:
			mobile_aim_timer = 0.18
			_mobile_aim_at_nearest_enemy()
		_fire_cannon()
	elif not _is_mobile_platform() and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_instance_valid(player) and not story_dialogue_active:
		var hovered := get_viewport().gui_get_hovered_control()
		if not (hovered is BaseButton):
			_fire_cannon()
	var world_authority := not network_mode_enabled or network_is_server
	if world_authority:
		var chapter1_story := story_mode_active
		if not chapter1_story and game_mode_id not in ["pvp", "last_captain"]:
			sea_event_timer -= delta
			if active_event != "":
				event_remaining -= delta
				if active_event == "storm":
					_update_storm(delta)
				if event_remaining <= 0.0:
					_end_sea_event()
			elif sea_event_timer <= 0.0:
				_trigger_sea_event()
		spawn_timer += delta
		enemy_spawn_timer += delta
		powerup_spawn_timer += delta
		# Wave progression is kill-based: every five enemy ships starts a new wave.
		voyage = 1 + int(score / 5)
		_check_wave_achievements()
		var spawn_interval := maxf(0.9, 3.8 - float(voyage - 1) * 0.18)
		if voyage <= 10:
			spawn_interval *= 0.78
		if game_mode_id == "convoy":
			spawn_interval = maxf(2.4, 4.6 - float(voyage - 1) * 0.08)
		if not story_mode_active and game_mode_id not in ["pvp", "last_captain"] and spawn_timer >= maxf(1.5, 3.5 - float(voyage - 1) * 0.10):
			spawn_timer = 0.0
			if get_tree().get_nodes_in_group("treasures").size() < 5:
				_spawn_treasure()
		if _chapter2_system_active() and nicholas_auto_repair_level > 0 and not story_dialogue_active and is_instance_valid(player):
			var ar_max := float(player.get("max_hp"))
			if player_hp > 0.0 and player_hp < ar_max:
				var ar_intervals := [0.0, 3.0, 2.0, 1.0]
				var ar_step: float = ar_intervals[clampi(nicholas_auto_repair_level, 0, 3)]
				nicholas_auto_repair_timer += delta
				if nicholas_auto_repair_timer >= ar_step:
					nicholas_auto_repair_timer = 0.0
					player_hp = minf(ar_max, player_hp + 1.0)
					player.set("hp", player_hp)
					var heal_fx := SeaEffectScript.new()
					heal_fx.effect_type = "explosion"
					heal_fx.effect_color = Color("#54e8a6")
					heal_fx.effect_scale = 0.45
					heal_fx.position = player.global_position
					game_layer.add_child(heal_fx)
					_play_sfx("res://audio/sfx_auto_repair.ogg", -15.0)
					_update_hud()
			else:
				nicholas_auto_repair_timer = 0.0
		if chapter1_story:
			if story_mission_id >= 20 and story_mission_id <= 26:
				if not story_dialogue_active and not story_spawn_queue.is_empty():
					var alive_enemies := get_tree().get_nodes_in_group("enemy_ships").size()
					if enemy_spawn_timer >= 1.65 and alive_enemies < 12:
						enemy_spawn_timer = 0.0
						var room := clampi(14 - alive_enemies, 0, 5)
						var group_count := mini(story_spawn_queue.size(), clampi(randi_range(3, 5), 1, maxi(1, room)))
						for _g in range(group_count):
							var next_ch3_kind: int = story_spawn_queue.pop_front()
							_spawn_enemy_of_kind(next_ch3_kind)
			elif not story_spawn_queue.is_empty():
				# Chapters I-II: spawn short groups instead of one ship per long interval.
				var alive_story_enemies := get_tree().get_nodes_in_group("enemy_ships").size()
				if enemy_spawn_timer >= 0.85 and alive_story_enemies < 9:
					enemy_spawn_timer = 0.0
					var room_story := maxi(1, 9 - alive_story_enemies)
					var story_group_count := mini(story_spawn_queue.size(), mini(room_story, randi_range(2, 3)))
					for _story_spawn in range(story_group_count):
						var next_kind: int = story_spawn_queue.pop_front()
						_spawn_enemy_of_kind(next_kind)
		elif game_mode_id in ["pvp", "hunt", "last_captain"]:
			pass # Dedicated modes use player-versus-player logic or the synchronized Kraken boss.
		else:
			var enemy_limit := mini(12 + (voyage - 1) * 2 + (3 if voyage <= 10 else 0), 36)
			if game_mode_id == "convoy":
				enemy_limit = mini(8 + voyage, 14)
			if _is_mobile_platform():
				enemy_limit = mini(enemy_limit, 18)
				if game_mode_id == "convoy":
					enemy_limit = mini(enemy_limit, 10)
			if not story_mode_active and game_mode_id != "convoy" and voyage >= 20 and voyage % 4 == 0 and voyage > last_endless_boss_wave:
				if voyage >= 50 or _count_alive_endless_bosses() < 1:
					last_endless_boss_wave = voyage
					_spawn_endless_boss(voyage)
			if enemy_spawn_timer >= spawn_interval and get_tree().get_nodes_in_group("enemy_ships").size() < enemy_limit:
				enemy_spawn_timer = 0.0
				var batch_size := 1
				if voyage <= 10 and randf() < 0.30:
					batch_size += 1
				if voyage >= 5 and randf() < minf(0.08 * float(voyage - 4), 0.45):
					batch_size += 1
				if voyage >= 10 and randf() < minf(0.06 * float(voyage - 9), 0.35):
					batch_size += 1
				for spawn_index in range(batch_size):
					if get_tree().get_nodes_in_group("enemy_ships").size() < enemy_limit:
						_spawn_enemy()
	if is_instance_valid(player):
		if is_instance_valid(player_name_label):
			player_name_label.rotation = -player.rotation
			player_name_label.global_position = player.global_position + Vector2(-72.0, -78.0)
		player_hp = float(player.get("hp"))
		if player_hp <= 0.0:
			if network_mode_enabled and game_mode_id in ["pvp", "last_captain", "hunt"]:
				player.set("movement_locked", true)
			else:
				_show_defeat_menu()
				return
	if world_authority:
		if story_mode_active:
			if not story_dialogue_active and powerup_spawn_timer >= 8.0:
				powerup_spawn_timer = 0.0
				_spawn_story_regeneration_powerup()
		elif not story_mode_active and game_mode_id not in ["pvp", "last_captain"] and powerup_spawn_timer >= 7.0:
			powerup_spawn_timer = 0.0
			if get_tree().get_nodes_in_group("powerups").size() < 4:
				_spawn_powerup()
	for key in active_powerups.keys():
		var remaining := float(active_powerups[key]) - delta
		if remaining <= 0.0:
			active_powerups.erase(key)
			if key == "anti_headwind":
				headwind_direction = Vector2.ZERO
				if is_instance_valid(wind_indicator):
					wind_indicator.visible = false
		else:
			active_powerups[key] = remaining
	if is_instance_valid(player):
		var crew_speed_mult := 1.0 + float(_crew_bonus_level("boatswain")) * 0.05
		var crew_hp_mult := 1.0 + float(_crew_bonus_level("shipwright")) * 0.08
		var crew_armor_bonus := float(_crew_bonus_level("cook")) * 0.04
		var crew_regen_rate := float(_crew_bonus_level("doctor")) * 0.8
		var crew_headwind_resist := clampf(1.0 - float(_crew_bonus_level("boatswain")) * 0.12, 0.35, 1.0)
		var chapter2_boost_active := _chapter2_system_active()
		var current_speed := 220.0 * (1.0 + float(_effective_upgrade_level("sails")) * 0.05) * crew_speed_mult
		if chapter2_boost_active:
			current_speed *= 1.0 + float(_chapter2_upgrade_level("sails")) * 0.05
		if active_powerups.has("anti_anchor"):
			current_speed = 115.0
		elif active_powerups.has("anti_fog"):
			current_speed = 180.0
		if active_powerups.has("chest_speed"):
			current_speed = maxf(current_speed, 300.0 * crew_speed_mult)
		if active_powerups.has("wind"):
			current_speed = 360.0 * crew_speed_mult
		var active_player_ship_id := str(player.get("ship_variant"))
		var active_player_ship_stats: Dictionary = SHIP_STATS.get(active_player_ship_id, SHIP_STATS["standard"])
		current_speed *= float(active_player_ship_stats.get("speed", 1.0))
		player.set("speed", current_speed)
		var max_player_hp: float = 50.0 if story_mode_active else (100.0 + float(_effective_upgrade_level("hull")) * 15.0) * float(active_player_ship_stats.get("hp", 1.0)) * crew_hp_mult
		if chapter2_boost_active:
			max_player_hp *= 1.0 + float(_chapter2_upgrade_level("hull")) * 0.26
		player.set("max_hp", max_player_hp)
		player.set("maneuverability_multiplier", 1.0 + float(_chapter2_upgrade_level("maneuverability")) * 0.05 if chapter2_boost_active else 1.0)
		player.set("chapter2_upgrade_levels", chapter2_upgrade_levels.duplicate(true) if _chapter2_system_active() else {})
		if crew_regen_rate > 0.0 and float(player.get("hp")) > 0.0 and float(player.get("hp")) < max_player_hp:
			player.set("hp", minf(max_player_hp, float(player.get("hp")) + crew_regen_rate * delta))
		if float(player.get("hp")) > max_player_hp:
			player.set("hp", max_player_hp)
		player_hp = float(player.get("hp"))
		var ship_armor_bonus: float = 0.0 if story_mode_active else float(active_player_ship_stats.get("armor", 0.0))
		var armor_total := minf(0.50, float(_effective_upgrade_level("armor")) * 0.05) + ship_armor_bonus + crew_armor_bonus + (0.5 if active_powerups.has("protective_hull") else 0.0)
		player.set("armor_reduction", clampf(armor_total, 0.0, 0.85))
		player.set("invincible", active_powerups.has("invincibility"))
		player.set("can_collect_double_cannon", not permanent_boosts.has("double_cannon"))
		player.set("auto_repair_level", nicholas_auto_repair_level if _chapter2_system_active() else 0)
		player.set("broadside_guns_installed", nicholas_broadside_unlocked if _chapter2_system_active() else false)
		player.set("emergency_barrier_installed", nicholas_barrier_unlocked if _chapter2_system_active() else false)
		player.set("steam_booster_installed", nicholas_steam_unlocked if _chapter2_system_active() else false)
		player.set("steam_speed_mult", NICHOLAS_STEAM_SPEED_MULT)
		if nicholas_broadside_cd > 0.0:
			nicholas_broadside_cd = maxf(0.0, nicholas_broadside_cd - delta)
		if nicholas_barrier_active > 0.0:
			nicholas_barrier_active = maxf(0.0, nicholas_barrier_active - delta)
			player.set("barrier_active_timer", nicholas_barrier_active)
			if nicholas_barrier_active <= 0.0:
				player.set("barrier_hp", 0.0)
				nicholas_barrier_cd = NICHOLAS_BARRIER_COOLDOWN
		elif nicholas_barrier_cd > 0.0:
			nicholas_barrier_cd = maxf(0.0, nicholas_barrier_cd - delta)
		if nicholas_steam_active > 0.0:
			nicholas_steam_active = maxf(0.0, nicholas_steam_active - delta)
			player.set("steam_active_timer", nicholas_steam_active)
			nicholas_steam_trail_timer -= delta
			if nicholas_steam_trail_timer <= 0.0 and is_instance_valid(game_layer):
				nicholas_steam_trail_timer = 0.08
				var back_dir := -Vector2.UP.rotated(player.rotation)
				var steam_fx := SeaEffectScript.new()
				steam_fx.effect_type = "powerup_burst"
				steam_fx.effect_color = Color(0.84, 0.95, 1.0, 0.72)
				steam_fx.effect_scale = 0.62
				steam_fx.position = player.global_position + back_dir * 38.0 + Vector2(randf_range(-8.0, 8.0), randf_range(-8.0, 8.0))
				game_layer.add_child(steam_fx)
			if nicholas_steam_active <= 0.0:
				nicholas_steam_cd = NICHOLAS_STEAM_COOLDOWN
		elif nicholas_steam_cd > 0.0:
			nicholas_steam_cd = maxf(0.0, nicholas_steam_cd - delta)
		_update_nicholas_invention_buttons()
		player.set("can_collect_triple_cannon", permanent_boosts.has("double_cannon") and not permanent_boosts.has("triple_cannon"))
		player.set("can_collect_big_shells", not permanent_boosts.has("big_shells"))
		player.set("can_collect_ricochet_core", not permanent_boosts.has("ricochet_core"))
		player.set("external_drift", storm_direction * (32.0 if active_event == "storm" else 0.0))
		anti_fog_active = active_powerups.has("anti_fog")
		player.set("headwind_direction", headwind_direction * crew_headwind_resist if active_powerups.has("anti_headwind") else Vector2.ZERO)
		if not active_powerups.has("anti_headwind"):
			headwind_direction = Vector2.ZERO
		fog_visibility_refresh_timer += delta
		if (anti_fog_active and fog_visibility_refresh_timer >= 0.25) or (not anti_fog_active and fog_visibility_applied):
			fog_visibility_refresh_timer = 0.0
			_apply_fog_visibility()
		_update_fog_overlay()
		if world_authority:
			for treasure in get_tree().get_nodes_in_group("treasures"):
				if is_instance_valid(treasure):
					var nav_magnet_range := float(_crew_bonus_level("navigator")) * 55.0
					if (active_powerups.has("magnet") or (nav_magnet_range > 0.0 and player.global_position.distance_to(treasure.global_position) <= 120.0 + nav_magnet_range)) and treasure.has_method("pull_toward"):
						treasure.pull_toward(player.global_position, delta)
					elif network_mode_enabled and network_is_server and treasure.has_method("pull_toward"):
						for remote_ship in _get_all_remote_ships():
							var peer_id := _get_peer_id_for_ship(remote_ship)
							var remote_state: Dictionary = remote_players.get(peer_id, {})
							if remote_state.get("boosts", []).has("magnet"):
								treasure.pull_toward(remote_ship.global_position, delta)
		if is_instance_valid(event_label):
			event_label.visible = active_event != ""
		var active_merchant_node: Node2D = merchant_ref if is_instance_valid(merchant_ref) else (network_event_visual if is_instance_valid(network_event_visual) and network_event_visual_type == "trader" else null)
		var near_merchant := active_event == "trader" and is_instance_valid(active_merchant_node) and player.global_position.distance_to(active_merchant_node.global_position) <= 135.0
		var local_trade_peer := multiplayer.get_unique_id() if network_mode_enabled and not network_is_server else 1
		var already_traded_local := bool(merchant_traded_peers.get(local_trade_peer, false)) if network_mode_enabled else merchant_used
		if is_instance_valid(treasure_hint):
			treasure_hint.visible = near_merchant
		if is_instance_valid(mobile_trade_button):
			mobile_trade_button.visible = near_merchant and not already_traded_local
	if world_authority:
		_check_secret_cove()
	hud_sync_timer += delta
	if hud_sync_timer >= 0.10:
		hud_sync_timer = 0.0
		_update_hud()
	if network_mode_enabled and network_peer != null and network_peer.get_connection_status() == MultiplayerPeer.CONNECTION_CONNECTED and is_instance_valid(player):
		network_sync_timer += delta
		network_world_sync_timer += delta
		if network_sync_timer >= 0.08:
			network_sync_timer = 0.0
			var buff_ids: Array = _get_local_buff_ids()
			var local_ship_variant := str(player.get("ship_variant"))
			if local_ship_variant == "" or not SHIP_ORDER.has(local_ship_variant):
				local_ship_variant = selected_ship_id
			var sync_args := [player.global_position.x, player.global_position.y, player.rotation, _clean_player_nickname(player_nickname), player_nickname_key, float(player.get("hp")), float(player.get("max_hp")), buff_ids, local_ship_variant, friend_player_id, coins + run_earned_coins]
			if network_is_server:
				rpc("_rpc_sync_player_state", sync_args[0], sync_args[1], sync_args[2], sync_args[3], sync_args[4], sync_args[5], sync_args[6], sync_args[7], sync_args[8], sync_args[9], sync_args[10], 1)
			else:
				rpc_id(1, "_rpc_sync_player_state", sync_args[0], sync_args[1], sync_args[2], sync_args[3], sync_args[4], sync_args[5], sync_args[6], sync_args[7], sync_args[8], sync_args[9], sync_args[10], multiplayer.get_unique_id())
		if network_is_server and network_world_sync_timer >= 0.12:
			network_world_sync_timer = 0.0
			_broadcast_enemy_states()
			if game_mode_id == "convoy":
				var convoy_states: Array = []
				for convoy_ship in get_tree().get_nodes_in_group("convoy_ships"):
					if is_instance_valid(convoy_ship):
						convoy_states.append([convoy_ship.global_position.x, convoy_ship.global_position.y, float(convoy_ship.get("hp")), bool(convoy_ship.get("finished"))])
				rpc("_rpc_sync_convoy_state", convoy_states)
	var has_world_overlay := active_event == "storm" or storm_warning_remaining > 0.0 or lightning_flash_remaining > 0.0 or kraken_lightning_warning_active or kraken_lightning_flash_remaining > 0.0 or active_powerups.has("anti_headwind")
	if has_world_overlay:
		_had_world_overlay = true
		queue_redraw()
	elif _had_world_overlay:
		_had_world_overlay = false
		queue_redraw()

func _input(event: InputEvent) -> void:
	if story_dialogue_active:
		if event.is_action_pressed("ui_accept") or event.is_action_pressed("fire") or (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT) or (event is InputEventScreenTouch and event.pressed):
			_advance_story_dialogue()
			get_viewport().set_input_as_handled()
		return
	if event.is_action_pressed("ui_cancel"):
		if game_active:
			_toggle_pause()
			get_viewport().set_input_as_handled()
		return
	if not game_active or get_tree().paused:
		return
	if event.is_action_pressed("fire"):
		_fire_cannon()
		get_viewport().set_input_as_handled()
		return
	if not _is_mobile_platform() and event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and event.device != InputEvent.DEVICE_ID_EMULATION:
		var hovered := get_viewport().gui_get_hovered_control()
		if not (hovered is BaseButton):
			_fire_cannon()
			get_viewport().set_input_as_handled()
			return
	if event.is_action_pressed("repair_convoy"):
		if game_mode_id == "convoy" and convoy_repairs_remaining > 0:
			_try_repair_convoy()
		elif _chapter2_system_active() and nicholas_broadside_unlocked:
			_activate_nicholas_broadside()
		else:
			_activate_player_ability()
		get_viewport().set_input_as_handled()
		return
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_Q:
		_activate_player_ability()
		get_viewport().set_input_as_handled()
		return
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_R:
		_activate_nicholas_broadside()
		get_viewport().set_input_as_handled()
		return
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_F:
		_activate_nicholas_barrier()
		get_viewport().set_input_as_handled()
		return
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_C:
		_activate_nicholas_steam()
		get_viewport().set_input_as_handled()
		return
	if event.is_action_pressed("interact"):
		if story_mode_active and (story_mission_id == 10 or story_mission_id == 22):
			_handle_chapter2_interaction()
		elif story_mode_active and story_mission_id >= 11 and story_mission_id <= 18 and chapter2_general_mission_stage == 1 and is_instance_valid(player) and player.global_position.distance_to(_chapter2_mission_interaction_point(story_mission_id)) <= 225.0:
			_handle_chapter2_interaction()
		else:
			_trade_with_merchant()
		get_viewport().set_input_as_handled()
		return

func _unhandled_input(event: InputEvent) -> void:
	if story_dialogue_active or not game_active or get_tree().paused:
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and event.device != InputEvent.DEVICE_ID_EMULATION:
		_fire_cannon()
		get_viewport().set_input_as_handled()

func _draw() -> void:
	if not game_active:
		return
	if active_event == "storm":
		draw_rect(Rect2(0, 0, 2880, 1620), Color(0.025, 0.045, 0.10, 0.27), true)
		if storm_warning_remaining > 0.0:
			var pulse := 0.78 + 0.22 * sin(sea_time * 15.0)
			draw_circle(storm_target_position, 48.0, Color(1.0, 0.83, 0.25, 0.10 * pulse))
			draw_arc(storm_target_position, 48.0, 0.0, TAU, 48, Color(1.0, 0.86, 0.30, 0.95), 4.0, true)
			draw_arc(storm_target_position, 61.0, 0.0, TAU, 48, Color(1.0, 0.86, 0.30, 0.48), 2.0, true)
		if lightning_flash_remaining > 0.0:
			var flash_alpha := clampf(lightning_flash_remaining / 0.22, 0.0, 1.0)
			draw_circle(lightning_flash_position, 68.0 * (1.0 - flash_alpha * 0.35), Color(0.78, 0.92, 1.0, 0.30 * flash_alpha))
			var top := lightning_flash_position + Vector2(-24.0, -180.0)
			var bolt := PackedVector2Array([top, top + Vector2(18, 38), top + Vector2(-4, 67), top + Vector2(24, 98), lightning_flash_position])
			draw_polyline(bolt, Color(0.82, 0.94, 1.0, flash_alpha), 7.0, true)
			draw_polyline(bolt, Color(1.0, 1.0, 1.0, flash_alpha), 2.5, true)
	if kraken_boss_spawned and not kraken_defeated:
		if kraken_lightning_warning_active:
			var kraken_pulse := 0.78 + 0.22 * sin(sea_time * 15.0)
			draw_circle(kraken_lightning_position, 62.0, Color(1.0, 0.72, 0.20, 0.10 * kraken_pulse))
			draw_arc(kraken_lightning_position, 62.0, 0.0, TAU, 40, Color(1.0, 0.82, 0.34, 0.9), 3.0, true)
		if kraken_lightning_flash_remaining > 0.0:
			var kraken_flash_alpha := clampf(kraken_lightning_flash_remaining / 0.26, 0.0, 1.0)
			var kraken_bolt_top := kraken_lightning_position + Vector2(-18.0, -165.0)
			var kraken_bolt := PackedVector2Array([kraken_bolt_top, kraken_bolt_top + Vector2(24.0, 34.0), kraken_bolt_top + Vector2(-8.0, 72.0), kraken_bolt_top + Vector2(20.0, 108.0), kraken_lightning_position])
			draw_polyline(kraken_bolt, Color(0.78, 0.91, 1.0, kraken_flash_alpha), 7.0, true)
			draw_polyline(kraken_bolt, Color(1.0, 1.0, 1.0, kraken_flash_alpha), 2.4, true)
	if active_powerups.has("anti_headwind") and is_instance_valid(player):
		var wind := headwind_direction.normalized()
		var crosswind := wind.rotated(PI / 2.0)
		for i in range(3):
			var marker := player.global_position + crosswind * (float(i) - 1.0) * 54.0 - wind * 68.0
			var tip := marker + wind * 42.0
			draw_line(marker, tip, Color(0.75, 0.94, 1.0, 0.88), 4.0)
			draw_line(tip, tip - wind.rotated(0.55) * 13.0, Color(0.75, 0.94, 1.0, 0.88), 4.0)
			draw_line(tip, tip - wind.rotated(-0.55) * 13.0, Color(0.75, 0.94, 1.0, 0.88), 4.0)


func _t(key: String) -> String:
	var fallback_language := "kk" if language == "kk" else "ru"
	var language_table: Dictionary = TEXT.get(language, TEXT[fallback_language])
	var localized := str(language_table.get(key, TEXT[fallback_language].get(key, key)))
	return localized.replace("_", " ")

func _apply_audio_volumes() -> void:
	if is_instance_valid(music_player):
		music_player.volume_db = -80.0 if (not music_enabled or music_volume <= 0.01) else (-13.0 + linear_to_db(clampf(music_volume, 0.01, 1.0)))

func _setup_audio() -> void:
	music_player = AudioStreamPlayer.new()
	music_player.name = "MusicPlayer"
	music_player.volume_db = -13.0
	add_child(music_player)
	music_player.finished.connect(_on_music_finished)

func _on_music_finished() -> void:
	if music_enabled and is_instance_valid(music_player):
		music_player.play()

func _play_track(track: AudioStream) -> void:
	current_music = track
	if not music_enabled or not is_instance_valid(music_player):
		return
	_apply_audio_volumes()
	music_player.stream = track
	music_player.play()

func _play_sfx(path: String, volume: float = -7.0) -> void:
	if not sfx_enabled or sfx_volume <= 0.01:
		return
	var stream := load(path) as AudioStream
	if stream == null:
		return
	var sound := AudioStreamPlayer.new()
	sound.stream = stream
	sound.volume_db = volume + linear_to_db(clampf(sfx_volume, 0.01, 1.0))
	add_child(sound)
	sound.finished.connect(sound.queue_free)
	sound.play()

func _create_touch_scroll(allow_horizontal: bool = false) -> ScrollContainer:
	var scroll := TouchScrollScript.new() as ScrollContainer
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO if allow_horizontal else ScrollContainer.SCROLL_MODE_DISABLED
	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	scroll.mouse_filter = Control.MOUSE_FILTER_PASS
	scroll.process_mode = Node.PROCESS_MODE_ALWAYS
	return scroll

func _clear_menu() -> void:
	friend_screen_open = false
	if is_instance_valid(menu_root):
		menu_root.queue_free()
	menu_root = Control.new()
	menu_root.theme = interface_theme
	menu_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	ui_layer.add_child(menu_root)
	var bg := TextureRect.new()
	bg.texture = MENU_BACKGROUND
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	menu_root.add_child(bg)
	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.012, 0.032, 0.058, 0.34)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	menu_root.add_child(shade)
	var menu_fx := MenuFxScript.new()
	menu_root.add_child(menu_fx)
	var scroll := _create_touch_scroll()
	scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	scroll.offset_left = 0
	scroll.offset_right = 0
	scroll.offset_top = 20
	scroll.offset_bottom = -20
	menu_root.add_child(scroll)
	var center_box := CenterContainer.new()
	center_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	center_box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.add_child(center_box)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(560, 0)
	panel.mouse_filter = Control.MOUSE_FILTER_PASS
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.025, 0.085, 0.135, 0.78)
	panel_style.border_color = Color(0.84, 0.68, 0.42, 0.80)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(16)
	panel_style.content_margin_left = 28
	panel_style.content_margin_right = 28
	panel_style.content_margin_top = 22
	panel_style.content_margin_bottom = 22
	panel_style.shadow_color = Color(0.0, 0.02, 0.04, 0.55)
	panel_style.shadow_size = 14
	panel.add_theme_stylebox_override("panel", panel_style)
	center_box.add_child(panel)
	menu_content = VBoxContainer.new()
	menu_content.custom_minimum_size = Vector2(500, 0)
	menu_content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	menu_content.alignment = BoxContainer.ALIGNMENT_CENTER
	menu_content.add_theme_constant_override("separation", 10)
	panel.add_child(menu_content)

func _make_title(subtitle: String = "") -> void:
	var title := Label.new()
	title.text = "PIRATE SEA"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 50)
	title.add_theme_color_override("font_color", Color("#ffe4a3"))
	title.add_theme_color_override("font_outline_color", Color("#141a22"))
	title.add_theme_constant_override("outline_size", 6)
	title.add_theme_color_override("font_shadow_color", Color(0.01, 0.03, 0.05, 0.92))
	title.add_theme_constant_override("shadow_offset_x", 2)
	title.add_theme_constant_override("shadow_offset_y", 4)
	menu_content.add_child(title)
	var sub := Label.new()
	sub.text = subtitle if subtitle != "" else _t("tagline")
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.add_theme_font_size_override("font_size", 14)
	sub.add_theme_color_override("font_color", Color("#b8dcd4"))
	menu_content.add_child(sub)
	var rule := ColorRect.new()
	rule.custom_minimum_size = Vector2(220, 2)
	rule.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	rule.color = Color(0.84, 0.68, 0.42, 0.65)
	menu_content.add_child(rule)
	var gap := Control.new()
	gap.custom_minimum_size = Vector2(0, 4)
	menu_content.add_child(gap)

func _tex_button_style(tex: Texture2D) -> StyleBoxTexture:
	var style := StyleBoxTexture.new()
	style.texture = tex
	style.texture_margin_left = 18.0
	style.texture_margin_right = 18.0
	style.texture_margin_top = 12.0
	style.texture_margin_bottom = 12.0
	style.content_margin_left = 18.0
	style.content_margin_right = 18.0
	style.content_margin_top = 9.0
	style.content_margin_bottom = 9.0
	return style

func _create_styled_button(caption: String, action: Callable, primary: bool = false, min_height: float = 46.0) -> Button:
	var button := Button.new()
	button.text = caption
	button.text_direction = Control.TEXT_DIRECTION_LTR
	var target_height := min_height + 6.0 if (_is_mobile_platform()) else min_height
	button.custom_minimum_size = Vector2(220, target_height)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.focus_mode = Control.FOCUS_ALL
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.add_theme_font_size_override("font_size", 19 if primary else 16)
	button.add_theme_color_override("font_color", Color("#fff6dc"))
	button.add_theme_color_override("font_hover_color", Color("#ffffff"))
	button.add_theme_color_override("font_pressed_color", Color("#ffe0a0"))
	button.add_theme_color_override("font_outline_color", Color("#0f1a22"))
	button.add_theme_constant_override("outline_size", 3)
	var tex_n := BTN_TEX_PRI_NORMAL if primary else BTN_TEX_NORMAL
	var tex_h := BTN_TEX_PRI_HOVER if primary else BTN_TEX_HOVER
	var tex_p := BTN_TEX_PRI_PRESSED if primary else BTN_TEX_PRESSED
	button.add_theme_stylebox_override("normal", _tex_button_style(tex_n))
	button.add_theme_stylebox_override("hover", _tex_button_style(tex_h))
	button.add_theme_stylebox_override("focus", _tex_button_style(tex_h))
	button.add_theme_stylebox_override("pressed", _tex_button_style(tex_p))
	button.pressed.connect(action)
	return button

func _icon_tex(icon_name: String) -> Texture2D:
	var p := "res://textures/icons/%s.png" % icon_name
	if ResourceLoader.exists(p):
		return load(p) as Texture2D
	return null

func _set_button_icon(btn: Button, icon_name: String) -> Button:
	var tex := _icon_tex(icon_name)
	if tex != null:
		btn.icon = tex
		btn.expand_icon = true
		btn.icon_alignment = HORIZONTAL_ALIGNMENT_LEFT
		btn.add_theme_constant_override("icon_max_width", 26)
		btn.add_theme_constant_override("h_separation", 10)
	return btn

func _add_menu_button(caption: String, action: Callable, icon_name: String = "") -> void:
	var btn := _create_styled_button(caption, action, false, 44.0)
	if icon_name != "":
		_set_button_icon(btn, icon_name)
	menu_content.add_child(btn)

func _button_style(fill: Color) -> StyleBoxTexture:
	if fill.r > 0.4:
		return _tex_button_style(BTN_TEX_PRESSED)
	if fill.g > 0.35:
		return _tex_button_style(BTN_TEX_HOVER)
	return _tex_button_style(BTN_TEX_NORMAL)

func _clear_battle_ui() -> void:
	if is_instance_valid(battle_ui):
		if battle_ui.get_parent() != null:
			battle_ui.get_parent().remove_child(battle_ui)
		battle_ui.queue_free()
	battle_ui = null
	screen_fx_node = null
	hud = null
	voyage_label = null
	boost_label = null
	network_room_code_label = null
	network_status_label = null
	teammate_panel = null
	teammate_info_label = null
	wind_indicator = null
	event_label = null
	treasure_hint = null
	story_objective_label = null
	fog_overlay = null
	fog_material = null
	achievement_panel = null
	achievement_label = null
	convoy_status_panel = null
	convoy_status_label = null
	kraken_health_panel = null
	kraken_health_label = null
	kraken_health_fill = null
	ability_status_label = null
	mobile_controls = null
	mobile_ability_button = null
	chapter2_interact_button = null
	mobile_trade_button = null
	mobile_joystick = null

func _show_main_menu() -> void:
	_stop_network_session()
	chest_opening_active = false
	fog_visual_strength = 0.0
	if is_instance_valid(whirlpool_node):
		whirlpool_node.queue_free()
	whirlpool_node = null
	if is_instance_valid(golden_barrel_node):
		golden_barrel_node.queue_free()
	golden_barrel_node = null
	get_tree().paused = false
	story_spawn_queue.clear()
	if is_instance_valid(chest_reward_popup):
		chest_reward_popup.queue_free()
	chest_reward_popup = null
	if is_instance_valid(loser_confirm_overlay):
		loser_confirm_overlay.queue_free()
	loser_confirm_overlay = null
	if is_instance_valid(defeat_overlay):
		defeat_overlay.queue_free()
	defeat_overlay = null
	if is_instance_valid(pause_overlay):
		pause_overlay.queue_free()
	pause_overlay = null
	_clear_battle_ui()
	game_active = false
	game_layer.visible = false
	get_tree().paused = false
	_play_track(MENU_MUSIC)
	_clear_menu()
	_make_title(_t("version_title"))
	_add_info_line("★  %s: %d  ★" % [_t("coins"), coins], Color("#ffe49e"))
	var grid := GridContainer.new()
	grid.columns = 2
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", 12)
	grid.add_theme_constant_override("v_separation", 12)
	menu_content.add_child(grid)
	grid.add_child(_set_button_icon(_create_styled_button(_t("play_section"), _show_play_section, true, 62.0), "icon_play"))
	grid.add_child(_set_button_icon(_create_styled_button(_t("ship_section"), _show_ship_section, true, 62.0), "icon_ship"))
	grid.add_child(_set_button_icon(_create_styled_button(_crew_label("menu_btn"), _show_crew_menu, true, 62.0), "icon_crew"))
	grid.add_child(_set_button_icon(_create_styled_button(_t("chest_menu"), _show_reward_chests, true, 62.0), "icon_chests"))
	grid.add_child(_set_button_icon(_create_styled_button(_t("profile_section"), _show_profile_section, true, 62.0), "icon_profile"))
	grid.add_child(_set_button_icon(_create_styled_button(_t("settings_section"), _show_settings_section, true, 62.0), "icon_settings"))
	if nicholas_recruited:
		_add_menu_button(_chapter2_text("МОДИФИЦИРОВАТЬ КОРАБЛЬ", "MODIFY SHIP", "КЕМЕНІ ЖАҢАРТУ"), _show_chapter2_upgrade_menu, "icon_wrench")
	_add_menu_button(_t("exit"), _exit_game)

func _show_play_section() -> void:
	_clear_menu()
	_make_title(_t("play_section"))
	_add_menu_button(_t("play"), _show_game_modes, "icon_play")
	_add_menu_button(_t("story_game"), _show_campaign, "icon_story")
	_add_menu_button(_t("network_game"), _show_network_menu, "icon_network")
	var weekly_event_button := _create_styled_button(_chapter2_text("СОБЫТИЕ СООБЩЕСТВА (НЕ СКОРО)", "COMMUNITY EVENT (NOT SOON)", "ҚАУЫМДАСТЫҚ ОҚИҒАСЫ (ЖАҚЫН АРАДА ЕМЕС)"), func(): UI036.show_community_event_demo(self), false, 46.0)
	weekly_event_button.tooltip_text = _t("weekly_event_hint")
	menu_content.add_child(weekly_event_button)
	_add_menu_button(_t("what_new"), _show_what_is_new)
	_add_menu_button(_t("back"), _show_main_menu)


func _show_what_is_new() -> void:
	_clear_menu()
	_make_title("PIRATE SEA 0.46.0 PRE-RELEASE 4 — ACHIEVEMENT AND EVENT")
	_add_info_line(_chapter2_text("• Сетевая синхронизация новых событий (Водоворот, Густой туман, Золотая бочка) для всех игроков", "• Full multiplayer sync for Whirlpool, Dense Fog, and Golden Barrel events", "• Барлық ойыншыларға арналған жаңа теңіз оқиғаларын (Иірім, Тұман, Алтын бөшке) желілік синхрондау"), Color("#ffe49e"))
	_add_info_line(_chapter2_text("• 5 новых достижений за Охрану конвоя (1, 3, 5, 10 и 25 игр) с иконками и 8-сек. уведомлениями", "• 5 new Convoy Escort achievements (1, 3, 5, 10, 25 games) with icons and 8s toasts", "• Конвойды қорғау үшін 5 жаңа жетістік (1, 3, 5, 10, 25 ойын) және 8 сек. хабарламалар"), Color("#d9e9e5"))
	_add_info_line(_chapter2_text("• Полноэкранный густой туман, боковые кнопки и компактная панель напарника на телефоне", "• Full-screen Dense Fog, side-aligned mobile controls, and compact teammate panel", "• Толық экранды қою тұман, бүйірлік батырмалар және шағын серіктес тақтасы"), Color("#d9e9e5"))
	_add_info_line(_chapter2_text("• Неограниченный список друзей с аватарками, рамками и уровнем капитана в меню друзей и лобби", "• Unlimited friends list with avatars, frames, and captain levels in Friends and Network Lobby", "• Достар мәзірі мен желілік лоббиде аватарка, жиектеме және капитан деңгейі бар шексіз достар тізімі"), Color("#d9e9e5"))
	_add_menu_button(_t("back"), _show_play_section)

func _show_reward_chests() -> void:
	chest_opening_active = false
	chest_roll_results.clear()
	chest_roll_labels.clear()
	chest_open_buttons.clear()
	chest_roll_summary = null
	chest_results_container = null
	chest_back_button = null
	chest_reel_banner = null
	chest_pity_label = null
	_clear_menu()
	_make_title(_t("chests_title"))
	_add_info_line(_t("chests_balance") % coins, Color("#ffe49e"))
	_add_info_line(_t("chests_price") % REWARD_CHEST_COST, Color("#e8f4ff"))
	if bonus_chests > 0:
		var bonus_txt := ("Бесплатных сундуков боссов: %d" % bonus_chests) if language == "ru" else (("Тегін босс сандықтары: %d" % bonus_chests) if language == "kk" else ("Free Boss Chests: %d" % bonus_chests))
		var bonus_btn := _create_styled_button("🎁  " + bonus_txt, _open_bonus_chest, true, 44.0)
		menu_content.add_child(bonus_btn)
		chest_open_buttons.append(bonus_btn)
	chest_pity_label = Label.new()
	chest_pity_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	chest_pity_label.add_theme_font_size_override("font_size", 14)
	chest_pity_label.add_theme_color_override("font_color", Color("#7deaff"))
	chest_pity_label.text = _crew_label("pity_counter") % [chest_pity_counter, 10]
	menu_content.add_child(chest_pity_label)
	_add_info_line(_t("chests_opened") % reward_chests_opened, Color("#d9e9e5"))
	var odds_box := PanelContainer.new()
	var odds_style := StyleBoxFlat.new()
	odds_style.bg_color = Color("#081d29")
	odds_style.border_color = Color("#2f6880")
	odds_style.set_border_width_all(1)
	odds_style.set_corner_radius_all(8)
	odds_style.set_content_margin_all(8)
	odds_box.add_theme_stylebox_override("panel", odds_style)
	menu_content.add_child(odds_box)
	var odds_lbl := Label.new()
	odds_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	odds_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	odds_lbl.add_theme_font_size_override("font_size", 12)
	odds_lbl.add_theme_color_override("font_color", Color("#b9e3ff"))
	if language == "en":
		odds_lbl.text = "DROP ODDS (100.00%): 84% — exactly 100 Coins • 10% Crew • 4% New Ships • 1% Wave Lord • 1% Ship Upgrade"
	elif language == "kk":
		odds_lbl.text = "ТҮСУ МҮМКІНДІГІ (100.00%): 84% — дәл 100 тиын • 10% экипаж • 4% жаңа кемелер • 1% Толқын Әміршісі • 1% кеме жаңартуы"
	else:
		odds_lbl.text = "ШАНСЫ ВЫПАДЕНИЯ (100.00%): 84% — ровно 100 монет • 10% экипаж • 4% новые корабли • 1% Повелитель волн • 1% улучшение корабля"
	odds_box.add_child(odds_lbl)
	chest_reel_banner = Label.new()
	chest_reel_banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	chest_reel_banner.custom_minimum_size = Vector2(0, 36)
	chest_reel_banner.add_theme_font_size_override("font_size", 17)
	chest_reel_banner.add_theme_color_override("font_color", Color("#ffd84d"))
	chest_reel_banner.text = "🎰  " + _crew_label("reel_ready")
	menu_content.add_child(chest_reel_banner)
	for amount in [1, 3, 5, 10]:
		var button_caption: String
		if amount == 1:
			button_caption = _t("chests_open_one") % [amount, amount * REWARD_CHEST_COST]
		else:
			button_caption = _t("chests_open_many") % [amount, amount * REWARD_CHEST_COST]
		var open_button := _create_styled_button(button_caption, Callable(self, "_start_reward_chest_roll").bind(amount), amount == 10, 44.0)
		menu_content.add_child(open_button)
		chest_open_buttons.append(open_button)
	var result_scroll := _create_touch_scroll()
	result_scroll.custom_minimum_size = Vector2(0, 175)
	result_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	result_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	menu_content.add_child(result_scroll)
	chest_results_container = VBoxContainer.new()
	chest_results_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	chest_results_container.add_theme_constant_override("separation", 4)
	result_scroll.add_child(chest_results_container)
	chest_roll_summary = Label.new()
	chest_roll_summary.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	chest_roll_summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	chest_roll_summary.add_theme_font_size_override("font_size", 14)
	chest_roll_summary.add_theme_color_override("font_color", Color("#ffe49e"))
	menu_content.add_child(chest_roll_summary)
	chest_back_button = _create_styled_button(_t("back"), _show_main_menu, false, 44.0)
	menu_content.add_child(chest_back_button)

func _open_bonus_chest() -> void:
	if chest_opening_active or bonus_chests <= 0:
		return
	bonus_chests -= 1
	coins += REWARD_CHEST_COST
	_start_reward_chest_roll(1)
	_save_progress()

func _pick_crew_by_rarity() -> String:
	var r := randi_range(1, 900)
	var target_rarity := "common"
	if r <= 400:
		target_rarity = "common"
	elif r <= 650:
		target_rarity = "uncommon"
	elif r <= 800:
		target_rarity = "rare"
	elif r <= 870:
		target_rarity = "epic"
	else:
		target_rarity = "legendary"
	var pool: Array[String] = []
	for cid in CREW_ORDER:
		if str(CREW_RARITY.get(cid, "common")) == target_rarity:
			pool.append(cid)
	if pool.is_empty():
		pool = CREW_ORDER.duplicate()
	return pool[randi_range(0, pool.size() - 1)]

func _roll_reward_chest() -> Dictionary:
	chest_pity_counter += 1
	var pity_triggered := chest_pity_counter >= 10
	var roll := randi_range(8401, 10000) if pity_triggered else randi_range(1, 10000)
	if roll <= 8400:
		return {"tier":_t("chest_tier_common"), "kind":"coins", "amount":100, "color":"#d9e9e5", "rare":false, "preview":_t("chest_preview_bag")}
	chest_pity_counter = 0
	if roll <= 9400:
		var chosen_crew := _pick_crew_by_rarity()
		return {"tier":_crew_label("chest_tier_crew"), "kind":"crew", "crew_id":chosen_crew, "color":"#ff9f43", "rare":true, "preview":_crew_name(chosen_crew)}
	if roll <= 9800:
		var new_ships := ["sea_hawk", "royal_frigate", "golden_wanderer", "ice_blade"]
		var chosen_ship: String = new_ships[randi_range(0, new_ships.size() - 1)]
		return {"tier":_t("chest_tier_epic"), "kind":"ship", "ship_id":chosen_ship, "color":"#59e8ff", "rare":true, "preview":_ship_display_name(chosen_ship)}
	if roll <= 9900:
		return {"tier":_t("chest_tier_legendary"), "kind":"ship", "ship_id":"wave_lord", "color":"#ffd84d", "rare":true, "preview":_ship_display_name("wave_lord")}
	var eligible_upgrades: Array[String] = []
	for key in UPGRADE_KEYS:
		if int(upgrade_levels.get(key, 0)) < 5:
			eligible_upgrades.append(key)
	if not eligible_upgrades.is_empty():
		var chosen: String = eligible_upgrades[randi_range(0, eligible_upgrades.size() - 1)]
		return {"tier":_t("chest_tier_special"), "kind":"upgrade", "upgrade_key":chosen, "color":"#ff5e7e", "rare":true, "preview":_t("chest_preview_upgrade") + ": " + _upgrade_display_name(chosen)}
	return {"tier":_t("chest_tier_common"), "kind":"coins", "amount":100, "color":"#d9e9e5", "rare":false, "preview":_t("chest_preview_bag")}

func _chest_preview_text() -> String:
	var previews := [
		"🪙 " + _t("chest_preview_bag"),
		"💰 " + _t("chest_preview_purse"),
		"⚓ " + _t("chest_preview_trade"),
		"👑 " + _t("chest_preview_captain"),
		"💎 " + _t("chest_preview_gold"),
		"🔧 " + _t("chest_preview_upgrade"),
		"🏴‍☠️ " + _crew_label("chest_tier_crew")
	]
	return previews[randi_range(0, previews.size() - 1)]

func _start_reward_chest_roll(amount: int) -> void:
	if chest_opening_active or not [1, 3, 5, 10].has(amount):
		return
	var price := amount * REWARD_CHEST_COST
	if coins < price:
		if is_instance_valid(chest_roll_summary):
			chest_roll_summary.text = _t("chests_no_coins") % [price, coins]
		return
	coins -= price
	chest_roll_results.clear()
	chest_roll_labels.clear()
	chest_reveal_index = 0
	for i in range(amount):
		chest_roll_results.append(_roll_reward_chest())
		var row := Label.new()
		row.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		row.custom_minimum_size = Vector2(0, 30)
		row.add_theme_font_size_override("font_size", 15)
		row.add_theme_color_override("font_color", Color("#fff0c7"))
		row.text = _t("chest_roll_box") % [i + 1, _chest_preview_text()]
		if is_instance_valid(chest_results_container):
			while chest_results_container.get_child_count() >= 30:
				var oldest_row := chest_results_container.get_child(0)
				chest_results_container.remove_child(oldest_row)
				oldest_row.queue_free()
			chest_results_container.add_child(row)
		chest_roll_labels.append(row)
	chest_roll_elapsed = 0.0
	chest_roll_step_timer = 0.0
	chest_opening_active = true
	chest_roll_summary.text = _t("chests_spinning") % amount
	for button in chest_open_buttons:
		button.disabled = true
	if is_instance_valid(chest_back_button):
		chest_back_button.disabled = true

func _apply_single_chest_reward_ui(index: int) -> void:
	if index < 0 or index >= chest_roll_results.size():
		return
	var reward: Dictionary = chest_roll_results[index]
	var result_text := ""
	var kind := str(reward.get("kind", "coins"))
	if kind == "upgrade":
		var key := str(reward.get("upgrade_key", "hull"))
		upgrade_levels[key] = mini(5, int(upgrade_levels.get(key, 0)) + 1)
		result_text = _t("chest_upgrade") % _upgrade_display_name(key)
	elif kind == "ship":
		var sid := str(reward.get("ship_id", "sea_hawk"))
		if not owned_ships.has(sid):
			owned_ships.append(sid)
			reward["new_unlock"] = true
			result_text = _ship_display_name(sid) + (" — НОВЫЙ КОРАБЛЬ!" if language == "ru" else (" — NEW SHIP!" if language == "en" else " — ЖАҢА КЕМЕ!"))
			_show_chest_reward_card(_ship_display_name(sid), _ship_display_desc(sid), Color(str(reward.get("color", "#59e8ff"))))
		else:
			var fb := 3500 if sid == "wave_lord" else 1800
			result_text = _t("chest_coins") % fb
			reward["fallback_coins"] = fb
	elif kind == "crew":
		var cid := str(reward.get("crew_id", "first_mate"))
		var cur_lvl := int(crew_levels.get(cid, 0))
		if cur_lvl < CREW_MAX_LEVEL:
			crew_levels[cid] = cur_lvl + 1
			if cur_lvl == 0:
				reward["new_unlock"] = true
				if crew_active_ids.size() < CREW_MAX_ACTIVE and not crew_active_ids.has(cid):
					crew_active_ids.append(cid)
				_show_chest_reward_card(_crew_name(cid), _crew_desc(cid), Color("#ff9f43"))
			result_text = "%s (ур. %d)" % [_crew_name(cid), cur_lvl + 1] if language != "en" else "%s (Lv.%d)" % [_crew_name(cid), cur_lvl + 1]
		else:
			result_text = _t("chest_coins") % 800
			reward["fallback_coins"] = 800
	else:
		result_text = _t("chest_coins") % int(reward.get("amount", 0))
	if index < chest_roll_labels.size() and is_instance_valid(chest_roll_labels[index]):
		chest_roll_labels[index].text = _t("chest_result") % [index + 1, str(reward.get("tier", "")), result_text]
		chest_roll_labels[index].add_theme_color_override("font_color", Color(str(reward.get("color", "#ffe49e"))))
		chest_roll_labels[index].add_theme_font_size_override("font_size", 17 if bool(reward.get("rare", false)) else 15)
	if bool(reward.get("rare", false)):
		_play_sfx("res://audio/pickup.ogg", -4.0)

func _process_reward_chest_roll(delta: float) -> void:
	if not chest_opening_active:
		return
	chest_roll_elapsed += delta
	chest_roll_step_timer += delta
	var total_count := chest_roll_results.size()
	# Fast initial spin, then smooth deceleration before revealing pre-rolled rewards.
	var spin_progress := clampf(chest_roll_elapsed / 2.4, 0.0, 1.0)
	var spin_interval := lerpf(0.055, 0.30, pow(spin_progress, 2.2))
	if chest_roll_step_timer >= spin_interval:
		chest_roll_step_timer = 0.0
		if is_instance_valid(chest_reel_banner):
			chest_reel_banner.text = "🎰  " + _chest_preview_text() + "  ◈  " + _chest_preview_text()
		for i in range(chest_reveal_index, chest_roll_labels.size()):
			if is_instance_valid(chest_roll_labels[i]):
				chest_roll_labels[i].text = _t("chest_roll_box") % [i + 1, _chest_preview_text()]
	var reveal_start := 2.4
	var reveal_span := maxf(1.5, float(total_count) * 0.34)
	var target_revealed := clampi(int(floor((chest_roll_elapsed - reveal_start) / (reveal_span / float(maxi(1, total_count))))), 0, total_count)
	while chest_reveal_index < target_revealed:
		_apply_single_chest_reward_ui(chest_reveal_index)
		chest_reveal_index += 1
	if chest_reveal_index < total_count or chest_roll_elapsed < reveal_start + reveal_span:
		return
	chest_opening_active = false
	var total_coins := 0
	var upgrade_rewards: Array[String] = []
	var crew_rewards: Array[String] = []
	for reward in chest_roll_results:
		var kind := str(reward.get("kind", "coins"))
		if kind == "upgrade":
			upgrade_rewards.append(_upgrade_display_name(str(reward.get("upgrade_key", "hull"))))
		elif kind == "ship":
			if reward.has("fallback_coins"):
				total_coins += int(reward["fallback_coins"])
			else:
				crew_rewards.append(_ship_display_name(str(reward.get("ship_id", "sea_hawk"))))
		elif kind == "crew":
			if reward.has("fallback_coins"):
				total_coins += int(reward["fallback_coins"])
			else:
				crew_rewards.append(_crew_name(str(reward.get("crew_id", "first_mate"))))
		else:
			total_coins += int(reward.get("amount", 0))
	coins += total_coins
	reward_chests_opened += total_count
	_check_collection_achievements()
	_save_progress()
	if is_instance_valid(chest_reel_banner):
		chest_reel_banner.text = "✨  " + _crew_label("reel_done")
	if is_instance_valid(chest_pity_label):
		chest_pity_label.text = _crew_label("pity_counter") % [chest_pity_counter, 10]
	var summary := _t("chests_summary") % [total_count * REWARD_CHEST_COST, total_coins, coins]
	if not upgrade_rewards.is_empty():
		summary += " • " + _t("chests_upgrades") + ": " + ", ".join(PackedStringArray(upgrade_rewards))
	if not crew_rewards.is_empty():
		summary += " • " + _crew_label("menu_btn") + ": " + ", ".join(PackedStringArray(crew_rewards))
	if is_instance_valid(chest_roll_summary):
		chest_roll_summary.text = summary
	for button in chest_open_buttons:
		if is_instance_valid(button):
			button.disabled = false
	if is_instance_valid(chest_back_button):
		chest_back_button.disabled = false

func _noop_action() -> void:
	pass


func _show_game_modes() -> void:
	_clear_menu()
	_make_title(_t("mode_select"))
	_add_menu_button(_t("mode_voyage"), _start_voyage_game, "icon_voyage")
	_add_menu_button(_t("mode_convoy"), _show_convoy_briefing, "icon_convoy")
	_add_menu_button(_chapter2_text("⚔  PvP-СРАЖЕНИЯ", "⚔  PvP BATTLES", "⚔  PvP ШАЙҚАСЫ"), func(): _show_new_mode_briefing("pvp"))
	_add_menu_button(_chapter2_text("🐙  ОХОТА НА ЧУДОВИЩ", "🐙  MONSTER HUNT", "🐙  ҚҰБЫЖЫҚ АҢШЫЛЫҒЫ"), func(): _show_new_mode_briefing("hunt"))
	_add_menu_button(_chapter2_text("👑  ПОСЛЕДНИЙ КАПИТАН", "👑  LAST CAPTAIN", "👑  СОҢҒЫ КАПИТАН"), func(): _show_new_mode_briefing("last_captain"))
	_add_menu_button(_t("back"), _show_play_section)

func _show_convoy_briefing() -> void:
	_clear_menu()
	_make_title(_t("mode_convoy"))
	_add_info_line(_chapter2_text("Сопроводи три торговых корабля через опасный участок моря.", "Escort three merchant ships through a dangerous stretch of sea.", "Үш сауда кемесін қауіпті теңіз бөлігі арқылы алып өт."), Color("#e8f4ff"))
	_add_info_line(_chapter2_text("Победа: до пункта назначения должны добраться минимум 2 корабля из 3.", "Victory: at least 2 of the 3 ships must reach the destination.", "Жеңіс: 3 кеменің кемінде 2-еуі межеге жетуі керек."), Color("#ffe49e"))
	_add_info_line(_chapter2_text("У каждого судна отдельный запас прочности и своя скорость.", "Each vessel has its own hull strength and speed.", "Әр кеменің беріктігі мен жылдамдығы бөлек."), Color("#d9e9e5"))
	_add_info_line(_chapter2_text("Подойди к повреждённому кораблю на расстояние до 185 единиц и нажми R: ремонт восстановит 60 HP.", "Move within 185 units of a damaged ship and press R: repair restores 60 HP.", "Зақымдалған кемеге 185 бірлікке дейін жақындап, R бас: жөндеу 60 HP қалпына келтіреді."), Color("#a8e6ff"))
	_add_info_line(_chapter2_text("На весь рейс есть 3 ремонта. Перезарядка между ними — 12 секунд.", "You have 3 repairs for the whole escort. Cooldown: 12 seconds.", "Бүкіл сапарға 3 жөндеу беріледі. Қайта қолдану уақыты — 12 секунд."), Color("#a8e6ff"))
	_add_info_line(_chapter2_text("Режим доступен одному игроку и в сетевой комнате.", "Playable solo or in an online room.", "Жеке және желілік бөлмеде ойнауға болады."), Color("#d9e9e5"))
	_add_menu_button(_chapter2_text("НАЧАТЬ СОПРОВОЖДЕНИЕ", "START ESCORT", "СҮЙЕМЕЛДЕУДІ БАСТАУ"), _start_convoy_game)
	_add_menu_button(_t("back"), _show_game_modes)

func _show_new_mode_briefing(mode_id: String) -> void:
	_clear_menu()
	var title_text := _chapter2_text("PvP-СРАЖЕНИЯ", "PvP BATTLES", "PvP ШАЙҚАСЫ") if mode_id == "pvp" else (_chapter2_text("ОХОТА НА ЧУДОВИЩ", "MONSTER HUNT", "ҚҰБЫЖЫҚ АҢШЫЛЫҒЫ") if mode_id == "hunt" else _chapter2_text("ПОСЛЕДНИЙ КАПИТАН", "LAST CAPTAIN", "СОҢҒЫ КАПИТАН"))
	_make_title(title_text)
	var image_path := "res://textures/modes/mode_pvp.png" if mode_id == "pvp" else ("res://textures/modes/mode_hunt.png" if mode_id == "hunt" else "res://textures/modes/mode_last_captain.png")
	var mode_image := TextureRect.new()
	mode_image.texture = load(image_path) as Texture2D
	mode_image.custom_minimum_size = Vector2(420.0, 205.0) if not _is_mobile_platform() else Vector2(300.0, 150.0)
	mode_image.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	mode_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	mode_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	menu_content.add_child(mode_image)
	if mode_id == "pvp":
		_add_info_line(_chapter2_text("СРАЖЕНИЕ 2–4 КАПИТАНОВ • 3 ЖИЗНИ • ДО 7 ПОТОПЛЕНИЙ ИЛИ 4 МИНУТЫ", "2–4 CAPTAINS • 3 LIVES • FIRST TO 7 KNOCKOUTS OR 4 MINUTES", "2–4 КАПИТАН • 3 ӨМІР • 7 ЖЕҢІС НЕМЕСЕ 4 МИНУТ"), Color("#ffe49e"))
		_add_info_line(_chapter2_text("Каждый игрок управляет своим кораблём и вручную наводит орудия. Попадания, здоровье, жизни и счёт проверяет хост комнаты.", "Each player steers their own ship and aims manually. The room host validates hits, health, lives and score.", "Әр ойыншы өз кемесін басқарып, зеңбіректі қолмен көздейді. Соққыны, денсаулықты, өмірді және есепті бөлме иесі тексереді."), Color("#e8f4ff"))
		_add_info_line(_chapter2_text("После потери корабля игрок возрождается, пока не закончатся три жизни. Победит капитан с лучшим результатом.", "After a ship is sunk, the captain respawns while lives remain. The highest score wins.", "Кеме батырылғаннан кейін өмір қалғанша капитан қайта пайда болады. Ең жоғары ұпай жинаған капитан жеңеді."), Color("#d9e9e5"))
		_add_info_line(_chapter2_text("Для начала требуется сетевая комната и хотя бы один соперник.", "Requires an online room and at least one opponent.", "Желі бөлмесі және кемінде бір қарсылас қажет."), Color("#a8e6ff"))
	elif mode_id == "hunt":
		_add_info_line(_chapter2_text("СОВМЕСТНАЯ ОХОТА 1–4 ИГРОКА • КРАКЕН С ТРЕМЯ ФАЗАМИ", "CO-OP HUNT • 1–4 PLAYERS • KRAKEN WITH THREE PHASES", "БІРЛЕСКЕН АҢШЫЛЫҚ • 1–4 ОЙЫНШЫ • ҮШ КЕЗЕҢДІ КРАКЕН"), Color("#ffe49e"))
		_add_info_line(_chapter2_text("Уничтожай щупальца, уклоняйся от размеченных атак и бей по телу чудовища. Босс становится выносливее с каждым дополнительным участником.", "Destroy tentacles, evade marked attacks and strike the monster's body. Boss health scales with each additional player.", "Қармауыштарды жойып, белгіленген шабуылдардан жалтар және құбыжықтың денесіне соққы бер. Әр қосымша ойыншымен босс күшейеді."), Color("#e8f4ff"))
		_add_info_line(_chapter2_text("На сетевой охоте здоровье босса и его фазы синхронизируются хостом. Победа засчитывается всей команде.", "In online hunts, the host synchronizes boss health and phases. Victory is shared by the whole team.", "Желілік аңшылықта босс денсаулығы мен кезеңдерін бөлме иесі синхрондайды. Жеңіс бүкіл командаға беріледі."), Color("#d9e9e5"))
		_add_info_line(_chapter2_text("Можно начать одиночную охоту или пригласить друзей в сетевую комнату.", "Play solo or invite friends to an online room.", "Жеке ойна немесе достарыңды желілік бөлмеге шақыр."), Color("#a8e6ff"))
	else:
		_add_info_line(_chapter2_text("СЕТЕВАЯ БИТВА 2–4 КАПИТАНОВ • ОДНА ЖИЗНЬ • ПОСЛЕДНИЙ ВЫЖИВШИЙ", "ONLINE BATTLE • 2–4 CAPTAINS • ONE LIFE • LAST SURVIVOR WINS", "ЖЕЛІЛІК ШАЙҚАС • 2–4 КАПИТАН • БІР ӨМІР • СОҢҒЫ ТІРІ ҚАЛҒАН ЖЕҢЕДІ"), Color("#ffe49e"))
		_add_info_line(_chapter2_text("После старта безопасная зона постепенно сжимается. За её пределами корабль получает периодический урон.", "After the match begins, the safe zone steadily shrinks. Ships outside it take periodic damage.", "Матч басталғаннан кейін қауіпсіз аймақ біртіндеп кішірейеді. Аймақтан тыс кемелер мерзімді зақым алады."), Color("#e8f4ff"))
		_add_info_line(_chapter2_text("Возрождений нет. Побеждает последний капитан, оставшийся в зоне шторма.", "There are no respawns. The last captain inside the storm zone wins.", "Қайта пайда болу жоқ. Дауыл аймағында соңына дейін қалған капитан жеңеді."), Color("#d9e9e5"))
		_add_info_line(_chapter2_text("Требуется сетевая комната и хотя бы один соперник.", "Requires an online room and at least one opponent.", "Желі бөлмесі және кемінде бір қарсылас қажет."), Color("#a8e6ff"))
	if mode_id == "hunt":
		_add_menu_button(_chapter2_text("НАЧАТЬ ОДИНОЧНУЮ ОХОТУ", "START SOLO HUNT", "ЖЕКЕ АҢШЫЛЫҚТЫ БАСТАУ"), _start_hunt_game)
	_add_menu_button(_chapter2_text("ИГРАТЬ ПО СЕТИ", "PLAY ONLINE", "ЖЕЛІДЕ ОЙНАУ"), func(): _open_new_mode_network_lobby(mode_id))
	_add_menu_button(_t("back"), _show_game_modes)

func _open_new_mode_network_lobby(mode_id: String) -> void:
	network_selected_mode = mode_id
	_show_network_menu()

func _start_voyage_game() -> void:
	game_mode_id = "voyage"
	story_mode_active = false
	_start_game()

func _start_convoy_game() -> void:
	game_mode_id = "convoy"
	story_mode_active = false
	_start_game()

func _start_hunt_game() -> void:
	game_mode_id = "hunt"
	story_mode_active = false
	_start_game()

func _show_ship_section() -> void:
	_clear_menu()
	_make_title(_t("ship_section"))
	_add_menu_button(_t("shop"), _show_shipyard)
	_add_menu_button(_crew_label("menu_btn"), _show_crew_menu)
	_add_menu_button(_t("almanac"), _show_ship_almanac)
	_add_menu_button(_t("back"), _show_main_menu)

func _crew_label(key: String) -> String:
	var ru := {
		"menu_btn": "ЭКИПАЖ",
		"title": "КОМАНДА КОРАБЛЯ",
		"subtitle": "Наймите до 9 специалистов и выберите до %d активных в рейс (ПК и телефон).",
		"active_slots": "Активный экипаж: %d / %d",
		"hire": "НАНЯТЬ (%d)",
		"upgrade": "УЛУЧШИТЬ Ур.%d→%d (%d)",
		"max_lvl": "МАКС. УР. (%d/%d)",
		"equip": "В КОМАНДУ",
		"unequip": "СНЯТЬ",
		"locked": "Не нанят",
		"active_tag": "★ В СТРОЮ",
		"pity_counter": "До гаранта редкой награды: %d / %d",
		"reel_ready": "Крутите сундуки — выпадают монеты, улучшения и экипаж!",
		"reel_done": "Награды получены!",
		"chest_tier_crew": "ЭКИПАЖ"
	}
	var en := {
		"menu_btn": "CREW",
		"title": "SHIP CREW",
		"subtitle": "Recruit up to 9 specialists and assign up to %d active members (PC & Mobile).",
		"active_slots": "Active Crew: %d / %d",
		"hire": "HIRE (%d)",
		"upgrade": "UPGRADE Lv.%d→%d (%d)",
		"max_lvl": "MAX LVL (%d/%d)",
		"equip": "ASSIGN",
		"unequip": "REMOVE",
		"locked": "Not hired",
		"active_tag": "★ ACTIVE",
		"pity_counter": "Rare+ pity counter: %d / %d",
		"reel_ready": "Spin chests for coins, upgrades & crew specialists!",
		"reel_done": "Rewards claimed!",
		"chest_tier_crew": "CREW"
	}
	var kk := {
		"menu_btn": "ЭКИПАЖ",
		"title": "КЕМЕ ЭКИПАЖЫ",
		"subtitle": "9 маманға дейін жалдап, сапарға %d белсенді мүше таңдаңыз.",
		"active_slots": "Белсенді экипаж: %d / %d",
		"hire": "ЖАЛДАУ (%d)",
		"upgrade": "КҮШЕЙТУ %d→%d (%d)",
		"max_lvl": "МАКС. ДЕҢГЕЙ (%d/%d)",
		"equip": "ҚОСУ",
		"unequip": "АЛУ",
		"locked": "Жалданбаған",
		"active_tag": "★ САПТА",
		"pity_counter": "Сирек жүлде кепілдігі: %d / %d",
		"reel_ready": "Сандықтарды айналдырып тиын, жақсарту және экипаж ұтыңыз!",
		"reel_done": "Жүлделер алынды!",
		"chest_tier_crew": "ЭКИПАЖ"
	}
	var table := ru if language == "ru" else (kk if language == "kk" else en)
	return str(table.get(key, key))

func _crew_name(crew_id: String) -> String:
	var info: Dictionary = CREW_ROLES.get(crew_id, {})
	var lang_key := "ru" if language == "ru" else ("kk" if language == "kk" else "en")
	return str(info.get(lang_key, crew_id))

func _crew_desc(crew_id: String) -> String:
	var info: Dictionary = CREW_ROLES.get(crew_id, {})
	var lang_key := "desc_ru" if language == "ru" else ("desc_kk" if language == "kk" else "desc_en")
	return str(info.get(lang_key, ""))

func _crew_bonus_level(crew_id: String) -> int:
	if story_mode_active and not network_mode_enabled:
		return 0
	if not crew_active_ids.has(crew_id):
		return 0
	return clampi(int(crew_levels.get(crew_id, 0)), 0, CREW_MAX_LEVEL)

func _effective_upgrade_level(key: String) -> int:
	if story_mode_active and not network_mode_enabled:
		return 0
	return clampi(int(upgrade_levels.get(key, 0)), 0, 5)

func _show_crew_menu() -> void:
	_clear_menu()
	_make_title(_crew_label("title"))
	_add_info_line(_t("chests_balance") % coins, Color("#ffe49e"))
	_add_info_line(_crew_label("subtitle") % CREW_MAX_ACTIVE, Color("#d9e9e5"))
	_add_info_line(_crew_label("active_slots") % [crew_active_ids.size(), CREW_MAX_ACTIVE], Color("#7deaff"))
	var scroll := _create_touch_scroll()
	scroll.custom_minimum_size = Vector2(0, 340 if _is_mobile_platform() else 380)
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	menu_content.add_child(scroll)
	var list_box := VBoxContainer.new()
	list_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list_box.add_theme_constant_override("separation", 10)
	scroll.add_child(list_box)
	for cid in CREW_ORDER:
		var info: Dictionary = CREW_ROLES[cid]
		var lvl := int(crew_levels.get(cid, 0))
		var is_active := crew_active_ids.has(cid)
		var card := PanelContainer.new()
		card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var card_style := StyleBoxFlat.new()
		card_style.bg_color = Color("#123447") if is_active else Color("#0b2230")
		card_style.border_color = Color("#ffd84d") if is_active else Color("#2f6880")
		card_style.set_border_width_all(2)
		card_style.set_corner_radius_all(8)
		card_style.set_content_margin_all(10)
		card.add_theme_stylebox_override("panel", card_style)
		list_box.add_child(card)
		var vbox := VBoxContainer.new()
		vbox.add_theme_constant_override("separation", 6)
		card.add_child(vbox)
		var status_str := (_crew_label("active_tag") if is_active else ("Ур. %d/%d" % [lvl, CREW_MAX_LEVEL] if language != "en" else "Lv.%d/%d" % [lvl, CREW_MAX_LEVEL])) if lvl > 0 else _crew_label("locked")
		var header := Label.new()
		header.text = "%s  %s  —  %s" % [str(info.get("icon", "⚓")), _crew_name(cid), status_str]
		header.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		header.add_theme_font_size_override("font_size", 16)
		header.add_theme_color_override("font_color", Color("#ffe49e") if is_active else Color("#e8f4ff"))
		vbox.add_child(header)
		var desc := Label.new()
		desc.text = _crew_desc(cid)
		desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		desc.add_theme_font_size_override("font_size", 13)
		desc.add_theme_color_override("font_color", Color("#b9e3ff"))
		vbox.add_child(desc)
		var btn_row := HBoxContainer.new()
		btn_row.add_theme_constant_override("separation", 8)
		vbox.add_child(btn_row)
		var rarity_key := str(CREW_RARITY.get(cid, "common"))
		var rarity_lbl := Label.new()
		rarity_lbl.add_theme_font_size_override("font_size", 12)
		rarity_lbl.add_theme_color_override("font_color", Color("#ffd84d") if rarity_key == "legendary" else (Color("#d18cff") if rarity_key == "epic" else (Color("#66c7ff") if rarity_key == "rare" else Color("#7be89e"))))
		var chest_only_txt := "Только из сундуков" if language == "ru" else ("Тек сандықтан" if language == "kk" else "Chests Only")
		rarity_lbl.text = "%s  •  %s" % [rarity_key.to_upper(), chest_only_txt]
		vbox.add_child(rarity_lbl)
		if lvl > 0:
			var toggle_label := _crew_label("unequip") if is_active else _crew_label("equip")
			var toggle_btn := _create_styled_button(toggle_label, Callable(self, "_toggle_crew_active").bind(cid), not is_active and crew_active_ids.size() < CREW_MAX_ACTIVE, 44.0)
			if not is_active and crew_active_ids.size() >= CREW_MAX_ACTIVE:
				toggle_btn.disabled = true
			btn_row.add_child(toggle_btn)
	_add_menu_button(_t("back"), _show_main_menu)

func _hire_or_upgrade_crew(crew_id: String) -> void:
	if not CREW_ROLES.has(crew_id):
		return
	var lvl := int(crew_levels.get(crew_id, 0))
	if lvl >= CREW_MAX_LEVEL:
		return
	var cost := int(CREW_ROLES[crew_id].get("hire_cost", 500)) if lvl <= 0 else 250 * lvl
	if coins < cost:
		return
	coins -= cost
	crew_levels[crew_id] = lvl + 1
	if lvl == 0 and crew_active_ids.size() < CREW_MAX_ACTIVE and not crew_active_ids.has(crew_id):
		crew_active_ids.append(crew_id)
	_play_sfx("res://audio/pickup.ogg", -5.0)
	_save_progress()
	_show_crew_menu()

func _toggle_crew_active(crew_id: String) -> void:
	if int(crew_levels.get(crew_id, 0)) <= 0:
		return
	if crew_active_ids.has(crew_id):
		crew_active_ids.erase(crew_id)
	elif crew_active_ids.size() < CREW_MAX_ACTIVE:
		crew_active_ids.append(crew_id)
	_save_progress()
	_show_crew_menu()


func _show_profile_section() -> void:
	_clear_menu()
	_make_title(_t("profile_section"))
	_add_menu_button(_t("profile"), _show_profile)
	_add_menu_button(_t("friends"), _show_friends_menu)
	_add_menu_button(_t("stats"), _show_statistics)
	_add_menu_button(_t("achievements"), _show_achievements)
	_add_menu_button(_t("back"), _show_main_menu)

func _show_settings_section() -> void:
	_clear_menu()
	_make_title(_t("settings_section"))
	_add_menu_button(_t("settings"), _show_settings)
	_add_menu_button(_t("promo_codes"), _show_promo_codes)
	_add_menu_button(_t("back"), _show_main_menu)


func _show_promo_codes() -> void:
	_clear_menu()
	_make_title(_t("promo_codes"))
	var code_input := LineEdit.new()
	code_input.placeholder_text = _t("promo_title")
	code_input.custom_minimum_size = Vector2(350, 44)
	code_input.alignment = HORIZONTAL_ALIGNMENT_CENTER
	code_input.max_length = 32
	menu_content.add_child(code_input)
	_add_menu_button(_t("promo_activate"), Callable(self, "_redeem_promo_code").bind(code_input))
	code_input.text_submitted.connect(func(_value: String): _redeem_promo_code(code_input))
	_add_menu_button(_t("back"), _show_settings_section)

func _redeem_promo_code(code_input: LineEdit) -> void:
	var entered := code_input.text.strip_edges().to_upper().replace(" ", "")
	if entered == "ИМБА" or entered == "IMBA":
		if promo_imba_redeemed:
			_show_notification(_t("promo_used"))
			return
		promo_imba_redeemed = true
		for upgrade_id in upgrade_levels.keys():
			upgrade_levels[upgrade_id] = 5
		_check_collection_achievements()
		_save_progress()
		_show_notification(_t("promo_success"))
		_show_promo_codes()
		return
	if entered == "SKFULL":
		story_completed_missions = 10
		_save_progress()
		_show_notification(_t("promo_success"))
		_show_promo_codes()
		return
	if entered == "SKFU":
		story_completed_missions = 0
		_save_progress()
		_show_notification(_t("promo_success"))
		_show_promo_codes()
		return
	if entered == "ALT":
		_show_alt_promo_mission_selector()
		return
	if entered == "LOSER":
		_show_loser_confirm_dialog()
		return
	if entered != "КУЧАМАНЕЙSK":
		_show_notification(_t("promo_invalid"))
		return
	if promo_many_money_uses >= 100:
		_show_notification(_t("promo_used"))
		return
	promo_many_money_uses += 1
	coins += 9999
	_save_progress()
	_show_notification(_t("promo_success"))
	_show_promo_codes()

func _show_alt_promo_mission_selector() -> void:
	_clear_menu()
	_make_title(_chapter2_text("ПРОМОКОД ALT: ВЫБОР МИССИИ", "PROMO ALT: SELECT MISSION", "ALT ПРОМОКОДЫ: МИССИЯ ТАҢДАУ"))
	_add_info_line(
		_chapter2_text(
			"Выберите, до какой миссии сюжета открыть доступ (текущий прогресс: %d / 28):" % clampi(story_completed_missions, 0, 28),
			"Choose up to which story mission to unlock (current progress: %d / 28):" % clampi(story_completed_missions, 0, 28),
			"Сюжеттің қай миссиясына дейін ашу керектігін таңдаңыз (қазір: %d / 28):" % clampi(story_completed_missions, 0, 28)
		),
		Color("#ffe49e")
	)
	var chapters := _story_chapters()
	var mission_offset := 0
	for ch_idx in range(3):
		var ch_dict: Dictionary = chapters[ch_idx]
		var ch_name := str(ch_dict.get("name", ""))
		var missions: Array = ch_dict.get("missions", [])
		_add_info_line(ch_name, Color("#9ee7ff"))
		for local_idx in range(missions.size()):
			var global_id := mission_offset + local_idx
			var m_title := str(missions[local_idx])
			var btn_text := _chapter2_text(
				"Открыть до миссии %d.%d: %s" % [ch_idx + 1, local_idx + 1, m_title],
				"Unlock up to %d.%d: %s" % [ch_idx + 1, local_idx + 1, m_title],
				"%d.%d миссиясына дейін ашу: %s" % [ch_idx + 1, local_idx + 1, m_title]
			)
			_add_menu_button(btn_text, Callable(self, "_apply_alt_promo_unlock").bind(global_id))
		mission_offset += missions.size()
	_add_menu_button(
		_chapter2_text("Открыть весь сюжет (все 28 миссий)", "Unlock full story (all 28 missions)", "Бүкіл сюжетті ашу (барлық 28 миссия)"),
		Callable(self, "_apply_alt_promo_unlock").bind(28)
	)
	_add_menu_button(_t("back"), _show_promo_codes)

func _apply_alt_promo_unlock(target_missions: int) -> void:
	story_completed_missions = clampi(target_missions, 0, 28)
	if story_completed_missions >= 11:
		nicholas_recruited = true
	if story_completed_missions >= 20:
		iron_king_defeated = true
	if story_completed_missions >= 23:
		martin_recruited = true
	_save_progress()
	_show_notification(
		_chapter2_text(
			"ПРОМОКОД ALT: открыто до миссии %d / 28!" % story_completed_missions,
			"PROMO ALT: unlocked up to mission %d / 28!" % story_completed_missions,
			"ALT ПРОМОКОДЫ: %d / 28 миссияға дейін ашылды!" % story_completed_missions
		)
	)
	_show_campaign()

func _story_chapters() -> Array[Dictionary]:
	return [
		{"name":"Глава I. Наследство старого капитана", "region":"Стартовая бухта", "missions":["Письмо дяди", "Старая лодка", "Первый выход", "Чужие паруса", "Потерянный компас", "Долг рыбака", "След на карте", "Ночная тревога", "Тайник у маяка", "За линией рифов"]},
		{"name":"Глава II. Тайна Железной короны", "region":"Заброшенная верфь", "missions":["Заброшенная верфь", "Новый союзник", "Следы Томаса", "Потерянный чертёж", "Чёрный флот", "Секретная гавань", "Предатель", "Железная крепость", "Последний переход", "Железный король"]},
		{"name":Chapter3Data.chapter_name(language), "region":Chapter3Data.chapter_region(language), "missions":Chapter3Data.mission_names(language)},
		{"name":"Глава IV. Война течений", "region":"Оспариваемые моря", "missions":["Блокада пролива", "Союзники поневоле", "Штормовой рубеж", "Охота на флагман", "Последний конвой", "Цена перемирия", "Под огнём батарей", "Разбитая эскадра", "Выбор стороны", "Море в огне"]},
		{"name":"Глава V. Чёрная вода", "region":"Запретный океан", "missions":["След призрака", "Молчаливый флот", "Секретная бухта", "Цена правды", "Перед бурей", "Тайна наследства", "Остров изгнанников", "Последний свидетель", "Ловушка адмирала", "Правда о дяде"]},
		{"name":"Глава VI. Домой", "region":"За краем карты", "missions":["Последний маршрут", "Осада пролива", "Сломанный маяк", "Возвращение капитана", "Старая клятва", "Встреча двух флотов", "Решение наследника", "Последний бой", "Путь сквозь шторм", "Портал туда"]}
	]

func _story_mission_description(mission_id: int) -> String:
	if mission_id >= 20 and mission_id <= 27:
		return Chapter3Data.mission_description(mission_id, language)
	if mission_id == 10:
		return _chapter2_text("Эдвард следует по новой карте к заброшенной верфи. Ему предстоит пройти через открытое море, добраться до старой гавани, найти маленький остров с мастерской и спасти изобретателя Николаса. Сначала нужно отбить нападение Чёрной короны, а затем решить, пригласить ли Николаса в экипаж.", "Edward follows a new map to an abandoned shipyard. Sail across open water, reach the old harbor, find a small island workshop and rescue the inventor Nicholas. Repel the Black Crown attack, then decide whether to invite Nicholas aboard.", "Эдвард жаңа карта бойынша қараусыз қалған кеме жөндеу орнына бет алады. Ашық теңізден өтіп, ескі айлаққа жетіп, шағын аралдағы шеберхананы тауып, өнертапқыш Николасты құтқару керек. Қара тәждің шабуылына тойтарыс беріп, Николасты экипажға шақыруды шеш.")
	if mission_id >= 11 and mission_id <= 19:
		var chapter2_descriptions := [
			_chapter2_text("Николас помогает Эдварду добраться до торговой гавани за материалами. Но порт контролирует Чёрная корона, а на вражеских судах установлены механизмы, созданные по старым чертежам Николаса. Защити торговый корабль, очисти гавань и добудь материалы для мастерской.", "Nicholas guides Edward to a trading harbor for supplies. The Black Crown controls the port, and its ships carry mechanisms based on Nicholas' stolen designs. Protect the merchant vessel, clear the harbor and secure workshop materials.", "Николас Эдвардты керек-жарақ алу үшін сауда айлағына бастап барады. Бірақ портты Қара тәж басып алған, ал жау кемелерінде Николастың ұрланған сызбалары бойынша жасалған тетіктер бар. Сауда кемесін қорғап, айлақты тазалап, шеберханаға материал жина."),
			_chapter2_text("В записях Томаса указан островной порт, где его видели в последний раз. Эдвард и Николас находят склад с документами и письмо о неизвестном источнике энергии, способном питать целый военный флот. Защитите порт и заберите все бумаги.", "Thomas' notes point to an island port where he was last seen. Edward and Nicholas discover a warehouse and a letter describing an unknown energy source powerful enough to fuel a war fleet. Defend the port and recover the documents.", "Томастың жазбалары оны соңғы рет көрген арал портына апарады. Эдвард пен Николас қоймадан тұтас әскери флотты қуаттай алатын белгісіз энергия көзі туралы хат табады. Портты қорғап, құжаттарды алып шық."),
			_chapter2_text("В письме Томаса упоминается чертёж, спрятанный на старой исследовательской станции. Там находится часть прежнего проекта Николаса и схема энергетического двигателя. Станцию охраняет Чёрная корона. Победи защитников, найди чертёж и передай его Николасу для изучения.", "Thomas' letter mentions a blueprint hidden at an old research station. It contains part of Nicholas' earlier project and a design for an energy engine. The Black Crown guards the station. Defeat the defenders and recover the missing plans.", "Томастың хатында ескі зерттеу станциясында жасырылған сызба айтылады. Онда Николастың бұрынғы жобасының бөлігі мен энергетикалық қозғалтқыш жоспары бар. Қара тәж станцияны күзетеді. Күзетшілерді жеңіп, сызбаны тауып, Николасқа зерттеуге бер."),
			_chapter2_text("Эдвард замечает большой флот под чёрными флагами. Николас узнаёт на вражеских кораблях детали из своих разработок. Уничтожь командные корабли и забери журнал капитана. В нём говорится, что Железный король строит огромный военный корабль.", "Edward locates a large fleet under black flags. Nicholas recognizes stolen components aboard their ships. Destroy the command ships and recover the captain's log, which reveals the Iron King is building a massive warship.", "Эдвард қара тулар астындағы үлкен флотты табады. Николас кемелерден өзіне тиесілі ұрланған бөлшектерді таниды. Басқарушы кемелерді жойып, капитан журналын ал. Онда Темір патшаның алып әскери кеме жасап жатқаны жазылған."),
			_chapter2_text("Координаты из журнала капитана ведут в секретную гавань. Здесь Чёрная корона строит новые корабли и использует энергетический механизм Николаса. Победи флот, охраняющий производственную зону, отключи главный источник питания и покинь базу.", "Coordinates in the captain's log lead to a secret harbor. The Black Crown is building new ships and using Nicholas' energy mechanism. Defeat the defenders, disable the main power system and escape the base.", "Капитан журналындағы координаттар құпия айлаққа апарады. Қара тәж мұнда жаңа кемелер жасап, Николастың энергия тетігін пайдаланып жатыр. Қорғаушыларды жеңіп, басты қуат жүйесін өшір де, базадан шық."),
			_chapter2_text("Эдвард и Николас отправляются на встречу с бывшим офицером. Он рассказывает, что Томас пытался остановить строительство военного флота, но встреча оказывается ловушкой. Отрази нападение, забери документы и узнай последнюю зацепку, оставленную предателем.", "Edward and Nicholas meet a former officer who claims Thomas tried to stop the war fleet. The meeting is a trap. Repel the ambush, recover the documents and uncover the traitor's last lead.", "Эдвард пен Николас бұрынғы офицермен кездеседі. Ол Томастың әскери флот құрылысын тоқтатпақ болғанын айтады, бірақ кездесу тұзақ болып шығады. Шабуылды тойтарып, құжаттарды ал да, сатқынның соңғы дерегін анықта."),
			_chapter2_text("Документы указывают на главную крепость Железного короля. Эдвард и Николас должны прорвать оборону порта и добраться до командного центра. Найди там ещё одну запись Томаса: она доказывает, что связь между ним и Железным королём возникла гораздо раньше.", "The documents reveal the Iron King's main fortress. Edward and Nicholas must break through the harbor defenses and reach the command center. Inside, find another note from Thomas revealing that the connection began much earlier.", "Құжаттар Темір патшаның басты бекінісін көрсетеді. Эдвард пен Николас айлақ қорғанысын бұзып, басқару орталығына жетуі керек. Ішінен Томастың тағы бір жазбасын тап: олардың байланысы әлдеқайда ертерек басталған."),
			_chapter2_text("Железный король направляется к последней энергетической платформе. Николас предупреждает: если двигатель заработает на полной мощности, новый флот будет почти невозможно остановить. Победи последние корабли Чёрной короны и доберись до отмеченной точки перед платформой. Николас подготовит корабль к решающему бою.", "The Iron King heads for the final energy platform. Nicholas warns that a fully powered engine could create an unstoppable fleet. Defeat the last Black Crown ships, reach the platform approach and prepare for the final battle.", "Темір патша соңғы энергетикалық платформаға бет алды. Николас қозғалтқыш толық қуатқа шықса, жаңа флотты тоқтату қиын болатынын ескертеді. Қара тәждің соңғы кемелерін жеңіп, платформаға жет. Николас кемені соңғы шайқасқа дайындайды."),
			_chapter2_text("В этой миссии нет обычных вражеских кораблей. Эдвард и Николас сражаются только с огромным кораблём Железного короля с 12 000 HP. Следи за предупреждениями атак во всех трёх фазах и вовремя покидай опасные зоны. После победы найди секретные документы Томаса и выясни, кто стоит выше Чёрной короны.", "There are no regular enemies in this mission. Edward and Nicholas face the Iron King's 12,000 HP flagship alone. Watch the warning markers and evade danger zones across all three phases. After victory, uncover the files about Thomas and the unknown figure above the Black Crown.", "Бұл миссияда қарапайым жау кемелері болмайды. Эдвард пен Николас Темір патшаның 12 000 HP алып кемесімен жалғыз шайқасады. Үш фазадағы шабуыл ескертулерін бақылап, қауіпті аймақтан шық. Жеңістен кейін Томас туралы құжаттарды және Қара тәжден жоғары тұрған белгісіз тұлға жайлы құпияны аш.")
		]
		return chapter2_descriptions[mission_id - 11]
	var descriptions := [
		"Вечером в таверне старого порта Эдварду Рейну младшему передают промокший от соли конверт с фамильной печатью. В письме покойный дядя пишет, что оставил тебе ветхую деревянную лодку у дальнего причала и обрывок морской карты с красной отметкой за рифами. Он предупреждает: как только ты отвяжешь швартовы, за этим наследством начнут охотиться те, кто годами искал его тайник. У причала уже видны паруса первых мародёров — пришло время проверить старую посудину в деле и защитить то, что принадлежит тебе по праву.",
		"Едва ты отбился от первых налётчиков, доски лодки заскрипели, а в трюме заблестела вода. Ты выводишь судно в тихую с виду бухту, чтобы осмотреть обшивку и свериться с пометками на карте дяди. Но бухта оказывается ловушкой: со стороны скал выходят двадцать вооружённых пушечных кораблей, чьи капитаны явно не собираются оставлять свидетелей. Прорвись сквозь их залпы, не подставляя слабый борт под прямой огонь, и выведи лодку на чистую воду.",
		"Починив паруса на скорую руку, ты впервые выходишь за волнорез в открытое море. На горизонте неспокойно: ветер несёт обрывки чужих переговоров, а на воде появляются быстрые разведчики неизвестной эскадры. Дядя писал в письме, что именно на этом участке моря когда-то пропал его первый штурман. Докажи, что даже маленькая лодка с пятьюдесятью единицами прочности способна выдержать натиск целого отряда и проложить курс дальше.",
		"Среди треугольного архипелага тебя нагоняет незнакомый отряд под чёрно-золотым вымпелом. Их старшина окликает тебя через рупор и называет фамилию твоего дяди так, словно давно ждал его возвращения или расплаты по старым счетам. Они знают, что у тебя на руках часть карты, и пытаются зажать твою лодку в кольцо между островами. Потопи преследователей и заставь их капитанов замолчать, пока весть о твоём выходе в море не дошла до главных портов.",
		"После боя стрелка старого компаса сходит с ума и крутится без остановки — рядом с рифами скрыты железные отмели, о которых дядя оставил едва заметную запись на полях письма. На карте проступает новый ориентир, но путь к нему перекрыт узкими каменными проходами, где уже дежурят вражеские минные заградители. Осторожно маневрируй между острыми скалами, избегай плавучих мин и расчисти безопасный проход сквозь рифы.",
		"У уединённого рыбацкого причала тебя встречает седой лодочник, который сразу узнаёт силуэт дядиной лодки. Много лет назад дядя вытащил его баркас из шторма, и старик хранил долг чести всё это время. Он предупреждает, что к мелководью уже стягиваются тяжёлые бронированные корабли с охраной, нанятые людьми из торгового архипелага. Отбей атаку на рыбацкую стоянку, чтобы старик смог передать тебе слух о том, где дядя спрятал свой судовой журнал.",
		"Рыбак сдержал слово: по его наводке ты находишь потайную северную лагуну, отмеченную на оторванном углу карты. В глубине бухты действительно скрыт старый тайник, но место уже выследили конкуренты — их канонерки и минные заградители перегородили вход в лагуну. На карту поставлены не только монеты, но и следующая ниточка к прошлому дяди. Разбей вражеский заслон и забери всё, что уцелело в укрытии.",
		"С наступлением ночи горизонт вспыхивает цепочкой сигнальных костров и фонарей: кто-то передаёт твои координаты по всему побережью. Вода темнеет, а из мглы выплывают не только обычные пираты, но и десять зловещих кораблей-призраков, о которых шептались в тавернах. Всё указывает на то, что охоту за наследством дяди координирует опытный командир, знающий каждую здешнюю мель. Выдержи ночную засаду и не дай призрачному флоту загнать себя на скалы.",
		"У подножия заброшенного маяка среди обломков старого кораблекрушения ты находишь водонепроницаемый футляр с вырванными страницами дневника дяди. В последних строках он признаётся, что всю жизнь искал легендарный пропавший корабль, чей груз способен перевернуть баланс сил во всём море. Едва ты прячешь страницы за пазуху, к маяку подходит мощная эскадра во главе с пятью тяжёлыми линкорами. Прими неравный бой на отмели и сохрани дневник любой ценой.",
		"Настаёт решающий момент первой главы: впереди тянется сплошная гряда внешних рифов, за которой начинаются воды Архипелага торговцев. Чтобы выйти из Стартовой бухты, нужно прорвать плотный заслон из броненосцев, линкоров и огромного флагмана, поставленного охранять проход. Дядя прошёл здесь много лет назад и оставил тебе шанс завершить начатое им дело. Собери всю смелость в кулак, сокруши эскадру у линии рифов и открой дорогу во вторую главу!",
		"В порту тебя принимают за посыльного дяди. Используй это, чтобы узнать о его старых связях.",
		"За проход через пролив требуют плату. Реши проблему и не дай противникам запереть маршрут.",
		"Курьер перевозил письмо для дяди и исчез. Найди его след до того, как улика пропадёт.",
		"Торговец предлагает выгодную сделку, но его условия кажутся подозрительными.",
		"Контрабандисты перевозят груз с символом из дневника. Проследи за их кораблями.",
		"Старый долг дяди неожиданно переходит к тебе. Разберись, кто и почему требует расплаты.",
		"Проведи торговые суда через опасные воды и защити их от налётчиков.",
		"Кто-то передаёт врагам сведения о твоём маршруте. Найди источник утечки.",
		"На рассвете флот противника перекрывает выход из гавани. Прорви блокаду.",
		"Ты узнаёшь имя человека, который последним видел дядю живым. Он направился к Туманным островам.",
		"В густом тумане видны огни старого фарватера. Следуй за ними, не потеряв корабль.",
		"Из глубины приходит повторяющийся сигнал. Он совпадает с пометкой в дневнике.",
		"На острове нет жителей, но берег усеян свежими следами. Исследуй место и отбей нападение.",
		"На дне покоится корабль с гербом дяди. Защити место крушения от мародёров.",
		"Для прохода через рифы нужен ключ, спрятанный у вражеского дозора.",
		"В дневнике обнаруживаются страницы, которые дядя намеренно вырвал. Найди продолжение.",
		"Во время шторма кто-то подаёт сигнал бедствия. Возможно, это последний союзник дяди.",
		"Заброшенный форпост хранит сведения о тайном морском маршруте.",
		"Моряки рассказывают о корабле, который появляется в тумане и исчезает без следа.",
		"Ты собираешь координаты тайного убежища. Теперь за картой охотятся сразу несколько фракций.",
		"Две державы закрывают пролив. Выбери безопасный маршрут и прорви морскую блокаду.",
		"Прежние враги предлагают временный союз. Их помощь может пригодиться, но доверять им опасно.",
		"Шторм отрезает путь назад. Пройди опасный участок и не дай врагам воспользоваться погодой.",
		"Вражеский флагман ведёт охоту за тобой. Найди способ остановить его.",
		"Последний торговый конвой должен доставить припасы союзникам. Не дай ему погибнуть.",
		"Перемирие может закончить войну, но одна из сторон скрывает важную правду.",
		"Береговые батареи охраняют вход в запретную зону. Пробейся через оборону.",
		"Твоя эскадра разбита. Собери оставшихся союзников и верни контроль над морем.",
		"Решение о союзе изменит отношение фракций к тебе. Защити выбранную сторону.",
		"Морские державы начинают решающую битву. Выживи и открой путь к Чёрной воде.",
		"В запретном океане обнаружен след корабля из старой легенды.",
		"В безлунную ночь появляется флот без огней. Он движется к тайной бухте.",
		"Ты находишь укрытие, где дядя скрывал часть своего прошлого.",
		"Последняя запись в дневнике объясняет, почему дядя не вернулся домой.",
		"Перед решающим походом нужно подготовиться: впереди опаснейшие воды кампании.",
		"В тайнике обнаруживается документ о настоящем наследстве — это не просто лодка и карта.",
		"На острове изгнанников живёт человек, который знает правду о пропавшей экспедиции.",
		"Последний свидетель соглашается рассказать всё, если ты защитишь его от преследователей.",
		"Адмирал заманивает тебя в бухту. Выберися из ловушки и не потеряй найденные сведения.",
		"Ты узнаёшь, что дядя пожертвовал своей славой, чтобы остановить опасный флот.",
		"Путь домой открыт, но пролив охраняет объединённая эскадра противников.",
		"Вражеский флот осаждает пролив. Проложи дорогу через его заслоны.",
		"Сломанный маяк мешает союзникам найти безопасный путь. Верни его сигнал.",
		"Ты возвращаешься к месту, где началось путешествие, и находишь последнюю подсказку дяди.",
		"Старая клятва связывает несколько капитанов. Реши, кому можно доверять.",
		"Два флота сходятся у границы карты. Подготовься к самому крупному сражению.",
		"Наступает момент выбрать, что делать с наследием дяди и будущим морей.",
		"Начинается последний бой кампании. Защити союзников и доберись до главного противника.",
		"Шторм закрывает обратный путь. Проведи корабль сквозь последние опасные воды.",
		"Ты достигаешь цели, ради которой дядя отправился в море. Финал зависит от твоих решений."
	]
	return descriptions[clampi(mission_id, 0, descriptions.size() - 1)]

func _show_campaign() -> void:
	_clear_menu()
	_make_title("СЮЖЕТНАЯ КАМПАНИЯ")
	_add_info_line(_chapter2_text("Открыто миссий: %d / 28" % clampi(story_completed_missions, 0, 28), "Unlocked missions: %d / 28" % clampi(story_completed_missions, 0, 28), "Ашылған миссиялар: %d / 28" % clampi(story_completed_missions, 0, 28)), Color("#ffe49e"))
	var scroll := _create_touch_scroll()
	scroll.custom_minimum_size = Vector2(0, 280)
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	menu_content.add_child(scroll)
	var content := VBoxContainer.new()
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 8)
	scroll.add_child(content)
	var chapters := _story_chapters()
	for chapter_index in range(3):
		if chapter_index == 1 and story_completed_missions < 10:
			continue
		if chapter_index == 2 and story_completed_missions < 20:
			continue
		var chapter: Dictionary = chapters[chapter_index]
		var chapter_label := Label.new()
		chapter_label.text = str(chapter["name"]) + "  —  " + str(chapter["region"])
		chapter_label.add_theme_font_size_override("font_size", 17)
		chapter_label.add_theme_color_override("font_color", Color("#ffdc91"))
		content.add_child(chapter_label)
		var mission_count := 8 if chapter_index == 2 else 10
		for local_index in range(mission_count):
			var mission_id := chapter_index * 10 + local_index
			var unlocked_mission := mission_id <= story_completed_missions
			var status := _chapter2_text("ПРОЙДЕНО", "COMPLETED", "ӨТІЛДІ") if mission_id < story_completed_missions else (_chapter2_text("ДОСТУПНО", "AVAILABLE", "ҚОЛЖЕТІМДІ") if unlocked_mission else _chapter2_text("ЗАКРЫТО", "LOCKED", "ЖАБЫҚ"))
			var caption := "%s  %02d. %s" % [status, local_index + 1, str(chapter["missions"][local_index])]
			var mission_button := _create_styled_button(caption, Callable(self, "_show_story_briefing").bind(mission_id), unlocked_mission, 38.0)
			content.add_child(mission_button)
	if story_completed_missions < 10:
		_add_info_line(_chapter2_text("Глава II откроется после завершения первой главы.", "Chapter II unlocks after Chapter I.", "II-тарау I-тараудан кейін ашылады."), Color("#c6d5e0"))
	elif story_completed_missions < 20:
		_add_info_line(_chapter2_text("Глава II открыта. Пройди все 10 миссий, чтобы раскрыть тайну Железной короны.", "Chapter II is unlocked. Complete all 10 missions to uncover the Secret of the Iron Crown.", "II-тарау ашылды. Темір тәждің құпиясын ашу үшін 10 миссияның бәрін аяқта."), Color("#b9e3ff"))
	elif story_completed_missions < 28:
		_add_info_line(_chapter2_text("Глава III открыта! Сразись с Чёрной короной, спаси Мартина Гранта и останови Управителя.", "Chapter III unlocked! Battle the Black Crown, recruit Martin Grant, and stop the Overlord.", "III-тарау ашылды! Қара тәжбен шайқасып, Мартин Грантты экипажға қос және Басқарушыны тоқтат."), Color("#ffb884"))
	else:
		_add_info_line(_chapter2_text("Глава III пройдена! Управитель повержен, но горизонт всё ещё хранит тайны...", "Chapter III complete! The Overlord is defeated, yet the horizon still holds secrets...", "III-тарау аяқталды! Басқарушы жеңілді, бірақ көкжиекте әлі де құпиялар бар..."), Color("#75e1ae"))
	if nicholas_recruited:
		_add_menu_button(_chapter2_text("МАСТЕРСКАЯ НИКОЛАСА", "NICHOLAS'S WORKSHOP", "НИКОЛАС ШЕБЕРХАНАСЫ"), _show_chapter2_upgrade_menu)
		_add_menu_button(_chapter2_text("МЕНЮ ЧЕРТЕЖЕЙ", "BLUEPRINTS MENU", "СЫЗБАЛАР МӘЗІРІ"), _show_blueprints_menu)
	if martin_recruited:
		_add_menu_button(_chapter2_text("МАСТЕРСКАЯ МАРТИНА", "MARTIN'S WORKSHOP", "МАРТИН ШЕБЕРХАНАСЫ"), _show_martin_workshop_menu)
	_add_menu_button("НАЗАД", _show_main_menu)

func _story_mission_outro(mission_id: int) -> String:
	if mission_id >= 20 and mission_id <= 27:
		return Chapter3Data.mission_outro(mission_id, language)
	if mission_id >= 11 and mission_id <= 19:
		var endings := [
			_chapter2_text("Гавань освобождена, а торговцы передали Николасу необходимые материалы. Знак на вражеских механизмах оставил след, ведущий к его старой мастерской. Следующая цель — островной порт, упомянутый в записях Томаса.", "The harbor is free and the merchants provide Nicholas with supplies. The markings on enemy mechanisms lead back to his old workshop. The next clue points to the island port in Thomas' notes.", "Айлақ босатылып, саудагерлер Николасқа керек материалдарды берді. Жау тетіктеріндегі белгі оның бұрынғы шеберханасына апаратын із қалдырды. Келесі бағыт — Томастың жазбаларындағы арал порты."),
			_chapter2_text("В документах найдено предупреждение Томаса об источнике энергии. Николас объясняет, что эта технология не предназначалась для военного флота. Координаты на чертеже указывают на старую исследовательскую станцию.", "The documents reveal Thomas' warning about the energy source. Nicholas says the technology was never meant for a war fleet. The blueprint coordinates point to an old research station.", "Құжаттардан Томастың энергия көзі туралы ескертуі табылды. Николас бұл технология әскери флотқа арналмағанын айтады. Сызба координаттары ескі зерттеу станциясына апарады."),
			_chapter2_text("Николас узнал часть своего утраченного проекта. Выяснилось, что его изобретения украли и установили на военные корабли. Однако важная часть чертежа двигателя всё ещё отсутствует.", "Nicholas recognizes part of his missing design. His inventions were stolen and installed on warships, but a key section of the engine blueprint is still missing.", "Николас жоғалған жобасының бөлігін таныды. Оның өнертабыстары ұрланып, әскери кемелерге орнатылған. Бірақ қозғалтқыш сызбасының маңызды бөлігі әлі табылған жоқ."),
			_chapter2_text("В журнале капитана впервые упоминается Железный король. Он строит огромный военный корабль. Теперь Эдвард знает, кто стоит за вражеским флотом.", "The captain's log names the Iron King for the first time. He is building a colossal warship. Edward now knows who is behind the fleet.", "Капитан журналында Темір патшаның аты алғаш рет жазылды. Ол алып әскери кеме жасап жатыр. Эдвард енді қарсыласының кім екенін біледі."),
			_chapter2_text("Главная система питания отключена, но её последний сигнал успел уйти неизвестному получателю. Теперь Железный король знает, что Эдвард прибыл.", "The main power system is disabled, but its final signal reached an unknown recipient. The Iron King now knows Edward is here.", "Басты қуат жүйесі өшірілді, бірақ соңғы сигналы белгісіз алушыға жетті. Темір патша Эдвардтың келгенін енді біледі."),
			_chapter2_text("Встреча оказалась ловушкой. Документы доказывают, что предатель служил Железному королю и выдал местоположение главной крепости. Теперь Эдвард и Николас направляются туда.", "The meeting was a trap. The papers prove the traitor served the Iron King and reveal the main fortress. Edward and Nicholas set course for it.", "Кездесу тұзақ болып шықты. Құжаттар сатқынның Темір патшаға қызмет еткенін және басты бекіністің орнын бергенін дәлелдейді. Эдвард пен Николас сол жаққа бет алады."),
			_chapter2_text("Документы крепости показали, что Томас давно знал Железного короля. Но король уже покинул крепость и направился к последней энергетической платформе.", "The fortress records show Thomas knew the Iron King long ago. But the King has already left for the final energy platform.", "Бекініс құжаттары Томастың Темір патшаны бұрыннан білетінін көрсетті. Бірақ патша бекіністі тастап, соңғы энергетикалық платформаға кеткен."),
			_chapter2_text("На горизонте появился огромный железный корабль. На его борту сияет символ Чёрной короны. По радио Железный король предупреждает: «Ты зашёл слишком далеко, Рейн. Здесь твой путь закончится».", "A colossal iron ship appears on the horizon, bearing the Black Crown. The Iron King warns over the radio: 'You have gone too far, Rayne. Your journey ends here.'", "Көкжиекте алып темір кеме көрінді. Оның бортында Қара тәж белгісі бар. Радиодан Темір патша: «Тым алысқа бардың, Рейн. Жолың осы жерде аяқталады», — деп ескертеді."),
			_chapter2_text("Железный король побеждён. В его корабле Эдвард находит потайную комнату с документами, доказывающими, что Томас знал о короле задолго до событий первой главы. Ещё один документ упоминает неизвестного человека, стоявшего выше самого короля. Николас шепчет: «Если он был лишь исполнителем... кто отдавал ему приказы?» Камера приближается к разрушенному символу Чёрной короны. «ПРОДОЛЖЕНИЕ СЛЕДУЕТ...» — КОНЕЦ ВТОРОЙ ГЛАВЫ.", "The Iron King is defeated. In a hidden chamber aboard his ship, Edward finds proof that Thomas knew him long before Chapter I. Another file mentions someone above the King. Nicholas whispers: 'If he was only following orders... who gave them?' The camera closes on the shattered Black Crown. 'TO BE CONTINUED...' — END OF CHAPTER II.", "Темір патша жеңілді. Оның кемесіндегі құпия бөлмеден Эдвард Томастың оны бірінші тараудан әлдеқайда бұрын білгенін дәлелдейтін құжат тапты. Тағы бір құжат патшадан жоғары тұрған белгісіз адамды атайды. Николас: «Егер ол тек орындаушы болса... оған кім бұйрық берді?» — деп сыбырлайды. Камера қираған Қара тәжге жақындайды. «ЖАЛҒАСЫ БАР...» — II-ТАРАУДЫҢ СОҢЫ.")
		]
		return endings[mission_id - 11]
	if mission_id == 10:
		return _chapter2_text("Николас «Искра» присоединился к экипажу Эдварда. Он переносит на борт свои инструменты и чертежи, а капитан получает доступ к мастерской корабельных модификаций. На карте появляется новый маршрут — теперь Эдвард и Николас вместе разберутся, почему Чёрная корона охотилась за изобретателем.", "Nicholas 'Spark' has joined Edward's crew. He brings his tools and blueprints aboard, and the captain gains access to the ship modification workshop. A new route appears on the map: Edward and Nicholas will discover why the Black Crown was hunting the inventor.", "Николас «Ұшқын» Эдвардтың экипажына қосылды. Ол құралдары мен сызбаларын кемеге алып келеді, ал капитан кемені жаңарту шеберханасына қол жеткізеді. Картада жаңа бағыт пайда болады — енді Эдвард пен Николас Қара тәждің өнертапқышты неге аңдығанын бірге анықтайды.")
	var outros := [
		"Первые мародёры пошли ко дну, но на воде ещё долго качались щепки и обрывки чужих флагов. Ты сжимаешь штурвал покрепче: дядя не зря предупреждал, что за его старой лодкой и картой уже идёт настоящая охота.",
		"Четвёрка пушечных кораблей больше не преграждает выход из бухты. Осмотрев пробоины на старой обшивке, ты понимаешь: впереди ждут куда более опасные противники, но эта лодка ещё способна постоять за себя.",
		"Открытое море встретило тебя огнём, но ни разведчики, ни канонерки не смогли остановить твой выход за волнорез. На обрывке карты проступает следующая отметка — пора выяснить, кто охотится за фамилией твоего дяди.",
		"Разбитые преследователи отступают в дым, а среди обломков ты замечаешь вымпел с незнакомым гербом. Теперь ясно: имя твоего дяди до сих пор вызывает страх и злобу далеко за пределами родной бухты.",
		"Пройдя сквозь каменный лабиринт и минное поле, ты вырываешься из железных отмелей. Стрелка компаса снова замирает на месте, указывая прямо к уединённой рыбацкой стоянке.",
		"Старый рыбак провожает тебя взглядом с причала и машет фонарём на прощание. Его подсказка о северной лагуне оказалась точной — осталось успеть к тайнику раньше конкурентов.",
		"Тайник в скрытой бухте вскрыт: внутри лежали не только монеты, но и ключ от футляра с бумагами дяди. Однако кто-то уже заметил дым от боя — ночь обещает быть тревожной.",
		"Сигнальные огни на берегу гаснут один за другим, а призрачные корабли растворяются в холодной мгле. Ты выстоял в ночной засаде и теперь знаешь путь к старому маяку.",
		"Страницы дневника у тебя в руках, а тяжёлый линкор повержен на отмели. Из записей следует, что главный ответ скрыт за внешней грядой рифов — на пути к Архипелагу торговцев.",
		"Флагман повержен, и проход за линией рифов наконец свободен! Стартовая бухта остаётся за кормой: первая глава пути пройдена, и впереди открываются моря Архипелага торговцев."
	]
	if mission_id >= 0 and mission_id < outros.size():
		return outros[mission_id]
	return "Вражеские корабли потоплены. Путь открыт."

func _story_mission_fleet(mission_id: int) -> Array[int]:
	if mission_id >= 20 and mission_id <= 27:
		return Chapter3Data.mission_fleet(mission_id)
	if mission_id >= 11 and mission_id <= 18:
		# Fewer enemies per mission and tighter waves keep the campaign moving.
		var totals := [40, 42, 45, 48, 50, 54, 58, 62]
		var patterns := [
			[0, 0, 2, 7, 1, 2, 0, 7, 2],
			[7, 0, 2, 1, 2, 6, 7, 2, 0, 1],
			[1, 7, 2, 6, 0, 2, 8, 7, 1, 2],
			[7, 3, 2, 6, 1, 8, 7, 2, 9, 1],
			[2, 6, 7, 1, 8, 3, 2, 9, 6, 7],
			[7, 8, 2, 6, 9, 1, 3, 7, 10, 2],
			[8, 7, 6, 9, 2, 10, 11, 3, 1, 12],
			[8, 6, 9, 10, 11, 12, 7, 2, 13, 14]
		]
		var chapter_index := mission_id - 11
		var fleet: Array[int] = []
		var pattern: Array = patterns[chapter_index]
		var total = totals[chapter_index]
		for index in range(total):
			var kind := int(pattern[index % pattern.size()])
			fleet.append(kind)
		return fleet
	if mission_id == 19:
		return []
	var base_fleet: Array[int] = []
	match mission_id:
		0: base_fleet = [0, 0, 2]
		1: base_fleet = [2, 2, 2, 2]
		2: base_fleet = [0, 7, 7, 1, 2]
		3: base_fleet = [7, 7, 1, 1, 2, 2]
		4: base_fleet = [0, 3, 3, 1, 2, 2, 9]
		5: base_fleet = [7, 7, 1, 1, 2, 2, 6, 9]
		6: base_fleet = [3, 3, 7, 1, 2, 2, 2, 6, 9]
		7: base_fleet = [7, 7, 3, 3, 5, 5, 2, 2, 6, 9]
		8: base_fleet = [3, 3, 1, 1, 2, 2, 2, 6, 6, 9, 8]
		9: base_fleet = [7, 7, 3, 3, 2, 2, 6, 6, 9, 8, 8, 4]
		_: return []
	var enlarged_fleet: Array[int] = []
	for formation_index in range(5):
		for enemy_kind in base_fleet:
			if enemy_kind == 4 and formation_index > 0:
				enlarged_fleet.append(8)
			else:
				enlarged_fleet.append(enemy_kind)
	return enlarged_fleet

func _story_mission_target(mission_id: int) -> int:
	if mission_id >= 20 and mission_id <= 26:
		return _story_mission_fleet(mission_id).size()
	if mission_id == 27:
		return 0
	if mission_id == 10 or mission_id == 19:
		return 0
	if mission_id >= 11 and mission_id <= 18:
		return [70, 75, 80, 85, 90, 100, 110, 115][mission_id - 11]
	if mission_id >= 0 and mission_id < 10:
		return _story_mission_fleet(mission_id).size()
	return 3 + int(mission_id / 10) * 2 + int((mission_id % 10) / 4)

func _story_mission_fleet_summary(mission_id: int) -> String:
	if mission_id == 27:
		return _chapter2_text("Только Корабль-управитель • 24 000 HP • 3 фазы • Обычных врагов и статистов нет", "Overlord Vessel only • 24,000 HP • 3 phases • No regular enemies", "Тек Басқарушы кемесі • 24 000 HP • 3 фаза • Қарапайым жау кемелері жоқ")
	if mission_id >= 20 and mission_id <= 26:
		var ch3_total := _story_mission_target(mission_id)
		var extra := ""
		if mission_id == 21:
			extra = _chapter2_text(" • Сопровождение малого конвоя (3 судна)", " • Small Convoy escort (3 ships)", " • Шағын конвойды қорғау (3 кеме)")
		elif mission_id == 22:
			extra = _chapter2_text(" • Встреча с Мартином Грантом на острове", " • Meet Martin Grant on the island", " • Аралда Мартин Грантпен кездесу")
		elif mission_id == 25:
			extra = _chapter2_text(" • Босс миссии: Железный Король 2 (18 000 HP)", " • Mission Boss: Iron King 2 (18,000 HP)", " • Миссия боссы: Темір Патша 2 (18 000 HP)")
		elif mission_id == 26:
			extra = _chapter2_text(" • Охрана большого конвоя (5 судов)", " • Grand Convoy escort (5 ships)", " • Үлкен конвойды қорғау (5 кеме)")
		return _chapter2_text("Флот Чёрной короны: %d кораблей (включая Багрового палача)%s" % [ch3_total, extra], "Black Crown Fleet: %d ships (including Crimson Executioner)%s" % [ch3_total, extra], "Қара тәж флоты: %d кеме (Қызыл жендетті қоса)%s" % [ch3_total, extra])
	if mission_id == 19:
		return _chapter2_text("Только Железный король • 12 000 HP • 3 фазы • обычных вражеских кораблей нет", "Iron King only • 12,000 HP • 3 phases • no regular enemy ships", "Тек Темір патша • 12 000 HP • 3 фаза • қарапайым жау кемелері жоқ")
	if mission_id >= 11 and mission_id <= 18:
		return _chapter2_text("Вражеские корабли: %d. Уничтожь весь флот и доберись до отмеченной точки." % _story_mission_target(mission_id), "Enemy ships: %d. Defeat the fleet and reach the marked objective." % _story_mission_target(mission_id), "Жау кемелері: %d. Флотты жеңіп, белгіленген нүктеге жет." % _story_mission_target(mission_id))
	if mission_id == 10:
		return _chapter2_text("Сражения: 3 корабля в открытом море • 3 обычных + 2 пушечных у гавани • 4 обычных + 2 пушечных у острова", "Battles: 3 ships at sea • 3 regular + 2 gunships at the harbor • 4 regular + 2 gunships at the island", "Шайқастар: ашық теңізде 3 кеме • айлақта 3 қарапайым + 2 зеңбіректі • аралда 4 қарапайым + 2 зеңбіректі")
	if mission_id == 9:
		if language == "en":
			return "Enemy Fleet: Kraken 🐙."
		elif language == "kk":
			return "Жау флоты: Кракен 🐙."
		return "Флот врага: Кракен 🐙."
	var fleet := _story_mission_fleet(mission_id)
	if fleet.is_empty():
		return ""
	var names := {
		0: "слабый таранный",
		1: "средний таранный",
		2: "стреляющий корабль",
		3: "быстрый камикадзе",
		4: "флагман-босс",
		5: "корабль-призрак",
		6: "броненосец",
		7: "разведчик",
		8: "линкор",
		9: "минный заградитель"
	}
	var counts: Dictionary = {}
	var order: Array[int] = []
	for kind in fleet:
		if not counts.has(kind):
			counts[kind] = 0
			order.append(kind)
		counts[kind] = int(counts[kind]) + 1
	var parts: Array[String] = []
	for kind in order:
		parts.append("%s ×%d" % [str(names.get(kind, "корабль")), int(counts[kind])])
	return "Флот врага (%d): %s." % [fleet.size(), ", ".join(parts)]

func _story_bonus_objective_text(mission_id: int) -> String:
	var objectives := [
		"Завершить миссию, сохранив не менее 35 HP.",
		"Завершить бой, сохранив не менее 35 HP.",
		"Потопить не менее пяти кораблей-разведчиков.",
		"Потопить не менее пяти средних таранных кораблей.",
		"Потопить все пять минных заградителей.",
		"Завершить бой, сохранив не менее 30 HP.",
		"Потопить не менее пяти кораблей-разведчиков.",
		"Потопить не менее пяти кораблей-призраков.",
		"Потопить не менее пяти линкоров.",
		"Потопить флагман и завершить бой с 20 HP или больше."
	]
	if mission_id < 0 or mission_id >= objectives.size():
		return "Дополнительной задачи нет."
	return objectives[mission_id]

func _story_bonus_progress_text(mission_id: int) -> String:
	var current_hp := int(float(player.get("hp"))) if is_instance_valid(player) else 0
	match mission_id:
		0:
			return "Прочность лодки: %d/35 HP" % current_hp
		1:
			return "Прочность лодки: %d/35 HP" % current_hp
		2:
			return "Разведчики: %d/5" % mini(int(story_enemy_kill_counts.get(7, 0)), 5)
		3:
			return "Средние тараны: %d/5" % mini(int(story_enemy_kill_counts.get(1, 0)), 5)
		4:
			return "Минные заградители: %d/5" % mini(int(story_enemy_kill_counts.get(9, 0)), 5)
		5:
			return "Прочность лодки: %d/30 HP" % current_hp
		6:
			return "Разведчики: %d/5" % mini(int(story_enemy_kill_counts.get(7, 0)), 5)
		7:
			return "Корабли-призраки: %d/5" % mini(int(story_enemy_kill_counts.get(5, 0)), 5)
		8:
			return "Линкоры: %d/5" % mini(int(story_enemy_kill_counts.get(8, 0)), 5)
		9:
			return "Флагман: %d/1 • Прочность: %d/20 HP" % [mini(int(story_enemy_kill_counts.get(4, 0)), 1), current_hp]
	return ""

func _check_story_bonus_objective(mission_id: int) -> bool:
	var current_hp := float(player.get("hp")) if is_instance_valid(player) else 0.0
	match mission_id:
		0:
			return current_hp >= 35.0
		1:
			return current_hp >= 35.0
		2:
			return int(story_enemy_kill_counts.get(7, 0)) >= 5
		3:
			return int(story_enemy_kill_counts.get(1, 0)) >= 5
		4:
			return int(story_enemy_kill_counts.get(9, 0)) >= 5
		5:
			return current_hp >= 30.0
		6:
			return int(story_enemy_kill_counts.get(7, 0)) >= 5
		7:
			return int(story_enemy_kill_counts.get(5, 0)) >= 5
		8:
			return int(story_enemy_kill_counts.get(8, 0)) >= 5
		9:
			return int(story_enemy_kill_counts.get(4, 0)) >= 1 and current_hp >= 20.0
	return false

func _story_mission_dialogue(mission_id: int) -> Array[Dictionary]:
	match mission_id:
		0:
			return [
				{"speaker":"Трактирщик Марко", "color":Color("#ffd08a"), "text":"Эдвард Рейн младший? Этот конверт оставил старый моряк ещё на рассвете. Сказал отдать лично в руки."},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Фамильная печать моего дяди Томаса... Но ведь он пропал в море несколько месяцев назад."},
				{"speaker":"Письмо дяди Томаса", "color":Color("#a8e6ff"), "text":"«Эдвард, племянник. Если ты читаешь эти строки — меня уже нет. Я оставил тебе старую лодку у дальнего причала и карту с отметкой за рифами.»"},
				{"speaker":"Трактирщик Марко", "color":Color("#ffd08a"), "text":"Будь осторожен, парень. Про эту лодку уже шепчутся в порту, а к причалу только что подошли чужие паруса."},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Десять таранных лодок и пять пушечных ботов... Что ж, дядя, посмотрим, на что способно твоё наследство!"}
			]
		1:
			return [
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Доски трещат, в трюме блестит вода... Ещё немного, и старая лодка пойдёт ко дну без всяких пушек."},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Здесь, в закрытой бухте, можно перевести дух и внимательно рассмотреть пометки дяди Томаса на карте."},
				{"speaker":"Пиратский дозорный", "color":Color("#ff9b8a"), "text":"Эй, на посудине! Выход из бухты перекрыт! Бросай весла и отдавай бумаги старого Рейна!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Их двадцать, и на каждом борту тяжёлые пушки! Откуда они узнали, что я свернул сюда?"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"У этой лодки всего пятьдесят единиц прочности — придётся маневрировать между островами и не подставляться под залп!"}
			]
		2:
			return [
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Мы вырвались из бухты! Впереди — настоящее открытое море, глубокое и беспокойное."},
				{"speaker":"Дядя Томас (запись на карте)", "color":Color("#a8e6ff"), "text":"«За восточным проливом когда-то исчез мой первый штурман. Не верь тишине на горизонте и бойся быстрых разведчиков.»"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Что же здесь произошло с твоей командой, дядя? Почему ты скрывал это от всей семьи?"},
				{"speaker":"Вперёдсмотрящий врага", "color":Color("#ff9b8a"), "text":"Вон та самая лодка! Отрезать ей путь к островам, пусть не уйдёт в пролив!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Двадцать пять кораблей сразу! Держись, старая лодка, сегодня мы докажем, что можем выстоять в открытом море!"}
			]
		3:
			return [
				{"speaker":"Капитан Чёрного Вымпела", "color":Color("#ff9b8a"), "text":"Прижми паруса, щенок! Ты ведь Эдвард Рейн младший? Мы узнали твою лодку ещё на подходе к архипелагу!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Откуда вы знаете моё имя и моего дядю Томаса?"},
				{"speaker":"Капитан Чёрного Вымпела", "color":Color("#ff9b8a"), "text":"Твой дядя перешёл дорогу слишком многим людям, когда ушёл искать «Аврору». Его долги теперь твои!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"«Аврора»? Так вот что он искал... Но карту я вам всё равно не отдам!"},
				{"speaker":"Капитан Чёрного Вымпела", "color":Color("#ff9b8a"), "text":"Тогда останешься здесь навсегда! Эскадра, взять его в кольцо между тремя островами!"}
			]
		4:
			return [
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Что за чертовщина?! Стрелка компаса крутится без остановки, а небо над рифами совсем потемнело."},
				{"speaker":"Дневник дяди (на полях)", "color":Color("#a8e6ff"), "text":"«Железные скалы сводят с ума любой компас. Здесь легко сесть на мель, а пираты любят ставить тут морские мины.»"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Значит, придётся идти по памяти и по звёздам... Стоп — впереди видны силуэты кораблей!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Пять минных заградителей и десять камикадзе! Если они загонят меня на мины, от лодки останутся только щепки."},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Спокойно, Эдвард. Проскочим между скалами и расчистим дорогу к старому рыбаку!"}
			]
		5:
			return [
				{"speaker":"Старый рыбак Гордон", "color":Color("#ffd08a"), "text":"Пресвятые воды! Эта зелёная заплатка на парусе... Ты ведь Эдвард Рейн младший!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Здравствуй, Гордон. Мне сказали, ты помнишь моего дядю Томаса и знаешь, где он прятал свой журнал."},
				{"speaker":"Старый рыбак Гордон", "color":Color("#ffd08a"), "text":"Томас вытащил меня из бури двадцать лет назад. Я бы давно всё рассказал, да у берега неспокойно..."},
				{"speaker":"Старый рыбак Гордон", "color":Color("#ffd08a"), "text":"Смотри на горизонт! Броненосцы с охраной идут прямо на мою стоянку — они вынюхивают следы твоего дяди!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Не волнуйся, старик. Я отгоню их подальше от твоего причала, а потом мы поговорим!"}
			]
		6:
			return [
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Гордон не обманул — за островами действительно скрыта тихая северная лагуна. Вода здесь светится, как изумруд."},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Вон и тайная бухта с отметкой дяди! Осталось только подойти к берегу и забрать футляр..."},
				{"speaker":"Капер-конкурент", "color":Color("#ff9b8a"), "text":"Поздно, Рейн! Мы давно пасли этого старого рыбака и ждали, пока ты сам приведёшь нас к тайнику!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Значит, вы следили за Гордоном? За это вы ответите вдвойне!"},
				{"speaker":"Капер-конкурент", "color":Color("#ff9b8a"), "text":"Окружить лагуну! Ни один корабль Рейна не выйдет отсюда целым!"}
			]
		7:
			return [
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Солнце ушло за горизонт, и море стало чёрным, как смола. Кто-то по всему берегу зажигает сигнальные огни..."},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Они передают мой курс от скалы к скале. Выбраться незаметно уже не получится."},
				{"speaker":"Голос из тумана", "color":Color("#8be9ff"), "text":"Наследник Томаса Рейна заплыл слишком далеко... Ночная вода помнит всех, кто искал проклятый груз."},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Корабли-призраки?! Так слухи в тавернах оказались правдой..."},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Соберись, Эдвард! Призраки или живые пираты — мы пробьёмся сквозь эту ночь к старому маяку!"}
			]
		8:
			return [
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Вот он — заброшенный маяк у отмели, среди старых обломков. Здесь дядя Томас оставил свою последнюю зацепку."},
				{"speaker":"Дневник дяди Томаса", "color":Color("#a8e6ff"), "text":"«Эдвард, если ты дошёл до маяка — знай правду. Корабль „Аврора“ не утонул в буре, его увели за Архипелаг торговцев.»"},
				{"speaker":"Дневник дяди Томаса", "color":Color("#a8e6ff"), "text":"«За мной уже идут тяжёлые линкоры. Если со мной что-то случится, не дай им стереть наше имя из истории.»"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Вот и они — броненосцы и тяжёлые линкоры перекрывают отход от маяка!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Я не отступлю, дядя. Сегодня этот линкор узнает, на что способен Эдвард Рейн младший!"}
			]
		9:
			return [
				{"speaker":"Командор рифового заслона", "color":Color("#ff9b8a"), "text":"Стоять, Эдвард Рейн младший! Внешняя гряда рифов закрыта! За ней — воды Архипелага торговцев, и туда тебе дороги нет!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Я прошёл через штормы, мины и засады не для того, чтобы повернуть назад у самого выхода из бухты!"},
				{"speaker":"Командор рифового заслона", "color":Color("#ff9b8a"), "text":"У тебя всего лишь ветхая лодка! Против тебя — линкоры, броненосцы и мой флагман!"},
				{"speaker":"Эдвард Рейн младший", "color":Color("#ffe49e"), "text":"Мой дядя Томас прошёл здесь на таком же судне. И я найду «Аврору», чего бы мне это ни стоило!"},
				{"speaker":"Командор рифового заслона", "color":Color("#ff9b8a"), "text":"Всей эскадре — залп! Не выпускать наследника Рейна в большое море!"}
			]
		_:
			return []

func _story_mission_extra_dialogue(mission_id: int) -> Array[Dictionary]:
	var edward := Color("#ffe49e")
	var ally := Color("#ffd08a")
	var clue := Color("#a8e6ff")
	var enemy := Color("#ff9b8a")
	match mission_id:
		0:
			return [
				{"speaker":"Трактирщик Марко", "color":ally, "text":"Я никому не рассказывал о письме. Значит, за твоей лодкой следили ещё до того, как ты вышел из таверны."},
				{"speaker":"Эдвард Рейн младший", "color":edward, "text":"Тогда это не случайная шайка. Кто-то знает о карте дяди и готов послать целую флотилию за одной старой лодкой."}
			]
		1:
			return [
				{"speaker":"Пиратский дозорный", "color":enemy, "text":"Нам заплатили за бумаги Томаса Рейна. Саму лодку можете топить, но карту доставить целой!"},
				{"speaker":"Эдвард Рейн младший", "color":edward, "text":"Им нужна именно карта. Значит, отметка за рифами ведёт к чему-то гораздо важнее сокровищ."}
			]
		2:
			return [
				{"speaker":"Запись дяди Томаса", "color":clue, "text":"«Если разведчики снова появились у восточного пролива, значит, старый маршрут раскрыт. Ищи знак трёх волн на следующем острове»."},
				{"speaker":"Эдвард Рейн младший", "color":edward, "text":"Три волны... На краю карты есть такой символ. Я должен добраться туда раньше преследователей."}
			]
		3:
			return [
				{"speaker":"Капитан Чёрного Вымпела", "color":enemy, "text":"Ты не первый, кто спрашивает об «Авроре». Другие уже заплатили за это любопытство."},
				{"speaker":"Эдвард Рейн младший", "color":edward, "text":"Если вы так боитесь названия этого корабля, значит, тайна всё ещё жива. Я найду ответы сам."}
			]
		4:
			return [
				{"speaker":"Дневник дяди (на полях)", "color":clue, "text":"«Не доверяй компасу у железных рифов. Держись светлых буёв и не пересекай тёмную полосу воды»."},
				{"speaker":"Эдвард Рейн младший", "color":edward, "text":"Эти отметки похожи на предупреждение о минах. Придётся вести лодку осторожно, даже если враги будут наседать."}
			]
		5:
			return [
				{"speaker":"Старый рыбак Гордон", "color":ally, "text":"Томас однажды сказал мне: «Если за мной придут, передай Эдварду, что журнал спрятан там, где маяк отражается в тихой воде»."},
				{"speaker":"Эдвард Рейн младший", "color":edward, "text":"Теперь я знаю, куда идти. Но сначала нужно удержать твою стоянку и не дать им добраться до журнала."}
			]
		6:
			return [
				{"speaker":"Капер-конкурент", "color":enemy, "text":"В футляре не только записи. Томас оставил координаты маршрута, по которому увели «Аврору»."},
				{"speaker":"Эдвард Рейн младший", "color":edward, "text":"Значит, дядя всё-таки нашёл след корабля. Я заберу футляр и продолжу его путь."}
			]
		7:
			return [
				{"speaker":"Голос из тумана", "color":clue, "text":"Маяк покажет дорогу лишь тому, кто переживёт ночь. Мы охраняем не золото, а тайну последнего рейса."},
				{"speaker":"Эдвард Рейн младший", "color":edward, "text":"Если вы знаете о последнем рейсе Томаса, то после этой битвы мне придётся задать вам ещё много вопросов."}
			]
		8:
			return [
				{"speaker":"Дневник дяди Томаса", "color":clue, "text":"«Я не смог вернуться за своей командой. Но «Аврора» ещё на плаву. Не верь адмиралу, который предложит тебе сделку»."},
				{"speaker":"Эдвард Рейн младший", "color":edward, "text":"Дядя оставил предупреждение не просто так. Если адмирал появится, я не стану верить ни одному его слову."}
			]
		9:
			return [
				{"speaker":"Командор рифового заслона", "color":enemy, "text":"За этой грядой начинается Архипелаг торговцев. Там тебя ждут те, кто оплатил охоту на Томаса Рейна."},
				{"speaker":"Эдвард Рейн младший", "color":edward, "text":"Пусть ждут. Я узнаю, что случилось с дядей и «Авророй», даже если весь этот флот встанет у меня на пути."}
			]
		_:
			return []

func _clear_story_dialogue_overlay() -> void:
	story_dialogue_active = false
	story_dialogue_lines.clear()
	story_dialogue_index = 0
	if is_instance_valid(story_dialogue_panel):
		story_dialogue_panel.visible = false
		if story_dialogue_panel.get_parent():
			story_dialogue_panel.get_parent().remove_child(story_dialogue_panel)
		story_dialogue_panel.queue_free()
	story_dialogue_panel = null

func _start_story_dialogue(mission_id: int) -> void:
	var lines := _story_mission_dialogue(mission_id)
	lines.append_array(_story_mission_extra_dialogue(mission_id))
	_start_story_dialogue_lines(lines, "")

func _start_story_dialogue_lines(lines: Array[Dictionary], next_action: String = "") -> void:
	_clear_story_dialogue_overlay()
	if lines.is_empty():
		return
	chapter2_dialogue_next_action = next_action
	story_dialogue_lines = lines.duplicate(true)
	story_dialogue_index = 0
	story_dialogue_active = true
	_release_mobile_inputs()
	if is_instance_valid(mobile_controls):
		mobile_controls.visible = false
	get_tree().paused = true
	story_dialogue_panel = Control.new()
	story_dialogue_panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	story_dialogue_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	ui_layer.add_child(story_dialogue_panel)
	var card := PanelContainer.new()
	card.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	card.offset_left = 48
	card.offset_right = -48
	card.offset_top = -188
	card.offset_bottom = -20
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.018, 0.068, 0.11, 0.94)
	style.border_color = Color(0.86, 0.70, 0.40, 0.90)
	style.set_border_width_all(2)
	style.set_corner_radius_all(12)
	style.content_margin_left = 22
	style.content_margin_right = 22
	style.content_margin_top = 14
	style.content_margin_bottom = 14
	card.add_theme_stylebox_override("panel", style)
	story_dialogue_panel.add_child(card)
	var hbox := HBoxContainer.new()
	hbox.add_theme_constant_override("separation", 16)
	card.add_child(hbox)
	var portrait_frame := PanelContainer.new()
	var pf_style := StyleBoxFlat.new()
	pf_style.bg_color = Color("#13283d", 0.95)
	pf_style.border_color = Color("#e0b868", 0.92)
	pf_style.set_border_width_all(2)
	pf_style.set_corner_radius_all(8)
	pf_style.content_margin_left = 4
	pf_style.content_margin_right = 4
	pf_style.content_margin_top = 4
	pf_style.content_margin_bottom = 4
	portrait_frame.add_theme_stylebox_override("panel", pf_style)
	hbox.add_child(portrait_frame)
	chapter3_dialogue_portrait = TextureRect.new()
	chapter3_dialogue_portrait.custom_minimum_size = Vector2(104, 104)
	chapter3_dialogue_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	chapter3_dialogue_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	chapter3_dialogue_portrait.visible = true
	portrait_frame.add_child(chapter3_dialogue_portrait)
	var vbox := VBoxContainer.new()
	vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	vbox.add_theme_constant_override("separation", 8)
	hbox.add_child(vbox)
	story_dialogue_speaker_label = Label.new()
	story_dialogue_speaker_label.theme = interface_theme
	story_dialogue_speaker_label.add_theme_font_size_override("font_size", 18)
	vbox.add_child(story_dialogue_speaker_label)
	story_dialogue_text_label = Label.new()
	story_dialogue_text_label.theme = interface_theme
	story_dialogue_text_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	story_dialogue_text_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	story_dialogue_text_label.add_theme_font_size_override("font_size", 15)
	story_dialogue_text_label.add_theme_color_override("font_color", Color("#eef6ff"))
	vbox.add_child(story_dialogue_text_label)
	var btn_row := HBoxContainer.new()
	btn_row.alignment = BoxContainer.ALIGNMENT_END
	vbox.add_child(btn_row)
	story_dialogue_button = _create_styled_button(_chapter2_text("ДАЛЕЕ", "NEXT", "КЕЛЕСІ"), _advance_story_dialogue, true, 38.0)
	story_dialogue_button.custom_minimum_size = Vector2(180, 38)
	btn_row.add_child(story_dialogue_button)
	_render_story_dialogue_line()

func _resolve_dialogue_portrait(speaker_name: String, entry: Dictionary) -> String:
	var p_path := str(entry.get("portrait", ""))
	if p_path != "" and ResourceLoader.exists(p_path):
		return p_path
	var low := speaker_name.to_lower()
	if "николас" in low or "nicholas" in low:
		return "res://textures/portraits/nicholas_neutral.png"
	if "мартин" in low or "martin" in low:
		return "res://textures/portraits/martin_neutral.png"
	if "торгов" in low or "merchant" in low or "саудагер" in low:
		return "res://textures/portraits/merchant_neutral.png"
	if "томас" in low or "thomas" in low:
		return "res://textures/portraits/thomas_neutral.png"
	if "управител" in low or "overlord" in low or "басқарушы" in low:
		return "res://textures/portraits/overlord_shadow.png"
	if "железн" in low or "iron king" in low or "темір" in low:
		if "2" in low:
			return "res://textures/ships/boss_iron_king_v2.png"
		return "res://textures/ships/boss_iron_dreadnought.png"
	if "кракен" in low or "kraken" in low:
		return "res://textures/achievements/ach_kraken_slayer.png"
	var body := str(entry.get("text", ""))
	if "!" in body:
		return "res://textures/portraits/edward_determined.png"
	return "res://textures/portraits/edward_neutral.png"

func _render_story_dialogue_line() -> void:
	if story_dialogue_index >= story_dialogue_lines.size():
		return
	var entry := story_dialogue_lines[story_dialogue_index]
	var sp_name := str(entry.get("speaker", "Эдвард Рейн младший")).strip_edges()
	var body_text := str(entry.get("text", "")).strip_edges()
	var prefixes_to_strip: Array[String] = [
		sp_name + ":",
		sp_name.split(" ")[0] + ":",
		"Мартин:", "Martin:", "Николас:", "Nicholas:",
		"Эдвард:", "Edward:", "Томас:", "Thomas:",
		"Торговец:", "Merchant:", "Саудагер:",
		"Железный Король:", "Железный король:", "Iron King:",
		"Железный Король 2:", "Iron King 2:"
	]
	var stripped := true
	while stripped:
		stripped = false
		for pfx in prefixes_to_strip:
			if pfx.length() > 1 and body_text.begins_with(pfx):
				body_text = body_text.substr(pfx.length()).strip_edges()
				stripped = true
				break
	story_dialogue_speaker_label.text = sp_name
	story_dialogue_speaker_label.add_theme_color_override("font_color", entry.get("color", Color("#ffe49e")))
	story_dialogue_text_label.text = body_text
	var p_path := _resolve_dialogue_portrait(sp_name, entry)
	if is_instance_valid(chapter3_dialogue_portrait):
		if p_path != "" and ResourceLoader.exists(p_path):
			chapter3_dialogue_portrait.texture = load(p_path)
		chapter3_dialogue_portrait.visible = true
	var anim_name := str(entry.get("anim", ""))
	if anim_name != "":
		if is_instance_valid(chapter3_martin_deck) and ("Мартин" in str(entry.get("speaker", "")) or "Martin" in str(entry.get("speaker", ""))):
			chapter3_martin_deck.set("anim_state", anim_name)
		if is_instance_valid(chapter2_nicholas_deck) and ("Николас" in str(entry.get("speaker", "")) or "Nicholas" in str(entry.get("speaker", ""))):
			chapter2_nicholas_deck.set("anim_state", anim_name)
	var cam_mode := str(entry.get("camera", "normal"))
	if is_instance_valid(camera_ref):
		var target_zoom := Vector2(1.0, 1.0)
		if cam_mode == "zoom_in" or cam_mode == "pan_island":
			target_zoom = Vector2(1.18, 1.18)
		elif cam_mode == "zoom_out" or cam_mode == "pan_boss":
			target_zoom = Vector2(0.88, 0.88)
		elif cam_mode == "shake":
			camera_shake = maxf(camera_shake, 8.0)
		var tw := create_tween()
		tw.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tw.tween_property(camera_ref, "zoom", target_zoom, 0.35)
	var is_last := story_dialogue_index >= story_dialogue_lines.size() - 1
	story_dialogue_button.text = _chapter2_text("ПРОДОЛЖИТЬ", "CONTINUE", "ЖАЛҒАСТЫРУ") if is_last else _chapter2_text("ДАЛЕЕ", "NEXT", "КЕЛЕСІ")

func _advance_story_dialogue() -> void:
	if not story_dialogue_active:
		return
	story_dialogue_index += 1
	if story_dialogue_index >= story_dialogue_lines.size():
		var finished_action := chapter2_dialogue_next_action
		chapter2_dialogue_next_action = ""
		_clear_story_dialogue_overlay()
		if is_instance_valid(camera_ref):
			camera_ref.zoom = Vector2(1.0, 1.0)
		get_tree().paused = false
		if is_instance_valid(mobile_controls):
			mobile_controls.visible = true
		_on_chapter2_dialogue_finished(finished_action)
	else:
		_render_story_dialogue_line()

func _show_story_briefing(mission_id: int) -> void:
	if mission_id > story_completed_missions or mission_id > 27:
		return
	story_mission_id = mission_id
	_clear_menu()
	var chapters := _story_chapters()
	var chapter := chapters[int(mission_id / 10)]
	var mission_name := str(chapter["missions"][mission_id % 10])
	var heading := (_chapter2_text("ГЛАВА III • МИССИЯ %d" % (mission_id % 10 + 1), "CHAPTER III • MISSION %d" % (mission_id % 10 + 1), "III-ТАРАУ • %d-МИССИЯ" % (mission_id % 10 + 1)) if mission_id >= 20 else (_chapter2_text("ГЛАВА II • МИССИЯ %d" % (mission_id % 10 + 1), "CHAPTER II • MISSION %d" % (mission_id % 10 + 1), "II-ТАРАУ • %d-МИССИЯ" % (mission_id % 10 + 1)) if mission_id >= 10 else "МИССИЯ %02d" % [mission_id + 1]))
	_make_title(heading + " — " + mission_name.to_upper())
	_add_info_line(str(chapter["name"]) + " • " + str(chapter["region"]), Color("#d9e9e5"))
	_add_info_line(_story_mission_description(mission_id), Color("#e8f4ff"))
	var fleet_text := _story_mission_fleet_summary(mission_id)
	if fleet_text != "":
		_add_info_line(fleet_text, Color("#b9e3ff"))
	var target := _story_mission_target(mission_id)
	if mission_id == 10:
		_add_info_line(_chapter2_text("Задача: пройди открытое море, очисти доки, найди Николаса на отдельном острове, отбей нападение пиратов и пригласи его в экипаж. В обычных сюжетных миссиях сундуки и случайные усиления не появляются.", "Objective: cross the open sea, clear the docks, find Nicholas on the separate island, repel the pirate attack and recruit him. No chests or random boosts appear in regular story missions.", "Міндет: ашық теңізден өтіп, доктарды тазарт, бөлек аралдағы Николасты тауып, пираттар шабуылын тойтар және оны экипажға шақыр. Қарапайым сюжет миссияларында сандықтар мен кездейсоқ күшейткіштер жоқ."), Color("#ffe49e"))
	elif mission_id == 19:
		_add_info_line(_chapter2_text("Сражение только с Железным королём. 12 000 HP, 45 урона, скорость 35, три фазы. Других вражеских кораблей и дополнительных волн нет. Регенерация выпадает только во время битвы с боссом.", "Fight the Iron King alone: 12,000 HP, 45 damage, 35 speed, 3 phases. No other enemy ships or extra waves. Regeneration can drop only in boss fights.", "Тек Темір патшамен шайқас: 12 000 HP, 45 зақым, 35 жылдамдық, 3 фаза. Басқа жау кемелері және қосымша толқындар жоқ. Қалпына келу тек босс шайқасында түседі."), Color("#ffe49e"))
	elif mission_id == 27:
		_add_info_line(_chapter2_text("Финал Главы III: сразись один на один с Кораблём-управителем (24 000 HP, 3 фазы). Уклоняйся от луча пилонов и энергетических залпов!", "Chapter III Finale: face the Overlord Vessel alone (24,000 HP, 3 phases). Evade the pylon sweep beam and energy salvos!", "III-тарау финалы: Басқарушы кемесімен жекпе-жек (24 000 HP, 3 фаза). Пилон сәулесінен және энергия соққыларынан жалтар!"), Color("#ffe49e"))
	elif mission_id >= 20:
		var ch3_obj := _chapter2_text("Задача: уничтожь %d кораблей Чёрной короны." % target, "Objective: destroy %d Black Crown ships." % target, "Міндет: Қара тәждің %d кемесін жой." % target)
		if mission_id == 21:
			ch3_obj += _chapter2_text(" Проведи малый конвой из 3 торговых судов (потеря всех судов = поражение).", " Escort the 3-ship Small Convoy (losing all ships = defeat).", " 3 сауда кемесін жеткіз (бәрі жойылса — жеңіліс).")
		elif mission_id == 22:
			ch3_obj += _chapter2_text(" После боя найди Мартина Гранта на острове (E).", " After the battle, meet Martin Grant on the island (E).", " Шайқастан кейін аралдағы Мартин Грантпен сөйлес (E).")
		elif mission_id == 25:
			ch3_obj += _chapter2_text(" Затем победи Железного Короля 2 (18 000 HP, 3 фазы).", " Then defeat Iron King 2 (18,000 HP, 3 phases).", " Сосын Темір Патша 2-ді жең (18 000 HP, 3 фаза).")
		elif mission_id == 26:
			ch3_obj += _chapter2_text(" Защити большой конвой из 5 судов на длинном маршруте.", " Protect the 5-ship Grand Convoy across a long route.", " Ұзақ бағыттағы 5 кемелі үлкен конвойды қорға.")
		_add_info_line(ch3_obj, Color("#ffe49e"))
	elif mission_id >= 11:
		var destination := _chapter2_mission_destination_name(mission_id)
		_add_info_line(_chapter2_text("Задача: потопи %d вражеских кораблей, затем доберись до точки «%s» на карте и нажми E." % [target, destination], "Objective: sink %d enemy ships, then reach %s and press E." % [target, destination], "Міндет: %d жау кемесін жойып, картадағы %s нүктесіне жетіп, E пернесін бас." % [target, destination]), Color("#ffe49e"))
	elif mission_id in [2, 6, 8]:
		_add_info_line("Задача: режим ОХРАНА КОНВОЯ — провести минимум 2 из 3 торговых кораблей до порта (ремонт: R / кнопка РЕМОНТ). Прочность лодки: 50 HP.", Color("#ffe49e"))
	elif mission_id == 9:
		_add_info_line("Задача: победить финального босса — Кракен 🐙. Прочность лодки: 50 HP.", Color("#ffe49e"))
	else:
		_add_info_line("Задача: потопить %d вражеских кораблей. Усиленный флот: ×5. Прочность лодки: 50 HP." % target, Color("#ffe49e"))
	if mission_id < 10:
		_add_info_line("Дополнительная задача: " + _story_bonus_objective_text(mission_id) + " Награда: 75 монет.", Color("#a8e6ff"))
	menu_content.add_child(_create_styled_button("НАЧАТЬ МИССИЮ", _start_story_mission, true, 50.0))
	if nicholas_recruited:
		menu_content.add_child(_create_styled_button(_chapter2_text("МАСТЕРСКАЯ НИКОЛАСА", "NICHOLAS'S WORKSHOP", "НИКОЛАС ШЕБЕРХАНАСЫ"), _show_chapter2_upgrade_menu, false, 42.0))
		menu_content.add_child(_create_styled_button(_chapter2_text("МЕНЮ ЧЕРТЕЖЕЙ", "BLUEPRINTS MENU", "СЫЗБАЛАР МӘЗІРІ"), _show_blueprints_menu, false, 42.0))
	if martin_recruited:
		menu_content.add_child(_create_styled_button(_chapter2_text("МАСТЕРСКАЯ МАРТИНА", "MARTIN'S WORKSHOP", "МАРТИН ШЕБЕРХАНАСЫ"), _show_martin_workshop_menu, false, 42.0))
	menu_content.add_child(_create_styled_button("К КАРТЕ КАМПАНИИ", _show_campaign, false, 42.0))

func _start_story_mission() -> void:
	if story_mission_id < 0 or story_mission_id > 27:
		return
	_clear_story_completion_overlay()
	story_mode_active = true
	story_mission_complete = false
	game_mode_id = "convoy" if story_mission_id in [2, 6, 8] else "voyage"
	if story_mission_id == 10:
		if story_mission_id < story_completed_missions:
			chapter2_mission1_stage = 0
		chapter2_mission1_stage = clampi(chapter2_mission1_stage, 0, 8)
		chapter2_regen_collected = false
	elif story_mission_id >= 11 and story_mission_id <= 18:
		if chapter2_general_mission_id != story_mission_id or story_mission_id < story_completed_missions:
			chapter2_general_mission_id = story_mission_id
			chapter2_general_mission_stage = 0
		chapter2_general_mission_stage = clampi(chapter2_general_mission_stage, 0, 1)
	elif story_mission_id == 19:
		if story_mission_id < story_completed_missions:
			iron_king_defeated = false
			chapter2_regen_collected = false
		iron_king_finale_started = false
	_start_game()

func _check_story_objective() -> void:
	if not story_mode_active or story_mission_complete or (network_mode_enabled and not network_is_server):
		return
	if story_mission_id == 10:
		_process_chapter2_mission()
		return
	if story_mission_id == 19:
		if not is_instance_valid(iron_king_boss) and not iron_king_defeated:
			_spawn_iron_king_boss()
			return
		if not iron_king_defeated:
			return
		if not chapter2_regen_collected:
			for pending_powerup in get_tree().get_nodes_in_group("powerups"):
				if is_instance_valid(pending_powerup) and str(pending_powerup.get("powerup_type")) == "regeneration":
					return
			if is_instance_valid(player):
				_spawn_powerup_at(player.global_position + Vector2(95.0, 20.0), "regeneration", true)
			return
		if not iron_king_finale_started:
			iron_king_finale_started = true
			_start_iron_king_finale()
		return
	var target := _story_mission_target(story_mission_id)
	if story_mission_id == 9:
		if not kraken_boss_spawned:
			_spawn_kraken_boss()
			return
		if not kraken_defeated:
			return
		if not chapter2_regen_collected:
			var has_regeneration_drop := false
			for pending_powerup in get_tree().get_nodes_in_group("powerups"):
				if is_instance_valid(pending_powerup) and str(pending_powerup.get("powerup_type")) == "regeneration":
					has_regeneration_drop = true
					break
			if not has_regeneration_drop and is_instance_valid(player):
				_spawn_powerup_at(player.global_position + Vector2(100.0, 0.0), "regeneration", true)
			return
		story_mission_complete = true
		_release_mobile_inputs()
		if is_instance_valid(mobile_controls):
			mobile_controls.visible = false
		get_tree().paused = true
		_show_story_mission_complete()
		return
	if story_mission_id >= 20 and story_mission_id <= 26:
		_check_chapter3_objective(target)
		return
	if story_mission_id == 27:
		if not is_instance_valid(chapter3_overlord_boss) and not chapter3_overlord_defeated:
			_spawn_overlord_boss()
		elif is_instance_valid(chapter3_overlord_boss) and not chapter3_overlord_phase_scene_shown and int(chapter3_overlord_boss.get("phase")) >= 2:
			chapter3_overlord_phase_scene_shown = true
			_start_story_dialogue_lines(Chapter3Data.scene_dialogue(27, "s2", language), "ch3_intro_done")
		return
	if story_mission_id >= 11 and story_mission_id <= 18:
		if chapter2_general_mission_stage == 0 and (run_kills >= target or story_spawn_queue.is_empty()) and get_tree().get_nodes_in_group("enemy_ships").is_empty():
			chapter2_general_mission_stage = 1
			_save_progress()
			_show_notification(_chapter2_text("Флот уничтожен. Теперь доберись до отмеченной на карте точки.", "The fleet is defeated. Reach the marked point on the map.", "Флот жеңілді. Енді картадағы белгіленген нүктеге жет."))
			_update_hud()
		return
	if story_mission_id in [2, 6, 8]:
		return
	if run_kills >= target or (story_spawn_queue.is_empty() and get_tree().get_nodes_in_group("enemy_ships").is_empty()):
		story_mission_complete = true
		_release_mobile_inputs()
		if is_instance_valid(mobile_controls):
			mobile_controls.visible = false
		get_tree().paused = true
		_show_story_mission_complete()

func _show_story_mission_complete() -> void:
	if story_mission_id == 0:
		_unlock("story_first_mission", _t("story_first_mission").to_upper())
	if story_mission_id == 9:
		_unlock("story_chapter1_level10", _t("story_chapter1_level10").to_upper())
		_unlock("story_chapter1_complete", _t("story_chapter1_complete").to_upper())
	if is_instance_valid(story_completion_panel):
		story_completion_panel.queue_free()
	story_completion_panel = Control.new()
	story_completion_panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	story_completion_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	ui_layer.add_child(story_completion_panel)
	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.005, 0.025, 0.04, 0.88)
	story_completion_panel.add_child(shade)
	var scroll := _create_touch_scroll()
	scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	scroll.offset_top = 24
	scroll.offset_bottom = -24
	story_completion_panel.add_child(scroll)
	var center_box := CenterContainer.new()
	center_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	center_box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.add_child(center_box)
	var box := VBoxContainer.new()
	box.custom_minimum_size = Vector2(560, 0)
	box.add_theme_constant_override("separation", 14)
	center_box.add_child(box)
	var title := Label.new()
	title.text = (_chapter2_text("ГЛАВА III ЗАВЕРШЕНА!", "CHAPTER III COMPLETE!", "III-ТАРАУ АЯҚТАЛДЫ!") if story_mission_id == 27 else (_chapter2_text("ГЛАВА II ЗАВЕРШЕНА!", "CHAPTER II COMPLETE!", "II-ТАРАУ АЯҚТАЛДЫ!") if story_mission_id == 19 else (_chapter2_text("МИССИЯ ВЫПОЛНЕНА!", "MISSION COMPLETE!", "МИССИЯ ОРЫНДАЛДЫ!") if story_mission_id >= 10 else "МИССИЯ ВЫПОЛНЕНА!")))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 25)
	title.add_theme_color_override("font_color", Color("#ffe49e"))
	box.add_child(title)
	var detail := Label.new()
	story_bonus_completed = _check_story_bonus_objective(story_mission_id) if story_mission_id < 10 else false
	story_bonus_reward = 38 if story_bonus_completed else 0
	if story_bonus_reward > 0:
		run_earned_coins += story_bonus_reward
	var bonus_status := "ВЫПОЛНЕНА — +%d МОНЕТ" % story_bonus_reward if story_bonus_completed else "НЕ ВЫПОЛНЕНА"
	if story_mission_id >= 10:
		detail.text = _story_mission_outro(story_mission_id)
	else:
		detail.text = _story_mission_outro(story_mission_id) + "\n\nДОПОЛНИТЕЛЬНАЯ ЗАДАЧА: " + bonus_status
	detail.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	detail.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	detail.add_theme_font_size_override("font_size", 14)
	detail.add_theme_color_override("font_color", Color("#e8f4ff"))
	box.add_child(detail)
	var next_button := _create_styled_button(_chapter2_text("К КАМПАНИИ", "BACK TO CAMPAIGN", "НАУҚАНҒА ҚАЙТУ") if story_mission_id >= 10 else "ПРОДОЛЖИТЬ", _complete_story_mission, true, 48.0)
	box.add_child(next_button)
	box.add_child(_create_styled_button(_chapter2_text("В ГЛАВНОЕ МЕНЮ", "MAIN MENU", "БАСТЫ МӘЗІР"), _return_to_menu, false, 42.0))

func _clear_story_completion_overlay() -> void:
	if is_instance_valid(story_completion_panel):
		story_completion_panel.visible = false
		story_completion_panel.queue_free()
	story_completion_panel = null

func _complete_story_mission() -> void:
	story_completed_missions = maxi(story_completed_missions, story_mission_id + 1)
	story_mode_active = false
	story_mission_complete = false
	if is_instance_valid(story_completion_panel):
		story_completion_panel.queue_free()
	story_completion_panel = null
	get_tree().paused = false
	_save_progress()
	_return_to_menu()
	_show_campaign()

func _add_info_line(value: String, color: Color = Color.WHITE) -> void:
	var row := Label.new()
	row.text = value
	row.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	row.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	row.add_theme_font_size_override("font_size", 15)
	row.add_theme_color_override("font_color", color)
	menu_content.add_child(row)

func _toggle_pause() -> void:
	if get_tree().paused:
		_close_pause_menu()
	else:
		_show_pause_menu()

func _close_pause_menu() -> void:
	get_tree().paused = false
	if is_instance_valid(pause_overlay):
		pause_overlay.queue_free()
	pause_overlay = null
	if is_instance_valid(mobile_controls):
		mobile_controls.visible = _is_mobile_platform()

func _clear_pause_menu() -> VBoxContainer:
	if is_instance_valid(pause_overlay):
		pause_overlay.queue_free()
	pause_overlay = Control.new()
	pause_overlay.name = "PauseOverlay"
	pause_overlay.process_mode = Node.PROCESS_MODE_ALWAYS
	pause_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	pause_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	pause_overlay.modulate = Color(1, 1, 1, 0)
	ui_layer.add_child(pause_overlay)
	var dim := ColorRect.new()
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.006, 0.022, 0.04, 0.84)
	dim.mouse_filter = Control.MOUSE_FILTER_STOP
	pause_overlay.add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pause_overlay.add_child(center)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(420, 440)
	panel.mouse_filter = Control.MOUSE_FILTER_PASS
	var pstyle := StyleBoxFlat.new()
	pstyle.bg_color = Color("#082432")
	pstyle.border_color = Color("#c8934b")
	pstyle.set_border_width_all(3)
	pstyle.set_corner_radius_all(14)
	pstyle.content_margin_left = 24
	pstyle.content_margin_right = 24
	pstyle.content_margin_top = 20
	pstyle.content_margin_bottom = 20
	panel.add_theme_stylebox_override("panel", pstyle)
	center.add_child(panel)
	var scroll := _create_touch_scroll()
	scroll.custom_minimum_size = Vector2(372, 400)
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	panel.add_child(scroll)
	var box := VBoxContainer.new()
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	box.add_theme_constant_override("separation", 10)
	scroll.add_child(box)
	var emblem := TextureRect.new()
	emblem.texture = _icon_tex("icon_voyage")
	emblem.custom_minimum_size = Vector2(44, 44)
	emblem.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	emblem.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	emblem.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(emblem)
	var title := Label.new()
	title.text = _t("pause")
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 32)
	title.add_theme_color_override("font_color", Color("#ffe0a0"))
	box.add_child(title)
	var sep := HSeparator.new()
	box.add_child(sep)
	var tw := pause_overlay.create_tween()
	tw.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tw.tween_property(pause_overlay, "modulate:a", 1.0, 0.18)
	return box

func _add_pause_button(box: VBoxContainer, caption: String, action: Callable) -> void:
	box.add_child(_create_styled_button(caption, action, false, 46.0))

func _show_pause_menu() -> void:
	if not game_active:
		return
	_release_mobile_inputs()
	if is_instance_valid(mobile_controls):
		mobile_controls.visible = false
	get_tree().paused = true
	var box := _clear_pause_menu()
	_add_pause_button(box, _t("resume"), _close_pause_menu)
	var restart_txt := "ПЕРЕЗАПУСТИТЬ ЗАБЕГ" if language == "ru" else ("ОЙЫНДЫ ҚАЙТА БАСТАУ" if language == "kk" else "RESTART RUN")
	_add_pause_button(box, restart_txt, _retry_current_run)
	_add_pause_button(box, _t("pause_settings"), _show_pause_settings)
	_add_pause_button(box, _t("controls_title"), _show_pause_controls)
	_add_pause_button(box, _t("main_menu"), _return_to_menu)

func _show_pause_settings() -> void:
	var box := _clear_pause_menu()
	_add_pause_button(box, _t("music") + " — " + (_t("on") if music_enabled else _t("off")), _toggle_music_in_pause)
	_add_pause_button(box, _t("sound") + " — " + (_t("on") if sfx_enabled else _t("off")), _toggle_sfx_in_pause)
	var auto_atk_title := "AUTO-ATTACK" if language == "en" else ("АВТОШАБУЫЛ" if language == "kk" else "АВТОАТАКА")
	_add_pause_button(box, auto_atk_title + " — " + (_t("on") if mobile_auto_attack_enabled else _t("off")), _toggle_auto_attack_in_pause)
	_add_pause_button(box, "🇷🇺  " + ("✓  " if language == "ru" else "") + _t("russian"), Callable(self, "_set_language_in_pause").bind("ru"))
	_add_pause_button(box, "🇰🇿  " + ("✓  " if language == "kk" else "") + _t("kazakh"), Callable(self, "_set_language_in_pause").bind("kk"))
	_add_pause_button(box, "🇬🇧  " + ("✓  " if language == "en" else "") + _t("english"), Callable(self, "_set_language_in_pause").bind("en"))
	_add_pause_button(box, _t("back"), _show_pause_menu)

func _show_pause_controls() -> void:
	var box := _clear_pause_menu()
	var controls := Label.new()
	if _is_mobile_platform():
		if language == "en":
			controls.text = "JOYSTICK — SAIL\nFIRE — AUTO-AIM AND SHOOT\nTRADE / REPAIR — RIGHT SIDE\nⅡ — PAUSE"
		elif language == "kk":
			controls.text = "ДЖОЙСТИК — ЖҮЗУ\nАТУ — НЫСАНАНЫ АВТОТАҢДАУ ЖӘНЕ АТУ\nСАУДА / ЖӨНДЕУ — ОҢ ЖАҚТА\nⅡ — ҮЗІЛІС"
		else:
			controls.text = "ДЖОЙСТИК — ДВИЖЕНИЕ\nОГОНЬ — АВТОНАВЕДЕНИЕ И СТРЕЛЬБА\nТОРГОВЛЯ / РЕМОНТ — СПРАВА\nⅡ — ПАУЗА"
	else:
		controls.text = _t("controls")
	controls.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	controls.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	controls.custom_minimum_size = Vector2(290, 110)
	controls.add_theme_font_size_override("font_size", 15)
	controls.add_theme_color_override("font_color", Color("#e2f4e9"))
	box.add_child(controls)
	_add_pause_button(box, _t("back"), _show_pause_menu)

func _refresh_language_ui() -> void:
	if is_instance_valid(treasure_hint) and (is_instance_valid(merchant_ref) or active_event == "trader"):
		treasure_hint.text = _t("trade_hint")
	if is_instance_valid(event_label):
		event_label.visible = active_event != ""
		if active_event != "":
			event_label.text = _t("event_" + active_event)
			if active_event == "storm" and storm_warning_remaining > 0.0:
				event_label.text += " — " + _t("storm_warning")
	if is_instance_valid(network_room_code_label):
		network_room_code_label.text = _t("room_code") + ": " + network_room_code
	if is_instance_valid(player_name_label):
		player_name_label.text = _display_player_name()
	if is_instance_valid(remote_ship_label):
		if remote_player_custom_nickname == "":
			remote_player_nickname = _t("nick_" + remote_player_nickname_key)
		remote_ship_label.text = remote_player_nickname
	_update_hud()

func _set_language_in_pause(value: String) -> void:
	if not ["ru", "kk", "en"].has(value):
		return
	language = value
	_save_progress()
	_refresh_language_ui()
	_show_pause_settings()

func _toggle_music_in_pause() -> void:
	music_enabled = not music_enabled
	if music_enabled:
		_play_track(current_music if current_music != null else SEA_MUSIC)
	elif is_instance_valid(music_player):
		music_player.stop()
	_save_progress()
	_show_pause_settings()

func _toggle_sfx_in_pause() -> void:
	sfx_enabled = not sfx_enabled
	_save_progress()
	_show_pause_settings()

func _toggle_auto_attack_in_pause() -> void:
	mobile_auto_attack_enabled = not mobile_auto_attack_enabled
	if not mobile_auto_attack_enabled:
		mobile_fire_held = false
		if is_instance_valid(player):
			player.set("mobile_firing_active", false)
	_save_progress()
	_show_pause_settings()

func _clean_player_nickname(value: String) -> String:
	var cleaned := value.replace("_", " ").strip_edges()
	while cleaned.contains("  "):
		cleaned = cleaned.replace("  ", " ")
	return cleaned.substr(0, 20)

func _display_player_name() -> String:
	var cleaned := _clean_player_nickname(player_nickname)
	if cleaned != "":
		return cleaned
	return _t("nick_" + player_nickname_key)

func _show_profile() -> void:
	UI036.show_captain_profile(self)

func _save_profile_name_validated(value: String) -> void:
	var cleaned := _clean_player_nickname(value).strip_edges()
	if cleaned.length() < 2:
		_show_notification(_chapter2_text("Никнейм должен содержать минимум 2 символа!", "Nickname must be at least 2 characters!", "Лақап ат кемінде 2 таңбадан тұруы тиіс!"))
		return
	for bad in ["<", ">", "/", "\\", "|", "{", "}"]:
		if bad in cleaned:
			_show_notification(_chapter2_text("Никнейм содержит недопустимые символы!", "Nickname contains invalid characters!", "Лақап атта рұқсат етілмеген таңбалар бар!"))
			return
	player_nickname = cleaned
	if is_instance_valid(net_manager):
		net_manager.set("account_username", cleaned)
		net_manager.call("save_net_config")
	_save_progress()
	_show_notification(_chapter2_text("Никнейм обновлён: " + cleaned, "Nickname updated: " + cleaned, "Лақап ат жаңартылды: " + cleaned))
	UI036.show_captain_profile(self)

func _get_favorite_ship_id() -> String:
	var best_id := selected_ship_id
	var best_time := -1.0
	for sid in ship_playtime_seconds.keys():
		var t := float(ship_playtime_seconds.get(sid, 0.0))
		if t > best_time:
			best_time = t
			best_id = str(sid)
	return best_id if best_id != "" else "standard"

func _record_boss_defeat(boss_id: String) -> void:
	total_bosses_defeated += 1
	var cur_rank := int(ProfileData.BOSS_POWER_RANK.get(strongest_defeated_boss, 0))
	var new_rank := int(ProfileData.BOSS_POWER_RANK.get(boss_id, 0))
	if new_rank >= cur_rank:
		strongest_defeated_boss = boss_id
	_save_progress()

func _save_profile_name(value: String) -> void:
	player_nickname = _clean_player_nickname(value)
	if player_nickname == "":
		player_nickname_key = AUTO_NICKNAME_KEYS[randi_range(0, AUTO_NICKNAME_KEYS.size() - 1)]
	_save_progress()
	_show_profile()

func _ensure_friend_identity() -> void:
	if friend_player_id == "":
		var crypto := Crypto.new()
		friend_player_id = "PS-" + crypto.generate_random_bytes(4).hex_encode().to_upper()
		_save_progress()

func _ensure_friend_udp_socket() -> void:
	if is_instance_valid(friend_udp_socket) and friend_udp_ready:
		return
	if is_instance_valid(friend_udp_socket):
		friend_udp_socket.close()
	friend_udp_socket = PacketPeerUDP.new()
	var result := friend_udp_socket.bind(FRIEND_PORT, "*")
	if result != OK:
		friend_udp_ready = false
		push_warning("Pirate Sea friend discovery could not bind UDP port %d (error %d)" % [FRIEND_PORT, result])
		return
	friend_udp_socket.set_broadcast_enabled(true)
	friend_udp_ready = true

func _send_friend_packet(packet: Dictionary) -> bool:
	_ensure_friend_udp_socket()
	if not friend_udp_ready or not is_instance_valid(friend_udp_socket):
		_show_notification(_t("friend_request_failed_local"))
		return false
	var error := friend_udp_socket.set_dest_address("255.255.255.255", FRIEND_PORT)
	if error != OK:
		return false
	return friend_udp_socket.put_packet(JSON.stringify(packet).to_utf8_buffer()) == OK

func _local_profile_payload() -> Dictionary:
	return {
		"nickname": _display_player_name(),
		"avatar_id": clampi(selected_avatar_id, 1, 32),
		"frame_id": selected_frame_id,
		"level": maxi(1, captain_level)
	}

func _announce_friend_presence() -> void:
	if not friend_udp_ready or friend_player_id == "":
		return
	var prof := _local_profile_payload()
	_send_friend_packet({"type":"presence", "to":"*", "from":friend_player_id, "nickname":prof["nickname"], "avatar_id":prof["avatar_id"], "frame_id":prof["frame_id"], "level":prof["level"]})
	# Re-broadcast pending requests so a friend who starts the game later can still receive them.
	for pending_id in friend_pending_outgoing.duplicate():
		if friend_ids.has(pending_id):
			friend_pending_outgoing.erase(pending_id)
			continue
		_send_friend_packet({"type":"friend_request", "to":pending_id, "from":friend_player_id, "nickname":prof["nickname"], "avatar_id":prof["avatar_id"], "frame_id":prof["frame_id"], "level":prof["level"]})

func _process_friend_packets() -> void:
	if not friend_udp_ready or not is_instance_valid(friend_udp_socket):
		return
	while friend_udp_socket.get_available_packet_count() > 0:
		var packet_bytes := friend_udp_socket.get_packet()
		var parsed: Variant = JSON.parse_string(packet_bytes.get_string_from_utf8())
		if not parsed is Dictionary:
			continue
		var packet: Dictionary = parsed
		var packet_type := str(packet.get("type", ""))
		var target_id := str(packet.get("to", ""))
		var from_id := str(packet.get("from", "")).to_upper()
		var from_name := str(packet.get("nickname", "Captain"))
		if not _is_valid_friend_id(from_id):
			continue
		if target_id != friend_player_id and target_id != "*":
			continue
		if from_id == "" or from_id == friend_player_id:
			continue
		var old_prof: Dictionary = friend_profiles.get(from_id, {})
		friend_profiles[from_id] = {
			"nickname": from_name,
			"avatar_id": clampi(int(packet.get("avatar_id", old_prof.get("avatar_id", 1))), 1, 32),
			"frame_id": str(packet.get("frame_id", old_prof.get("frame_id", ""))),
			"level": maxi(1, int(packet.get("level", old_prof.get("level", 1))))
		}
		match packet_type:
			"presence":
				if friend_ids.has(from_id):
					friend_presence_seen[from_id] = Time.get_ticks_msec()
			"friend_request":
				var already_friend := friend_ids.has(from_id)
				var already_pending := false
				for request in friend_incoming_requests:
					if str(request.get("id", "")) == from_id:
						already_pending = true
						break
				if already_friend:
					_send_friend_packet({"type":"friend_accept", "to":from_id, "from":friend_player_id, "nickname":_display_player_name()})
				elif not already_pending:
					friend_incoming_requests.append({"id":from_id, "nickname":from_name})
					_save_progress()
					_show_notification(_t("friend_request_received_local") % [from_name, from_id])
					if friend_screen_open:
						_show_friends_menu("requests")
			"friend_accept":
				if friend_pending_outgoing.has(from_id):
					friend_pending_outgoing.erase(from_id)
				if not friend_ids.has(from_id):
					friend_ids.append(from_id)
					_save_progress()
					_show_notification(_t("friend_added_local") % from_id)
					if friend_screen_open:
						_show_friends_menu("friends")
			"friend_decline":
				if friend_pending_outgoing.has(from_id):
					friend_pending_outgoing.erase(from_id)
					_save_progress()
					_show_notification(_t("friend_request_declined_local") % from_id)
			"room_invite":
				var invite_code := str(packet.get("room_code", ""))
				var sender_ip := str(packet.get("host_ip", ""))
				if sender_ip == "":
					sender_ip = friend_udp_socket.get_packet_ip()
				var invite_key := from_id + "_" + invite_code
				var already_invited := false
				for invite in friend_room_invites:
					if str(invite.get("key", "")) == invite_key:
						already_invited = true
						break
				if not already_invited and invite_code.length() == 6 and sender_ip != "":
					friend_room_invites.append({"key":invite_key, "from_id":from_id, "from_nickname":from_name, "room_code":invite_code, "host_ip":sender_ip})
					_save_progress()
					_show_notification(_t("friend_room_invite_local") % [from_name, invite_code])
					if friend_screen_open:
						_show_friends_menu("invites")

func _is_valid_friend_id(value: String) -> bool:
	if value.length() != 11 or not value.begins_with("PS-"):
		return false
	var suffix := value.substr(3)
	for index in range(suffix.length()):
		var character := suffix.substr(index, 1)
		if not "0123456789ABCDEF".contains(character):
			return false
	return true

func _friend_search_player_by_id(value: String) -> void:
	var player_id := value.strip_edges().to_upper()
	if not player_id.begins_with("PS-"):
		player_id = "PS-" + player_id
	if not _is_valid_friend_id(player_id):
		_show_notification(_t("friend_bad_id"))
		return
	friend_id_search_query = player_id
	_send_friend_request(player_id)

func _send_friend_request(to_id: String) -> void:
	var target_id := to_id.strip_edges().to_upper()
	if not target_id.begins_with("PS-"):
		target_id = "PS-" + target_id
	if not _is_valid_friend_id(target_id) or target_id == friend_player_id:
		_show_notification(_t("friend_self_id"))
		return
	if friend_ids.has(target_id):
		_show_notification(_t("friend_already_added"))
		return
	if not friend_pending_outgoing.has(target_id):
		friend_pending_outgoing.append(target_id)
		_save_progress()
	var prof := _local_profile_payload()
	var sent := _send_friend_packet({"type":"friend_request", "to":target_id, "from":friend_player_id, "nickname":prof["nickname"], "avatar_id":prof["avatar_id"], "frame_id":prof["frame_id"], "level":prof["level"]})
	_show_notification(_t("friend_request_sent_local") if sent else _t("friend_request_failed_local"))

func _respond_friend_request(from_id: String, accept: bool) -> void:
	var target_id := from_id.to_upper()
	var prof := _local_profile_payload()
	if accept:
		if not friend_ids.has(target_id):
			friend_ids.append(target_id)
		_send_friend_packet({"type":"friend_accept", "to":target_id, "from":friend_player_id, "nickname":prof["nickname"], "avatar_id":prof["avatar_id"], "frame_id":prof["frame_id"], "level":prof["level"]})
	else:
		_send_friend_packet({"type":"friend_decline", "to":target_id, "from":friend_player_id, "nickname":prof["nickname"], "avatar_id":prof["avatar_id"], "frame_id":prof["frame_id"], "level":prof["level"]})
	for index in range(friend_incoming_requests.size() - 1, -1, -1):
		if str(friend_incoming_requests[index].get("id", "")) == target_id:
			friend_incoming_requests.remove_at(index)
	_save_progress()
	_show_friends_menu("friends" if accept else "requests")

func _build_player_card_row(p_name: String, p_id: String, p_avatar: int, p_frame: String, p_level: int, status_text: String, status_color: Color) -> PanelContainer:
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(500, 58)
	var st := StyleBoxFlat.new()
	st.bg_color = Color(0.04, 0.12, 0.18, 0.90)
	st.border_color = Color("#2f6880")
	st.set_border_width_all(1)
	st.set_corner_radius_all(8)
	st.content_margin_left = 10
	st.content_margin_right = 10
	st.content_margin_top = 6
	st.content_margin_bottom = 6
	card.add_theme_stylebox_override("panel", st)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	card.add_child(row)
	var avatar_box := UI036.build_avatar_with_frame(clampi(p_avatar, 1, 32), p_frame, 44.0)
	row.add_child(avatar_box)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 2)
	row.add_child(col)
	var lvl_prefix := "Lv." if language == "en" else ("Деңг." if language == "kk" else "Ур.")
	var top_lbl := Label.new()
	top_lbl.text = "%s  •  %s %d" % [p_name, lvl_prefix, maxi(1, p_level)]
	top_lbl.add_theme_font_size_override("font_size", 14)
	top_lbl.add_theme_color_override("font_color", Color("#fff2cc"))
	col.add_child(top_lbl)
	var sub_lbl := Label.new()
	sub_lbl.text = (p_id + "  —  " + status_text) if p_id != "" else status_text
	sub_lbl.add_theme_font_size_override("font_size", 12)
	sub_lbl.add_theme_color_override("font_color", status_color)
	col.add_child(sub_lbl)
	return card

func _show_friends_menu(tab: String = "") -> void:
	if tab in ["friends", "requests", "invites"]:
		friend_active_tab = tab
	_clear_menu()
	friend_screen_open = true
	_make_title(_t("friends") + " (%d)" % friend_ids.size())
	_add_info_line(_t("friend_id") + ": " + friend_player_id, Color("#ffe0a0"))
	_add_info_line(_t("friend_lan_hint"), Color("#d9e9e5"))
	var id_search_input := LineEdit.new()
	id_search_input.text = friend_id_search_query
	id_search_input.placeholder_text = _t("friend_id_placeholder")
	id_search_input.custom_minimum_size = Vector2(350, 42)
	id_search_input.max_length = 11
	id_search_input.alignment = HORIZONTAL_ALIGNMENT_CENTER
	menu_content.add_child(id_search_input)
	_add_menu_button(_t("friend_add_id"), func(): _friend_search_player_by_id(id_search_input.text))
	var tabs := HBoxContainer.new()
	tabs.add_child(_create_styled_button(_t("friend_list") + " (%d)" % friend_ids.size(), Callable(self, "_show_friends_menu").bind("friends"), friend_active_tab == "friends", 38.0))
	tabs.add_child(_create_styled_button(_t("friend_incoming"), Callable(self, "_show_friends_menu").bind("requests"), friend_active_tab == "requests", 38.0))
	tabs.add_child(_create_styled_button(_t("friend_invites"), Callable(self, "_show_friends_menu").bind("invites"), friend_active_tab == "invites", 38.0))
	menu_content.add_child(tabs)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(540, 210)
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	menu_content.add_child(scroll)
	var list_box := VBoxContainer.new()
	list_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list_box.add_theme_constant_override("separation", 6)
	scroll.add_child(list_box)
	if friend_active_tab == "friends":
		if friend_ids.is_empty():
			var empty_lbl := Label.new()
			empty_lbl.text = _t("friend_list_empty_local")
			empty_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			empty_lbl.add_theme_color_override("font_color", Color("#c8d7d4"))
			list_box.add_child(empty_lbl)
		for friend_id in friend_ids:
			var last_seen := int(friend_presence_seen.get(friend_id, 0))
			var is_online := last_seen > 0 and Time.get_ticks_msec() - last_seen <= 22000
			var presence_text := _t("friend_online") if is_online else _t("friend_offline")
			var prof: Dictionary = friend_profiles.get(friend_id, {})
			var fname := str(prof.get("nickname", friend_id))
			var favatar := int(prof.get("avatar_id", 1))
			var fframe := str(prof.get("frame_id", ""))
			var flevel := int(prof.get("level", 1))
			var card := _build_player_card_row(fname, friend_id, favatar, fframe, flevel, presence_text, Color("#a7e6ae") if is_online else Color("#c8d7d4"))
			list_box.add_child(card)
			if is_online and network_mode_enabled and network_is_server and multiplayer.get_peers().size() < 3:
				list_box.add_child(_create_styled_button(_t("friend_invite") + ": " + fname, Callable(self, "_send_room_invite").bind(friend_id), true, 36.0))
	elif friend_active_tab == "requests":
		if friend_incoming_requests.is_empty():
			var empty_req := Label.new()
			empty_req.text = _t("friend_requests_empty_local")
			empty_req.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			empty_req.add_theme_color_override("font_color", Color("#c8d7d4"))
			list_box.add_child(empty_req)
		for request in friend_incoming_requests:
			var request_id := str(request.get("id", ""))
			var req_prof: Dictionary = friend_profiles.get(request_id, {})
			var request_name := str(request.get("nickname", req_prof.get("nickname", request_id)))
			list_box.add_child(_build_player_card_row(request_name, request_id, int(req_prof.get("avatar_id", 1)), str(req_prof.get("frame_id", "")), int(req_prof.get("level", 1)), _t("friend_incoming"), Color("#ffe0a0")))
			var actions := HBoxContainer.new()
			actions.add_child(_create_styled_button(_t("friend_accept"), Callable(self, "_respond_friend_request").bind(request_id, true), true, 40.0))
			actions.add_child(_create_styled_button(_t("friend_decline"), Callable(self, "_respond_friend_request").bind(request_id, false), false, 40.0))
			list_box.add_child(actions)
	else:
		if friend_room_invites.is_empty():
			var empty_inv := Label.new()
			empty_inv.text = _t("friend_invites_empty_local")
			empty_inv.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			empty_inv.add_theme_color_override("font_color", Color("#c8d7d4"))
			list_box.add_child(empty_inv)
		for invite in friend_room_invites:
			var from_id := str(invite.get("from_id", ""))
			var inv_prof: Dictionary = friend_profiles.get(from_id, {})
			var from_name := str(invite.get("from_nickname", from_id if from_id != "" else "Captain"))
			var room_code := str(invite.get("room_code", ""))
			var host_ip := str(invite.get("host_ip", ""))
			list_box.add_child(_build_player_card_row(from_name, from_id, int(inv_prof.get("avatar_id", 1)), str(inv_prof.get("frame_id", "")), int(inv_prof.get("level", 1)), _t("friend_room_invite_local") % [from_name, room_code], Color("#fff0c7")))
			var invite_key := str(invite.get("key", ""))
			list_box.add_child(_create_styled_button(_t("friend_room_accept_local"), Callable(self, "_accept_local_room_invite").bind(invite_key, host_ip), true, 38.0))
			list_box.add_child(_create_styled_button(_t("friend_room_decline_local"), Callable(self, "_decline_local_room_invite").bind(invite_key), false, 38.0))
	_add_menu_button(_t("back"), _show_profile)

func _accept_local_room_invite(invite_key: String, host_ip: String) -> void:
	for index in range(friend_room_invites.size() - 1, -1, -1):
		if str(friend_room_invites[index].get("key", "")) == invite_key:
			friend_room_invites.remove_at(index)
	_save_progress()
	_stop_network_session()
	_connect_to_network_host(host_ip)

func _decline_local_room_invite(invite_key: String) -> void:
	for index in range(friend_room_invites.size() - 1, -1, -1):
		if str(friend_room_invites[index].get("key", "")) == invite_key:
			friend_room_invites.remove_at(index)
	_save_progress()
	_show_friends_menu("invites")

func _send_room_invite(to_id: String) -> void:
	if not network_mode_enabled or not network_is_server or multiplayer.get_peers().size() >= 3 or network_room_code.length() != 6:
		_show_notification(_t("friend_room_needed_local"))
		return
	var target_id := to_id.to_upper()
	if not friend_ids.has(target_id):
		_show_notification(_t("friend_add_first_local"))
		return
	var preferred_host_ip := _get_radmin_ip()
	var prof := _local_profile_payload()
	var sent := _send_friend_packet({"type":"room_invite", "to":target_id, "from":friend_player_id, "nickname":prof["nickname"], "avatar_id":prof["avatar_id"], "frame_id":prof["frame_id"], "level":prof["level"], "room_code":network_room_code, "host_ip":preferred_host_ip})
	_show_notification(_t("friend_invite_ready_local") if sent else _t("friend_invite_failed_local"))

func _show_room_friend_invites() -> void:
	if not network_mode_enabled or not network_is_server or multiplayer.get_peers().size() >= 3:
		_show_network_menu()
		return
	_clear_menu()
	_make_title(_t("friend_invite"))
	_add_info_line(_t("room_code") + ": " + network_room_code, Color("#a7e6ae"))
	if friend_ids.is_empty():
		_add_info_line("Сначала добавь друга по его ID в разделе Профиль → Друзья.", Color("#c8d7d4"))
	else:
		var scroll := ScrollContainer.new()
		scroll.custom_minimum_size = Vector2(540, 220)
		menu_content.add_child(scroll)
		var list_box := VBoxContainer.new()
		list_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		list_box.add_theme_constant_override("separation", 6)
		scroll.add_child(list_box)
		for friend_id in friend_ids:
			var last_seen := int(friend_presence_seen.get(friend_id, 0))
			var is_online := last_seen > 0 and Time.get_ticks_msec() - last_seen <= 22000
			var prof: Dictionary = friend_profiles.get(friend_id, {})
			var fname := str(prof.get("nickname", friend_id))
			list_box.add_child(_build_player_card_row(fname, friend_id, int(prof.get("avatar_id", 1)), str(prof.get("frame_id", "")), int(prof.get("level", 1)), _t("friend_online") if is_online else _t("friend_offline"), Color("#a7e6ae") if is_online else Color("#c8d7d4")))
			list_box.add_child(_create_styled_button(_t("friend_invite") + ": " + fname, Callable(self, "_send_room_invite").bind(friend_id), true, 38.0))
	_add_menu_button(_t("back"), _show_network_menu)

func _get_lan_ipv4_addresses() -> Array[String]:
	var priority: Array[String] = []
	var secondary: Array[String] = []
	for local_address in IP.get_local_addresses():
		var address := str(local_address)
		if address.count(".") != 3 or address.begins_with("127.") or address.begins_with("169.254."):
			continue
		var parts := address.split(".")
		if parts.size() != 4:
			continue
		var first := int(parts[0])
		var second := int(parts[1])
		var is_hotspot_or_wifi := (first == 192 and second == 168) or (first == 172 and second == 20)
		var is_private := is_hotspot_or_wifi or first == 10 or (first == 172 and second >= 16 and second <= 31) or first == 26 or (first == 100 and second >= 64 and second <= 127)
		if not is_private:
			continue
		if is_hotspot_or_wifi:
			if not priority.has(address):
				priority.append(address)
		elif not secondary.has(address):
			secondary.append(address)
	for addr in secondary:
		if not priority.has(addr):
			priority.append(addr)
	return priority

func _get_radmin_ip() -> String:
	for address in _get_lan_ipv4_addresses():
		if address.begins_with("26."):
			return address
	var all_lan := _get_lan_ipv4_addresses()
	return all_lan[0] if not all_lan.is_empty() else ""

func _show_network_menu() -> void:
	_clear_menu()
	network_mode_option = null
	_make_title(_t("network_game"))
	_add_info_line(_t("room_code_hint"), Color("#d9e9e5"))
	_add_info_line(_t("network_hint"), Color("#ffe0a0"))
	_add_info_line(_t("network_port") % NETWORK_PORT, Color("#ffe0a0"))
	if network_room_code != "":
		_add_info_line(_t("room_code") + ": " + network_room_code, Color("#a7e6ae"))
	if network_is_server:
		var lan_addresses := _get_lan_ipv4_addresses()
		if lan_addresses.is_empty():
			_add_info_line(_t("network_error") + ": LAN IP unavailable", Color("#ffe0a0"))
		else:
			for lan_ip in lan_addresses:
				_add_info_line(_t("network_local_address") % lan_ip, Color("#a7e6ae"))
	if network_mode_enabled and not network_is_server:
		if network_status_text != "":
			_add_info_line(network_status_text, Color("#a7e6ae"))
		_render_network_lobby_players()
		if network_peer != null and network_peer.get_connection_status() == MultiplayerPeer.CONNECTION_CONNECTED:
			_add_info_line(_t("network_wait_host"), Color("#ffe0a0"))
		_add_menu_button(_t("cancel"), _leave_network_lobby)
		return
	if network_is_server:
		var connected_count := multiplayer.get_peers().size()
		_add_info_line("%d / 4" % (connected_count + 1), Color("#a7e6ae" if connected_count > 0 else "#ffe0a0"))
		_render_network_lobby_players()
		var mode_caption := Label.new()
		mode_caption.text = _t("mode_select")
		mode_caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		mode_caption.add_theme_font_size_override("font_size", 14)
		mode_caption.add_theme_color_override("font_color", Color("#ffe0a0"))
		menu_content.add_child(mode_caption)
		network_mode_option = OptionButton.new()
		network_mode_option.custom_minimum_size = Vector2(350, 42)
		network_mode_option.add_item(_t("mode_voyage"))
		network_mode_option.set_item_metadata(0, "voyage")
		network_mode_option.add_item(_t("mode_convoy"))
		network_mode_option.set_item_metadata(1, "convoy")
		network_mode_option.add_item(_chapter2_text("⚔ PvP-СРАЖЕНИЯ", "⚔ PvP BATTLES", "⚔ PvP ШАЙҚАСЫ"))
		network_mode_option.set_item_metadata(2, "pvp")
		network_mode_option.add_item(_chapter2_text("🐙 ОХОТА НА ЧУДОВИЩ", "🐙 MONSTER HUNT", "🐙 ҚҰБЫЖЫҚ АҢШЫЛЫҒЫ"))
		network_mode_option.set_item_metadata(3, "hunt")
		network_mode_option.add_item(_chapter2_text("👑 ПОСЛЕДНИЙ КАПИТАН", "👑 LAST CAPTAIN", "👑 СОҢҒЫ КАПИТАН"))
		network_mode_option.set_item_metadata(4, "last_captain")
		if network_selected_mode == "story":
			network_selected_mode = "voyage"
		var mode_idx := 0
		for option_index in range(network_mode_option.item_count):
			if str(network_mode_option.get_item_metadata(option_index)) == network_selected_mode:
				mode_idx = option_index
				break
		network_mode_option.select(mode_idx)
		network_mode_option.item_selected.connect(func(idx: int):
			network_selected_mode = str(network_mode_option.get_item_metadata(idx))
		)
		menu_content.add_child(network_mode_option)
		if connected_count > 0:
			_add_menu_button(_t("start_game"), _start_network_game_from_lobby)
		if connected_count < 3:
			_add_menu_button(_t("friend_invite"), _show_room_friend_invites)
		_add_menu_button(_t("cancel"), _leave_network_lobby)
		return
	var code_label := Label.new()
	code_label.text = _t("room_code")
	code_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	code_label.add_theme_font_size_override("font_size", 14)
	code_label.add_theme_color_override("font_color", Color("#ffe0a0"))
	menu_content.add_child(code_label)
	network_room_code_input = LineEdit.new()
	network_room_code_input.placeholder_text = "ABC123"
	network_room_code_input.custom_minimum_size = Vector2(350, 42)
	network_room_code_input.alignment = HORIZONTAL_ALIGNMENT_CENTER
	network_room_code_input.max_length = 6
	menu_content.add_child(network_room_code_input)
	var address_label := Label.new()
	address_label.text = _t("address")
	address_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	address_label.add_theme_font_size_override("font_size", 14)
	address_label.add_theme_color_override("font_color", Color("#ffe0a0"))
	menu_content.add_child(address_label)
	network_address_input = LineEdit.new()
	network_address_input.placeholder_text = "192.168.43.1"
	network_address_input.custom_minimum_size = Vector2(350, 42)
	network_address_input.alignment = HORIZONTAL_ALIGNMENT_CENTER
	menu_content.add_child(network_address_input)
	if network_status_text != "":
		_add_info_line(network_status_text, Color("#a7e6ae"))
	_add_menu_button(_t("host_game"), _create_network_room)
	_add_menu_button(_t("join_game"), _join_network_room)
	_add_menu_button(_chapter2_text("АККАУНТ И СЕРВЕР (NAKAMA / SUPABASE)", "ACCOUNT & CLOUD SERVERS", "АККАУНТ ЖӘНЕ СЕРВЕР"), _show_cloud_account_menu)
	_add_menu_button(_t("back"), _show_main_menu)

func _invite_friend_to_story_mission(mission_id: int) -> void:
	story_mission_id = clampi(mission_id, 0, 27)
	network_selected_mode = "story"
	network_selected_story_mission_id = story_mission_id
	if not (network_mode_enabled and network_is_server):
		_create_network_room()
		if network_mode_enabled and network_is_server:
			network_selected_mode = "story"
			network_selected_story_mission_id = story_mission_id
	else:
		_show_network_menu()

func _leave_network_lobby() -> void:
	_stop_network_session()
	_show_main_menu()

func _start_network_game_from_lobby() -> void:
	_clear_story_completion_overlay()
	story_mission_complete = false
	if not network_mode_enabled or not network_is_server:
		return
	if is_instance_valid(network_mode_option):
		var selected_index := network_mode_option.selected
		network_selected_mode = str(network_mode_option.get_item_metadata(selected_index))
	story_mode_active = false
	if network_selected_mode not in ["voyage", "convoy", "pvp", "hunt", "last_captain"]:
		network_selected_mode = "voyage"
	game_mode_id = network_selected_mode
	if multiplayer.get_peers().is_empty():
		network_peer_connected = false
		network_status_text = _t("network_waiting")
		_show_network_menu()
		return
	if not game_active:
		_start_game()
	network_status_text = _t("network_connected")
	rpc("_rpc_start_network_game", network_selected_mode, story_mission_id if story_mode_active else -1)

func _generate_room_code() -> String:
	var code := ""
	for index in range(6):
		code += ROOM_CODE_ALPHABET.substr(randi_range(0, ROOM_CODE_ALPHABET.length() - 1), 1)
	return code

func _create_network_room() -> void:
	_stop_network_session()
	var new_peer := ENetMultiplayerPeer.new()
	var result := new_peer.create_server(NETWORK_PORT, 3)
	if result != OK:
		network_status_text = _t("network_error") + ": " + str(result)
		_show_network_menu()
		return
	network_peer = new_peer
	multiplayer.multiplayer_peer = network_peer
	network_mode_enabled = true
	network_is_server = true
	network_peer_connected = false
	network_room_code = _generate_room_code()
	var discovery := PacketPeerUDP.new()
	var discovery_result := discovery.bind(DISCOVERY_PORT)
	if discovery_result == OK:
		network_discovery_socket = discovery
	else:
		network_discovery_socket = null
		network_status_text = _t("network_code_unavailable")
	if network_status_text == "":
		network_status_text = _t("network_host_created") + "\n" + _t("network_waiting")
	_show_network_menu()

func _join_network_room() -> void:
	var code := ""
	if is_instance_valid(network_room_code_input):
		code = network_room_code_input.text.strip_edges().to_upper()
	if code != "":
		_join_network_room_by_code(code)
		return
	var address := ""
	if is_instance_valid(network_address_input):
		address = network_address_input.text.strip_edges()
	if address == "":
		network_status_text = _t("network_enter_room_code")
		_show_network_menu()
		return
	_connect_to_network_host(address)

func _join_network_room_by_code(code: String) -> void:
	if code.length() != 6:
		network_status_text = _t("network_error") + ": " + _t("room_code")
		_show_network_menu()
		return
	_stop_network_session()
	var discovery := PacketPeerUDP.new()
	var result := discovery.bind(0)
	if result != OK:
		network_status_text = _t("network_error") + ": " + str(result)
		_show_network_menu()
		return
	discovery.set_broadcast_enabled(true)
	var dest_result := discovery.set_dest_address("255.255.255.255", DISCOVERY_PORT)
	if dest_result != OK:
		discovery.close()
		network_status_text = _t("network_error") + ": " + str(dest_result)
		_show_network_menu()
		return
	network_discovery_socket = discovery
	network_join_code = code
	network_discovery_pending = true
	network_discovery_timer = 6.0
	network_discovery_retry_timer = 0.75
	_send_discovery_probes(discovery, code)
	network_status_text = _t("network_connecting")
	_show_network_menu()

func _send_discovery_probes(discovery: PacketPeerUDP, code: String) -> void:
	if discovery == null:
		return
	var find_packet := ("FIND:" + code).to_utf8_buffer()
	var targets: Array[String] = ["255.255.255.255", "192.168.43.1", "192.168.137.1", "172.20.10.1"]
	for lan_ip in _get_lan_ipv4_addresses():
		var parts: PackedStringArray = str(lan_ip).split(".")
		if parts.size() == 4:
			var gw := "%s.%s.%s.1" % [parts[0], parts[1], parts[2]]
			var bcast := "%s.%s.%s.255" % [parts[0], parts[1], parts[2]]
			if not targets.has(gw):
				targets.append(gw)
			if not targets.has(bcast):
				targets.append(bcast)
	for target_ip in targets:
		if discovery.set_dest_address(target_ip, DISCOVERY_PORT) == OK:
			discovery.put_packet(find_packet)

func _connect_to_network_host(address: String) -> void:
	_stop_network_session()
	var new_peer := ENetMultiplayerPeer.new()
	var result := new_peer.create_client(address, NETWORK_PORT)
	if result != OK:
		network_status_text = _t("network_error") + ": " + str(result)
		_show_network_menu()
		return
	network_peer = new_peer
	multiplayer.multiplayer_peer = network_peer
	network_mode_enabled = true
	network_is_server = false
	network_peer_connected = false
	network_status_text = _t("network_connecting")
	_show_network_menu()

func _poll_room_discovery(delta: float) -> void:
	if network_discovery_socket == null:
		return
	while network_discovery_socket.get_available_packet_count() > 0:
		var packet := network_discovery_socket.get_packet().get_string_from_utf8()
		var sender_ip := network_discovery_socket.get_packet_ip()
		var sender_port := network_discovery_socket.get_packet_port()
		if network_is_server and packet == "FIND:" + network_room_code:
			network_discovery_socket.set_dest_address(sender_ip, sender_port)
			network_discovery_socket.put_packet(("FOUND:" + network_room_code).to_utf8_buffer())
		elif network_discovery_pending and packet == "FOUND:" + network_join_code:
			network_discovery_pending = false
			_connect_to_network_host(sender_ip)
			return
	if network_discovery_pending:
		network_discovery_timer -= delta
		network_discovery_retry_timer -= delta
		if network_discovery_retry_timer <= 0.0 and network_discovery_timer > 0.0:
			network_discovery_retry_timer = 0.75
			_send_discovery_probes(network_discovery_socket, network_join_code)
		if network_discovery_timer <= 0.0:
			network_discovery_pending = false
			_close_discovery_socket()
			network_status_text = _t("room_code_not_found")
			_show_network_menu()

func _close_discovery_socket() -> void:
	network_discovery_pending = false
	if network_discovery_socket != null:
		network_discovery_socket.close()
	network_discovery_socket = null

func _stop_network_session() -> void:
	network_mode_enabled = false
	network_is_server = false
	network_status_text = ""
	network_sync_timer = 0.0
	network_world_sync_timer = 0.0
	network_room_code = ""
	network_peer_connected = false
	network_room_code_label = null
	_close_discovery_socket()
	if multiplayer.multiplayer_peer != null:
		multiplayer.multiplayer_peer = null
	network_peer = null
	network_lobby_profiles.clear()
	_remove_remote_ship()
	_clear_network_event_visual()
	for enemy_id in network_replica_enemies.keys():
		var replica = network_replica_enemies[enemy_id]
		if is_instance_valid(replica):
			replica.queue_free()
	network_replica_enemies.clear()
	for item_id in network_replica_treasures.keys():
		var treasure_replica = network_replica_treasures[item_id]
		if is_instance_valid(treasure_replica):
			treasure_replica.queue_free()
	network_replica_treasures.clear()
	for item_id in network_replica_powerups.keys():
		var powerup_replica = network_replica_powerups[item_id]
		if is_instance_valid(powerup_replica):
			powerup_replica.queue_free()
	network_replica_powerups.clear()
	for mine_id in network_replica_mines.keys():
		var stale_mine = network_replica_mines[mine_id]
		if is_instance_valid(stale_mine):
			stale_mine.queue_free()
	network_replica_mines.clear()

func _show_notification(message: String) -> void:
	if not is_instance_valid(ui_layer) or message == "":
		return
	if is_instance_valid(network_notification_panel):
		network_notification_panel.queue_free()
	var panel := ColorRect.new()
	panel.position = Vector2(250, 18)
	panel.size = Vector2(460, 56)
	panel.color = Color(0.025, 0.12, 0.16, 0.96)
	panel.z_index = 80
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(panel)
	var label := Label.new()
	label.text = message
	label.theme = interface_theme
	label.position = Vector2(12, 6)
	label.size = Vector2(436, 44)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", 15)
	label.add_theme_color_override("font_color", Color("#ffe7a5"))
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(label)
	network_notification_panel = panel
	var timer := get_tree().create_timer(3.5)
	timer.timeout.connect(func():
		if is_instance_valid(panel):
			panel.queue_free()
		if network_notification_panel == panel:
			network_notification_panel = null
	)

func _set_network_status(message: String) -> void:
	network_status_text = message
	if is_instance_valid(network_status_label):
		network_status_label.text = message
		network_status_label.visible = message != ""

func _render_network_lobby_players() -> void:
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(540, 150)
	menu_content.add_child(scroll)
	var list_box := VBoxContainer.new()
	list_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list_box.add_theme_constant_override("separation", 6)
	scroll.add_child(list_box)
	var my_peer_id := 1 if network_is_server else (multiplayer.get_unique_id() if multiplayer.multiplayer_peer != null else 0)
	var host_prof: Dictionary = network_lobby_profiles.get(1, _local_profile_payload() if network_is_server else {"nickname": "Host", "avatar_id": 1, "frame_id": "", "level": 1})
	var host_tag := _chapter2_text("ХОСТ", "HOST", "ХОСТ")
	list_box.add_child(_build_player_card_row(str(host_prof.get("nickname", "Host")), str(host_prof.get("friend_id", "")), int(host_prof.get("avatar_id", 1)), str(host_prof.get("frame_id", "")), int(host_prof.get("level", 1)), host_tag, Color("#ffe0a0")))
	for pid in network_lobby_profiles.keys():
		var ipid := int(pid)
		if ipid <= 1:
			continue
		var p: Dictionary = network_lobby_profiles[pid]
		var role_lbl := _chapter2_text("ВЫ", "YOU", "СІЗ") if ipid == my_peer_id else _chapter2_text("ИГРОК", "PLAYER", "ОЙЫНШЫ")
		list_box.add_child(_build_player_card_row(str(p.get("nickname", "Captain")), str(p.get("friend_id", "")), int(p.get("avatar_id", 1)), str(p.get("frame_id", "")), int(p.get("level", 1)), role_lbl, Color("#a7e6ae")))

@rpc("any_peer", "call_remote", "reliable")
func _rpc_sync_lobby_profile(p_peer_id: int, p_name: String, p_friend_id: String, p_avatar: int, p_frame: String, p_level: int) -> void:
	var sender_id := multiplayer.get_remote_sender_id()
	var effective_id := sender_id if (network_is_server and sender_id > 0) else p_peer_id
	network_lobby_profiles[effective_id] = {
		"nickname": p_name,
		"friend_id": p_friend_id,
		"avatar_id": clampi(p_avatar, 1, 32),
		"frame_id": p_frame,
		"level": maxi(1, p_level)
	}
	if p_friend_id != "":
		friend_profiles[p_friend_id] = {"nickname": p_name, "avatar_id": clampi(p_avatar, 1, 32), "frame_id": p_frame, "level": maxi(1, p_level)}
	if network_is_server and sender_id > 0:
		for other_peer in multiplayer.get_peers():
			var op := int(other_peer)
			rpc_id(op, "_rpc_sync_lobby_profile", effective_id, p_name, p_friend_id, p_avatar, p_frame, p_level)
			if op == sender_id:
				for existing_id in network_lobby_profiles.keys():
					if int(existing_id) != sender_id:
						var ep: Dictionary = network_lobby_profiles[existing_id]
						rpc_id(sender_id, "_rpc_sync_lobby_profile", int(existing_id), str(ep.get("nickname", "Captain")), str(ep.get("friend_id", "")), int(ep.get("avatar_id", 1)), str(ep.get("frame_id", "")), int(ep.get("level", 1)))
	if not game_active:
		_show_network_menu()

func _on_network_peer_connected(peer_id: int) -> void:
	if not network_is_server:
		return
	network_peer_connected = true
	network_status_text = _t("network_player_joined")
	var prof := _local_profile_payload()
	network_lobby_profiles[1] = {"nickname": prof["nickname"], "friend_id": friend_player_id, "avatar_id": prof["avatar_id"], "frame_id": prof["frame_id"], "level": prof["level"]}
	rpc_id(peer_id, "_rpc_sync_lobby_profile", 1, prof["nickname"], friend_player_id, prof["avatar_id"], prof["frame_id"], prof["level"])
	if network_room_code != "":
		rpc_id(peer_id, "_rpc_receive_room_code", network_room_code)
	_show_notification(_t("network_player_joined") + " (%d/4)" % (multiplayer.get_peers().size() + 1))
	if game_active:
		rpc_id(peer_id, "_rpc_start_network_game", game_mode_id)
		_set_network_status(_t("network_connected"))
	else:
		_show_network_menu()

func _on_network_connected_to_server() -> void:
	network_peer_connected = true
	network_status_text = _t("network_wait_host")
	network_lobby_profiles.clear()
	var prof := _local_profile_payload()
	var my_id := multiplayer.get_unique_id()
	network_lobby_profiles[my_id] = {"nickname": prof["nickname"], "friend_id": friend_player_id, "avatar_id": prof["avatar_id"], "frame_id": prof["frame_id"], "level": prof["level"]}
	rpc_id(1, "_rpc_sync_lobby_profile", my_id, prof["nickname"], friend_player_id, prof["avatar_id"], prof["frame_id"], prof["level"])
	_show_notification(_t("network_wait_host"))
	if not game_active:
		_show_network_menu()

func _on_network_connection_failed() -> void:
	network_status_text = _t("network_error")
	network_mode_enabled = false
	network_is_server = false
	network_peer_connected = false
	network_room_code = ""
	network_peer = null
	if multiplayer.multiplayer_peer != null:
		multiplayer.multiplayer_peer = null
	if not game_active:
		_show_network_menu()

func _on_network_server_disconnected() -> void:
	_set_network_status(_t("network_disconnected"))
	_clear_network_event_visual()
	active_event = ""
	event_remaining = 0.0
	storm_direction = Vector2.ZERO
	storm_warning_remaining = 0.0
	lightning_flash_remaining = 0.0
	if is_instance_valid(event_label):
		event_label.visible = false
	network_mode_enabled = false
	network_is_server = false
	network_peer_connected = false
	network_room_code = ""
	network_peer = null
	_remove_remote_ship()
	if is_instance_valid(network_room_code_label):
		network_room_code_label.visible = false
	if not game_active:
		_show_network_menu()

func _on_network_peer_disconnected(peer_id: int) -> void:
	if network_is_server:
		for remaining_peer in multiplayer.get_peers():
			rpc_id(int(remaining_peer), "_rpc_remove_remote_player", peer_id)
	network_lobby_profiles.erase(peer_id)
	_remove_remote_ship(peer_id)
	network_peer_connected = network_is_server and not multiplayer.get_peers().is_empty()
	if game_active:
		_set_network_status(_t("network_disconnected"))
	elif network_is_server:
		network_status_text = _t("network_waiting") if multiplayer.get_peers().is_empty() else _t("network_player_joined")
		_show_network_menu()

@rpc("authority", "call_remote", "reliable")
func _rpc_remove_remote_player(peer_id: int) -> void:
	if network_mode_enabled and not network_is_server:
		_remove_remote_ship(peer_id)

func _remove_remote_ship(peer_id: int = -1) -> void:
	if peer_id >= 0:
		var state: Dictionary = remote_players.get(peer_id, {})
		var node = state.get("node")
		if is_instance_valid(node):
			node.queue_free()
		remote_players.erase(peer_id)
	else:
		for id in remote_players.keys():
			var rstate: Dictionary = remote_players[id]
			var rnode: Node2D = rstate.get("node") as Node2D
			if is_instance_valid(rnode):
				rnode.queue_free()
		remote_players.clear()
	_refresh_primary_remote_player()

@rpc("authority", "call_remote", "reliable")
func _rpc_start_network_game(mode_id: String, _synced_story_mission_id: int = -1) -> void:
	if network_mode_enabled and not network_is_server and not game_active:
		_clear_story_completion_overlay()
		story_mission_complete = false
		network_selected_mode = mode_id if mode_id in ["voyage", "convoy", "pvp", "hunt", "last_captain"] else "voyage"
		story_mode_active = false
		game_mode_id = network_selected_mode
		_start_game()

@rpc("authority", "call_remote", "reliable")
func _rpc_story_mission_complete(completed_id: int) -> void:
	if network_mode_enabled and not network_is_server and story_mode_active:
		story_mission_id = clampi(completed_id, 0, 27)
		story_mission_complete = true
		story_completed_missions = maxi(story_completed_missions, story_mission_id + 1)
		if story_mission_id == 10:
			nicholas_recruited = true
		elif story_mission_id == 19:
			iron_king_defeated = true
		elif story_mission_id == 22:
			martin_recruited = true
		elif story_mission_id == 25:
			chapter3_iron_king_v2_defeated = true
		elif story_mission_id == 27:
			chapter3_overlord_defeated = true
		_save_progress()
		get_tree().paused = true
		_show_story_mission_complete()

@rpc("authority", "call_remote", "reliable")
func _rpc_receive_room_code(code: String) -> void:
	if not network_mode_enabled or network_is_server:
		return
	network_room_code = code.substr(0, 6)
	if is_instance_valid(network_room_code_label):
		network_room_code_label.text = _t("room_code") + ": " + network_room_code
		network_room_code_label.visible = network_room_code != ""

@rpc("any_peer", "call_remote", "unreliable")
func _rpc_sync_player_state(x: float, y: float, angle: float, custom_nickname: String, nickname_key: String, hp: float, max_hp: float, buffs: Array, ship_id: String, player_id: String, available_coins: int, source_peer_id: int) -> void:
	if not network_mode_enabled or not game_active or not is_instance_valid(game_layer):
		return
	var actor_id := source_peer_id
	if network_is_server:
		var sender_id := multiplayer.get_remote_sender_id()
		if sender_id > 1:
			actor_id = sender_id
		if actor_id <= 1 or not multiplayer.get_peers().has(actor_id):
			return
		# Host relays each guest's state to the other guests, excluding its owner.
		for target_id in multiplayer.get_peers():
			if int(target_id) != actor_id:
				rpc_id(int(target_id), "_rpc_sync_player_state", x, y, angle, custom_nickname, nickname_key, hp, max_hp, buffs, ship_id, player_id, available_coins, actor_id)
	elif actor_id < 1:
		return

	var clean_name := _clean_player_nickname(custom_nickname)
	var safe_key := nickname_key if AUTO_NICKNAME_KEYS.has(nickname_key) else "captain"
	var display_name := clean_name if clean_name != "" else _t("nick_" + safe_key)
	var state: Dictionary = remote_players.get(actor_id, {})
	var proxy = state.get("node")
	var name_label = state.get("label")
	if not is_instance_valid(proxy):
		proxy = PlayerScript.new()
		proxy.name = "RemotePlayerShip_%d" % actor_id
		proxy.z_index = 6
		proxy.network_remote = true
		proxy.remote_damage_requested.connect(Callable(self, "_on_remote_player_damage_requested").bind(actor_id))
		name_label = Label.new()
		name_label.theme = interface_theme
		name_label.position = Vector2(-75, -72)
		name_label.size = Vector2(150, 24)
		name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_label.add_theme_font_size_override("font_size", 13)
		name_label.add_theme_color_override("font_color", Color("#b8e9ff"))
		proxy.add_child(name_label)
		game_layer.add_child(proxy)
	name_label.text = display_name
	var clean_ship_id := ship_id.strip_edges()
	var resolved_ship := clean_ship_id if SHIP_ORDER.has(clean_ship_id) else "standard"
	if str(proxy.get("ship_variant")) != resolved_ship:
		proxy.set("ship_variant", resolved_ship)
		proxy.queue_redraw()
	proxy.set("starter_boat", story_mode_active)
	proxy.scale = Vector2(0.82, 0.82) if story_mode_active else Vector2.ONE
	proxy.call("apply_network_state", Vector2(x, y), angle)
	proxy.queue_redraw()
	proxy.set("hp", maxf(0.0, hp))
	proxy.set("max_hp", maxf(1.0, max_hp))
	remote_players[actor_id] = {
		"node": proxy, "label": name_label, "nickname": display_name,
		"custom_nickname": clean_name, "nickname_key": safe_key,
		"hp": maxf(0.0, hp), "max_hp": maxf(1.0, max_hp),
		"boosts": buffs.duplicate(), "ship_id": ship_id if SHIP_ORDER.has(ship_id) else "standard",
		"player_id": player_id, "coins": maxi(0, available_coins)
	}
	_refresh_primary_remote_player()
	if network_is_server:
		for enemy in get_tree().get_nodes_in_group("enemy_ships"):
			if is_instance_valid(enemy) and "remote_target_ref" in enemy:
				enemy.set("remote_target_ref", _get_nearest_remote_ship(enemy.global_position))

func _refresh_primary_remote_player() -> void:
	remote_ship_node = null
	remote_ship_label = null
	remote_player_nickname = ""
	remote_player_custom_nickname = ""
	remote_player_id = ""
	remote_player_coins_available = 0
	remote_player_nickname_key = "captain"
	remote_player_hp = 100.0
	remote_player_max_hp = 100.0
	remote_player_boosts.clear()
	var ids := remote_players.keys()
	ids.sort()
	for id in ids:
		var state: Dictionary = remote_players[id]
		var node = state.get("node")
		if not is_instance_valid(node):
			continue
		remote_ship_node = node
		remote_ship_label = state.get("label")
		remote_player_nickname = str(state.get("nickname", ""))
		remote_player_custom_nickname = str(state.get("custom_nickname", ""))
		remote_player_id = str(state.get("player_id", ""))
		remote_player_coins_available = int(state.get("coins", 0))
		remote_player_nickname_key = str(state.get("nickname_key", "captain"))
		remote_player_hp = float(state.get("hp", 100.0))
		remote_player_max_hp = float(state.get("max_hp", 100.0))
		remote_player_boosts = state.get("boosts", []).duplicate()
		break

func _get_remote_player_state(peer_id: int) -> Dictionary:
	return remote_players.get(peer_id, {})

func _get_valid_remote_ship(peer_id: int) -> Node2D:
	var state: Dictionary = _get_remote_player_state(peer_id)
	var node = state.get("node")
	return node as Node2D if is_instance_valid(node) else null

func _get_all_remote_ships() -> Array[Node2D]:
	var ships: Array[Node2D] = []
	for state in remote_players.values():
		if state is Dictionary:
			var node = state.get("node")
			if is_instance_valid(node):
				ships.append(node as Node2D)
	return ships

func _get_nearest_remote_ship(from_position: Vector2) -> Node2D:
	var nearest: Node2D = null
	var best_distance := INF
	for ship in _get_all_remote_ships():
		var distance: float = from_position.distance_squared_to(ship.global_position)
		if distance < best_distance:
			best_distance = distance
			nearest = ship
	return nearest

func _get_peer_id_for_ship(ship: Node2D) -> int:
	for id in remote_players.keys():
		var state: Dictionary = remote_players[id]
		if state.get("node") == ship:
			return int(id)
	return 0

func _any_remote_has_buff(buff_id: String) -> bool:
	for state in remote_players.values():
		if state is Dictionary:
			var buffs: Array = state.get("boosts", [])
			if buffs.has(buff_id):
				return true
	return false

func _on_remote_player_damage_requested(amount: float, peer_id: int) -> void:
	if not network_mode_enabled or not network_is_server:
		return
	var target_ship := _get_valid_remote_ship(peer_id)
	if not is_instance_valid(target_ship):
		return
	rpc("_rpc_show_world_effect", "hit", target_ship.global_position, 1.15)
	rpc_id(peer_id, "_rpc_apply_damage_to_player", clampf(amount, 0.0, 200.0))

@rpc("authority", "call_remote", "reliable")
func _rpc_apply_damage_to_player(amount: float) -> void:
	if network_mode_enabled and not network_is_server and is_instance_valid(player):
		player.take_damage(clampf(amount, 0.0, 200.0))

func _get_local_buff_ids() -> Array:
	var result: Array = []
	for key in active_powerups.keys():
		result.append(str(key))
	for key in permanent_boosts.keys():
		if not result.has(str(key)):
			result.append(str(key))
	return result

func _format_buff_list(buff_ids: Array) -> String:
	var names: Array[String] = []
	for raw_key in buff_ids:
		var key := str(raw_key)
		var translation_key := key
		if key == "chest_speed":
			translation_key = "boost_chest"
		elif key == "protective_hull":
			translation_key = "boost_shield"
		elif key == "rapid_reload":
			translation_key = "boost_reload"
		elif key == "powerful_core":
			translation_key = "boost_core"
		elif key == "ricochet_core":
			translation_key = "boost_ricochet"
		elif key in ["double_cannon", "triple_cannon", "big_shells"]:
			translation_key = "boost_" + key
		elif key == "double_coins":
			translation_key = "boost_double_coins"
		elif key == "invincibility":
			translation_key = "boost_invincibility"
		var localized := _t(translation_key)
		if not names.has(localized):
			names.append(localized)
	return ", ".join(names) if not names.is_empty() else _t("no_effects")

func _broadcast_enemy_states() -> void:
	if not network_is_server or not network_mode_enabled:
		return
	var states: Array = []
	for enemy in get_tree().get_nodes_in_group("enemy_ships"):
		if not is_instance_valid(enemy):
			continue
		if game_mode_id == "hunt" and enemy == kraken_boss:
			continue
		if not ("network_id" in enemy) or not ("enemy_type" in enemy):
			continue
		states.append({
			"id": int(enemy.get("network_id")),
			"type": int(enemy.get("enemy_type")),
			"x": enemy.global_position.x,
			"y": enemy.global_position.y,
			"rotation": enemy.global_rotation,
			"hp": float(enemy.get("hp") if "hp" in enemy else 0.0),
			"max_hp": float(enemy.get("max_hp") if "max_hp" in enemy else 1.0),
			"phase": float(enemy.get("phase_remaining") if "phase_remaining" in enemy else 0.0)
		})
	var treasure_states: Array = []
	for treasure in get_tree().get_nodes_in_group("treasures"):
		if is_instance_valid(treasure):
			treasure_states.append({"id": int(treasure.network_id), "x": treasure.global_position.x, "y": treasure.global_position.y})
	var powerup_states: Array = []
	var mine_states: Array = []
	for mine in get_tree().get_nodes_in_group("sea_mines"):
		if is_instance_valid(mine):
			mine_states.append({"id":int(mine.network_id), "x":mine.global_position.x, "y":mine.global_position.y, "life":float(mine.lifetime), "arm":float(mine.arm_time)})
	for powerup in get_tree().get_nodes_in_group("powerups"):
		if is_instance_valid(powerup):
			powerup_states.append({"id": int(powerup.network_id), "type": str(powerup.powerup_type), "x": powerup.global_position.x, "y": powerup.global_position.y})
	var event_object_position := Vector2.ZERO
	var has_event_object := false
	if active_event == "trader" and is_instance_valid(merchant_ref):
		event_object_position = merchant_ref.global_position
		has_event_object = true
	elif active_event == "wreck" and is_instance_valid(wreck_ref):
		event_object_position = wreck_ref.global_position
		has_event_object = true
	elif active_event == "whirlpool" and is_instance_valid(whirlpool_node):
		event_object_position = whirlpool_node.global_position
		has_event_object = true
	elif active_event == "golden_barrel" and is_instance_valid(golden_barrel_node):
		event_object_position = golden_barrel_node.global_position
		has_event_object = true
	rpc("_rpc_sync_enemy_states", states, treasure_states, powerup_states, mine_states, score, voyage, run_earned_coins,
		active_event, event_remaining, storm_direction, storm_warning_remaining,
		storm_target_position, lightning_flash_remaining, lightning_flash_position,
		event_object_position, has_event_object)

@rpc("authority", "call_remote", "unreliable")
func _rpc_sync_enemy_states(states: Array, treasure_states: Array, powerup_states: Array, mine_states: Array, shared_score: int, shared_wave: int, shared_earned_coins: int,
		shared_event: String, shared_event_remaining: float, shared_storm_direction: Vector2,
		shared_storm_warning: float, shared_storm_target: Vector2, shared_lightning_flash: float,
		shared_lightning_position: Vector2, event_object_position: Vector2, has_event_object: bool) -> void:
	if not network_mode_enabled or network_is_server or not game_active or not is_instance_valid(game_layer):
		return
	score = shared_score
	voyage = shared_wave
	run_earned_coins = maxi(0, shared_earned_coins - network_guest_run_coins_spent)
	_apply_network_event_state(shared_event, shared_event_remaining, shared_storm_direction,
		shared_storm_warning, shared_storm_target, shared_lightning_flash,
		shared_lightning_position, event_object_position, has_event_object)
	var seen: Dictionary = {}
	for enemy_state in states:
		if not enemy_state is Dictionary:
			continue
		var enemy_id := int(enemy_state.get("id", -1))
		if enemy_id < 0:
			continue
		seen[enemy_id] = true
		var replica = network_replica_enemies.get(enemy_id)
		if not is_instance_valid(replica):
			replica = EnemyScript.new()
			replica.setup(int(enemy_state.get("type", 0)), player, voyage)
			replica.network_replica = true
			replica.network_id = enemy_id
			replica.hit_requested.connect(_on_enemy_hit_requested)
			game_layer.add_child(replica)
			network_replica_enemies[enemy_id] = replica
		replica.apply_network_state(
			Vector2(float(enemy_state.get("x", 0.0)), float(enemy_state.get("y", 0.0))),
			float(enemy_state.get("rotation", 0.0)),
			float(enemy_state.get("hp", 1.0)),
			float(enemy_state.get("max_hp", 1.0))
		)
		replica.phase_remaining = maxf(0.0, float(enemy_state.get("phase", 0.0)))
		replica.modulate.a = 0.24 if replica.phase_remaining > 0.0 else 1.0
		replica.collision_layer = 0 if replica.phase_remaining > 0.0 else 2
	for enemy_id in network_replica_enemies.keys():
		if not seen.has(int(enemy_id)):
			var stale = network_replica_enemies[enemy_id]
			if is_instance_valid(stale):
				stale.queue_free()
			network_replica_enemies.erase(enemy_id)

	var seen_treasures: Dictionary = {}
	for treasure_state in treasure_states:
		if not treasure_state is Dictionary:
			continue
		var treasure_id := int(treasure_state.get("id", -1))
		if treasure_id < 0:
			continue
		seen_treasures[treasure_id] = true
		var treasure_replica = network_replica_treasures.get(treasure_id)
		if not is_instance_valid(treasure_replica):
			treasure_replica = TreasureScript.new()
			treasure_replica.network_id = treasure_id
			treasure_replica.network_replica = true
			treasure_replica.pickup_requested.connect(_on_treasure_pickup_requested)
			game_layer.add_child(treasure_replica)
			network_replica_treasures[treasure_id] = treasure_replica
		treasure_replica.global_position = Vector2(float(treasure_state.get("x", 0.0)), float(treasure_state.get("y", 0.0)))
	for treasure_id in network_replica_treasures.keys():
		if not seen_treasures.has(int(treasure_id)):
			var stale_treasure = network_replica_treasures[treasure_id]
			if is_instance_valid(stale_treasure):
				stale_treasure.queue_free()
			network_replica_treasures.erase(treasure_id)

	var seen_mines: Dictionary = {}
	for mine_state in mine_states:
		if not mine_state is Dictionary:
			continue
		var mine_id := int(mine_state.get("id", -1))
		if mine_id < 0:
			continue
		seen_mines[mine_id] = true
		var mine_replica = network_replica_mines.get(mine_id)
		if not is_instance_valid(mine_replica):
			mine_replica = SeaMineScript.new()
			mine_replica.network_replica = true
			mine_replica.network_id = mine_id
			game_layer.add_child(mine_replica)
			network_replica_mines[mine_id] = mine_replica
		mine_replica.apply_network_state(Vector2(float(mine_state.get("x", 0.0)), float(mine_state.get("y", 0.0))), float(mine_state.get("life", 0.0)), float(mine_state.get("arm", 0.0)))
	for mine_id in network_replica_mines.keys():
		if not seen_mines.has(int(mine_id)):
			var stale_mine = network_replica_mines[mine_id]
			if is_instance_valid(stale_mine):
				stale_mine.queue_free()
			network_replica_mines.erase(mine_id)

	var seen_powerups: Dictionary = {}
	for powerup_state in powerup_states:
		if not powerup_state is Dictionary:
			continue
		var powerup_id := int(powerup_state.get("id", -1))
		if powerup_id < 0:
			continue
		seen_powerups[powerup_id] = true
		var powerup_replica = network_replica_powerups.get(powerup_id)
		if not is_instance_valid(powerup_replica):
			powerup_replica = PowerupScript.new()
			powerup_replica.network_id = powerup_id
			powerup_replica.network_replica = true
			powerup_replica.set("powerup_type", str(powerup_state.get("type", "wind")))
			powerup_replica.pickup_requested.connect(_on_powerup_pickup_requested)
			game_layer.add_child(powerup_replica)
			network_replica_powerups[powerup_id] = powerup_replica
		powerup_replica.global_position = Vector2(float(powerup_state.get("x", 0.0)), float(powerup_state.get("y", 0.0)))
	for powerup_id in network_replica_powerups.keys():
		if not seen_powerups.has(int(powerup_id)):
			var stale_powerup = network_replica_powerups[powerup_id]
			if is_instance_valid(stale_powerup):
				stale_powerup.queue_free()
			network_replica_powerups.erase(powerup_id)

@rpc("authority", "call_remote", "unreliable")
func _rpc_sync_convoy_state(states: Array) -> void:
	if not network_mode_enabled or network_is_server or game_mode_id != "convoy":
		return
	var ships := get_tree().get_nodes_in_group("convoy_ships")
	for i in range(mini(ships.size(), states.size())):
		var state: Array = states[i]
		if state.size() >= 4 and is_instance_valid(ships[i]):
			ships[i].apply_network_state(Vector2(float(state[0]), float(state[1])), float(state[2]), bool(state[3]))


func _apply_network_event_state(event_name: String, remaining: float, direction: Vector2,
		warning_remaining: float, target_position: Vector2, flash_remaining: float,
		flash_position: Vector2, object_position: Vector2, has_object: bool) -> void:
	var previous_event := active_event
	active_event = event_name if ["", "storm", "ghost", "wreck", "trader", "whirlpool", "fog", "golden_barrel"].has(event_name) else ""
	event_remaining = maxf(0.0, remaining)
	storm_direction = direction
	storm_warning_remaining = maxf(0.0, warning_remaining)
	storm_target_position = target_position
	lightning_flash_remaining = maxf(0.0, flash_remaining)
	lightning_flash_position = flash_position

	if active_event != previous_event and active_event != "":
		if not seen_events.has(active_event):
			_mark_event_seen(active_event)
		if active_event == "golden_barrel":
			_show_notification(_chapter2_text("В открытом море замечена Золотая бочка!", "A Golden Barrel appeared in the open sea!", "Ашық теңізде Алтын бөшке пайда болды!"))

	_sync_network_event_visual(active_event, object_position, has_object)
	if is_instance_valid(event_label):
		event_label.visible = active_event != ""
		if active_event != "":
			if active_event == "whirlpool":
				event_label.text = _chapter2_text("СОБЫТИЕ: МОРСКОЙ ВОДОВОРОТ", "EVENT: WHIRLPOOL", "ОҚИҒА: ТЕҢІЗ ИІРІМІ")
			elif active_event == "fog":
				event_label.text = _chapter2_text("СОБЫТИЕ: ГУСТОЙ ТУМАН", "EVENT: DENSE FOG", "ОҚИҒА: ҚОЮ ТҰМАН")
			elif active_event == "golden_barrel":
				event_label.text = _chapter2_text("РЕДКОЕ СОБЫТИЕ: ЗОЛОТАЯ БОЧКА!", "RARE EVENT: GOLDEN BARREL!", "СИРЕК ОҚИҒА: АЛТЫН БӨШКЕ!")
			else:
				event_label.text = _t("event_" + active_event)
				if active_event == "storm" and storm_warning_remaining > 0.0:
					event_label.text += " — " + _t("storm_warning")
	queue_redraw()

func _sync_network_event_visual(event_name: String, object_position: Vector2, has_object: bool) -> void:
	var visual_type := ""
	if has_object and event_name in ["wreck", "trader", "whirlpool", "golden_barrel"]:
		visual_type = event_name
	if visual_type == "":
		if is_instance_valid(network_event_visual):
			network_event_visual.queue_free()
		network_event_visual = null
		network_event_visual_type = ""
		return
	if not is_instance_valid(network_event_visual) or network_event_visual_type != visual_type:
		if is_instance_valid(network_event_visual):
			network_event_visual.queue_free()
		if visual_type == "wreck":
			network_event_visual = WreckScript.new()
			network_event_visual.z_index = 3
		elif visual_type == "whirlpool":
			network_event_visual = WhirlpoolEventScript.new()
			network_event_visual.z_index = 2
		elif visual_type == "golden_barrel":
			network_event_visual = GoldenBarrelScript.new()
			network_event_visual.z_index = 5
		else:
			network_event_visual = MerchantScript.new()
			network_event_visual.z_index = 8
		network_event_visual_type = visual_type
		game_layer.add_child(network_event_visual)
	network_event_visual.global_position = object_position

func _clear_network_event_visual() -> void:
	if is_instance_valid(network_event_visual):
		network_event_visual.queue_free()
	network_event_visual = null
	network_event_visual_type = ""

func _on_treasure_pickup_requested(treasure_id: int) -> void:
	if network_mode_enabled and not network_is_server and network_peer != null:
		rpc_id(1, "_rpc_request_treasure_pickup", treasure_id)

@rpc("any_peer", "call_remote", "reliable")
func _rpc_request_treasure_pickup(treasure_id: int) -> void:
	if not network_mode_enabled or not network_is_server or not game_active:
		return
	var sender_id := multiplayer.get_remote_sender_id()
	var guest_ship := _get_valid_remote_ship(sender_id)
	if sender_id <= 1 or not is_instance_valid(guest_ship):
		return
	for treasure in get_tree().get_nodes_in_group("treasures"):
		if is_instance_valid(treasure) and int(treasure.network_id) == treasure_id:
			if guest_ship.global_position.distance_to(treasure.global_position) > 85.0:
				return
			var treasure_position = treasure.global_position
			treasure.was_collected = true
			treasure.queue_free()
			_on_treasure_collected(treasure_position, false)
			rpc_id(sender_id, "_rpc_grant_treasure_to_client", treasure_position)
			return

@rpc("authority", "call_remote", "reliable")
func _rpc_grant_treasure_to_client(treasure_position: Vector2) -> void:
	if network_mode_enabled and not network_is_server and game_active:
		_on_treasure_collected(treasure_position)

func _on_powerup_pickup_requested(powerup_id: int) -> void:
	if network_mode_enabled and not network_is_server and network_peer != null:
		rpc_id(1, "_rpc_request_powerup_pickup", powerup_id)

@rpc("any_peer", "call_remote", "reliable")
func _rpc_request_powerup_pickup(powerup_id: int) -> void:
	if not network_mode_enabled or not network_is_server or not game_active:
		return
	var sender_id := multiplayer.get_remote_sender_id()
	var guest_ship := _get_valid_remote_ship(sender_id)
	if sender_id <= 1 or not is_instance_valid(guest_ship):
		return
	for powerup in get_tree().get_nodes_in_group("powerups"):
		if is_instance_valid(powerup) and int(powerup.network_id) == powerup_id:
			if guest_ship.global_position.distance_to(powerup.global_position) > 85.0:
				return
			var powerup_type := str(powerup.powerup_type)
			var powerup_position = powerup.global_position
			powerup.was_collected = true
			powerup.queue_free()
			rpc_id(sender_id, "_rpc_grant_powerup_to_client", powerup_type, powerup_position)
			return

@rpc("authority", "call_remote", "reliable")
func _rpc_grant_powerup_to_client(powerup_type: String, powerup_position: Vector2) -> void:
	if network_mode_enabled and not network_is_server and game_active:
		_on_powerup_collected(powerup_type, powerup_position)

func _on_enemy_hit_requested(enemy_id: int, damage: float) -> void:
	if network_mode_enabled and not network_is_server and network_peer != null:
		rpc_id(1, "_rpc_request_enemy_hit", enemy_id, clampf(damage, 0.0, 100.0))

@rpc("any_peer", "call_remote", "reliable")
func _rpc_request_enemy_hit(enemy_id: int, damage: float) -> void:
	if not network_mode_enabled or not network_is_server or not game_active:
		return
	var sender_id := multiplayer.get_remote_sender_id()
	if sender_id <= 1 or damage <= 0.0:
		return
	for enemy in get_tree().get_nodes_in_group("enemy_ships"):
		if is_instance_valid(enemy) and "network_id" in enemy and int(enemy.get("network_id")) == enemy_id and enemy.has_method("apply_authoritative_hit"):
			enemy.apply_authoritative_hit(clampf(damage, 0.0, 100.0))
			return

func _upgrade_cost(key: String) -> int:
	var level := int(upgrade_levels.get(key, 0))
	return int(UPGRADE_COSTS.get(key, 999)) * (level + 1)

func _upgrade_display_name(key: String) -> String:
	return _t("upgrade_" + key)

func _show_shipyard() -> void:
	_clear_menu()
	_make_title(_t("shop"))
	_add_info_line("%s: %d" % [_t("coins"), coins], Color("#ffe0a0"))
	_add_menu_button(_t("tab_upgrades"), Callable(self, "_set_shipyard_tab").bind("upgrades"))
	_add_menu_button(_t("tab_buy_ships"), Callable(self, "_set_shipyard_tab").bind("ships"))
	if shipyard_tab == "ships":
		_add_info_line(_t("ships"), Color("#ffe0a0"))
		for ship_id in SHIP_ORDER:
			var title := _t("ship_" + ship_id)
			var description := _t("ship_" + ship_id + "_desc")
			if selected_ship_id == ship_id:
				_add_info_line("%s — %s" % [title, _t("ship_selected")], Color("#a7e6ae"))
				_add_info_line(description, Color("#d9e9e5"))
			elif owned_ships.has(ship_id):
				_add_info_line("%s — %s" % [title, description], Color("#fff0c7"))
				_add_menu_button(_t("ship_select") + ": " + title, Callable(self, "_select_ship").bind(ship_id))
			else:
				var ship_cost := int(SHIP_PRICES.get(ship_id, 999999))
				_add_info_line("%s — %s" % [title, description], Color("#fff0c7"))
				if ship_cost < 0:
					var excl := "ТОЛЬКО ИЗ СУНДУКОВ (1%)" if language == "ru" else ("ТЕК САНДЫҚТАН (1%)" if language == "kk" else "CHEST EXCLUSIVE (1%)")
					_add_info_line(excl, Color("#ffd84d"))
				else:
					_add_menu_button("%s: %s — %d %s" % [_t("ship_buy"), title, ship_cost, _t("coins")], Callable(self, "_purchase_ship").bind(ship_id))
	else:
		_add_info_line(_t("stats"), Color("#ffe0a0"))
		for key in UPGRADE_KEYS:
			var level := int(upgrade_levels.get(key, 0))
			var upgrade_name := _upgrade_display_name(key)
			_add_info_line(upgrade_name, Color("#a7e6ae") if level >= 5 else Color("#fff0c7"))
			var progress := ProgressBar.new()
			progress.min_value = 0.0
			progress.max_value = 5.0
			progress.value = level
			progress.show_percentage = false
			progress.custom_minimum_size = Vector2(0.0, 13.0)
			progress.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			var progress_bg := StyleBoxFlat.new()
			progress_bg.bg_color = Color("#071923")
			progress_bg.set_corner_radius_all(6)
			var progress_fill := StyleBoxFlat.new()
			progress_fill.bg_color = Color("#54d69a") if level >= 5 else Color("#d2a75d")
			progress_fill.set_corner_radius_all(6)
			progress.add_theme_stylebox_override("background", progress_bg)
			progress.add_theme_stylebox_override("fill", progress_fill)
			menu_content.add_child(progress)
			if level >= 5:
				_add_info_line(_t("max_level"), Color("#a7e6ae"))
			else:
				_add_info_line(_t("desc_" + key), Color("#d9e9e5"))
				var cost := _upgrade_cost(key)
				_add_menu_button("%s — %d %s" % [_t("buy"), cost, _t("coins")], Callable(self, "_purchase_upgrade").bind(key))
	_add_menu_button(_t("almanac"), _show_ship_almanac)
	_add_menu_button(_t("back"), _show_ship_section)

func _set_shipyard_tab(tab: String) -> void:
	shipyard_tab = "ships" if tab == "ships" else "upgrades"
	_show_shipyard()

func _show_ship_almanac() -> void:
	_clear_menu()
	# Replace the narrow standard menu with a large two-page book spread.
	var old_scroll := menu_content.get_parent().get_parent().get_parent() as Control
	old_scroll.visible = false

	var frame := PanelContainer.new()
	frame.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	frame.offset_left = 24.0
	frame.offset_top = 18.0
	frame.offset_right = -24.0
	frame.offset_bottom = -18.0
	var frame_style := StyleBoxFlat.new()
	frame_style.bg_color = Color("#342317")
	frame_style.border_color = Color("#d8b46f")
	frame_style.set_border_width_all(5)
	frame_style.set_corner_radius_all(17)
	frame_style.shadow_color = Color(0.0, 0.0, 0.0, 0.72)
	frame_style.shadow_size = 20
	frame_style.content_margin_left = 15.0
	frame_style.content_margin_right = 15.0
	frame_style.content_margin_top = 13.0
	frame_style.content_margin_bottom = 13.0
	frame.add_theme_stylebox_override("panel", frame_style)
	menu_root.add_child(frame)

	var outer_margin := MarginContainer.new()
	outer_margin.add_theme_constant_override("margin_left", 10)
	outer_margin.add_theme_constant_override("margin_right", 10)
	outer_margin.add_theme_constant_override("margin_top", 8)
	outer_margin.add_theme_constant_override("margin_bottom", 8)
	frame.add_child(outer_margin)

	var book_layout := VBoxContainer.new()
	book_layout.add_theme_constant_override("separation", 10)
	outer_margin.add_child(book_layout)

	var top_row := HBoxContainer.new()
	top_row.alignment = BoxContainer.ALIGNMENT_CENTER
	top_row.add_theme_constant_override("separation", 12)
	book_layout.add_child(top_row)
	var book_title := Label.new()
	book_title.text = "PIRATE SEA  •  " + _t("almanac")
	book_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	book_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	book_title.add_theme_font_size_override("font_size", 23)
	book_title.add_theme_color_override("font_color", Color("#f7dfaa"))
	book_title.add_theme_color_override("font_outline_color", Color("#160f0a"))
	book_title.add_theme_constant_override("outline_size", 4)
	top_row.add_child(book_title)
	top_row.add_child(_create_almanac_button(_t("back"), _show_ship_section, false, 120.0))

	var tabs := HBoxContainer.new()
	tabs.alignment = BoxContainer.ALIGNMENT_CENTER
	tabs.add_theme_constant_override("separation", 14)
	book_layout.add_child(tabs)
	tabs.add_child(_create_almanac_button(_almanac_ui_text("КОРАБЛИ", "THE FLEET"), Callable(self, "_set_almanac_tab").bind("ships"), almanac_tab == "ships", 220.0))
	tabs.add_child(_create_almanac_button(_almanac_ui_text("УСИЛЕНИЯ И АНТИУСИЛЕНИЯ", "BOOSTS & HINDRANCES"), Callable(self, "_set_almanac_tab").bind("boosts"), almanac_tab == "boosts", 280.0))

	var pages := HBoxContainer.new()
	pages.size_flags_vertical = Control.SIZE_EXPAND_FILL
	pages.add_theme_constant_override("separation", 0)
	book_layout.add_child(pages)

	var left_page := _create_almanac_page()
	left_page.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	left_page.size_flags_stretch_ratio = 1.0
	pages.add_child(left_page)
	var spine := ColorRect.new()
	spine.custom_minimum_size = Vector2(12.0, 0.0)
	spine.color = Color("#684321")
	spine.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pages.add_child(spine)
	var right_page := _create_almanac_page()
	right_page.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right_page.size_flags_stretch_ratio = 1.08
	pages.add_child(right_page)

	var left_content := _almanac_page_content(left_page)
	var right_content := _almanac_page_content(right_page)
	if almanac_tab == "ships":
		_build_almanac_fleet_page(left_content, right_content)
	else:
		_build_almanac_boost_pages(left_content, right_content)

func _almanac_ui_text(russian: String, english: String) -> String:
	return english if language == "en" else russian

func _create_almanac_page() -> PanelContainer:
	var page := PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#e7d2a1")
	style.border_color = Color("#906b3a")
	style.set_border_width_all(2)
	style.set_corner_radius_all(8)
	style.shadow_color = Color(0.12, 0.07, 0.02, 0.26)
	style.shadow_size = 5
	style.content_margin_left = 17.0
	style.content_margin_right = 17.0
	style.content_margin_top = 13.0
	style.content_margin_bottom = 13.0
	page.add_theme_stylebox_override("panel", style)
	return page

func _almanac_page_content(page: PanelContainer) -> VBoxContainer:
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 5)
	margin.add_theme_constant_override("margin_right", 5)
	margin.add_theme_constant_override("margin_top", 4)
	margin.add_theme_constant_override("margin_bottom", 4)
	page.add_child(margin)
	var content := VBoxContainer.new()
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 8)
	margin.add_child(content)
	return content

func _create_almanac_button(caption: String, action: Callable, selected: bool = false, min_width: float = 150.0) -> Button:
	var button := Button.new()
	button.text = caption
	button.text_direction = Control.TEXT_DIRECTION_LTR
	button.custom_minimum_size = Vector2(min_width, 38.0)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.focus_mode = Control.FOCUS_ALL
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.add_theme_font_override("font", UI_FONT)
	button.add_theme_font_size_override("font_size", 14 if min_width < 180.0 else 15)
	button.add_theme_color_override("font_color", Color("#382516"))
	button.add_theme_color_override("font_hover_color", Color("#120d08"))
	button.add_theme_color_override("font_pressed_color", Color("#5a3717"))
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#c5a36b") if selected else Color("#d8c091")
	normal.border_color = Color("#6d451f")
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(7)
	normal.content_margin_left = 10.0
	normal.content_margin_right = 10.0
	normal.content_margin_top = 5.0
	normal.content_margin_bottom = 5.0
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#f0d79c")
	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color("#b58b4d")
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("focus", hover)
	button.add_theme_stylebox_override("pressed", pressed)
	button.pressed.connect(action)
	return button

func _create_almanac_label(value: String, size: int = 15, color: Color = Color("#382719"), centered: bool = false) -> Label:
	var label := Label.new()
	label.text = value
	label.text_direction = Control.TEXT_DIRECTION_LTR
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_override("font", UI_FONT)
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color(0.0, 0.0, 0.0, 0.08))
	label.add_theme_constant_override("outline_size", 1)
	if centered:
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	return label

func _add_almanac_section_title(parent: VBoxContainer, value: String) -> void:
	var label := _create_almanac_label(value, 17, Color("#603c1e"), true)
	parent.add_child(label)
	var line := ColorRect.new()
	line.custom_minimum_size = Vector2(0.0, 2.0)
	line.color = Color("#a77a42")
	parent.add_child(line)

func _almanac_enemy_catalog() -> Array[Dictionary]:
	var names_ru := ["Малая таранящая лодка", "Тяжёлый таранщик", "Канонерка", "Корабль-камикадзе", "Адмиральский флагман", "Призрачный корабль", "Бронированный корабль", "Морской разведчик", "Линкор", "Минный заградитель", "Бастион", "Рейдер тройного залпа", "Призрачный клипер", "Огненный бомбардир", "Гарпунщик"]
	var names_en := ["Light Rammer", "Heavy Rammer", "Gunboat", "Kamikaze Ship", "Admiral Flagship", "Ghost Ship", "Armored Ship", "Sea Scout", "Battleship", "Minelayer", "Bastion", "Triple-shot Raider", "Ghost Clipper", "Fire Bombardier", "Harpooner"]
	var desc_ru := ["Лёгкая лодка, которая пытается протаранить игрока.", "Более прочный таранщик с сильным столкновением.", "Держится на дистанции и обстреливает корабль ядрами.", "Очень быстрый корабль, который идёт на прямой таран.", "Крупный флагман с большим запасом прочности и мощным залпом.", "Редкий корабль-призрак, ведущий огонь издалека.", "Медленный бронированный корабль с усиленным тараном.", "Быстрый разведчик, который атакует и быстро меняет позицию.", "Тяжёлый линкор с мощными дальнобойными пушками.", "Сбрасывает морские мины на пути игрока.", "Создаёт защитное поле вокруг соседних вражеских кораблей.", "Маневрирует по дуге и выпускает три ядра веером.", "Ненадолго исчезает и совершает резкий рывок к цели.", "Выпускает веер зажигательных ядер по широкой области.", "Подходит близко и замедляет корабль гарпуном."]
	var desc_en := ["A light vessel that tries to ram the player.", "A tougher rammer with a heavier collision.", "Keeps its distance and fires cannonballs.", "A very fast ship that charges straight at the player.", "A large flagship with heavy armor and a powerful shot.", "A rare ghost vessel that fires from long range.", "A slow armored ship with a reinforced ram.", "A fast scout that attacks and quickly changes position.", "A heavy battleship with powerful long-range cannons.", "Drops sea mines along the player's route.", "Projects a protective field around nearby enemy ships.", "Circles the target and fires three cannonballs in a spread.", "Briefly vanishes, then dashes toward its target.", "Fires a wide spread of incendiary shells.", "Closes in and slows the player with a harpoon."]
	var mechanic_ru := ["Таран наносит 20 ед. урона.", "Столкновение наносит 35 ед. урона.", "Дальняя стрельба: 50 ед. урона за попадание.", "Сверхбыстрый разгон и атака на столкновении.", "Босс: 75 ед. урона за попадание.", "Редкое появление и дальняя атака на 32 ед. урона.", "Усиленный корпус и таран на 38 ед. урона.", "Высокая скорость и таран на 18 ед. урона.", "Тяжёлые ядра наносят 64 ед. урона.", "Устанавливает мины на траектории игрока.", "Снижает входящий урон ближайших врагов.", "Тройной залп; перезарядка увеличена.", "Фаза исчезновения и рывок примерно раз в 4,8 сек.", "Зажигательный тройной залп и зона огня.", "Гарпун наносит 26 ед. урона и временно замедляет."]
	var mechanic_en := ["Ramming collision deals 20 damage.", "Heavy collision deals 35 damage.", "Long-range cannon shot: 50 damage.", "Very fast acceleration and collision attack.", "Boss shot deals 75 damage.", "Rare spawn and 32-damage long-range attack.", "Reinforced hull and 38-damage ram.", "High speed and 18-damage ram.", "Heavy cannonballs deal 64 damage.", "Places mines in the player's sailing path.", "Reduces damage taken by nearby enemies.", "Three-shot spread with a longer reload.", "Brief vanish-and-dash phase about every 4.8 sec.", "Incendiary spread and a burning area.", "Harpoon deals 26 damage and briefly slows."]
	var hp := [45, 85, 145, 32, 435, 115, 215, 48, 285, 165, 310, 145, 135, 205, 175]
	var damage := [20, 35, 50, 32, 75, 32, 38, 18, 64, 0, 38, 28, 24, 32, 26]
	var speed := [78, 54, 38, 142, 25, 62, 31, 126, 27, 68, 24, 94, 76, 28, 64]
	# Earliest wave based on the actual spawn rules in _choose_enemy_type().
	# Ghost ship is a random sea-event spawn, which can begin from wave 1.
	var first_wave := [1, 1, 1, 5, 10, 1, 9, 7, 15, 4, 20, 20, 20, 20, 20]
	var result: Array[Dictionary] = []
	for i in range(15):
		result.append({"id":"enemy_%d" % i, "type":i, "name":names_en[i] if language == "en" else names_ru[i], "description":desc_en[i] if language == "en" else desc_ru[i], "mechanic":mechanic_en[i] if language == "en" else mechanic_ru[i], "hp":hp[i], "damage":damage[i], "speed":speed[i], "first_wave":first_wave[i], "texture":"res://textures/ships/enemy_%d.png" % i, "kind":"enemy"})
	var extra_enemies := [
		{"type":16, "ru":"Громовержец", "en":"Thunderer", "dru":"Атакует электрическими разрядами с предупреждением.", "den":"Calls down delayed lightning strikes with a clear warning.", "hp":185, "dmg":28, "spd":58, "fw":3, "tex":"res://textures/ships/enemy_thunderer.png"},
		{"type":17, "ru":"Морской охотник", "en":"Sea Hunter", "dru":"Очень быстрый охотник, идущий на таран.", "den":"Very fast hunter that pursues and rams the player.", "hp":56, "dmg":24, "spd":152, "fw":4, "tex":"res://textures/ships/enemy_sea_hunter.png"},
		{"type":18, "ru":"Костяной", "en":"Bone Ship", "dru":"Выпускает преследующие призрачные черепа.", "den":"Launches homing spectral skulls at the player.", "hp":155, "dmg":22, "spd":62, "fw":6, "tex":"res://textures/ships/enemy_bone.png"},
		{"type":19, "ru":"Железный парус", "en":"Iron Sail", "dru":"Тяжелобронированный таранный корабль.", "den":"Heavily armored vessel with a crushing ram.", "hp":290, "dmg":34, "spd":38, "fw":8, "tex":"res://textures/ships/enemy_iron_sail.png"},
		{"type":20, "ru":"Адмирал", "en":"Admiral", "dru":"Усиливает скорость и броню ближайших врагов.", "den":"Buffs the speed and armor of nearby enemy ships.", "hp":245, "dmg":16, "spd":48, "fw":9, "tex":"res://textures/ships/enemy_admiral.png"},
		{"type":21, "ru":"Пепельный", "en":"Ashen", "dru":"Создаёт горящие участки воды после предупреждения.", "den":"Ignites burning water zones after a warning.", "hp":195, "dmg":18, "spd":54, "fw":11, "tex":"res://textures/ships/enemy_ashen.png"},
		{"type":22, "ru":"Штормовой", "en":"Storm Ship", "dru":"Создаёт водовороты, мешающие движению.", "den":"Creates whirlpools that disrupt movement.", "hp":185, "dmg":16, "spd":64, "fw":13, "tex":"res://textures/ships/enemy_storm.png"},
		{"type":23, "ru":"Наутилус", "en":"Nautilus", "dru":"Погружается под воду и атакует из засады.", "den":"Submerges beneath the waves and ambushes from below.", "hp":170, "dmg":26, "spd":72, "fw":15, "tex":"res://textures/ships/enemy_nautilus.png"},
		{"type":24, "ru":"Корсар", "en":"Corsair", "dru":"Расставляет пары заметных морских мин.", "den":"Deploys pairs of clearly visible sea mines.", "hp":165, "dmg":30, "spd":74, "fw":17, "tex":"res://textures/ships/enemy_corsair.png"},
		{"type":25, "ru":"Чёрная корона", "en":"Black Crown", "dru":"Редкий элитный корабль, вызывающий подкрепление.", "den":"Rare elite vessel that summons reinforcements.", "hp":390, "dmg":30, "spd":46, "fw":19, "tex":"res://textures/ships/enemy_black_crown.png"},
		{"type":26, "ru":"Адмирал Бездны (Босс)", "en":"Abyss Admiral (Boss)", "dru":"Босс бесконечного режима: призывает флот и бьёт молниями.", "den":"Endless Mode Boss: summons escorts and lightning.", "hp":1400, "dmg":40, "spd":38, "fw":8, "tex":"res://textures/ships/boss_abyss_admiral.png"},
		{"type":27, "ru":"Огненный Левиафан (Босс)", "en":"Fire Leviathan (Boss)", "dru":"Босс бесконечного режима: зажигает море и бьёт веером.", "den":"Endless Mode Boss: ignites sea zones and fires broadsides.", "hp":1400, "dmg":40, "spd":38, "fw":12, "tex":"res://textures/ships/boss_fire_leviathan.png"},
		{"type":28, "ru":"Железный Дредноут (Босс)", "en":"Iron Dreadnought (Boss)", "dru":"Босс бесконечного режима: бронированный титан с залпами.", "den":"Endless Mode Boss: armored titan with heavy salvos.", "hp":1400, "dmg":40, "spd":38, "fw":16, "tex":"res://textures/ships/boss_iron_dreadnought.png"}
	]
	for e in extra_enemies:
		result.append({"id":"enemy_%d" % int(e["type"]), "type":int(e["type"]), "name":e["en"] if language == "en" else e["ru"], "description":e["den"] if language == "en" else e["dru"], "mechanic":e["den"] if language == "en" else e["dru"], "hp":int(e["hp"]), "damage":int(e["dmg"]), "speed":int(e["spd"]), "first_wave":int(e["fw"]), "texture":str(e["tex"]), "kind":"enemy"})
	return result

func _almanac_ally_catalog() -> Array[Dictionary]:
	var entries: Array[Dictionary] = []
	var ids := ["standard", "corsair", "ironclad", "stormcaller", "sunforged", "phantom", "sea_hawk", "royal_frigate", "golden_wanderer", "ice_blade", "wave_lord"]
	var paths := ["res://textures/ships/player_ship.png", "res://textures/ships/ally_corsair.png", "res://textures/ships/ally_ironclad.png", "res://textures/ships/ally_stormcaller.png", "res://textures/ships/ally_sunforged.png", "res://textures/ships/ally_phantom.png", "res://textures/ships/ally_sea_hawk.png", "res://textures/ships/ally_royal_frigate.png", "res://textures/ships/ally_golden_wanderer.png", "res://textures/ships/ally_ice_blade.png", "res://textures/ships/ally_wave_lord.png"]
	var names_ru := ["Стандартный корабль", "Морской сокол", "Железный броненосец", "Повелитель шторма", "Солнечный фрегат", "Призрачный корсар", "Морской ястреб", "Королевский фрегат", "Золотой странник", "Ледяной клинок", "Повелитель волн"]
	var names_en := ["Standard Ship", "Sea Falcon", "Ironclad", "Stormcaller", "Sunforged Frigate", "Phantom Corsair", "Sea Hawk", "Royal Frigate", "Golden Wanderer", "Ice Blade", "Wave Lord"]
	var desc_ru := ["Сбалансированный корабль без особых модификаторов.", "Лёгкий корпус и паруса инерции дают преимущество в длительном движении.", "Тяжёлый бронированный корпус выдерживает больше попаданий.", "Усиленные орудия проводят цепную молнию по соседним врагам.", "Солнечная броня постепенно восстанавливает прочность.", "Призрачный след позволяет уклониться от попадания.", "Сверхбыстрый корабль-перехватчик.", "Мощный бронированный флагман.", "Сбалансированный корабль с защитным щитом.", "Корабль ледяных морей с замораживающим залпом.", "Редкий корабль сундуков, управляющий волнами (1%)."]
	var desc_en := ["A balanced ship without special modifiers.", "A light hull and momentum sails reward sustained movement.", "A heavy armored hull withstands more hits.", "Empowered cannons chain lightning to nearby enemies.", "Solar plating gradually repairs the hull.", "A ghost wake lets the ship evade an incoming hit.", "Ultra-fast interceptor vessel.", "Heavy armored flagship.", "Balanced explorer with protective ward.", "Arctic warship with freezing salvoes.", "Chest-exclusive ship commanding ocean waves (1%)."]
	var mechanics_ru := ["Обычные характеристики.", "До +18% скорости после разгона.", "+35% HP, +12% брони.", "+20% урона, цепная молния.", "Восстанавливает 8 HP каждые 12 сек.", "Уклонение раз в 16 сек.", "R: Увеличение скорости на 5 сек.", "R: Увеличение урона на 5 сек.", "R: Неуязвимость на 3 сек.", "R: Замедление и заморозка врагов на 4 сек.", "R: Мощная волна отбрасывает врагов."]
	var mechanics_en := ["Balanced base stats.", "Up to +18% momentum speed.", "+35% HP, +12% armor.", "+20% damage, chain lightning.", "Heals 8 HP every 12s.", "Evades 1 hit every 16s.", "R: Speed boost for 5s.", "R: Damage boost for 5s.", "R: Invulnerability for 3s.", "R: Slows & freezes enemies for 4s.", "R: Tidal wave knocks back enemies."]
	var stats := [
		{"speed":220,"hp":100,"damage":100},
		{"speed":220,"hp":90,"damage":100},
		{"speed":180,"hp":135,"damage":100},
		{"speed":220,"hp":100,"damage":120},
		{"speed":229,"hp":108,"damage":100},
		{"speed":238,"hp":92,"damage":108},
		{"speed":273,"hp":72,"damage":96},
		{"speed":194,"hp":96,"damage":112},
		{"speed":233,"hp":80,"damage":105},
		{"speed":229,"hp":84,"damage":108},
		{"speed":246,"hp":88,"damage":115}
	]
	for i in range(ids.size()):
		entries.append({"id":"ally_" + ids[i], "ship_id":ids[i], "name":names_en[i] if language == "en" else names_ru[i], "description":desc_en[i] if language == "en" else desc_ru[i], "mechanic":mechanics_en[i] if language == "en" else mechanics_ru[i], "hp":stats[i].hp, "damage":stats[i].damage, "speed":stats[i].speed, "texture":paths[i], "kind":"ally"})
	return entries

func _build_almanac_fleet_page(left: VBoxContainer, right: VBoxContainer) -> void:
	var enemies := almanac_fleet_side == "enemy"
	var catalog := _almanac_enemy_catalog() if enemies else _almanac_ally_catalog()
	var side_title := _almanac_ui_text("ВРАЖЕСКИЙ ФЛОТ", "ENEMY FLEET") if enemies else _almanac_ui_text("СОЮЗНЫЕ КОРАБЛИ", "ALLIED FLEET")
	_add_almanac_section_title(left, side_title)
	var category_row := HBoxContainer.new()
	category_row.add_child(_create_almanac_button(_almanac_ui_text("ВРАГИ", "ENEMIES"), Callable(self, "_set_almanac_fleet_side").bind("enemy"), enemies, 115.0))
	category_row.add_child(_create_almanac_button(_almanac_ui_text("СОЮЗНИКИ", "ALLIES"), Callable(self, "_set_almanac_fleet_side").bind("ally"), not enemies, 125.0))
	left.add_child(category_row)

	var page_size := 5
	var page_count := maxi(1, int(ceil(float(catalog.size()) / float(page_size))))
	almanac_page = clampi(almanac_page, 0, page_count - 1)
	var list_scroll := _create_touch_scroll()
	list_scroll.custom_minimum_size = Vector2(0.0, 180.0)
	list_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	list_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	list_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	left.add_child(list_scroll)
	var list_box := VBoxContainer.new()
	list_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list_box.add_theme_constant_override("separation", 5)
	list_scroll.add_child(list_box)

	var first := almanac_page * page_size
	var has_selected_entry := false
	for candidate in catalog:
		if str(candidate.get("id", "")) == almanac_selected_ship_id:
			has_selected_entry = true
			break
	if not has_selected_entry and first < catalog.size():
		almanac_selected_ship_id = str(catalog[first].get("id", ""))
	var last := mini(first + page_size, catalog.size())
	for index in range(first, last):
		var entry: Dictionary = catalog[index]
		var is_discovered := true
		if enemies:
			is_discovered = found_new_ships.has(str(entry.type))
		var marker := "✦" if is_discovered else "◇"
		var display_number := int(entry.get("type", index)) + 1
		if not enemies:
			display_number = index + 1
		var label_text := "%s  %02d  %s" % [marker, display_number, str(entry.get("name", ""))]
		var selected := almanac_selected_ship_id == str(entry.id)
		var item_button := _create_almanac_button(label_text, Callable(self, "_select_almanac_ship").bind(str(entry.id)), selected, 260.0)
		item_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		item_button.custom_minimum_size = Vector2(260.0, 50.0)
		var portrait_path := str(entry.get("texture", ""))
		var portrait_tex: Texture2D = ALMANAC_SHIP_TEXTURES.get(portrait_path, null) as Texture2D
		if portrait_tex == null and ResourceLoader.exists(portrait_path):
			portrait_tex = load(portrait_path) as Texture2D
		if portrait_tex != null:
			item_button.icon = portrait_tex
			item_button.add_theme_constant_override("icon_max_width", 42)
			item_button.expand_icon = true
			item_button.icon_alignment = HORIZONTAL_ALIGNMENT_LEFT
			item_button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		list_box.add_child(item_button)

	var page_nav := HBoxContainer.new()
	page_nav.alignment = BoxContainer.ALIGNMENT_CENTER
	page_nav.add_child(_create_almanac_button("◀", Callable(self, "_change_almanac_page").bind(-1), false, 55.0))
	page_nav.add_child(_create_almanac_label(("%d / %d" % [almanac_page + 1, page_count]), 14, Color("#603c1e"), true))
	page_nav.add_child(_create_almanac_button("▶", Callable(self, "_change_almanac_page").bind(1), false, 55.0))
	left.add_child(page_nav)

	var selected_entry: Dictionary = {}
	for item in catalog:
		if str(item.id) == almanac_selected_ship_id:
			selected_entry = item
			break
	if selected_entry.is_empty() and first < catalog.size():
		selected_entry = catalog[first]
	if not selected_entry.is_empty():
		_build_almanac_ship_detail(right, selected_entry, enemies)

func _build_almanac_ship_detail(right: VBoxContainer, data: Dictionary, enemy_entry: bool) -> void:
	var detail_scroll := _create_touch_scroll()
	detail_scroll.custom_minimum_size = Vector2(0.0, 220.0)
	detail_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	detail_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	detail_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	right.add_child(detail_scroll)
	var detail_content := VBoxContainer.new()
	detail_content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	detail_content.size_flags_stretch_ratio = 1.0
	detail_content.add_theme_constant_override("separation", 7)
	detail_scroll.add_child(detail_content)

	var name_label := _create_almanac_label(str(data.name), 23, Color("#553317"), true)
	detail_content.add_child(name_label)
	var category := _create_almanac_label(_almanac_ui_text("ЗАПИСЬ БОРТОВОГО АЛЬМАНАХА", "CAPTAIN'S LOG ENTRY"), 11, Color("#987044"), true)
	detail_content.add_child(category)

	var image_frame := PanelContainer.new()
	image_frame.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var image_style := StyleBoxFlat.new()
	image_style.bg_color = Color("#c8ad79")
	image_style.border_color = Color("#96703f")
	image_style.set_border_width_all(2)
	image_style.set_corner_radius_all(8)
	image_style.content_margin_left = 8.0
	image_style.content_margin_right = 8.0
	image_style.content_margin_top = 6.0
	image_style.content_margin_bottom = 6.0
	image_frame.add_theme_stylebox_override("panel", image_style)
	detail_content.add_child(image_frame)
	var image := TextureRect.new()
	image.custom_minimum_size = Vector2(0.0, 170.0)
	image.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	var detail_tex_path := str(data.get("texture", ""))
	var detail_tex: Texture2D = ALMANAC_SHIP_TEXTURES.get(detail_tex_path, null) as Texture2D
	if detail_tex == null and ResourceLoader.exists(detail_tex_path):
		detail_tex = load(detail_tex_path) as Texture2D
	image.texture = detail_tex
	image_frame.add_child(image)

	# Use a horizontal row with a guaranteed minimum width per stat card.
	# GridContainer could shrink each column to a few pixels on narrow windows,
	# forcing captions such as ПРОЧНОСТЬ to wrap one character per line.
	var stats_row := HBoxContainer.new()
	stats_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	stats_row.add_theme_constant_override("separation", 7)
	stats_row.alignment = BoxContainer.ALIGNMENT_CENTER
	detail_content.add_child(stats_row)
	_add_almanac_stat(stats_row, _almanac_ui_text("ПРОЧНОСТЬ", "HULL"), str(data.hp))
	_add_almanac_stat(stats_row, _almanac_ui_text("УРОН", "DAMAGE"), str(data.damage))
	_add_almanac_stat(stats_row, _almanac_ui_text("СКОРОСТЬ", "SPEED"), str(data.speed))

	if enemy_entry:
		var wave_text := _almanac_ui_text("ПОЯВЛЯЕТСЯ С ВОЛНЫ: %d", "FIRST APPEARS ON WAVE: %d") % int(data.get("first_wave", 1))
		var wave_label := _create_almanac_label(wave_text, 14, Color("#75491f"), true)
		detail_content.add_child(wave_label)

	_add_almanac_section_title(detail_content, _almanac_ui_text("ОПИСАНИЕ", "DESCRIPTION"))
	var description := _create_almanac_label(str(data.description), 14, Color("#3b2b1a"))
	description.size_flags_vertical = Control.SIZE_EXPAND_FILL
	detail_content.add_child(description)
	_add_almanac_section_title(detail_content, _almanac_ui_text("УНИКАЛЬНАЯ МЕХАНИКА", "SPECIAL MECHANIC"))
	var mechanic := _create_almanac_label(str(data.mechanic), 14, Color("#573b1f"))
	mechanic.size_flags_vertical = Control.SIZE_EXPAND_FILL
	detail_content.add_child(mechanic)

	if enemy_entry:
		var discovered := found_new_ships.has(str(data.type))
		var stamp := _create_almanac_label(_almanac_ui_text("ОБНАРУЖЕН В БОЮ", "ENCOUNTERED") if discovered else _almanac_ui_text("ЕЩЁ НЕ ПОТОПЛЕН", "NOT DEFEATED YET"), 13, Color("#26734c") if discovered else Color("#9a452e"), true)
		detail_content.add_child(stamp)
	else:
		detail_content.add_child(_create_almanac_label(_almanac_ui_text("СОЮЗНЫЙ КОРАБЛЬ", "ALLIED PLAYER SHIP"), 13, Color("#26734c"), true))

func _add_almanac_stat(parent: HBoxContainer, caption: String, value: String) -> void:
	var panel := PanelContainer.new()
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	# Three cards must remain wide enough for a single-line caption, even when
	# the book is shown in a smaller game window.
	panel.custom_minimum_size = Vector2(76.0, 58.0)
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#d4bd8c")
	style.border_color = Color("#a18352")
	style.set_border_width_all(1)
	style.set_corner_radius_all(5)
	style.content_margin_left = 5.0
	style.content_margin_right = 5.0
	style.content_margin_top = 4.0
	style.content_margin_bottom = 4.0
	panel.add_theme_stylebox_override("panel", style)
	parent.add_child(panel)
	var box := VBoxContainer.new()
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	box.add_theme_constant_override("separation", 1)
	panel.add_child(box)
	var caption_label := _create_almanac_label(caption, 9, Color("#78552d"), true)
	caption_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	caption_label.clip_text = true
	caption_label.tooltip_text = caption
	box.add_child(caption_label)
	var value_label := _create_almanac_label(value, 17, Color("#3d2814"), true)
	value_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	box.add_child(value_label)

func _build_almanac_boost_pages(left: VBoxContainer, right: VBoxContainer) -> void:
	_add_almanac_section_title(left, _almanac_ui_text("ОБЫЧНЫЕ УСИЛЕНИЯ", "REGULAR BOOSTS"))
	var regular := ["wind", "magnet", "lucky", "chest_speed", "double_cannon", "big_shells", "double_coins", "powerful_core", "protective_hull", "rapid_reload", "ricochet_core", "invincibility"]
	var regular_scroll := _create_touch_scroll()
	regular_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	regular_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	left.add_child(regular_scroll)
	var regular_box := VBoxContainer.new()
	regular_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	regular_box.add_theme_constant_override("separation", 8)
	regular_scroll.add_child(regular_box)
	for key in regular:
		_add_almanac_boost_entry(regular_box, key, _powerup_almanac_name(key), _powerup_almanac_description(key), Color("#347344"))

	_add_almanac_section_title(right, _almanac_ui_text("АНТИУСИЛЕНИЯ", "HINDRANCES"))
	var anti_scroll := _create_touch_scroll()
	anti_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	anti_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	right.add_child(anti_scroll)
	var anti_box := VBoxContainer.new()
	anti_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	anti_box.add_theme_constant_override("separation", 10)
	anti_scroll.add_child(anti_box)
	for key in ["anti_anchor", "anti_headwind", "anti_fog", "anti_reload_curse"]:
		var heading := _t(key)
		var detail := _anti_almanac_description(key)
		_add_almanac_boost_entry(anti_box, key, heading, detail, Color("#9a4935"))
	var note := _create_almanac_label(_almanac_ui_text("Листай книгу кнопками сверху, чтобы вернуться к флоту.", "Use the top tab to return to the fleet."), 13, Color("#72512f"))
	right.add_child(note)

func _add_almanac_boost_entry(parent: VBoxContainer, key: String, heading: String, detail: String, accent: Color) -> void:
	var card := PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#d8c397")
	style.border_color = accent
	style.set_border_width_all(1)
	style.set_corner_radius_all(6)
	style.content_margin_left = 7.0
	style.content_margin_right = 7.0
	style.content_margin_top = 7.0
	style.content_margin_bottom = 7.0
	card.add_theme_stylebox_override("panel", style)
	parent.add_child(card)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 9)
	card.add_child(row)
	var icon := TextureRect.new()
	icon.custom_minimum_size = Vector2(58.0, 58.0)
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	var icon_path := _powerup_almanac_texture_path(key)
	if ResourceLoader.exists(icon_path):
		icon.texture = load(icon_path) as Texture2D
	row.add_child(icon)
	var text_box := VBoxContainer.new()
	text_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	text_box.add_theme_constant_override("separation", 2)
	row.add_child(text_box)
	text_box.add_child(_create_almanac_label(heading, 15, accent, true))
	text_box.add_child(_create_almanac_label(detail, 12, Color("#49351f")))

func _powerup_almanac_texture_path(key: String) -> String:
	var paths := {
		"wind":"res://textures/powerup_wind.png", "magnet":"res://textures/powerup_magnet.png", "lucky":"res://textures/powerup_lucky.png",
		"chest_speed":"res://textures/treasure_chest.png", "double_cannon":"res://textures/powerup_double_cannon.png", "big_shells":"res://textures/powerup_big_shells.png",
		"double_coins":"res://textures/powerup_double_coins.png", "powerful_core":"res://textures/powerup_powerful_core.png", "protective_hull":"res://textures/powerup_protective_hull.png",
		"rapid_reload":"res://textures/powerup_rapid_reload.png", "ricochet_core":"res://textures/powerup_ricochet_core.png", "invincibility":"res://textures/powerup_invincibility.png",
		"anti_anchor":"res://textures/anti_anchor.png", "anti_headwind":"res://textures/anti_headwind.png", "anti_fog":"res://textures/anti_fog.png", "anti_reload_curse":"res://textures/anti_reload_curse.png"
	}
	return str(paths.get(key, ""))

func _set_almanac_tab(tab: String) -> void:
	almanac_tab = "boosts" if tab == "boosts" else "ships"
	_show_ship_almanac()

func _set_almanac_fleet_side(side: String) -> void:
	almanac_fleet_side = "ally" if side == "ally" else "enemy"
	almanac_page = 0
	almanac_selected_ship_id = "ally_standard" if almanac_fleet_side == "ally" else "enemy_0"
	_show_ship_almanac()

func _change_almanac_page(direction: int) -> void:
	var catalog := _almanac_enemy_catalog() if almanac_fleet_side == "enemy" else _almanac_ally_catalog()
	var page_count := maxi(1, int(ceil(float(catalog.size()) / 5.0)))
	almanac_page = clampi(almanac_page + direction, 0, page_count - 1)
	var first_index := almanac_page * 5
	if first_index < catalog.size():
		almanac_selected_ship_id = str(catalog[first_index].get("id", ""))
	_show_ship_almanac()

func _select_almanac_ship(ship_id: String) -> void:
	almanac_selected_ship_id = ship_id
	var current_page := 0
	var catalog := _almanac_enemy_catalog() if almanac_fleet_side == "enemy" else _almanac_ally_catalog()
	for index in range(catalog.size()):
		if str(catalog[index].id) == ship_id:
			current_page = int(index / 5)
			break
	almanac_page = current_page
	_show_ship_almanac()

func _powerup_almanac_name(key: String) -> String:
	var names := {"powerful_core":"boost_core", "protective_hull":"boost_shield", "rapid_reload":"boost_reload", "chest_speed":"boost_chest", "ricochet_core":"boost_ricochet"}
	return _t(str(names.get(key, "boost_" + key)))

func _powerup_almanac_description(key: String) -> String:
	var descriptions := {
		"wind":"Увеличивает скорость движения.", "magnet":"Притягивает ближайшие сокровища.", "lucky":"Повышает награду за добычу.",
		"chest_speed":"Ускоряет открытие сундуков.", "double_cannon":"Позволяет стрелять двумя ядрами.", "big_shells":"Увеличивает размер и силу ядер.",
		"double_coins":"Удваивает получаемые монеты.", "powerful_core":"Усиливает урон пушек.", "protective_hull":"Временно снижает входящий урон.",
		"rapid_reload":"Ускоряет перезарядку пушек.", "ricochet_core":"Постоянное усиление на текущий заплыв: ядро после попадания отскакивает к ближайшему противнику. До 3 рикошетов; каждый следующий наносит 60% предыдущего урона.",
		"invincibility":"Временно защищает от урона."
	}
	if language == "en":
		var english := {
			"wind":"Increases sailing speed.", "magnet":"Pulls nearby treasure toward you.", "lucky":"Improves treasure rewards.", "chest_speed":"Speeds up opening chests.",
			"double_cannon":"Fires two cannonballs per volley.", "big_shells":"Increases cannonball size and power.", "double_coins":"Doubles coins earned.",
			"powerful_core":"Increases cannon damage.", "protective_hull":"Temporarily reduces incoming damage.", "rapid_reload":"Reduces cannon reload time.",
			"ricochet_core":"Permanent for the current run: each hit sends the shell toward the nearest enemy. Up to 3 ricochets; each deals 60% of the previous hit.",
			"invincibility":"Temporarily prevents damage."
		}
		return str(english.get(key, "Positive effect."))
	return str(descriptions.get(key, "Положительное усиление."))

func _anti_almanac_description(key: String) -> String:
	var descriptions := {
		"anti_anchor":"Снижает скорость корабля.",
		"anti_headwind":"Встречный ветер мешает движению.",
		"anti_fog":"Туман ухудшает видимость.",
		"anti_reload_curse":"Длится 8 секунд: время перезарядки пушек увеличивается на 70%."
	}
	if language == "en":
		var english := {
			"anti_anchor":"Reduces ship movement speed.",
			"anti_headwind":"Headwind slows your sailing.",
			"anti_fog":"Sea fog reduces visibility.",
			"anti_reload_curse":"Lasts 8 seconds: cannon reload time is increased by 70%."
		}
		return str(english.get(key, "Temporary hindrance."))
	return str(descriptions.get(key, "Временное негативное воздействие."))

func _select_ship(ship_id: String) -> void:
	if not SHIP_ORDER.has(ship_id) or not owned_ships.has(ship_id):
		return
	selected_ship_id = ship_id
	_save_progress()
	_show_shipyard()

func _ship_display_name(ship_id: String) -> String:
	return _t("ship_" + ship_id)

func _ship_display_desc(ship_id: String) -> String:
	return _t("ship_" + ship_id + "_desc")

func _purchase_ship(ship_id: String) -> void:
	if not SHIP_ORDER.has(ship_id) or owned_ships.has(ship_id):
		_show_shipyard()
		return
	var cost := int(SHIP_PRICES.get(ship_id, 999999))
	if cost < 0:
		_show_shipyard()
		return
	if coins < cost:
		_add_info_line(_t("not_enough"), Color("#ff9c8e"))
		return
	coins -= cost
	owned_ships.append(ship_id)
	selected_ship_id = ship_id
	_save_progress()
	_show_shipyard()

func _purchase_upgrade(key: String) -> void:
	if not UPGRADE_KEYS.has(key):
		return
	var level := int(upgrade_levels.get(key, 0))
	if level >= 5:
		_show_shipyard()
		return
	var cost := _upgrade_cost(key)
	if coins < cost:
		_add_info_line(_t("not_enough"), Color("#ff9c8e"))
		return
	coins -= cost
	upgrade_levels[key] = level + 1
	_check_collection_achievements()
	_save_progress()
	_show_shipyard()

func _show_statistics() -> void:
	UI036.show_full_statistics(self)

func _legacy_show_statistics() -> void:
	_clear_menu()
	_make_title(_t("stats"))
	var hours := int(total_playtime / 3600.0)
	var minutes := int(fmod(total_playtime, 3600.0) / 60.0)
	_add_info_line("%s: %d" % [_t("coins"), coins], Color("#ffe0a0"))
	_add_info_line("%s: %d" % [_t("runs"), total_runs])
	_add_info_line("%s: %d" % [_t("total_kills"), total_kills])
	_add_info_line("%s: %d" % [_t("total_chests"), total_chests])
	_add_info_line("%s: %d" % [_t("chests_opened"), reward_chests_opened])
	_add_info_line("%s: %d" % [_t("kraken_trophies"), kraken_trophy_count])
	_add_info_line("%s: %02d:%02d" % [_t("playtime"), hours, minutes])
	_add_info_line("%s: %d" % [_t("best_wave"), best_wave], Color("#ffe0a0"))
	_add_info_line("%s: %d" % [_t("best_kills"), best_run_kills])
	var last_run_text := _t("last_run") % [last_run_wave, last_run_kills, last_run_chests, last_run_coins]
	_add_info_line(last_run_text, Color("#d9e9e5"))
	_add_menu_button(_t("back"), _show_main_menu)

func _finish_run() -> void:
	if run_finished:
		return
	run_finished = true
	total_runs += 1
	total_playtime += run_time
	ship_playtime_seconds[selected_ship_id] = float(ship_playtime_seconds.get(selected_ship_id, 0.0)) + run_time
	if story_mission_complete or (not is_instance_valid(player) == false and player_hp > 0.0):
		total_wins += 1
	else:
		total_losses += 1
	best_wave = maxi(best_wave, voyage)
	_check_wave_achievements()
	best_run_kills = maxi(best_run_kills, run_kills)
	last_run_wave = voyage
	last_run_kills = run_kills
	last_run_chests = run_chests
	last_run_coins = run_earned_coins
	coins += run_earned_coins
	_save_progress()

func _trigger_sea_event() -> void:
	if is_instance_valid(whirlpool_node):
		whirlpool_node.queue_free()
	whirlpool_node = null
	if is_instance_valid(golden_barrel_node):
		golden_barrel_node.queue_free()
	golden_barrel_node = null
	# Rare Golden Barrel (~12% chance) or one of the 6 sea events
	var event_index := 6 if randf() < 0.12 else randi_range(0, 5)
	match event_index:
		0:
			active_event = "storm"
			event_remaining = 20.0
			storm_direction = Vector2.RIGHT.rotated(randf_range(0.0, TAU)).normalized()
			storm_next_strike = 0.65
			storm_warning_remaining = 0.0
			storm_target_type = ""
			storm_target_enemy = null
			lightning_flash_remaining = 0.0
			event_label.text = _t("event_storm")
			_mark_event_seen("storm")
		1:
			active_event = "ghost"
			event_remaining = 15.0
			event_label.text = _t("event_ghost")
			_mark_event_seen("ghost")
			_spawn_enemy_of_type(5)
		2:
			active_event = "wreck"
			event_remaining = 8.0
			event_label.text = _t("event_wreck")
			_mark_event_seen("wreck")
			var wreck_position := player.global_position + Vector2(210.0, -125.0)
			wreck_position.x = clampf(wreck_position.x, 90.0, 2790.0)
			wreck_position.y = clampf(wreck_position.y, 90.0, 1530.0)
			_create_wreck(wreck_position)
			for offset in [Vector2(-35, 0), Vector2(0, 24), Vector2(35, 0)]:
				_spawn_treasure_at(wreck_position + offset)
		3:
			active_event = "trader"
			event_remaining = 22.0
			merchant_used = false
			merchant_traded_peers.clear()
			event_label.text = _t("event_trader")
			_mark_event_seen("trader")
			merchant_ref = MerchantScript.new()
			merchant_ref.position = player.global_position + Vector2(260.0, 150.0)
			merchant_ref.position.x = clampf(merchant_ref.position.x, 100.0, 2780.0)
			merchant_ref.position.y = clampf(merchant_ref.position.y, 100.0, 1520.0)
			merchant_ref.z_index = 8
			game_layer.add_child(merchant_ref)
		4:
			active_event = "whirlpool"
			event_remaining = 18.0
			whirlpool_damage_cd = 0.0
			event_label.text = _chapter2_text("СОБЫТИЕ: МОРСКОЙ ВОДОВОРОТ", "EVENT: WHIRLPOOL", "ОҚИҒА: ТЕҢІЗ ИІРІМІ")
			_mark_event_seen("whirlpool")
			var wp_pos := _find_open_sea_point(260.0, 420.0)
			whirlpool_node = WhirlpoolEventScript.new()
			whirlpool_node.position = wp_pos
			game_layer.add_child(whirlpool_node)
		5:
			active_event = "fog"
			event_remaining = 18.0
			event_label.text = _chapter2_text("СОБЫТИЕ: ГУСТОЙ ТУМАН", "EVENT: DENSE FOG", "ОҚИҒА: ҚОЮ ТҰМАН")
			_mark_event_seen("fog")
		6:
			active_event = "golden_barrel"
			event_remaining = 25.0
			event_label.text = _chapter2_text("РЕДКОЕ СОБЫТИЕ: ЗОЛОТАЯ БОЧКА!", "RARE EVENT: GOLDEN BARREL!", "СИРЕК ОҚИҒА: АЛТЫН БӨШКЕ!")
			_mark_event_seen("golden_barrel")
			var gb_pos := _find_open_sea_point(240.0, 460.0)
			golden_barrel_node = GoldenBarrelScript.new()
			golden_barrel_node.position = gb_pos
			game_layer.add_child(golden_barrel_node)
			_show_notification(_chapter2_text("В открытом море замечена Золотая бочка!", "A Golden Barrel appeared in the open sea!", "Ашық теңізде Алтын бөшке пайда болды!"))
	sea_event_timer = randf_range(42.0, 60.0)
	if is_instance_valid(event_label):
		event_label.visible = true

func _find_open_sea_point(min_dist: float, max_dist: float) -> Vector2:
	var origin := player.global_position if is_instance_valid(player) else Vector2(1440.0, 810.0)
	for _attempt in range(18):
		var ang := randf_range(0.0, TAU)
		var dist := randf_range(min_dist, max_dist)
		var p := Vector2(clampf(origin.x + cos(ang) * dist, 220.0, 2660.0), clampf(origin.y + sin(ang) * dist, 200.0, 1420.0))
		var blocked := false
		for isl in island_data:
			if p.distance_to(isl["position"]) < float(isl["radius"]) + 110.0:
				blocked = true
				break
		if not blocked:
			return p
	return Vector2(clampf(origin.x + 260.0, 220.0, 2660.0), clampf(origin.y, 200.0, 1420.0))

func _process_new_sea_events(delta: float) -> void:
	if whirlpool_damage_cd > 0.0:
		whirlpool_damage_cd = maxf(0.0, whirlpool_damage_cd - delta)
	var active_wp: Node2D = whirlpool_node if is_instance_valid(whirlpool_node) else (network_event_visual if is_instance_valid(network_event_visual) and network_event_visual_type == "whirlpool" else null)
	if is_instance_valid(active_wp) and is_instance_valid(player):
		var wp_pos := active_wp.global_position
		var wp_rad := float(active_wp.get("radius"))
		var to_center := wp_pos - player.global_position
		var dist := to_center.length()
		if dist > 4.0 and dist < wp_rad:
			var strength := clampf(1.0 - dist / wp_rad, 0.08, 1.0)
			var pull_dir := to_center / dist
			var swirl_dir := Vector2(-pull_dir.y, pull_dir.x)
			var force := (pull_dir * 92.0 + swirl_dir * 128.0) * strength * delta
			player.global_position.x = clampf(player.global_position.x + force.x, 55.0, 2825.0)
			player.global_position.y = clampf(player.global_position.y + force.y, 55.0, 1565.0)
			if dist < 44.0 and whirlpool_damage_cd <= 0.0:
				whirlpool_damage_cd = 0.65
				if player.has_method("take_damage"):
					player.take_damage(4.0)
		if not network_mode_enabled or network_is_server:
			for enemy in get_tree().get_nodes_in_group("enemy_ships"):
				if not is_instance_valid(enemy):
					continue
				var e_to: Vector2 = wp_pos - enemy.global_position
				var e_dist: float = e_to.length()
				if e_dist > 6.0 and e_dist < wp_rad:
					var e_str: float = clampf(1.0 - e_dist / wp_rad, 0.05, 0.9)
					var e_pull: Vector2 = e_to / e_dist
					var e_swirl: Vector2 = Vector2(-e_pull.y, e_pull.x)
					enemy.global_position += (e_pull * 65.0 + e_swirl * 95.0) * e_str * delta
	if not network_mode_enabled or network_is_server:
		if is_instance_valid(golden_barrel_node) and not bool(golden_barrel_node.get("collected")):
			var collector_hit := is_instance_valid(player) and player.global_position.distance_to(golden_barrel_node.global_position) <= 64.0
			if not collector_hit and network_mode_enabled:
				for remote_ship in _get_all_remote_ships():
					if is_instance_valid(remote_ship) and remote_ship.global_position.distance_to(golden_barrel_node.global_position) <= 64.0:
						collector_hit = true
						break
			if collector_hit:
				var gpos := golden_barrel_node.global_position
				golden_barrel_node.set("collected", true)
				golden_barrel_node.queue_free()
				golden_barrel_node = null
				_grant_golden_barrel_reward(gpos)
				if network_mode_enabled:
					rpc("_rpc_golden_barrel_collected", gpos)
				_end_sea_event()
	elif is_instance_valid(network_event_visual) and network_event_visual_type == "golden_barrel" and not bool(network_event_visual.get("collected")) and is_instance_valid(player):
		if player.global_position.distance_to(network_event_visual.global_position) <= 64.0:
			network_event_visual.set("collected", true)
			rpc_id(1, "_rpc_request_golden_barrel_pickup")

func _grant_golden_barrel_reward(gpos: Vector2) -> void:
	run_earned_coins += 225
	bonus_chests += 1
	if is_instance_valid(player):
		var max_hp := float(player.get("max_hp"))
		player.set("hp", minf(max_hp, float(player.get("hp")) + 25.0))
		player_hp = float(player.get("hp"))
	var fx := SeaEffectScript.new()
	fx.effect_type = "explosion"
	fx.effect_color = Color("#ffd84d")
	fx.effect_scale = 1.25
	fx.position = gpos
	game_layer.add_child(fx)
	_play_sfx("res://audio/pickup.ogg", -4.0)
	_show_notification(_chapter2_text(
		"ЗОЛОТАЯ БОЧКА НАЙДЕНА! +225 МОНЕТ • +1 СУНДУК БОССА • +25 HP",
		"GOLDEN BARREL FOUND! +225 COINS • +1 BOSS CHEST • +25 HP",
		"АЛТЫН БӨШКЕ ТАБЫЛДЫ! +225 ТИЫН • +1 БОСС САНДЫҒЫ • +25 HP"
	))
	_save_progress()
	_update_hud()

@rpc("any_peer", "call_remote", "reliable")
func _rpc_request_golden_barrel_pickup() -> void:
	if not network_mode_enabled or not network_is_server or not game_active:
		return
	if not is_instance_valid(golden_barrel_node) or bool(golden_barrel_node.get("collected")):
		return
	var sender_id := multiplayer.get_remote_sender_id()
	var guest_ship := _get_valid_remote_ship(sender_id)
	if sender_id <= 1 or not is_instance_valid(guest_ship):
		return
	if guest_ship.global_position.distance_to(golden_barrel_node.global_position) > 90.0:
		return
	var gpos := golden_barrel_node.global_position
	golden_barrel_node.set("collected", true)
	golden_barrel_node.queue_free()
	golden_barrel_node = null
	_grant_golden_barrel_reward(gpos)
	rpc("_rpc_golden_barrel_collected", gpos)
	_end_sea_event()

@rpc("authority", "call_remote", "reliable")
func _rpc_golden_barrel_collected(gpos: Vector2) -> void:
	if network_mode_enabled and not network_is_server and game_active:
		if is_instance_valid(network_event_visual) and network_event_visual_type == "golden_barrel":
			network_event_visual.set("collected", true)
			network_event_visual.queue_free()
			network_event_visual = null
			network_event_visual_type = ""
		_grant_golden_barrel_reward(gpos)

func _update_storm(delta: float) -> void:
	lightning_flash_remaining = maxf(0.0, lightning_flash_remaining - delta)
	if storm_warning_remaining > 0.0:
		storm_warning_remaining -= delta
		if storm_warning_remaining <= 0.0:
			_execute_storm_strike()
			storm_next_strike = randf_range(2.3, 3.1)
			if is_instance_valid(event_label):
				event_label.text = _t("event_storm")
		return
	storm_next_strike -= delta
	if storm_next_strike <= 0.0:
		_prepare_storm_strike()

func _prepare_storm_strike() -> void:
	# Each category is selected independently for a storm strike.
	var category := randi_range(0, 3)
	storm_target_enemy = null
	if category == 0 and is_instance_valid(player):
		storm_target_type = "player"
		storm_target_position = player.global_position
	elif category == 1 and network_mode_enabled and network_is_server and not _get_all_remote_ships().is_empty():
		var storm_ship := _get_nearest_remote_ship(player.global_position)
		storm_target_type = "remote_player"
		storm_target_position = storm_ship.global_position if is_instance_valid(storm_ship) else player.global_position
	elif category == 2:
		var enemies := get_tree().get_nodes_in_group("enemy_ships")
		if not enemies.is_empty():
			storm_target_type = "enemy"
			storm_target_enemy = enemies[randi_range(0, enemies.size() - 1)] as Node2D
			storm_target_position = storm_target_enemy.global_position
		else:
			storm_target_type = "water"
			storm_target_position = Vector2(randf_range(100.0, 2780.0), randf_range(100.0, 1520.0))
	else:
		storm_target_type = "water"
		storm_target_position = Vector2(randf_range(100.0, 2780.0), randf_range(100.0, 1520.0))
	storm_warning_remaining = 1.15
	if is_instance_valid(event_label):
		event_label.text = _t("event_storm") + " — " + _t("storm_warning")

func _execute_storm_strike() -> void:
	lightning_flash_position = storm_target_position
	lightning_flash_remaining = 0.22
	if network_mode_enabled and network_is_server and network_peer_connected:
		rpc("_rpc_show_storm_lightning", lightning_flash_position)
	if storm_target_type == "remote_player":
		var struck_ship := _get_nearest_remote_ship(storm_target_position)
		if is_instance_valid(struck_ship) and struck_ship.global_position.distance_to(storm_target_position) <= 52.0:
			var struck_peer := _get_peer_id_for_ship(struck_ship)
			if struck_peer > 1:
				_on_remote_player_damage_requested(999.0, struck_peer)
	elif storm_target_type == "player" and is_instance_valid(player):
		if player.global_position.distance_to(storm_target_position) <= 52.0 and not active_powerups.has("invincibility"):
			# Lightning is lethal unless the temporary invincibility boost is active.
			player.set("hp", 0.0)
			player_hp = 0.0
	elif storm_target_type == "enemy" and is_instance_valid(storm_target_enemy):
		if storm_target_enemy.global_position.distance_to(storm_target_position) <= 58.0:
			if storm_target_enemy.has_method("take_hit"):
				storm_target_enemy.take_hit(99999.0)
			else:
				storm_target_enemy.queue_free()
	storm_target_type = ""
	storm_target_enemy = null

@rpc("authority", "call_remote", "reliable")
func _rpc_show_storm_lightning(strike_position: Vector2) -> void:
	if network_mode_enabled and not network_is_server and game_active:
		lightning_flash_position = strike_position
		lightning_flash_remaining = 0.22
		queue_redraw()

func _mark_event_seen(key: String) -> void:
	seen_events[key] = true
	_save_progress()
	if seen_events.size() >= 4:
		_unlock("sea_events", _t("sea_events").to_upper())

func _end_sea_event() -> void:
	if is_instance_valid(merchant_ref):
		merchant_ref.queue_free()
	merchant_ref = null
	if is_instance_valid(whirlpool_node):
		whirlpool_node.call("start_closing")
	whirlpool_node = null
	if is_instance_valid(golden_barrel_node):
		golden_barrel_node.queue_free()
	golden_barrel_node = null
	active_event = ""
	storm_direction = Vector2.ZERO
	storm_next_strike = 0.0
	storm_warning_remaining = 0.0
	storm_target_type = ""
	storm_target_enemy = null
	lightning_flash_remaining = 0.0
	if is_instance_valid(event_label):
		event_label.visible = false
	if is_instance_valid(treasure_hint):
		treasure_hint.visible = false

func _spawn_enemy_of_type(kind: int) -> void:
	if kind >= 10 and voyage < 20:
		return
	if not is_instance_valid(player):
		return
	var edge := randi_range(0, 3)
	var pos := Vector2.ZERO
	match edge:
		0: pos = Vector2(randf_range(100.0, 2780.0), 55.0)
		1: pos = Vector2(randf_range(100.0, 2780.0), 1565.0)
		2: pos = Vector2(55.0, randf_range(100.0, 1520.0))
		_: pos = Vector2(2825.0, randf_range(100.0, 1520.0))
	var enemy = EnemyScript.new()
	enemy.position = pos
	enemy.setup(kind, player, voyage)
	enemy.network_id = next_network_enemy_id
	next_network_enemy_id += 1
	enemy.remote_target_ref = _get_nearest_remote_ship(enemy.global_position)
	enemy.hit_requested.connect(_on_enemy_hit_requested)
	enemy.projectile_fired.connect(_on_enemy_projectile_fired)
	enemy.storm_strike.connect(_on_enemy_storm_strike)
	enemy.mine_spawned.connect(_on_enemy_mine_spawned)
	enemy.slow_hit_requested.connect(_on_enemy_slow_hit_requested)
	enemy.hit_visual.connect(_on_enemy_hit_visual)
	enemy.z_index = 8
	enemy.killed.connect(_on_enemy_killed)
	game_layer.add_child(enemy)

func _create_wreck(wreck_position: Vector2) -> void:
	var wreck = WreckScript.new()
	wreck.position = wreck_position
	wreck.z_index = 3
	game_layer.add_child(wreck)
	wreck_ref = wreck

func _trade_with_merchant() -> void:
	var local_peer_id := multiplayer.get_unique_id() if network_mode_enabled and not network_is_server else 1
	var already_traded := bool(merchant_traded_peers.get(local_peer_id, false)) if network_mode_enabled else merchant_used
	if not is_instance_valid(player) or already_traded:
		return
	var active_merchant: Node2D = merchant_ref if is_instance_valid(merchant_ref) else network_event_visual
	if not is_instance_valid(active_merchant) or active_event != "trader":
		return
	if player.global_position.distance_to(active_merchant.global_position) > 135.0:
		return
	if network_mode_enabled and not network_is_server:
		if coins + run_earned_coins < 50:
			if is_instance_valid(treasure_hint):
				treasure_hint.text = _t("not_enough")
			return
		rpc_id(1, "_rpc_request_merchant_trade")
		return
	if coins + run_earned_coins < 50:
		if is_instance_valid(treasure_hint):
			treasure_hint.text = _t("not_enough")
		return
	_apply_merchant_trade_to_local_player()

func _apply_merchant_trade_to_local_player() -> void:
	var qm_discount := 1.0 - float(_crew_bonus_level("quartermaster")) * 0.06
	var remaining_cost := maxi(25, int(round(50.0 * qm_discount)))
	var from_bank := mini(coins, remaining_cost)
	coins -= from_bank
	remaining_cost -= from_bank
	run_earned_coins = maxi(0, run_earned_coins - remaining_cost)
	if network_mode_enabled and not network_is_server:
		network_guest_run_coins_spent += remaining_cost
	if network_mode_enabled:
		var local_peer_id := multiplayer.get_unique_id() if not network_is_server else 1
		merchant_traded_peers[local_peer_id] = true
	else:
		merchant_used = true
	if is_instance_valid(player):
		player.set("hp", minf(float(player.get("max_hp")), float(player.get("hp")) + 35.0))
		player_hp = float(player.get("hp"))
	if is_instance_valid(treasure_hint):
		treasure_hint.text = _t("trade_done")
		treasure_hint.visible = true
	if not network_mode_enabled:
		if is_instance_valid(merchant_ref):
			merchant_ref.queue_free()
		merchant_ref = null
	_save_progress()

@rpc("any_peer", "call_remote", "reliable")
func _rpc_request_merchant_trade() -> void:
	if not network_mode_enabled or not network_is_server or not game_active or active_event != "trader":
		return
	var sender_id := multiplayer.get_remote_sender_id()
	if bool(merchant_traded_peers.get(sender_id, false)):
		return
	var guest_ship := _get_valid_remote_ship(sender_id)
	var state: Dictionary = remote_players.get(sender_id, {})
	if sender_id <= 1 or not is_instance_valid(guest_ship) or not is_instance_valid(merchant_ref):
		return
	if guest_ship.global_position.distance_to(merchant_ref.global_position) > 135.0 or int(state.get("coins", 0)) < 50:
		return
	state["coins"] = maxi(0, int(state.get("coins", 0)) - 50)
	remote_players[sender_id] = state
	merchant_traded_peers[sender_id] = true
	_refresh_primary_remote_player()
	rpc_id(sender_id, "_rpc_merchant_trade_completed", true)

@rpc("authority", "call_remote", "reliable")
func _rpc_merchant_trade_completed(charge_guest: bool) -> void:
	if not network_mode_enabled or network_is_server or not game_active:
		return
	if charge_guest:
		_apply_merchant_trade_to_local_player()

func _show_achievements() -> void:
	_clear_menu()
	_make_title(_t("achievements"))
	var entries := ["first", "five", "ten", "sink_100", "sink_250", "sink_500", "sink_1000", "wave_1", "wave_5", "wave_10", "wave_25", "wave_50", "wave_100", "wave_250", "wave_500", "convoy_1", "convoy_3", "convoy_5", "convoy_10", "convoy_25", "max_ship_upgrades", "all_crew_collected", "story_first_mission", "story_chapter1_level10", "story_chapter1_complete", "first_powerup", "all_powerups", "secret_cove", "anti_first", "anti_all", "new_fleet", "sea_events", "kraken_slayer", "pvp_first_battle", "pvp_first_win", "pvp_10_wins", "pvp_25_kills", "hunt_first_boss", "hunt_3_bosses", "hunt_10_bosses", "hunt_abyssal_legend", "last_first_win", "last_3_wins", "last_10_wins", "last_25_wins"]
	var unlocked_count := 0
	for k in entries:
		if unlocked.has(k):
			unlocked_count += 1
	_add_info_line("%s: %d / %d   •   %s: %d" % [_t("achievements"), unlocked_count, entries.size(), _t("best_score"), high_score], Color("#ffe0a0"))
	for key in entries:
		var is_done := unlocked.has(key)
		var rarity := AchievementToastScript.get_rarity(key)
		var cols := AchievementToastScript.rarity_colors(rarity)
		var card := PanelContainer.new()
		var st := StyleBoxFlat.new()
		st.bg_color = cols["bg"] if is_done else Color(0.05, 0.08, 0.11, 0.85)
		st.border_color = cols["border"] if is_done else Color(0.24, 0.30, 0.36, 0.75)
		st.set_border_width_all(2 if (is_done and rarity != "special") else (3 if is_done else 1))
		st.set_corner_radius_all(8)
		st.content_margin_left = 10
		st.content_margin_right = 10
		st.content_margin_top = 7
		st.content_margin_bottom = 7
		card.add_theme_stylebox_override("panel", st)
		menu_content.add_child(card)
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 10)
		card.add_child(row)
		var icon_rect := TextureRect.new()
		icon_rect.texture = AchievementToastScript.get_icon_texture(key)
		icon_rect.custom_minimum_size = Vector2(46, 46)
		icon_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon_rect.modulate = Color.WHITE if is_done else Color(0.45, 0.48, 0.52, 0.7)
		row.add_child(icon_rect)
		var col := VBoxContainer.new()
		col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		col.add_theme_constant_override("separation", 2)
		row.add_child(col)
		var full_text := _t(key)
		var parts := full_text.split(" — ", false, 1)
		var title_part := parts[0] if parts.size() >= 1 else full_text
		var desc_part := parts[1] if parts.size() >= 2 else ""
		var top_lbl := Label.new()
		var status := _t("unlocked") if is_done else _t("locked")
		top_lbl.text = "%s  •  %s" % [title_part, status]
		top_lbl.add_theme_font_size_override("font_size", 14)
		top_lbl.add_theme_color_override("font_color", cols["title"] if is_done else Color("#8ea0ab"))
		top_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		col.add_child(top_lbl)
		if desc_part != "":
			var desc_lbl := Label.new()
			desc_lbl.text = desc_part
			desc_lbl.add_theme_font_size_override("font_size", 12)
			desc_lbl.add_theme_color_override("font_color", Color("#cde2ef") if is_done else Color("#6e7e88"))
			desc_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			col.add_child(desc_lbl)
	_add_menu_button(_t("back"), _show_main_menu)

func _show_settings() -> void:
	_clear_menu()
	_make_title(_t("settings"))
	_add_info_line(_t("language") + ": " + _t("language_name"), Color("#ffe0a0"))
	_add_language_button("ru", "russian", "🇷🇺")
	_add_language_button("kk", "kazakh", "🇰🇿")
	_add_language_button("en", "english", "🇬🇧")
	if not _is_mobile_platform():
		_add_info_line(_t("resolution"), Color("#ffe0a0"))
		var resolution_picker := OptionButton.new()
		resolution_picker.custom_minimum_size = Vector2(350, 46)
		resolution_picker.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		resolution_picker.add_theme_color_override("font_color", Color("#fff6dc"))
		resolution_picker.add_theme_stylebox_override("normal", _tex_button_style(BTN_TEX_NORMAL))
		resolution_picker.add_theme_stylebox_override("hover", _tex_button_style(BTN_TEX_HOVER))
		resolution_picker.add_theme_stylebox_override("pressed", _tex_button_style(BTN_TEX_PRESSED))
		for option in RESOLUTION_OPTIONS:
			resolution_picker.add_item(option.replace("x", " × "))
		var selected_resolution := RESOLUTION_OPTIONS.find(screen_resolution)
		resolution_picker.select(maxi(0, selected_resolution))
		resolution_picker.item_selected.connect(_on_resolution_selected)
		menu_content.add_child(resolution_picker)
		_add_info_line(_t("fps_limit"), Color("#ffe0a0"))
		fps_value_label = Label.new()
		fps_value_label.text = "%d FPS" % target_fps
		fps_value_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		fps_value_label.add_theme_font_size_override("font_size", 16)
		fps_value_label.add_theme_color_override("font_color", Color("#e8f4ff"))
		menu_content.add_child(fps_value_label)
		var fps_slider := HSlider.new()
		fps_slider.min_value = 30.0
		fps_slider.max_value = 2000.0
		fps_slider.step = 1.0
		fps_slider.value = float(target_fps)
		fps_slider.custom_minimum_size = Vector2(350, 28)
		fps_slider.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		fps_slider.value_changed.connect(_on_fps_slider_changed)
		fps_slider.drag_ended.connect(_on_fps_slider_drag_ended)
		menu_content.add_child(fps_slider)
	_add_info_line(_t("music") + ": " + (_t("on") if music_enabled else _t("off")))
	_add_menu_button(_t("music") + " — " + (_t("on") if music_enabled else _t("off")), _toggle_music)
	var mus_vol_title := "MUSIC VOLUME" if language == "en" else ("МУЗЫКА ДЫБЫСЫ" if language == "kk" else "ГРОМКОСТЬ МУЗЫКИ")
	_add_info_line(mus_vol_title, Color("#ffe0a0"))
	music_volume_label = Label.new()
	music_volume_label.text = "%d%%" % int(round(music_volume * 100.0))
	music_volume_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	music_volume_label.add_theme_font_size_override("font_size", 16)
	music_volume_label.add_theme_color_override("font_color", Color("#e8f4ff"))
	menu_content.add_child(music_volume_label)
	var mus_slider := HSlider.new()
	mus_slider.min_value = 0.0
	mus_slider.max_value = 1.0
	mus_slider.step = 0.05
	mus_slider.value = music_volume
	mus_slider.custom_minimum_size = Vector2(350, 28)
	mus_slider.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	mus_slider.value_changed.connect(_on_music_volume_changed)
	mus_slider.drag_ended.connect(_on_audio_volume_drag_ended)
	menu_content.add_child(mus_slider)
	_add_info_line(_t("sound") + ": " + (_t("on") if sfx_enabled else _t("off")))
	_add_menu_button(_t("sound") + " — " + (_t("on") if sfx_enabled else _t("off")), _toggle_sfx)
	var sfx_vol_title := "SFX VOLUME" if language == "en" else ("ЭФФЕКТ ДЫБЫСЫ" if language == "kk" else "ГРОМКОСТЬ ЭФФЕКТОВ")
	_add_info_line(sfx_vol_title, Color("#ffe0a0"))
	sfx_volume_label = Label.new()
	sfx_volume_label.text = "%d%%" % int(round(sfx_volume * 100.0))
	sfx_volume_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sfx_volume_label.add_theme_font_size_override("font_size", 16)
	sfx_volume_label.add_theme_color_override("font_color", Color("#e8f4ff"))
	menu_content.add_child(sfx_volume_label)
	var sfx_slider := HSlider.new()
	sfx_slider.min_value = 0.0
	sfx_slider.max_value = 1.0
	sfx_slider.step = 0.05
	sfx_slider.value = sfx_volume
	sfx_slider.custom_minimum_size = Vector2(350, 28)
	sfx_slider.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	sfx_slider.value_changed.connect(_on_sfx_volume_changed)
	sfx_slider.drag_ended.connect(_on_audio_volume_drag_ended)
	menu_content.add_child(sfx_slider)
	var auto_atk_title := "AUTO-ATTACK" if language == "en" else ("АВТОШАБУЫЛ" if language == "kk" else "АВТОАТАКА")
	_add_info_line(auto_atk_title + ": " + (_t("on") if mobile_auto_attack_enabled else _t("off")), Color("#ffe0a0"))
	_add_menu_button(auto_atk_title + " — " + (_t("on") if mobile_auto_attack_enabled else _t("off")), _toggle_auto_attack)
	var btn_size_title := "MOBILE BUTTON SIZE" if language == "en" else ("БАТЫРМА ӨЛШЕМІ" if language == "kk" else "РАЗМЕР КНОПОК НА ТЕЛЕФОНЕ")
	_add_info_line(btn_size_title, Color("#ffe0a0"))
	mobile_button_scale_label = Label.new()
	mobile_button_scale_label.text = "%d%%" % int(round(mobile_button_scale * 100.0))
	mobile_button_scale_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	mobile_button_scale_label.add_theme_font_size_override("font_size", 16)
	mobile_button_scale_label.add_theme_color_override("font_color", Color("#e8f4ff"))
	menu_content.add_child(mobile_button_scale_label)
	var btn_scale_slider := HSlider.new()
	btn_scale_slider.min_value = 0.75
	btn_scale_slider.max_value = 1.35
	btn_scale_slider.step = 0.05
	btn_scale_slider.value = mobile_button_scale
	btn_scale_slider.custom_minimum_size = Vector2(350, 28)
	btn_scale_slider.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	btn_scale_slider.value_changed.connect(_on_mobile_scale_changed)
	btn_scale_slider.drag_ended.connect(_on_mobile_scale_drag_ended)
	menu_content.add_child(btn_scale_slider)
	_add_menu_button(_t("promo_codes"), _show_promo_codes)
	_add_menu_button(_t("back"), _show_settings_section)

func _add_language_button(language_code: String, translation_key: String, flag: String) -> void:
	var marker := "✓  " if language == language_code else ""
	_add_menu_button(flag + "  " + marker + _t(translation_key), Callable(self, "_set_language").bind(language_code))

func _on_resolution_selected(index: int) -> void:
	if index < 0 or index >= RESOLUTION_OPTIONS.size():
		return
	screen_resolution = RESOLUTION_OPTIONS[index]
	_apply_screen_resolution()
	_save_progress()

func _apply_screen_resolution() -> void:
	if _is_mobile_platform():
		return
	var dimensions := screen_resolution.split("x")
	if dimensions.size() != 2:
		screen_resolution = "1280x720"
		dimensions = screen_resolution.split("x")
	DisplayServer.window_set_size(Vector2i(int(dimensions[0]), int(dimensions[1])))

func _on_fps_slider_changed(value: float) -> void:
	target_fps = clampi(int(round(value)), 30, 2000)
	if is_instance_valid(fps_value_label):
		fps_value_label.text = "%d FPS" % target_fps
	_apply_target_fps()

func _on_fps_slider_drag_ended(_value_changed: bool) -> void:
	_save_progress()

func _apply_target_fps() -> void:
	if _is_mobile_platform():
		Engine.max_fps = clampi(target_fps, 30, 60)
	else:
		Engine.max_fps = clampi(target_fps, 30, 2000)

func _set_language(value: String) -> void:
	if not ["ru", "kk", "en"].has(value):
		return
	language = value
	_save_progress()
	_refresh_language_ui()
	# The old menu is queued for deletion, so rebuilding immediately is safe.
	_show_settings()

func _toggle_music() -> void:
	music_enabled = not music_enabled
	if music_enabled:
		_play_track(current_music if current_music != null else MENU_MUSIC)
	elif is_instance_valid(music_player):
		music_player.stop()
	_save_progress()
	_show_settings()

func _toggle_sfx() -> void:
	sfx_enabled = not sfx_enabled
	_save_progress()
	_show_settings()

func _toggle_auto_attack() -> void:
	mobile_auto_attack_enabled = not mobile_auto_attack_enabled
	_save_progress()
	_show_settings()

func _on_mobile_scale_changed(value: float) -> void:
	mobile_button_scale = clampf(value, 0.75, 1.35)
	if is_instance_valid(mobile_button_scale_label):
		mobile_button_scale_label.text = "%d%%" % int(round(mobile_button_scale * 100.0))

func _on_music_volume_changed(value: float) -> void:
	music_volume = clampf(value, 0.0, 1.0)
	if is_instance_valid(music_volume_label):
		music_volume_label.text = "%d%%" % int(round(music_volume * 100.0))
	_apply_audio_volumes()

func _on_sfx_volume_changed(value: float) -> void:
	sfx_volume = clampf(value, 0.0, 1.0)
	if is_instance_valid(sfx_volume_label):
		sfx_volume_label.text = "%d%%" % int(round(sfx_volume * 100.0))

func _on_audio_volume_drag_ended(_value_changed: bool) -> void:
	_save_progress()

func _on_mobile_scale_drag_ended(_value_changed: bool) -> void:
	_save_progress()

func _exit_game() -> void:
	_save_progress()
	get_tree().quit()

func _start_game() -> void:
	_clear_story_dialogue_overlay()
	if network_mode_enabled:
		_clear_story_completion_overlay()
		story_mission_complete = false
		story_mode_active = false
	if not story_mode_active:
		# Do not carry story-only inventions or visual upgrade overlays into regular modes.
		nicholas_auto_repair_timer = 0.0
		nicholas_broadside_cd = 0.0
		nicholas_barrier_active = 0.0
		nicholas_barrier_cd = 0.0
		nicholas_steam_active = 0.0
		nicholas_steam_cd = 0.0
		nicholas_steam_trail_timer = 0.0
	get_tree().paused = false
	story_spawn_queue.clear()
	if is_instance_valid(chest_reward_popup):
		chest_reward_popup.queue_free()
	chest_reward_popup = null
	if is_instance_valid(loser_confirm_overlay):
		loser_confirm_overlay.queue_free()
	loser_confirm_overlay = null
	if is_instance_valid(defeat_overlay):
		defeat_overlay.queue_free()
	defeat_overlay = null
	if is_instance_valid(pause_overlay):
		pause_overlay.queue_free()
	pause_overlay = null
	_clear_battle_ui()
	run_bosses_killed = 0
	last_endless_boss_wave = 0
	active_endless_boss = null
	_remove_remote_ship()
	_clear_network_event_visual()
	wreck_ref = null
	network_replica_enemies.clear()
	network_replica_treasures.clear()
	network_replica_powerups.clear()
	network_replica_mines.clear()
	next_network_mine_id = 1
	next_network_enemy_id = 1
	next_network_treasure_id = 1
	next_network_powerup_id = 1
	network_sync_timer = 0.0
	network_world_sync_timer = 0.0
	if is_instance_valid(menu_root):
		menu_root.queue_free()
	for child in game_layer.get_children():
		child.free()
	var living_ocean := LivingOceanScript.new()
	living_ocean.name = "LivingOcean"
	game_layer.add_child(living_ocean)
	game_layer.visible = true
	game_active = true
	score = 0
	run_kills = 0
	run_chests = 0
	run_time = 0.0
	run_earned_coins = 0
	network_guest_run_coins_spent = 0
	run_finished = false
	convoy_completed = 0
	convoy_lost = 0
	convoy_game_finished = false
	convoy_repairs_remaining = 3 + (1 if _crew_bonus_level("cook") > 0 else 0)
	convoy_repair_cooldown = 0.0
	kraken_boss = null
	iron_king_boss = null
	chapter3_martin_stage = 0
	chapter3_martin_actor = null
	chapter3_iron_king_v2_boss = null
	chapter3_iron_king_v2_spawned = false
	chapter3_iron_king_v2_defeated = false
	chapter3_overlord_boss = null
	chapter3_overlord_defeated = false
	chapter3_convoy_total = 0
	chapter3_convoy_completed = 0
	chapter3_convoy_lost = 0
	chapter3_convoy_target = 0
	nicholas_auto_repair_timer = 0.0
	chapter3_pending_research_dialogue = -1
	chapter3_mid_scene_shown = false
	chapter3_ik2_phase_scene_shown = false
	chapter3_overlord_phase_scene_shown = false
	kraken_boss_spawned = false
	kraken_defeated = false
	kraken_lightning_timer = 0.0
	kraken_lightning_warning_remaining = 0.0
	kraken_lightning_flash_remaining = 0.0
	kraken_lightning_warning_active = false
	fog_visibility_applied = false
	fog_visibility_refresh_timer = 0.0
	story_enemy_kill_counts.clear()
	story_bonus_completed = false
	story_bonus_reward = 0
	fire_cooldown = 0.0
	stormcaller_volley_count = 0
	sea_event_timer = randf_range(32.0, 45.0)
	active_event = ""
	event_remaining = 0.0
	storm_direction = Vector2.ZERO
	storm_next_strike = 0.0
	storm_warning_remaining = 0.0
	storm_target_type = ""
	storm_target_enemy = null
	lightning_flash_remaining = 0.0
	merchant_ref = null
	merchant_used = false
	voyage = 1
	spawn_timer = 0.0
	enemy_spawn_timer = 0.0
	enemy_spawn_index = 0
	player_hp = 100.0
	powerup_spawn_timer = 0.0
	active_powerups.clear()
	permanent_boosts.clear()
	powerup_spawn_index = 0
	sea_time = 0.0
	headwind_direction = Vector2.ZERO
	anti_fog_active = false
	secret_cove_chests_spawned = false
	island_data.clear()
	storm_visual_strength = 0.0
	_build_ocean_surface()
	_build_map_landmarks()
	if story_mode_active and story_mission_id == 27:
		_play_track(CH3_OVERLORD_MUSIC)
	elif story_mode_active and story_mission_id >= 20 and story_mission_id <= 26:
		_play_track(CH3_BATTLE_MUSIC)
	else:
		_play_track(SEA_MUSIC)
	player = PlayerScript.new()
	player.set("mobile_auto_aim_active", _is_mobile_platform())
	if story_mode_active and story_mission_id == 0:
		player.position = Vector2(1440.0, 1365.0)
		player.rotation = 0.0
	elif story_mode_active and story_mission_id == 10:
		var stage_starts := [Vector2(420, 820), Vector2(850, 820), Vector2(1110, 850), Vector2(1740, 620), Vector2(2080, 570), Vector2(2080, 570), Vector2(2130, 500), Vector2(2130, 500)]
		player.position = stage_starts[clampi(chapter2_mission1_stage, 0, stage_starts.size() - 1)]
		player.rotation = 0.0
	else:
		player.position = Vector2(1440, 810)
	if story_mode_active:
		player.scale = Vector2(0.82, 0.82)
		player.speed = 185.0
		player.set("starter_boat", true)
	var max_hp := 100.0 + float(_effective_upgrade_level("hull")) * 15.0
	if story_mode_active:
		max_hp = 50.0
	var ship_stats: Dictionary = SHIP_STATS.get(selected_ship_id, SHIP_STATS["standard"])
	var applied_ship_id := selected_ship_id if not story_mode_active else "standard"
	if not story_mode_active:
		max_hp *= float(ship_stats.get("hp", 1.0))
		player.speed *= float(ship_stats.get("speed", 1.0))
	if _chapter2_system_active():
		max_hp *= 1.0 + float(_chapter2_upgrade_level("hull")) * 0.26
	player.set("ship_variant", applied_ship_id)
	player.ability_activated.connect(_on_player_ability_activated)
	player.set("max_hp", max_hp)
	player.set("hp", max_hp)
	player.set("chapter2_upgrade_levels", chapter2_upgrade_levels.duplicate(true) if _chapter2_system_active() else {})
	player.set("maneuverability_multiplier", 1.0 + float(_chapter2_upgrade_level("maneuverability")) * 0.05 if _chapter2_system_active() else 1.0)
	var ship_armor := float(ship_stats.get("armor", 0.0)) if not story_mode_active else 0.0
	player.set("armor_reduction", clampf(minf(0.50, float(_effective_upgrade_level("armor")) * 0.05) + ship_armor, 0.0, 0.85))
	var camera := Camera2D.new()
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5.0
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_right = 2880
	camera.limit_bottom = 1620
	player.add_child(camera)
	player.z_index = 5
	game_layer.add_child(player)
	if game_mode_id == "convoy" and not story_mode_active:
		convoy_games_played += 1
		_check_convoy_achievements()
		_save_progress()
	if game_mode_id == "convoy":
		for convoy_index in range(CONVOY_SHIP_COUNT):
			var convoy_ship = ConvoyShipScript.new()
			convoy_ship.setup(convoy_index)
			convoy_ship.network_replica = network_mode_enabled and not network_is_server
			convoy_ship.arrived.connect(_on_convoy_ship_arrived)
			convoy_ship.destroyed.connect(_on_convoy_ship_destroyed)
			game_layer.add_child(convoy_ship)
	player_name_label = Label.new()
	player_name_label.position = Vector2(-72, -78)
	player_name_label.size = Vector2(144, 22)
	player_name_label.text = _display_player_name() if network_mode_enabled else ("Эдвард Рейн младший" if story_mode_active else _display_player_name())
	player_name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	player_name_label.add_theme_font_size_override("font_size", 13)
	player_name_label.add_theme_color_override("font_color", Color("#fff0b0"))
	player.add_child(player_name_label)
	nicholas_broadside_cd = 0.0
	nicholas_barrier_active = 0.0
	nicholas_barrier_cd = 0.0
	nicholas_steam_active = 0.0
	nicholas_steam_cd = 0.0
	nicholas_steam_trail_timer = 0.0
	if is_instance_valid(player):
		player.set("auto_repair_level", nicholas_auto_repair_level if _chapter2_system_active() else 0)
		player.set("broadside_guns_installed", nicholas_broadside_unlocked if _chapter2_system_active() else false)
		player.set("emergency_barrier_installed", nicholas_barrier_unlocked if _chapter2_system_active() else false)
		player.set("steam_booster_installed", nicholas_steam_unlocked if _chapter2_system_active() else false)
		player.set("barrier_active_timer", 0.0)
		player.set("barrier_hp", 0.0)
		player.set("steam_active_timer", 0.0)
		player.set("steam_speed_mult", NICHOLAS_STEAM_SPEED_MULT)
		if player.has_signal("barrier_hit") and not player.barrier_hit.is_connected(_on_nicholas_barrier_hit):
			player.barrier_hit.connect(_on_nicholas_barrier_hit)
		if player.has_signal("barrier_broken") and not player.barrier_broken.is_connected(_on_nicholas_barrier_broken):
			player.barrier_broken.connect(_on_nicholas_barrier_broken)
	if story_mode_active and nicholas_recruited:
		_attach_nicholas_to_player()
	if story_mode_active and martin_recruited:
		_attach_martin_to_player()
	camera_ref = camera
	camera_shake = 0.0
	camera.make_current()
	_build_hud()
	if is_instance_valid(new_modes_controller):
		new_modes_controller.call("begin", game_mode_id)
	if is_instance_valid(story_objective_label):
		story_objective_label.visible = story_mode_active or game_mode_id in ["convoy", "pvp", "hunt", "last_captain"]
	if is_instance_valid(battle_ui):
		screen_fx_node = ScreenFxScript.new()
		battle_ui.add_child(screen_fx_node)
		battle_ui.move_child(screen_fx_node, 0)
	story_spawn_queue.clear()
	if game_mode_id == "hunt":
		if not network_mode_enabled or network_is_server:
			_spawn_kraken_boss()
			if is_instance_valid(new_modes_controller):
				new_modes_controller.call("register_hunt_boss", kraken_boss)
	elif game_mode_id not in ["pvp", "last_captain"]:
		if not network_mode_enabled or network_is_server:
			if not story_mode_active:
				_spawn_treasure()
				_spawn_treasure()
				_spawn_treasure()
			if story_mode_active and story_mission_id < 10:
				if story_mission_id == 9:
					_spawn_kraken_boss()
				else:
					story_spawn_queue = _story_mission_fleet(story_mission_id)
					var initial_count := mini(4, story_spawn_queue.size())
					for i in range(initial_count):
						var next_kind: int = story_spawn_queue.pop_front()
						_spawn_enemy_of_kind(next_kind)
			elif story_mode_active and story_mission_id == 10:
				_resume_chapter2_mission_stage()
			elif story_mode_active and story_mission_id >= 11 and story_mission_id <= 18:
				if chapter2_general_mission_stage == 0:
					story_spawn_queue = _story_mission_fleet(story_mission_id)
					var chapter2_initial_count := mini(4, story_spawn_queue.size())
					for chapter2_index in range(chapter2_initial_count):
						var chapter2_kind: int = story_spawn_queue.pop_front()
						_spawn_enemy_of_kind(chapter2_kind)
				else:
					story_spawn_queue.clear()
			elif story_mode_active and story_mission_id == 19:
				if iron_king_defeated:
					if not chapter2_regen_collected:
						_spawn_powerup_at(player.global_position + Vector2(95.0, 20.0), "regeneration", true)
				else:
					_spawn_iron_king_boss()
			elif story_mode_active and story_mission_id >= 20 and story_mission_id <= 26:
				story_spawn_queue = _story_mission_fleet(story_mission_id)
				var ch3_init := mini(8, story_spawn_queue.size())
				for _ci in range(ch3_init):
					var ch3_kind: int = story_spawn_queue.pop_front()
					_spawn_enemy_of_kind(ch3_kind)
				if story_mission_id == 21 or story_mission_id == 26:
					_spawn_chapter3_convoy(3 if story_mission_id == 21 else 5)
				elif story_mission_id == 22:
					_spawn_chapter3_martin_island_actor()
			elif story_mode_active and story_mission_id == 27:
				_spawn_overlord_boss()
			elif not story_mode_active:
				_spawn_enemy()
				_spawn_enemy()
	_update_hud()
	if story_mode_active and story_mission_id < 10:
		_start_story_dialogue(story_mission_id)
	elif story_mode_active and story_mission_id >= 11 and story_mission_id <= 18:
		_start_chapter2_general_intro(story_mission_id)
	elif story_mode_active and story_mission_id == 19 and not iron_king_defeated:
		_start_iron_king_intro()
	elif story_mode_active and story_mission_id >= 20 and story_mission_id <= 27:
		_start_story_dialogue_lines(Chapter3Data.intro_dialogue(story_mission_id, language), "ch3_intro_done")

func _return_to_menu() -> void:
	_save_progress()
	_release_mobile_inputs()
	_clear_story_completion_overlay()
	_clear_story_dialogue_overlay()
	if is_instance_valid(pause_overlay):
		pause_overlay.queue_free()
	pause_overlay = null
	if is_instance_valid(new_mode_results_overlay):
		new_mode_results_overlay.queue_free()
	new_mode_results_overlay = null
	get_tree().paused = false
	_stop_network_session()
	if game_active and not run_finished:
		_finish_run()
	_save_progress()
	permanent_boosts.clear()
	active_powerups.clear()
	story_mode_active = false
	story_mission_complete = false
	game_active = false
	game_layer.visible = false
	if is_instance_valid(convoy_status_panel):
		convoy_status_panel.visible = false
	if is_instance_valid(convoy_status_label):
		convoy_status_label.visible = false
	if is_instance_valid(kraken_health_panel):
		kraken_health_panel.visible = false
	_show_main_menu()

func _build_hud() -> void:
	_clear_battle_ui()
	battle_ui = Control.new()
	battle_ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	ui_layer.add_child(battle_ui)
	var panel := ColorRect.new()
	panel.position = Vector2(12, 12)
	panel.size = Vector2(430, 66)
	panel.color = Color(0.015, 0.105, 0.15, 0.88)
	panel.z_index = 20
	battle_ui.add_child(panel)
	hud = Label.new()
	hud.theme = interface_theme
	hud.position = Vector2(25, 17)
	hud.size = Vector2(405, 48)
	hud.add_theme_font_size_override("font_size", 18)
	hud.add_theme_color_override("font_color", Color("#fff0c7"))
	hud.z_index = 21
	battle_ui.add_child(hud)
	var has_touch := _is_mobile_platform()
	voyage_label = Label.new()
	voyage_label.theme = interface_theme
	voyage_label.position = Vector2(686, 17) if has_touch else Vector2(760, 17)
	voyage_label.size = Vector2(180, 34)
	voyage_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	voyage_label.add_theme_font_size_override("font_size", 18)
	voyage_label.add_theme_color_override("font_color", Color("#ffdf9a"))
	voyage_label.z_index = 21
	battle_ui.add_child(voyage_label)
	boost_label = Label.new()
	boost_label.theme = interface_theme
	boost_label.position = Vector2(491, 48) if has_touch else Vector2(565, 48)
	boost_label.size = Vector2(375, 58)
	boost_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	boost_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	boost_label.add_theme_font_size_override("font_size", 12)
	boost_label.add_theme_color_override("font_color", Color("#d9f6d7"))
	boost_label.z_index = 21
	battle_ui.add_child(boost_label)
	network_room_code_label = Label.new()
	network_room_code_label.theme = interface_theme
	network_room_code_label.position = Vector2(16, 84)
	network_room_code_label.size = Vector2(250, 26)
	network_room_code_label.add_theme_font_size_override("font_size", 13)
	network_room_code_label.add_theme_color_override("font_color", Color("#ffe0a0"))
	network_room_code_label.z_index = 22
	network_room_code_label.visible = network_mode_enabled and network_room_code != ""
	network_room_code_label.text = _t("room_code") + ": " + network_room_code if network_room_code != "" else ""
	battle_ui.add_child(network_room_code_label)
	network_status_label = Label.new()
	network_status_label.theme = interface_theme
	network_status_label.position = Vector2(435, 16)
	network_status_label.size = Vector2(300, 24)
	network_status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	network_status_label.add_theme_font_size_override("font_size", 13)
	network_status_label.add_theme_color_override("font_color", Color("#b9edff"))
	network_status_label.z_index = 23
	network_status_label.visible = network_mode_enabled
	network_status_label.text = _t("network_connected") if network_mode_enabled else ""
	battle_ui.add_child(network_status_label)
	teammate_panel = ColorRect.new()
	teammate_panel.position = Vector2(626, 390)
	teammate_panel.size = Vector2(322, 98)
	if _is_mobile_platform():
		teammate_panel.position = Vector2(736, 98)
		teammate_panel.size = Vector2(210, 56)
	teammate_panel.color = Color(0.015, 0.105, 0.15, 0.84)
	teammate_panel.z_index = 20
	teammate_panel.visible = network_mode_enabled
	battle_ui.add_child(teammate_panel)
	teammate_info_label = Label.new()
	teammate_info_label.theme = interface_theme
	teammate_info_label.position = Vector2(638, 398)
	teammate_info_label.size = Vector2(300, 84)
	if _is_mobile_platform():
		teammate_info_label.position = Vector2(742, 102)
		teammate_info_label.size = Vector2(198, 48)
	teammate_info_label.add_theme_font_size_override("font_size", 10 if _is_mobile_platform() else 12)
	teammate_info_label.add_theme_color_override("font_color", Color("#d9f6d7"))
	teammate_info_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	teammate_info_label.z_index = 21
	teammate_info_label.visible = network_mode_enabled
	battle_ui.add_child(teammate_info_label)
	wind_indicator = Label.new()
	wind_indicator.theme = interface_theme
	wind_indicator.position = Vector2(690, 108)
	wind_indicator.size = Vector2(250, 28)
	wind_indicator.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	wind_indicator.add_theme_font_size_override("font_size", 16)
	wind_indicator.add_theme_color_override("font_color", Color("#bdefff"))
	wind_indicator.z_index = 21
	wind_indicator.visible = false
	battle_ui.add_child(wind_indicator)

	event_label = Label.new()
	event_label.theme = interface_theme
	event_label.position = Vector2(150, 88)
	event_label.size = Vector2(660, 42)
	event_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	event_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	event_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	event_label.add_theme_font_size_override("font_size", 14)
	event_label.add_theme_color_override("font_color", Color("#ffe09a"))
	event_label.visible = false
	event_label.z_index = 22
	battle_ui.add_child(event_label)
	treasure_hint = Label.new()
	treasure_hint.theme = interface_theme
	treasure_hint.position = Vector2(300, 455)
	treasure_hint.size = Vector2(300, 30)
	treasure_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	treasure_hint.add_theme_font_size_override("font_size", 15)
	treasure_hint.add_theme_color_override("font_color", Color("#fff0b0"))
	treasure_hint.text = _t("trade_hint")
	treasure_hint.visible = false
	treasure_hint.z_index = 22
	battle_ui.add_child(treasure_hint)

	story_objective_label = Label.new()
	story_objective_label.theme = interface_theme
	story_objective_label.position = Vector2(80, 486)
	story_objective_label.size = Vector2(800, 44)
	if _is_mobile_platform():
		story_objective_label.position = Vector2(226, 486)
		story_objective_label.size = Vector2(468, 44)
	story_objective_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	story_objective_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	story_objective_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	story_objective_label.add_theme_font_size_override("font_size", 14)
	story_objective_label.add_theme_color_override("font_color", Color("#ffe49e"))
	story_objective_label.z_index = 25
	story_objective_label.visible = story_mode_active
	battle_ui.add_child(story_objective_label)
	_build_nicholas_invention_buttons()

	fog_overlay = ColorRect.new()
	fog_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fog_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fog_overlay.z_index = 10
	fog_overlay.visible = false
	var fog_shader := Shader.new()
	fog_shader.code = """shader_type canvas_item;
    uniform vec2 reveal_center = vec2(0.5, 0.5);
    uniform vec2 reveal_radius = vec2(0.064, 0.125);
    void fragment() {
        vec2 delta = (UV - reveal_center) / reveal_radius;
        float fog_alpha = smoothstep(0.92, 1.08, length(delta));
        COLOR = vec4(0.012, 0.025, 0.038, fog_alpha);
    }
    """
	fog_material = ShaderMaterial.new()
	fog_material.shader = fog_shader
	fog_overlay.material = fog_material
	battle_ui.add_child(fog_overlay)

	achievement_panel = ColorRect.new()
	achievement_panel.position = Vector2(300, 18)
	achievement_panel.size = Vector2(360, 58)
	achievement_panel.color = Color(0.19, 0.12, 0.035, 0.94)
	achievement_panel.z_index = 30
	achievement_panel.visible = false
	battle_ui.add_child(achievement_panel)
	achievement_label = Label.new()
	achievement_label.theme = interface_theme
	achievement_label.position = Vector2(310, 22)
	achievement_label.size = Vector2(340, 48)
	achievement_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	achievement_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	achievement_label.add_theme_font_size_override("font_size", 12)
	achievement_label.add_theme_color_override("font_color", Color("#ffe7a5"))
	achievement_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	achievement_label.z_index = 31
	achievement_label.visible = false
	battle_ui.add_child(achievement_label)
	convoy_status_panel = ColorRect.new()
	convoy_status_panel.position = Vector2(14, 92) if _is_mobile_platform() else Vector2(18, 360)
	convoy_status_panel.size = Vector2(246, 114) if _is_mobile_platform() else Vector2(316, 126)
	convoy_status_panel.color = Color(0.015, 0.045, 0.075, 0.84)
	convoy_status_panel.z_index = 23
	convoy_status_panel.visible = game_mode_id == "convoy"
	battle_ui.add_child(convoy_status_panel)

	convoy_status_label = Label.new()
	convoy_status_label.theme = interface_theme
	convoy_status_label.position = Vector2(22, 98) if _is_mobile_platform() else Vector2(30, 370)
	convoy_status_label.size = Vector2(230, 102) if _is_mobile_platform() else Vector2(292, 108)
	convoy_status_label.add_theme_font_size_override("font_size", 11 if _is_mobile_platform() else 12)
	convoy_status_label.add_theme_color_override("font_color", Color("#fff0c7"))
	convoy_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	convoy_status_label.z_index = 24
	convoy_status_label.visible = game_mode_id == "convoy"
	battle_ui.add_child(convoy_status_label)

	kraken_health_panel = ColorRect.new()
	kraken_health_panel.position = Vector2(245, 72 if _is_mobile_platform() else 76)
	kraken_health_panel.size = Vector2(470, 48)
	kraken_health_panel.color = Color(0.018, 0.035, 0.075, 0.90)
	kraken_health_panel.z_index = 24
	kraken_health_panel.visible = false
	battle_ui.add_child(kraken_health_panel)
	kraken_health_label = Label.new()
	kraken_health_label.position = Vector2(8, 2)
	kraken_health_label.size = Vector2(454, 20)
	kraken_health_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	kraken_health_label.add_theme_font_size_override("font_size", 14)
	kraken_health_label.add_theme_color_override("font_color", Color("#f0c7df"))
	kraken_health_panel.add_child(kraken_health_label)
	var kraken_bar_back := ColorRect.new()
	kraken_bar_back.position = Vector2(12, 27)
	kraken_bar_back.size = Vector2(446, 11)
	kraken_bar_back.color = Color("#321b2a")
	kraken_health_panel.add_child(kraken_bar_back)
	kraken_health_fill = ColorRect.new()
	kraken_health_fill.position = Vector2(12, 27)
	kraken_health_fill.size = Vector2(446, 11)
	kraken_health_fill.color = Color("#aa4e83")
	kraken_health_panel.add_child(kraken_health_fill)

	ability_status_label = Label.new()
	ability_status_label.theme = interface_theme
	ability_status_label.position = Vector2(16, 84)
	ability_status_label.size = Vector2(360, 26)
	ability_status_label.add_theme_font_size_override("font_size", 14)
	ability_status_label.add_theme_color_override("font_color", Color("#7deaff"))
	ability_status_label.z_index = 21
	battle_ui.add_child(ability_status_label)
	shell_selector = null
	if _chapter2_system_active():
		shell_selector = OptionButton.new()
		shell_selector.name = "NicholasShellSelector"
		shell_selector.add_item(_chapter2_text("Ядра: обычные", "Shells: standard", "Оқ: кәдімгі"), 0)
		shell_selector.add_item(_chapter2_text("Электрические", "Electric", "Электрлік"), 1)
		shell_selector.add_item(_chapter2_text("Разрывные", "Explosive", "Жарылғыш"), 2)
		shell_selector.add_item(_chapter2_text("Дымовые", "Smoke", "Түтіндік"), 3)
		var shell_types := ["standard", "electric", "explosive", "smoke"]
		shell_selector.select(maxi(0, shell_types.find(selected_shell_type)))
		shell_selector.disabled = not nicholas_recruited
		shell_selector.visible = nicholas_recruited
		shell_selector.anchor_left = 1.0
		shell_selector.anchor_right = 1.0
		shell_selector.offset_left = -218.0
		shell_selector.offset_right = -14.0
		shell_selector.offset_top = 16.0
		shell_selector.offset_bottom = 52.0
		shell_selector.z_index = 25
		shell_selector.item_selected.connect(_on_shell_selector_changed)
		battle_ui.add_child(shell_selector)
	if _is_mobile_platform():
		_build_mobile_controls()

func _on_shell_selector_changed(index: int) -> void:
	var shell_types := ["standard", "electric", "explosive", "smoke"]
	if index < 0 or index >= shell_types.size():
		selected_shell_type = "standard"
	else:
		selected_shell_type = shell_types[index]
	_save_progress()
	var labels := [
		_chapter2_text("Обычные ядра выбраны.", "Standard shells selected.", "Кәдімгі оқ таңдалды."),
		_chapter2_text("Электрические ядра: цепной разряд.", "Electric shells: chain discharge.", "Электрлік оқ: тізбекті разряд."),
		_chapter2_text("Разрывные ядра: урон по области.", "Explosive shells: area damage.", "Жарылғыш оқ: аймақтық зақым."),
		_chapter2_text("Дымовые ядра: замедляют ближайших врагов.", "Smoke shells: slow nearby enemies.", "Түтіндік оқ: жақын жауларды баяулатады.")
	]
	_show_notification(labels[index])



func _make_mobile_button(caption: String, button_size: Vector2, right_edge: bool, bottom_edge: bool, offset_x: float, offset_y: float, font_size: int = 17) -> Button:
	var button := Button.new()
	button.text = caption
	button.focus_mode = Control.FOCUS_NONE
	button.mouse_filter = Control.MOUSE_FILTER_STOP
	button.custom_minimum_size = button_size
	button.size = button_size
	button.anchor_left = 1.0 if right_edge else 0.0
	button.anchor_right = button.anchor_left
	button.anchor_top = 1.0 if bottom_edge else 0.0
	button.anchor_bottom = button.anchor_top
	if right_edge:
		button.offset_left = -offset_x - button_size.x
		button.offset_right = -offset_x
	else:
		button.offset_left = offset_x
		button.offset_right = offset_x + button_size.x
	if bottom_edge:
		button.offset_top = -offset_y - button_size.y
		button.offset_bottom = -offset_y
	else:
		button.offset_top = offset_y
		button.offset_bottom = offset_y + button_size.y
	button.add_theme_font_size_override("font_size", font_size)
	button.add_theme_color_override("font_color", Color("#fff4d5"))
	button.add_theme_color_override("font_hover_color", Color("#ffffff"))
	button.add_theme_color_override("font_pressed_color", Color("#ffe09a"))
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(0.018, 0.105, 0.145, 0.76)
	normal.border_color = Color(0.78, 0.68, 0.45, 0.90)
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(15)
	normal.content_margin_left = 4
	normal.content_margin_right = 4
	normal.content_margin_top = 3
	normal.content_margin_bottom = 3
	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color(0.30, 0.23, 0.12, 0.94)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", normal)
	button.add_theme_stylebox_override("focus", normal)
	button.add_theme_stylebox_override("pressed", pressed)
	button.z_index = 50
	mobile_controls.add_child(button)
	return button

func _build_mobile_controls() -> void:
	if is_instance_valid(mobile_controls):
		mobile_controls.queue_free()
	mobile_controls = Control.new()
	mobile_controls.name = "MobileControls"
	mobile_controls.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mobile_controls.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mobile_controls.z_index = 45
	battle_ui.add_child(mobile_controls)

	var s := clampf(mobile_button_scale, 0.75, 1.35)
	var joy_size := 176.0 * s
	mobile_joystick = VirtualJoystickScript.new() as Control
	mobile_joystick.anchor_left = 0.0
	mobile_joystick.anchor_right = 0.0
	mobile_joystick.anchor_top = 1.0
	mobile_joystick.anchor_bottom = 1.0
	mobile_joystick.offset_left = 18.0
	mobile_joystick.offset_right = 18.0 + joy_size
	mobile_joystick.offset_top = -18.0 - joy_size
	mobile_joystick.offset_bottom = -18.0
	mobile_joystick.custom_minimum_size = Vector2(joy_size, joy_size)
	mobile_joystick.size = Vector2(joy_size, joy_size)
	mobile_joystick.connect("direction_changed", _on_mobile_joystick_changed)
	mobile_controls.add_child(mobile_joystick)

	var fire_caption := "FIRE" if language == "en" else ("АТУ" if language == "kk" else "ОГОНЬ")
	var fire_button := _make_mobile_button(fire_caption, Vector2(118.0 * s, 118.0 * s), true, true, 18.0, 24.0, int(round(20.0 * s)))
	fire_button.button_down.connect(_mobile_fire_pressed)
	fire_button.button_up.connect(_mobile_fire_released)

	var trade_caption := "TRADE" if language == "en" else ("САУДА" if language == "kk" else "ТОРГОВЛЯ")
	var side_offset := 18.0 + 118.0 * s + 12.0
	mobile_trade_button = _make_mobile_button(trade_caption, Vector2(106.0 * s, 54.0 * s), true, true, side_offset, 26.0, int(round(14.0 * s)))
	mobile_trade_button.visible = false
	mobile_trade_button.pressed.connect(_trade_with_merchant)

	var repair_caption := "REPAIR" if language == "en" else ("ЖӨНДЕУ" if language == "kk" else "РЕМОНТ")
	var repair_button := _make_mobile_button(repair_caption, Vector2(106.0 * s, 54.0 * s), true, true, side_offset, 26.0 + 54.0 * s + 8.0, int(round(14.0 * s)))
	repair_button.visible = game_mode_id == "convoy"
	repair_button.pressed.connect(_try_repair_convoy)

	var ab_caption := "ABILITY" if language == "en" else ("ҚАБІЛЕТ" if language == "kk" else "НАВЫК")
	mobile_ability_button = _make_mobile_button(ab_caption, Vector2(118.0 * s, 54.0 * s), true, true, 18.0, 24.0 + 118.0 * s + 12.0, int(round(14.0 * s)))
	mobile_ability_button.visible = is_instance_valid(player) and player.has_method("has_active_ability") and player.has_active_ability()
	mobile_ability_button.pressed.connect(_activate_player_ability)

	chapter2_interact_button = _make_mobile_button(_chapter2_text("ПОГОВОРИТЬ", "TALK", "СӨЙЛЕСУ"), Vector2(120.0 * s, 52.0 * s), false, true, 18.0, 18.0 + joy_size + 12.0, int(round(14.0 * s)))
	chapter2_interact_button.visible = false
	chapter2_interact_button.pressed.connect(_handle_chapter2_interaction)

	var pause_button := _make_mobile_button("Ⅱ", Vector2(64.0 * s, 60.0 * s), true, false, 14.0, 12.0, int(round(24.0 * s)))
	pause_button.pressed.connect(_toggle_pause)

func _mobile_press_action(action_name: String) -> void:
	if game_active and not get_tree().paused and MOBILE_DIRECTION_ACTIONS.has(action_name):
		Input.action_press(action_name)

func _mobile_release_action(action_name: String) -> void:
	if MOBILE_DIRECTION_ACTIONS.has(action_name):
		Input.action_release(action_name)

func _on_mobile_joystick_changed(direction: Vector2) -> void:
	if is_instance_valid(player):
		player.set("mobile_move_vector", direction if (game_active and not get_tree().paused) else Vector2.ZERO)

func _mobile_fire_pressed() -> void:
	if not game_active or get_tree().paused:
		return
	mobile_fire_held = mobile_auto_attack_enabled
	if mobile_auto_attack_enabled:
		if is_instance_valid(player):
			player.set("mobile_firing_active", true)
		mobile_aim_timer = 0.0
		_mobile_aim_at_nearest_enemy()
	_fire_cannon()

func _mobile_fire_released() -> void:
	mobile_fire_held = false
	if is_instance_valid(player):
		player.set("mobile_firing_active", false)

func _mobile_aim_at_nearest_enemy() -> void:
	if not is_instance_valid(player):
		return
	if game_mode_id in ["pvp", "last_captain"]:
		var best_remote: Node2D = null
		var best_remote_distance := INF
		for state in remote_players.values():
			if not state is Dictionary or float(state.get("hp", 0.0)) <= 0.0:
				continue
			var remote_node: Node2D = state.get("node") as Node2D
			if not is_instance_valid(remote_node) or bool(remote_node.get("movement_locked")):
				continue
			var remote_distance: float = player.global_position.distance_squared_to(remote_node.global_position)
			if remote_distance < best_remote_distance:
				best_remote_distance = remote_distance
				best_remote = remote_node
		if is_instance_valid(best_remote):
			player.rotation = (best_remote.global_position - player.global_position).angle() + PI / 2.0
		return
	var nearest_enemy: Node2D = null
	var nearest_distance := 720.0
	for enemy in get_tree().get_nodes_in_group("enemy_ships"):
		if not is_instance_valid(enemy) or not (enemy is Node2D):
			continue
		var candidate := enemy as Node2D
		var distance := player.global_position.distance_to(candidate.global_position)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest_enemy = candidate
	if is_instance_valid(nearest_enemy):
		var aim_direction: Vector2 = nearest_enemy.global_position - player.global_position
		if aim_direction.length_squared() > 4.0:
			player.rotation = aim_direction.angle() + PI / 2.0

func _release_mobile_inputs() -> void:
	mobile_fire_held = false
	if is_instance_valid(mobile_joystick) and mobile_joystick.has_method("reset"):
		mobile_joystick.call("reset")
	if is_instance_valid(player):
		player.set("mobile_move_vector", Vector2.ZERO)
		player.set("mobile_firing_active", false)
	for action_name in MOBILE_DIRECTION_ACTIONS:
		Input.action_release(action_name)

func _is_treasure_spot_clear(pos: Vector2) -> bool:
	if is_instance_valid(player) and pos.distance_to(player.global_position) < 115.0:
		return false
	if pos.distance_to(SECRET_COVE_POSITION) < 165.0:
		return false
	for island in island_data:
		var island_position: Vector2 = island["position"]
		var island_radius: float = float(island["radius"])
		if pos.distance_to(island_position) < island_radius + 38.0:
			return false
	return true

func _build_ocean_surface() -> void:
	var ocean_rect := ColorRect.new()
	ocean_rect.name = "RealisticOcean"
	ocean_rect.position = Vector2.ZERO
	ocean_rect.size = Vector2(2880.0, 1620.0)
	ocean_rect.z_index = -5
	ocean_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var shader := Shader.new()
	if _is_mobile_platform():
		shader.code = """
shader_type canvas_item;
uniform sampler2D u_tex : repeat_enable, filter_linear;
uniform float u_time = 0.0;
uniform float u_storm = 0.0;
uniform vec3 u_tint = vec3(1.0, 1.0, 1.0);
uniform vec3 u_deep_col = vec3(0.025, 0.165, 0.255);
uniform vec3 u_crest_col = vec3(0.08, 0.40, 0.49);

void fragment() {
    vec2 world_px = UV * vec2(2880.0, 1620.0);
    float t = u_time * (1.0 + u_storm * 0.65);
    vec2 uv1 = world_px / 512.0 + vec2(t * 0.018, t * 0.011);
    vec2 uv2 = world_px / 340.0 + vec2(-t * 0.014, t * 0.019);
    vec3 water_base = mix(texture(u_tex, uv1).rgb, texture(u_tex, uv2).rgb, 0.42);
    float h = sin(world_px.x * 0.032 + world_px.y * 0.018 + t * 1.15) * 0.55 + sin(world_px.x * -0.024 + world_px.y * 0.041 - t * 0.95) * 0.45;
    float crest = smoothstep(0.58 - u_storm * 0.16, 0.92, h);
    vec3 deep_col = mix(u_deep_col, vec3(0.020, 0.085, 0.145), u_storm);
    vec3 crest_col = mix(u_crest_col, vec3(0.09, 0.27, 0.36), u_storm);
    vec3 col = mix(deep_col, crest_col, clamp(h * 0.5 + 0.5, 0.0, 1.0));
    col = mix(col, water_base * 1.15, 0.44);
    col = mix(col, vec3(0.78, 0.93, 0.96), crest * (0.16 + 0.22 * u_storm));
    col *= u_tint;
    COLOR = vec4(col, 1.0);
}
"""
	else:
		shader.code = """
shader_type canvas_item;
uniform sampler2D u_tex : repeat_enable, filter_linear;
uniform float u_time = 0.0;
uniform float u_storm = 0.0;
uniform vec3 u_tint = vec3(1.0, 1.0, 1.0);
uniform vec3 u_deep_col = vec3(0.025, 0.165, 0.255);
uniform vec3 u_crest_col = vec3(0.08, 0.40, 0.49);

float wave_height(vec2 p, float t) {
    float w1 = sin(p.x * 0.032 + p.y * 0.018 + t * 1.15);
    float w2 = sin(p.x * -0.021 + p.y * 0.039 - t * 0.92);
    float w3 = cos(p.x * 0.055 + p.y * -0.044 + t * 1.55);
    float w4 = sin(p.x * 0.095 - p.y * 0.072 - t * 2.05);
    return w1 * 0.34 + w2 * 0.30 + w3 * 0.22 + w4 * 0.14;
}

void fragment() {
    vec2 world_px = UV * vec2(2880.0, 1620.0);
    float t = u_time * (1.0 + u_storm * 0.65);
    vec2 uv1 = world_px / 512.0 + vec2(t * 0.018, t * 0.011);
    vec2 uv2 = world_px / 340.0 + vec2(-t * 0.014, t * 0.019);
    vec3 base1 = texture(u_tex, uv1).rgb;
    vec3 base2 = texture(u_tex, uv2).rgb;
    vec3 water_base = mix(base1, base2, 0.45);

    float h = wave_height(world_px, t);
    float hx = wave_height(world_px + vec2(4.0, 0.0), t);
    float hy = wave_height(world_px + vec2(0.0, 4.0), t);
    vec2 grad = vec2(hx - h, hy - h);

    float caustic = pow(max(0.0, 1.0 - abs(h) * 2.1), 3.0) * 0.14;
    vec2 light_dir = normalize(vec2(0.6, -0.8));
    float spec = pow(max(0.0, dot(normalize(grad + vec2(0.001)), light_dir)), 10.0) * (0.28 + 0.15 * u_storm);
    float crest = smoothstep(0.62 - u_storm * 0.16, 0.92, h);

    vec3 deep_col = mix(u_deep_col, vec3(0.020, 0.085, 0.145), u_storm);
    vec3 crest_col = mix(u_crest_col, vec3(0.09, 0.27, 0.36), u_storm);
    vec3 col = mix(deep_col, crest_col, clamp(h * 0.5 + 0.5, 0.0, 1.0));
    col = mix(col, water_base * 1.15, 0.42);
    col += vec3(0.10, 0.34, 0.38) * caustic * (1.0 - u_storm * 0.5);
    col += vec3(0.85, 0.95, 1.0) * spec;
    col = mix(col, vec3(0.78, 0.93, 0.96), crest * (0.16 + 0.22 * u_storm));
    col *= u_tint;
    COLOR = vec4(col, 1.0);
}
"""
	ocean_material = ShaderMaterial.new()
	ocean_material.shader = shader
	ocean_material.set_shader_parameter("u_tex", OCEAN_TEXTURE)
	ocean_material.set_shader_parameter("u_time", 0.0)
	ocean_material.set_shader_parameter("u_storm", 0.0)
	var ocean_tint := Vector3(1.0, 1.0, 1.0)
	var deep_col := Vector3(0.025, 0.165, 0.255)
	var crest_col := Vector3(0.08, 0.40, 0.49)
	if game_mode_id == "convoy":
		ocean_tint = Vector3(0.95, 1.04, 1.02)
		deep_col = Vector3(0.020, 0.190, 0.270)
		crest_col = Vector3(0.09, 0.45, 0.51)
	if story_mode_active and story_mission_id < 10 and not network_mode_enabled:
		var chapter1_palettes := [
			{"tint":Vector3(1.05, 1.06, 0.96), "deep":Vector3(0.035, 0.21, 0.28), "crest":Vector3(0.13, 0.50, 0.54)},
			{"tint":Vector3(0.94, 1.04, 0.98), "deep":Vector3(0.020, 0.19, 0.21), "crest":Vector3(0.10, 0.45, 0.41)},
			{"tint":Vector3(0.90, 0.98, 1.12), "deep":Vector3(0.018, 0.11, 0.27), "crest":Vector3(0.07, 0.32, 0.52)},
			{"tint":Vector3(1.00, 1.02, 1.06), "deep":Vector3(0.030, 0.20, 0.33), "crest":Vector3(0.15, 0.52, 0.62)},
			{"tint":Vector3(0.92, 0.92, 0.90), "deep":Vector3(0.055, 0.14, 0.17), "crest":Vector3(0.14, 0.29, 0.31)},
			{"tint":Vector3(1.08, 1.00, 0.88), "deep":Vector3(0.048, 0.18, 0.22), "crest":Vector3(0.18, 0.43, 0.44)},
			{"tint":Vector3(0.90, 1.08, 0.98), "deep":Vector3(0.020, 0.22, 0.24), "crest":Vector3(0.12, 0.55, 0.49)},
			{"tint":Vector3(0.64, 0.72, 0.94), "deep":Vector3(0.010, 0.045, 0.13), "crest":Vector3(0.045, 0.14, 0.29)},
			{"tint":Vector3(0.84, 0.88, 1.02), "deep":Vector3(0.028, 0.105, 0.18), "crest":Vector3(0.095, 0.25, 0.37)},
			{"tint":Vector3(0.78, 0.86, 0.96), "deep":Vector3(0.020, 0.095, 0.16), "crest":Vector3(0.08, 0.29, 0.37)}
		]
		var pal: Dictionary = chapter1_palettes[clampi(story_mission_id, 0, chapter1_palettes.size() - 1)]
		ocean_tint = pal["tint"]
		deep_col = pal["deep"]
		crest_col = pal["crest"]
	ocean_material.set_shader_parameter("u_tint", ocean_tint)
	ocean_material.set_shader_parameter("u_deep_col", deep_col)
	ocean_material.set_shader_parameter("u_crest_col", crest_col)
	ocean_rect.material = ocean_material
	game_layer.add_child(ocean_rect)

func _create_decorative_pier(pier_position: Vector2, pier_rotation: float = 0.0, story_start: bool = false) -> void:
	var pier := Sprite2D.new()
	pier.texture = STORY_START_PIER_TEXTURE if story_start else PIER_TEXTURE
	pier.position = pier_position
	pier.rotation = pier_rotation
	# The opening mission gets a long, broad, clearly readable departure pier layered over the sandy shore.
	pier.scale = Vector2(0.27, 0.27) if story_start else Vector2(0.55, 0.55)
	pier.z_index = 6 if story_start else 3
	game_layer.add_child(pier)

func _create_secret_cove_landmark(cove_position: Vector2) -> void:
	var cove_surf := ShorelineFxScript.new()
	cove_surf.base_radius = 96.0
	cove_surf.position = cove_position
	cove_surf.z_index = 1
	game_layer.add_child(cove_surf)

	var cove_sprite := Sprite2D.new()
	cove_sprite.texture = SECRET_COVE
	cove_sprite.position = cove_position
	cove_sprite.scale = Vector2(0.62, 0.62)
	cove_sprite.z_index = 2
	cove_sprite.name = "SecretCove"
	game_layer.add_child(cove_sprite)

func _create_map_decor(kind: String, pos: Vector2, sz: Vector2 = Vector2(120.0, 60.0), rot: float = 0.0, col: Color = Color(0.82, 0.74, 0.52, 0.24), z: int = 1) -> void:
	var decor := MapDecorScript.new()
	decor.decor_type = kind
	decor.position = pos
	decor.decor_size = sz
	decor.rotation = rot
	decor.decor_color = col
	decor.z_index = z
	game_layer.add_child(decor)

func _create_blocking_breakwater(pos: Vector2, sz: Vector2, rot: float = 0.0) -> void:
	_create_map_decor("breakwater", pos, sz, rot, Color.WHITE, 3)
	var body := StaticBody2D.new()
	body.position = pos
	body.rotation = rot
	body.collision_layer = 1
	body.collision_mask = 0
	var col := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = sz
	col.shape = rect
	body.add_child(col)
	game_layer.add_child(body)
	island_data.append({"position": pos, "radius": maxf(sz.x, sz.y) * 0.52})

func _build_chapter1_map(mission_id: int) -> void:
	match mission_id:
		0:
			# Миссия 1: Береговой остров и причал внизу по центру, откуда отплывает Эдвард
			_create_blocking_island(ISLAND_A, Vector2(1440.0, 1560.0), 0.54, 112.0)
			_create_decorative_pier(Vector2(1440.0, 1455.0), PI, true)
			_create_map_decor("sandbar", Vector2(1440.0, 1488.0), Vector2(260.0, 110.0), 0.0, Color("#d9b878"), 2)
			_create_map_decor("fishing_net", Vector2(1190.0, 1545.0), Vector2(110.0, 50.0), -0.2, Color("#a88b5d"), 5)
			_create_map_decor("wreck_shadow", Vector2(1680.0, 1535.0), Vector2(90.0, 34.0), 0.25, Color("#80664b"), 4)
			_create_map_decor("signal_fire", Vector2(1260.0, 1580.0), Vector2(50.0, 50.0), 0.0, Color("#d18b48"), 5)
			_create_blocking_island(ISLAND_A, Vector2(880.0, 520.0), 0.26, 37.0)
			_create_blocking_island(ISLAND_C, Vector2(2000.0, 520.0), 0.25, 36.0)
			_create_blocking_island(ISLAND_C, Vector2(740.0, 1260.0), 0.27, 39.0)
			_create_blocking_island(ISLAND_A, Vector2(2140.0, 1260.0), 0.28, 40.0)
		1:
			# Миссия 2: Закрытая подковообразная бухта засады
			_create_blocking_island(ISLAND_B, Vector2(760.0, 420.0), 0.31, 44.0)
			_create_blocking_island(ISLAND_A, Vector2(1140.0, 290.0), 0.27, 39.0)
			_create_blocking_island(ISLAND_A, Vector2(1740.0, 290.0), 0.27, 39.0)
			_create_blocking_island(ISLAND_B, Vector2(2140.0, 420.0), 0.31, 44.0)
			_create_blocking_island(ISLAND_C, Vector2(680.0, 1040.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_C, Vector2(2200.0, 1040.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_B, Vector2(1020.0, 1360.0), 0.28, 40.0)
			_create_blocking_island(ISLAND_B, Vector2(1860.0, 1360.0), 0.28, 40.0)
		2:
			# Миссия 3: Гряда островов между бухтой и открытым морем
			_create_blocking_island(ISLAND_B, Vector2(1040.0, 240.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_B, Vector2(1040.0, 560.0), 0.27, 39.0)
			_create_blocking_island(ISLAND_B, Vector2(1040.0, 1080.0), 0.27, 39.0)
			_create_blocking_island(ISLAND_B, Vector2(1040.0, 1390.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_A, Vector2(1980.0, 380.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_C, Vector2(2160.0, 820.0), 0.28, 40.0)
			_create_blocking_island(ISLAND_B, Vector2(1960.0, 1280.0), 0.30, 43.0)
		3:
			# Миссия 4: Треугольный архипелаг Чёрного Вымпела
			_create_blocking_island(ISLAND_A, Vector2(1440.0, 300.0), 0.32, 46.0)
			_create_blocking_island(ISLAND_C, Vector2(1260.0, 420.0), 0.24, 34.0)
			_create_blocking_island(ISLAND_C, Vector2(1620.0, 420.0), 0.24, 34.0)
			_create_blocking_island(ISLAND_B, Vector2(760.0, 1120.0), 0.32, 46.0)
			_create_blocking_island(ISLAND_A, Vector2(960.0, 1240.0), 0.25, 36.0)
			_create_blocking_island(ISLAND_B, Vector2(2120.0, 1120.0), 0.32, 46.0)
			_create_blocking_island(ISLAND_C, Vector2(1920.0, 1240.0), 0.25, 36.0)
		4:
			# Миссия 5: Железные рифы и узкие каменные коридоры
			_create_blocking_island(ISLAND_B, Vector2(620.0, 420.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_B, Vector2(1140.0, 420.0), 0.31, 44.0)
			_create_blocking_island(ISLAND_B, Vector2(1740.0, 420.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_B, Vector2(2260.0, 420.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_B, Vector2(620.0, 1180.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_B, Vector2(1140.0, 1180.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_B, Vector2(1740.0, 1180.0), 0.31, 44.0)
			_create_blocking_island(ISLAND_B, Vector2(2260.0, 1180.0), 0.29, 42.0)
		5:
			# Миссия 6: Рыбацкая стоянка Гордона с причалами
			_create_decorative_pier(Vector2(640.0, 450.0), 0.45)
			_create_decorative_pier(Vector2(820.0, 1220.0), -0.35)
			_create_blocking_island(ISLAND_C, Vector2(540.0, 330.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_A, Vector2(1160.0, 300.0), 0.27, 39.0)
			_create_blocking_island(ISLAND_C, Vector2(2180.0, 380.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_A, Vector2(700.0, 1260.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_C, Vector2(1720.0, 1280.0), 0.28, 40.0)
			_create_blocking_island(ISLAND_B, Vector2(2360.0, 1060.0), 0.29, 42.0)
		6:
			# Миссия 7: Северная тайная лагуна, окружённая кольцом островов
			_create_secret_cove_landmark(Vector2(2360.0, 300.0))
			_create_blocking_island(ISLAND_A, Vector2(1940.0, 260.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_B, Vector2(2040.0, 580.0), 0.28, 40.0)
			_create_blocking_island(ISLAND_C, Vector2(2460.0, 680.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_C, Vector2(820.0, 380.0), 0.28, 40.0)
			_create_blocking_island(ISLAND_A, Vector2(600.0, 980.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_B, Vector2(1380.0, 1300.0), 0.28, 40.0)
			_create_blocking_island(ISLAND_C, Vector2(2160.0, 1260.0), 0.30, 43.0)
		7:
			# Миссия 8: Ночное побережье и узкие проходы засады
			_create_blocking_island(ISLAND_B, Vector2(720.0, 300.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_B, Vector2(1440.0, 260.0), 0.31, 44.0)
			_create_blocking_island(ISLAND_B, Vector2(2160.0, 300.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_C, Vector2(540.0, 820.0), 0.28, 40.0)
			_create_blocking_island(ISLAND_C, Vector2(2340.0, 820.0), 0.28, 40.0)
			_create_blocking_island(ISLAND_B, Vector2(840.0, 1320.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_B, Vector2(2040.0, 1320.0), 0.30, 43.0)
		8:
			# Миссия 9: Отмель у старого маяка и обломки кораблей
			_create_map_decor("wreck_shadow", Vector2(1060.0, 1120.0), Vector2(110.0, 40.0), 0.35)
			_create_map_decor("wreck_shadow", Vector2(640.0, 1020.0), Vector2(110.0, 40.0), -0.5)
			var landmark_wreck := WreckScript.new()
			landmark_wreck.position = Vector2(920.0, 1180.0)
			landmark_wreck.z_index = 4
			game_layer.add_child(landmark_wreck)
			_create_blocking_island(ISLAND_B, Vector2(480.0, 1280.0), 0.32, 46.0)
			_create_blocking_island(ISLAND_B, Vector2(680.0, 420.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_A, Vector2(1260.0, 340.0), 0.27, 39.0)
			_create_blocking_island(ISLAND_C, Vector2(1980.0, 360.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_B, Vector2(2380.0, 760.0), 0.28, 40.0)
			_create_blocking_island(ISLAND_A, Vector2(2140.0, 1240.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_B, Vector2(1540.0, 1320.0), 0.27, 39.0)
		9:
			# Миссия 10: Внешняя гряда рифов на границе главы
			_create_blocking_island(ISLAND_B, Vector2(560.0, 1280.0), 0.31, 44.0)
			_create_blocking_island(ISLAND_A, Vector2(860.0, 1020.0), 0.28, 40.0)
			_create_blocking_island(ISLAND_B, Vector2(1040.0, 480.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_B, Vector2(1440.0, 280.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_A, Vector2(1840.0, 480.0), 0.30, 43.0)
			_create_blocking_island(ISLAND_B, Vector2(2040.0, 1020.0), 0.29, 42.0)
			_create_blocking_island(ISLAND_B, Vector2(2340.0, 1280.0), 0.31, 44.0)
			_create_blocking_island(ISLAND_C, Vector2(460.0, 520.0), 0.27, 39.0)
			_create_blocking_island(ISLAND_C, Vector2(2420.0, 520.0), 0.27, 39.0)

func _add_chapter1_map_details(mission_id: int) -> void:
	# Decorative navigation landmarks make every battle map easier to read without
	# adding invisible collision walls or blocking the player's sailing lanes.
	match mission_id:
		0:
			_create_map_decor("buoy", Vector2(1110.0, 1380.0), Vector2(34.0, 34.0), 0.0, Color("#e9b65f"), 4)
			_create_map_decor("buoy", Vector2(1770.0, 1380.0), Vector2(34.0, 34.0), 0.0, Color("#e9b65f"), 4)
			_create_map_decor("sandbar", Vector2(1440.0, 1285.0), Vector2(300.0, 80.0), 0.0, Color("#dfc28b"), 1)
		1:
			_create_map_decor("breakwater", Vector2(1440.0, 150.0), Vector2(520.0, 34.0), 0.08, Color.WHITE, 3)
			_create_map_decor("buoy", Vector2(900.0, 1110.0), Vector2(34.0, 34.0), 0.0, Color.WHITE, 4)
			_create_map_decor("buoy", Vector2(1980.0, 1110.0), Vector2(34.0, 34.0), 0.0, Color.WHITE, 4)
		2:
			_create_map_decor("reef_line", Vector2(1440.0, 190.0), Vector2(820.0, 28.0), 0.0, Color.WHITE, 2)
			_create_map_decor("reef_line", Vector2(1440.0, 1435.0), Vector2(820.0, 28.0), 0.0, Color.WHITE, 2)
			_create_map_decor("buoy", Vector2(1440.0, 800.0), Vector2(34.0, 34.0), 0.0, Color("#a9e3e7"), 4)
		3:
			_create_map_decor("signal_fire", Vector2(1440.0, 620.0), Vector2(60.0, 60.0), 0.0, Color("#d18b48"), 4)
			_create_map_decor("buoy", Vector2(980.0, 820.0), Vector2(34.0, 34.0), 0.0, Color("#c84c36"), 4)
			_create_map_decor("buoy", Vector2(1900.0, 820.0), Vector2(34.0, 34.0), 0.0, Color("#c84c36"), 4)
		4:
			_create_map_decor("reef_line", Vector2(1440.0, 805.0), Vector2(900.0, 36.0), -0.02, Color("#a9c5c6"), 2)
			_create_map_decor("wreck_shadow", Vector2(920.0, 770.0), Vector2(118.0, 44.0), -0.3, Color("#725f4e"), 4)
			_create_map_decor("wreck_shadow", Vector2(1970.0, 870.0), Vector2(118.0, 44.0), 0.4, Color("#725f4e"), 4)
		5:
			_create_map_decor("fishing_net", Vector2(980.0, 500.0), Vector2(180.0, 58.0), 0.2, Color("#b69c70"), 4)
			_create_map_decor("fishing_net", Vector2(1850.0, 1160.0), Vector2(180.0, 58.0), -0.3, Color("#b69c70"), 4)
			_create_map_decor("signal_fire", Vector2(640.0, 700.0), Vector2(52.0, 52.0), 0.0, Color("#d18b48"), 4)
		6:
			_create_map_decor("signal_fire", Vector2(430.0, 230.0), Vector2(56.0, 56.0), 0.0, Color("#e4d7a1"), 3)
			_create_map_decor("buoy", Vector2(2190.0, 520.0), Vector2(34.0, 34.0), 0.0, Color("#8ee3bf"), 4)
			_create_map_decor("buoy", Vector2(2500.0, 900.0), Vector2(34.0, 34.0), 0.0, Color("#8ee3bf"), 4)
		7:
			_create_map_decor("signal_fire", Vector2(460.0, 300.0), Vector2(58.0, 58.0), 0.0, Color("#d18b48"), 4)
			_create_map_decor("signal_fire", Vector2(2420.0, 300.0), Vector2(58.0, 58.0), 0.0, Color("#d18b48"), 4)
			_create_map_decor("reef_line", Vector2(1440.0, 810.0), Vector2(980.0, 40.0), 0.0, Color("#6e82a2"), 1)
		8:
			_create_map_decor("lighthouse", Vector2(2380.0, 260.0), Vector2(90.0, 90.0), 0.0, Color("#e4d7a1"), 3)
			_create_map_decor("wreck_shadow", Vector2(1330.0, 920.0), Vector2(180.0, 54.0), 0.5, Color("#52616c"), 4)
			_create_map_decor("wreck_shadow", Vector2(1710.0, 1100.0), Vector2(160.0, 50.0), -0.35, Color("#52616c"), 4)
		9:
			_create_map_decor("reef_line", Vector2(1440.0, 160.0), Vector2(1040.0, 42.0), 0.0, Color("#9cb9c4"), 2)
			_create_map_decor("reef_line", Vector2(1440.0, 1460.0), Vector2(1040.0, 42.0), 0.0, Color("#9cb9c4"), 2)
			_create_map_decor("lighthouse", Vector2(1440.0, 820.0), Vector2(92.0, 92.0), 0.0, Color("#e4d7a1"), 3)
			_create_map_decor("buoy", Vector2(960.0, 800.0), Vector2(34.0, 34.0), 0.0, Color("#e7b65f"), 4)
			_create_map_decor("buoy", Vector2(1920.0, 800.0), Vector2(34.0, 34.0), 0.0, Color("#e7b65f"), 4)

func _build_later_story_islands(mission_id: int) -> void:
	# Every mission in chapters II-VI gets a different readable archipelago layout.
	var rng := RandomNumberGenerator.new()
	rng.seed = 1847 + mission_id * 104729
	var count := rng.randi_range(5, 7)
	var used: Array[Vector2] = []
	for i in range(count):
		var pos := Vector2.ZERO
		var attempts := 0
		while attempts < 20:
			pos = Vector2(rng.randf_range(420.0, 2460.0), rng.randf_range(260.0, 1360.0))
			var spaced := true
			for prior in used:
				if prior.distance_to(pos) < 300.0:
					spaced = false
					break
			if spaced:
				break
			attempts += 1
		used.append(pos)
		var scale := rng.randf_range(0.25, 0.32)
		var radius := rng.randf_range(37.0, 46.0)
		var texture: Texture2D = [ISLAND_A, ISLAND_B, ISLAND_C][rng.randi_range(0, 2)]
		_create_blocking_island(texture, pos, scale, radius)

func _build_story_ambience(mission_id: int) -> void:
	# Deterministic per-mission details: varied coast debris and navigation markers, never dense tree clusters.
	var rng := RandomNumberGenerator.new()
	rng.seed = 73021 + mission_id * 7919
	var decor_kinds := ["wreck_shadow", "fishing_net", "buoy", "signal_fire", "lighthouse", "reef_line", "sandbar"]
	for i in range(9):
		var kind: String = decor_kinds[(i + mission_id) % decor_kinds.size()]
		var pos := Vector2(rng.randf_range(260.0, 2620.0), rng.randf_range(220.0, 1390.0))
		var size := Vector2(rng.randf_range(70.0, 150.0), rng.randf_range(28.0, 72.0))
		_create_map_decor(kind, pos, size, rng.randf_range(-0.8, 0.8), Color("#c5a778"), 2)

func _build_convoy_map() -> void:
	# Trade Strait map: keep the central convoy corridor (y 540..1080) clear of obstacles.
	_create_decorative_pier(Vector2(108.0, 620.0), PI * 0.5)
	_create_decorative_pier(Vector2(108.0, 810.0), PI * 0.5)
	_create_decorative_pier(Vector2(108.0, 1000.0), PI * 0.5)
	_create_decorative_pier(Vector2(2790.0, 620.0), -PI * 0.5)
	_create_decorative_pier(Vector2(2790.0, 810.0), -PI * 0.5)
	_create_decorative_pier(Vector2(2790.0, 1000.0), -PI * 0.5)

	# Harbor beacons and channel buoys guiding the 3 convoy lanes
	_create_map_decor("signal_fire", Vector2(180.0, 490.0), Vector2(64.0, 64.0), 0.0, Color.WHITE, 4)
	_create_map_decor("signal_fire", Vector2(180.0, 1130.0), Vector2(64.0, 64.0), 0.0, Color.WHITE, 4)
	_create_map_decor("lighthouse", Vector2(2710.0, 470.0), Vector2(80.0, 80.0), 0.0, Color.WHITE, 4)
	_create_map_decor("lighthouse", Vector2(2710.0, 1150.0), Vector2(80.0, 80.0), 0.0, Color.WHITE, 4)
	for bx in [520.0, 1040.0, 1560.0, 2080.0, 2500.0]:
		_create_map_decor("buoy", Vector2(bx, 535.0), Vector2(24.0, 24.0), 0.0, Color.WHITE, 3)
		_create_map_decor("buoy", Vector2(bx, 1085.0), Vector2(24.0, 24.0), 0.0, Color.WHITE, 3)

	# Northern fortified archipelago & reefs
	_create_map_decor("sandbar", Vector2(460.0, 290.0), Vector2(190.0, 85.0), 0.25, Color("#d4b47c"), 1)
	_create_map_decor("reef_line", Vector2(1260.0, 390.0), Vector2(240.0, 18.0), -0.14, Color.WHITE, 1)
	_create_map_decor("wreck_shadow", Vector2(1840.0, 360.0), Vector2(110.0, 48.0), 0.38, Color.WHITE, 1)
	_create_blocking_island(ISLAND_A, Vector2(540.0, 250.0), 0.28, 40.0)
	_create_blocking_island(ISLAND_B, Vector2(1120.0, 220.0), 0.30, 43.0)
	_create_blocking_island(ISLAND_C, Vector2(1680.0, 260.0), 0.27, 39.0)
	_create_blocking_island(ISLAND_A, Vector2(2260.0, 240.0), 0.29, 42.0)
	_create_blocking_breakwater(Vector2(840.0, 415.0), Vector2(170.0, 28.0), 0.08)
	_create_blocking_breakwater(Vector2(2040.0, 420.0), Vector2(180.0, 28.0), -0.06)

	# Southern pirate rocks & shoals
	_create_map_decor("sandbar", Vector2(720.0, 1340.0), Vector2(200.0, 90.0), -0.20, Color("#cfa972"), 1)
	_create_map_decor("reef_line", Vector2(1620.0, 1230.0), Vector2(250.0, 18.0), 0.12, Color.WHITE, 1)
	_create_map_decor("fishing_net", Vector2(2360.0, 1280.0), Vector2(120.0, 20.0), -0.35, Color.WHITE, 2)
	_create_blocking_island(ISLAND_B, Vector2(620.0, 1360.0), 0.29, 42.0)
	_create_blocking_island(ISLAND_C, Vector2(1240.0, 1380.0), 0.28, 40.0)
	_create_blocking_island(ISLAND_A, Vector2(1860.0, 1350.0), 0.30, 43.0)
	_create_blocking_island(ISLAND_B, Vector2(2420.0, 1360.0), 0.27, 39.0)
	_create_blocking_breakwater(Vector2(940.0, 1205.0), Vector2(170.0, 28.0), -0.07)
	_create_blocking_breakwater(Vector2(2140.0, 1200.0), Vector2(175.0, 28.0), 0.06)

func _build_map_landmarks() -> void:
	if story_mode_active and not network_mode_enabled:
		if story_mission_id < 10:
			_build_chapter1_map(story_mission_id)
			_add_chapter1_map_details(story_mission_id)
			_build_story_ambience(story_mission_id)
		elif story_mission_id == 10:
			_build_chapter2_mission1_map()
		elif story_mission_id >= 11 and story_mission_id <= 19:
			_build_chapter2_map_for_mission(story_mission_id)
		elif story_mission_id >= 20 and story_mission_id <= 27:
			_build_chapter3_map_for_mission(story_mission_id)
		else:
			_create_secret_cove_landmark(SECRET_COVE_POSITION)
			_build_later_story_islands(story_mission_id)
		_populate_sea_ambience_decor(story_mission_id + 1)
		return
	if game_mode_id == "convoy":
		_build_convoy_map()
		_populate_sea_ambience_decor(99)
		return
	_create_secret_cove_landmark(SECRET_COVE_POSITION)
	_create_blocking_island(ISLAND_A, Vector2(820.0, 320.0), 0.27, 39.0)
	_create_blocking_island(ISLAND_B, Vector2(1110.0, 1260.0), 0.29, 42.0)
	_create_blocking_island(ISLAND_C, Vector2(1900.0, 350.0), 0.26, 38.0)
	_create_blocking_island(ISLAND_A, Vector2(2320.0, 970.0), 0.30, 43.0)
	_create_blocking_island(ISLAND_B, Vector2(650.0, 1190.0), 0.27, 39.0)
	_create_blocking_island(ISLAND_C, Vector2(2110.0, 1390.0), 0.28, 40.0)
	_populate_sea_ambience_decor(voyage + 100)

func _populate_sea_ambience_decor(seed_id: int) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 4200 + seed_id * 137
	var decor_kinds := ["sea_rocks", "floating_crates", "kelp_patch", "seagulls", "buoy", "sandbar"]
	var placed := 0
	var attempts := 0
	while placed < 16 and attempts < 90:
		attempts += 1
		var pos := Vector2(rng.randf_range(190.0, 2690.0), rng.randf_range(170.0, 1450.0))
		if pos.distance_to(Vector2(1440.0, 810.0)) < 180.0:
			continue
		var blocked := false
		for isl in island_data:
			if pos.distance_to(isl["position"]) < float(isl["radius"]) + 95.0:
				blocked = true
				break
		if blocked:
			continue
		var kind: String = decor_kinds[(placed + seed_id) % decor_kinds.size()]
		var sz := Vector2(120.0, 56.0) if kind == "sandbar" else Vector2(48.0, 48.0)
		var col := Color("#d8bc82") if kind == "sandbar" else Color.WHITE
		var z := 1 if kind in ["sandbar", "kelp_patch"] else (6 if kind == "seagulls" else 3)
		_create_map_decor(kind, pos, sz, rng.randf_range(-0.6, 0.6), col, z)
		placed += 1

func _create_blocking_island(texture: Texture2D, island_position: Vector2, sprite_scale: float, collision_radius: float) -> void:
	var island := StaticBody2D.new()
	island.name = "BlockingIsland"
	island.position = island_position
	island.collision_layer = 1
	island.collision_mask = 0
	island.z_index = 4

	var surf := ShorelineFxScript.new()
	surf.base_radius = collision_radius * 1.18
	surf.z_index = -1
	island.add_child(surf)

	var sprite := Sprite2D.new()
	sprite.texture = STORY_ISLAND if story_mode_active and not network_mode_enabled else texture
	if story_mode_active and not network_mode_enabled and not (story_mission_id == 0 and island_position.y > 1500.0):
		sprite.rotation = randf_range(-PI, PI)
		var island_tints := [Color(1.0, 1.0, 1.0), Color(0.92, 0.97, 1.0), Color(1.0, 0.96, 0.87), Color(0.91, 1.0, 0.93)]
		sprite.modulate = island_tints[randi_range(0, island_tints.size() - 1)]
	var story_scale := 1.0
	if story_mode_active and not network_mode_enabled:
		story_scale = 1.95 if story_mission_id == 0 and island_position.y > 1500.0 else 0.99
	sprite.scale = Vector2.ONE * sprite_scale * story_scale
	island.add_child(sprite)

	var collision := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = collision_radius
	collision.shape = circle
	island.add_child(collision)
	game_layer.add_child(island)
	island_data.append({"position": island_position, "radius": collision_radius})

func _apply_fog_visibility() -> void:
	if not is_instance_valid(game_layer):
		return
	if not anti_fog_active and not fog_visibility_applied:
		return
	for world_object in game_layer.get_children():
		var world_item := world_object as CanvasItem
		if world_item == null:
			continue
		if world_item == player:
			world_item.visible = true
		else:
			world_item.visible = not anti_fog_active
	fog_visibility_applied = anti_fog_active

func _update_fog_overlay() -> void:
	if not is_instance_valid(fog_overlay) or not is_instance_valid(player):
		return
	fog_overlay.visible = anti_fog_active
	if anti_fog_active and is_instance_valid(fog_material):
		var viewport_size := get_viewport_rect().size
		var screen_position := player.get_global_transform_with_canvas().origin
		fog_material.set_shader_parameter("reveal_center", screen_position / viewport_size)

func _spawn_treasure() -> void:
	if story_mode_active and not network_mode_enabled:
		return
	var pos := Vector2(480, 270)
	var found_spot := false
	for attempt in range(35):
		pos = Vector2(randf_range(75.0, 2805.0), randf_range(78.0, 1540.0))
		if _is_treasure_spot_clear(pos):
			found_spot = true
			break
	if found_spot:
		_spawn_treasure_at(pos)

func _spawn_treasure_at(pos: Vector2) -> void:
	if story_mode_active and not network_mode_enabled:
		return
	var treasure := TreasureScript.new()
	treasure.position = pos
	treasure.z_index = 6
	treasure.network_id = next_network_treasure_id
	next_network_treasure_id += 1
	treasure.collected.connect(_on_treasure_collected)
	game_layer.add_child(treasure)

func _spawn_story_regeneration_powerup() -> void:
	if not is_instance_valid(player) or not is_instance_valid(game_layer):
		return
	for existing in get_tree().get_nodes_in_group("powerups"):
		if is_instance_valid(existing) and str(existing.get("powerup_type")) == "regeneration":
			return
	var pos := player.global_position
	var found_spot := false
	for attempt in range(25):
		var angle := randf_range(0.0, TAU)
		var dist := randf_range(160.0, 460.0)
		var candidate := player.global_position + Vector2.RIGHT.rotated(angle) * dist
		candidate.x = clampf(candidate.x, 85.0, 2795.0)
		candidate.y = clampf(candidate.y, 85.0, 1535.0)
		if _is_treasure_spot_clear(candidate):
			pos = candidate
			found_spot = true
			break
	if not found_spot:
		pos = Vector2(clampf(player.global_position.x + 120.0, 85.0, 2795.0), clampf(player.global_position.y, 85.0, 1535.0))
	_spawn_powerup_at(pos, "regeneration", true)

func _spawn_powerup() -> void:
	if story_mode_active and not network_mode_enabled:
		_spawn_story_regeneration_powerup()
		return
	var pos := Vector2(480, 270)
	var found_spot := false
	for attempt in range(35):
		pos = Vector2(randf_range(75.0, 2805.0), randf_range(78.0, 1540.0))
		if _is_treasure_spot_clear(pos):
			found_spot = true
			break
	if not found_spot:
		return
	var types := ["wind", "magnet", "lucky", "powerful_core", "protective_hull", "rapid_reload", "double_coins", "anti_anchor", "anti_headwind", "anti_fog", "anti_reload_curse"]
	var chosen_type: String = types[randi_range(0, types.size() - 1)]
	_spawn_powerup_at(pos, chosen_type)

func _spawn_powerup_at(pos: Vector2, powerup_type: String, force_spawn: bool = false) -> void:
	var existing_powerups := get_tree().get_nodes_in_group("powerups")
	if powerup_type == "regeneration":
		for existing in existing_powerups:
			if is_instance_valid(existing) and str(existing.get("powerup_type")) == "regeneration":
				return
	var powerup_cap := 4 if _is_mobile_platform() else 6
	if existing_powerups.size() >= powerup_cap and not force_spawn:
		return
	if force_spawn and existing_powerups.size() >= powerup_cap:
		for existing in existing_powerups:
			if is_instance_valid(existing) and str(existing.get("powerup_type")) != "regeneration":
				existing.queue_free()
				break
	var powerup := PowerupScript.new()
	powerup.set("powerup_type", powerup_type)
	powerup.position = pos
	powerup.z_index = 7
	powerup.network_id = next_network_powerup_id
	next_network_powerup_id += 1
	powerup.collected.connect(_on_powerup_collected)
	game_layer.add_child(powerup)

func _spawn_enemy() -> void:
	_spawn_enemy_of_kind(_choose_enemy_type())

func _spawn_kraken_boss() -> void:
	if kraken_boss_spawned or not is_instance_valid(player) or not is_instance_valid(game_layer):
		return
	kraken_boss_spawned = true
	kraken_defeated = false
	kraken_boss = KrakenBossScript.new()
	kraken_boss.setup(player)
	if story_mode_active and network_mode_enabled:
		kraken_boss.hp *= 1.5
		kraken_boss.max_hp *= 1.5
	kraken_boss.z_index = 8
	kraken_boss.defeated.connect(_on_kraken_defeated)
	kraken_boss.player_hit.connect(_on_kraken_player_hit)
	game_layer.add_child(kraken_boss)
	kraken_boss.global_position = player.global_position + Vector2(260.0, -18.0)
	kraken_lightning_timer = 1.2
	kraken_lightning_warning_remaining = 0.0
	kraken_lightning_flash_remaining = 0.0
	kraken_lightning_warning_active = false
	if is_instance_valid(kraken_health_panel):
		kraken_health_panel.visible = true
	_show_notification(_t("kraken_emerges"))
	camera_shake = maxf(camera_shake, 12.0)
func _start_iron_king_intro() -> void:
	var lines: Array[Dictionary] = [
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Вот он... Железный король. Его двигатель питается украденными технологиями.", "There he is... the Iron King. His engine runs on stolen technology.", "Міне, ол... Темір патша. Оның қозғалтқышы ұрланған технологиямен жұмыс істейді."), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Тогда мы остановим его здесь. Приготовься!", "Then we stop him here. Prepare yourself!", "Онда оны осы жерде тоқтатамыз. Дайындал!"), "color":Color("#ffe49e")},
		{"speaker":"Железный король", "text":_chapter2_text("Рейн! Ты слишком далеко зашёл. Твой путь заканчивается здесь.", "Rein! You have gone too far. Your journey ends here.", "Рейн! Сен тым алысқа бардың. Жолың осы жерде аяқталады."), "color":Color("#ff9074")}
	]
	_start_story_dialogue_lines(lines, "iron_king_intro_complete")

func _start_iron_king_finale() -> void:
	var lines: Array[Dictionary] = [
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Двигатель остановлен... Железный король больше не отдаёт приказы.", "The engine is silent... the Iron King can command no more.", "Қозғалтқыш тоқтады... Темір патша енді бұйрық бере алмайды."), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Посмотри на эти документы. Томас знал о Железном короле ещё до начала наших приключений.", "Look at these documents. Thomas knew about the Iron King before our journey even began.", "Мына құжаттарға қара. Томас Темір патша туралы біздің сапарымыз басталмай тұрып-ақ білген."), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Здесь есть ещё одно имя... Кто-то отдавал приказы самому королю.", "There's another name here... someone was giving orders to the King himself.", "Мұнда тағы бір есім бар... Біреу патшаның өзіне бұйрық берген."), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Если Железный король был лишь исполнителем, кто стоял над ним?", "If the Iron King was only carrying out orders, who was above him?", "Егер Темір патша тек бұйрықты орындаушы болса, оның үстінде кім тұрды?"), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Ответа нет. Имя стёрто. Но это ещё не конец, капитан.", "There's no answer. The name has been erased. But this isn't over, captain.", "Жауабы жоқ. Есім өшірілген. Бірақ бұл әлі соңы емес, капитан."), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Тогда узнаем, кто скрывается за этой короной.", "Then we'll find out who is hiding behind that crown.", "Онда тәждің артында кім тұрғанын анықтаймыз."), "color":Color("#ffe49e")}
	]
	_start_story_dialogue_lines(lines, "complete_iron_king_finale")

func _spawn_iron_king_boss() -> void:
	if iron_king_defeated or is_instance_valid(iron_king_boss) or not is_instance_valid(player) or not is_instance_valid(game_layer):
		return
	iron_king_boss = IronKingBossScript.new()
	iron_king_boss.setup(player)
	if story_mode_active and network_mode_enabled:
		iron_king_boss.hp *= 1.5
		iron_king_boss.max_hp *= 1.5
	iron_king_boss.z_index = 8
	iron_king_boss.defeated.connect(_on_iron_king_defeated)
	iron_king_boss.phase_changed.connect(_on_iron_king_phase_changed)
	iron_king_boss.player_hit.connect(_on_iron_king_player_hit)
	game_layer.add_child(iron_king_boss)
	iron_king_boss.global_position = player.global_position + Vector2(420.0, -20.0)
	if is_instance_valid(kraken_health_panel):
		kraken_health_panel.visible = true
	_show_notification(_chapter2_text("ЖЕЛЕЗНЫЙ КОРОЛЬ ПОЯВИЛСЯ!", "THE IRON KING HAS ARRIVED!", "ТЕМІР ПАТША КЕЛДІ!"))
	camera_shake = maxf(camera_shake, 15.0)
	_update_hud()

func _on_iron_king_phase_changed(phase: int) -> void:
	var phase_names := ["", _chapter2_text("ЖЕЛЕЗНАЯ КРЕПОСТЬ", "IRON FORTRESS", "ТЕМІР БЕКІНІСІ"), _chapter2_text("ПЕРЕГРУЗКА", "OVERLOAD", "ҚАЙТА ЖҮКТЕЛУ"), _chapter2_text("ПОСЛЕДНИЙ ПРИКАЗ", "THE FINAL ORDER", "СОҢҒЫ БҰЙРЫҚ")]
	_show_notification(_chapter2_text("ФАЗА %d: %s" % [phase, phase_names[clampi(phase, 1, 3)]], "PHASE %d: %s" % [phase, phase_names[clampi(phase, 1, 3)]], "%d-ФАЗА: %s" % [phase, phase_names[clampi(phase, 1, 3)]]))
	camera_shake = maxf(camera_shake, 8.0)
	_update_hud()

func _on_iron_king_player_hit(_amount: float) -> void:
	camera_shake = maxf(camera_shake, 10.0)

func _on_iron_king_defeated() -> void:
	_record_boss_defeat("iron_king")
	if iron_king_defeated:
		return
	iron_king_defeated = true
	iron_king_boss = null
	chapter2_regen_collected = false
	coins += 750
	_show_notification(_chapter2_text("ЖЕЛЕЗНЫЙ КОРОЛЬ ПОВЕРЖЕН! +750 МОНЕТ • РЕГЕНЕРАЦИЯ ПОЯВИЛАСЬ", "IRON KING DEFEATED! +750 COINS • REGENERATION DROPPED", "ТЕМІР ПАТША ЖЕҢІЛДІ! +750 ТИЫН • ҚАЛПЫНА КЕЛУ ТҮСТІ"))
	_spawn_powerup_at(player.global_position + Vector2(95.0, 20.0) if is_instance_valid(player) else Vector2(1440.0, 810.0), "regeneration", true)
	_save_progress()
	_update_hud()



func _on_kraken_player_hit(_amount: float) -> void:
	camera_shake = maxf(camera_shake, 9.0)

func _on_kraken_defeated() -> void:
	if kraken_defeated:
		return
	kraken_defeated = true
	kraken_boss = null
	kraken_lightning_warning_active = false
	kraken_lightning_warning_remaining = 0.0
	kraken_lightning_flash_remaining = 0.0
	kraken_trophy_count += 1
	run_earned_coins += 250
	_unlock("kraken_slayer", _t("kraken_achievement"))
	_record_boss_defeat("kraken")
	if game_mode_id == "hunt" and is_instance_valid(new_modes_controller):
		new_modes_controller.call("complete_hunt")
	_show_notification(_t("kraken_retreats"))
	if story_mode_active and not network_mode_enabled:
		chapter2_regen_collected = false
		_spawn_powerup_at(player.global_position + Vector2(100.0, 0.0) if is_instance_valid(player) else Vector2(1440.0, 810.0), "regeneration", true)
	_save_progress()
	_update_hud()

func _process_kraken_weather(delta: float) -> void:
	if not is_instance_valid(kraken_boss) or not is_instance_valid(player) or kraken_defeated:
		kraken_lightning_warning_active = false
		kraken_lightning_flash_remaining = maxf(0.0, kraken_lightning_flash_remaining - delta)
		return
	if kraken_lightning_warning_active:
		kraken_lightning_warning_remaining -= delta
		if kraken_lightning_warning_remaining <= 0.0:
			kraken_lightning_warning_active = false
			kraken_lightning_flash_remaining = 0.26
			camera_shake = maxf(camera_shake, 5.0)
			if player.global_position.distance_to(kraken_lightning_position) <= 58.0:
				player.call("take_damage", 8.0)
			if is_instance_valid(kraken_boss):
				kraken_boss.call("try_lightning_hit", kraken_lightning_position, 62.0, 28.0)
			kraken_lightning_timer = randf_range(2.0, 3.4)
	else:
		kraken_lightning_flash_remaining = maxf(0.0, kraken_lightning_flash_remaining - delta)
		kraken_lightning_timer -= delta
		if kraken_lightning_timer <= 0.0:
			var scatter := Vector2(randf_range(-420.0, 420.0), randf_range(-230.0, 230.0))
			kraken_lightning_position = player.global_position + scatter
			kraken_lightning_position.x = clampf(kraken_lightning_position.x, 70.0, 2810.0)
			kraken_lightning_position.y = clampf(kraken_lightning_position.y, 70.0, 1550.0)
			kraken_lightning_warning_active = true
			kraken_lightning_warning_remaining = 0.72


func _try_repair_convoy() -> void:
	if not game_active or game_mode_id != "convoy" or not is_instance_valid(player):
		return
	if network_mode_enabled and not network_is_server:
		if network_peer != null:
			rpc_id(1, "_rpc_request_convoy_repair")
		return
	_apply_convoy_repair_request(player.global_position)

@rpc("any_peer", "call_remote", "reliable")
func _rpc_request_convoy_repair() -> void:
	if not network_mode_enabled or not network_is_server or not game_active or game_mode_id != "convoy":
		return
	var sender_id := multiplayer.get_remote_sender_id()
	var guest_ship := _get_valid_remote_ship(sender_id)
	if sender_id <= 1 or not is_instance_valid(guest_ship):
		return
	_apply_convoy_repair_request(guest_ship.global_position)

func _apply_convoy_repair_request(request_position: Vector2) -> void:
	if convoy_repairs_remaining <= 0:
		_show_notification("РЕМОНТЫ ЗАКОНЧИЛИСЬ" if language != "en" else "NO REPAIRS LEFT")
		return
	if convoy_repair_cooldown > 0.0:
		_show_notification(("ПЕРЕЗАРЯДКА РЕМОНТА: %d СЕК." if language != "en" else "REPAIR COOLDOWN: %d SEC") % int(ceil(convoy_repair_cooldown)))
		return
	var nearest_ship: Node2D = null
	var nearest_distance := INF
	var has_damaged_ship := false
	for convoy_ship in get_tree().get_nodes_in_group("convoy_ships"):
		if not is_instance_valid(convoy_ship) or bool(convoy_ship.get("finished")):
			continue
		var current_hp := float(convoy_ship.get("hp"))
		var maximum_hp := float(convoy_ship.get("max_hp"))
		if current_hp >= maximum_hp - 0.5:
			continue
		has_damaged_ship = true
		var distance: float = request_position.distance_to(convoy_ship.global_position)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest_ship = convoy_ship
	if not has_damaged_ship:
		_show_notification("КОРАБЛИ КОНВОЯ НЕ ПОВРЕЖДЕНЫ" if language != "en" else "CONVOY AT FULL HP")
		return
	var shipwright_lvl := _crew_bonus_level("shipwright")
	var repair_radius := 250.0 + float(shipwright_lvl) * 40.0
	var repair_hp := CONVOY_REPAIR_AMOUNT + float(shipwright_lvl) * 30.0
	if not is_instance_valid(nearest_ship) or nearest_distance > repair_radius:
		_show_notification("ПОДПЛЫВИТЕ БЛИЖЕ К ПОВРЕЖДЁННОМУ КОРАБЛЮ" if language != "en" else "SAIL CLOSER TO A DAMAGED SHIP")
		return
	nearest_ship.call("repair", repair_hp)
	convoy_repairs_remaining -= 1
	convoy_repair_cooldown = CONVOY_REPAIR_COOLDOWN
	if network_mode_enabled and network_is_server:
		rpc("_rpc_convoy_repair_applied", int(nearest_ship.get("lane_index")), convoy_repairs_remaining, convoy_repair_cooldown)
	_show_notification(("КОНВОЙ ОТРЕМОНТИРОВАН: +%d HP" if language != "en" else "CONVOY REPAIRED: +%d HP") % int(repair_hp))

@rpc("authority", "call_remote", "reliable")
func _rpc_convoy_repair_applied(lane_index: int, repairs_left: int, cooldown: float) -> void:
	if not network_mode_enabled or network_is_server or not game_active or game_mode_id != "convoy":
		return
	for convoy_ship in get_tree().get_nodes_in_group("convoy_ships"):
		if is_instance_valid(convoy_ship) and int(convoy_ship.get("lane_index")) == lane_index:
			convoy_ship.repair(CONVOY_REPAIR_AMOUNT)
			break
	convoy_repairs_remaining = maxi(0, repairs_left)
	convoy_repair_cooldown = maxf(0.0, cooldown)

func _on_convoy_ship_arrived() -> void:
	if network_mode_enabled and not network_is_server:
		return
	convoy_completed += 1


func _on_convoy_ship_destroyed() -> void:
	if network_mode_enabled and not network_is_server:
		return
	convoy_lost += 1


func _finish_convoy_mode(success: bool) -> void:
	if convoy_game_finished:
		return
	convoy_game_finished = true
	if story_mode_active and not network_mode_enabled:
		if success:
			story_mission_complete = true
			_release_mobile_inputs()
			if is_instance_valid(mobile_controls):
				mobile_controls.visible = false
			get_tree().paused = true
			_show_story_mission_complete()
		else:
			_show_defeat_menu()
		return
	if network_mode_enabled and network_is_server:
		rpc("_rpc_convoy_finished", success, convoy_completed, convoy_lost)
	_show_convoy_result(success)


@rpc("authority", "call_remote", "reliable")
func _rpc_convoy_finished(success: bool, delivered_count: int, lost_count: int) -> void:
	if network_mode_enabled and not network_is_server:
		convoy_game_finished = true
		convoy_completed = clampi(delivered_count, 0, CONVOY_SHIP_COUNT)
		convoy_lost = clampi(lost_count, 0, CONVOY_SHIP_COUNT)
		_show_convoy_result(success)


func _show_convoy_result(success: bool) -> void:
	if success:
		run_earned_coins += 50 + convoy_completed * 25
	else:
		run_earned_coins += int(round(float(convoy_completed) * 12.5))
	_finish_run()
	var result_text := "КОНВОЙ ДОСТАВЛЕН! ПОБЕДА!" if success else "КОНВОЙ ПОТЕРЯН. МИССИЯ ПРОВАЛЕНА."
	_show_notification(result_text + "  ДОСТАВЛЕНО: %d/3 • ПОТЕРЯНО: %d • ЗАРАБОТАНО: %d МОНЕТ" % [convoy_completed, convoy_lost, last_run_coins])
	await get_tree().create_timer(3.0).timeout
	if game_active:
		_return_to_menu()


func _spawn_enemy_of_kind(kind: int, forced_position: Vector2 = Vector2(-1.0, -1.0)) -> void:
	if kind in [10, 11, 12, 13, 14] and voyage < 20 and not (story_mode_active and story_mission_id >= 10 and story_mission_id <= 18):
		return
	if not is_instance_valid(player):
		return
	var edge := randi_range(0, 3)
	if story_mode_active and story_mission_id == 0 and not network_mode_enabled:
		var safe_edges := [0, 2, 3]
		edge = safe_edges[randi_range(0, safe_edges.size() - 1)]
	var pos := Vector2.ZERO
	if forced_position.x >= 0.0 and forced_position.y >= 0.0:
		pos = forced_position
	elif story_mode_active and story_mission_id >= 20 and story_mission_id <= 26:
		var safe_ang := randf_range(0.0, TAU)
		var safe_dist := randf_range(440.0, 680.0)
		pos = Vector2(clampf(player.global_position.x + cos(safe_ang) * safe_dist, 90.0, 2790.0), clampf(player.global_position.y + sin(safe_ang) * safe_dist, 80.0, 1540.0))
		if pos.distance_to(player.global_position) < 380.0:
			pos = Vector2(2760.0 if player.global_position.x < 1440.0 else 120.0, randf_range(120.0, 1500.0))
	elif story_mode_active and story_mission_id >= 10 and story_mission_id <= 18:
		var offset := Vector2.RIGHT.rotated(randf_range(0.0, TAU)) * randf_range(145.0, 245.0)
		pos = Vector2(clampf(chapter2_spawn_center.x + offset.x, 100.0, 2780.0), clampf(chapter2_spawn_center.y + offset.y, 90.0, 1530.0))
	else:
		match edge:
			0: pos = Vector2(randf_range(100.0, 2780.0), 55.0)
			1: pos = Vector2(randf_range(100.0, 2780.0), 1565.0)
			2: pos = Vector2(55.0, randf_range(100.0, 1520.0))
			_: pos = Vector2(2825.0, randf_range(100.0, 1520.0))
	var enemy = EnemyScript.new()
	enemy.position = pos
	enemy.setup(kind, player, voyage)
	enemy.convoy_mode = game_mode_id == "convoy"
	if story_mode_active:
		enemy.shot_damage *= 0.40
		enemy.ram_damage *= 0.65
		if network_mode_enabled:
			enemy.hp *= 1.5
			enemy.max_hp *= 1.5
	enemy.network_id = next_network_enemy_id
	next_network_enemy_id += 1
	enemy.remote_target_ref = _get_nearest_remote_ship(enemy.global_position)
	enemy.hit_requested.connect(_on_enemy_hit_requested)
	enemy.projectile_fired.connect(_on_enemy_projectile_fired)
	enemy.storm_strike.connect(_on_enemy_storm_strike)
	enemy.mine_spawned.connect(_on_enemy_mine_spawned)
	enemy.slow_hit_requested.connect(_on_enemy_slow_hit_requested)
	enemy.hit_visual.connect(_on_enemy_hit_visual)
	enemy.reinforcement_requested.connect(_on_enemy_reinforcement_requested)
	enemy_spawn_index += 1
	enemy.z_index = 8
	enemy.killed.connect(_on_enemy_killed)
	game_layer.add_child(enemy)

func _choose_enemy_type() -> int:
	var roll := randf()
	if voyage >= 19 and roll < 0.05:
		return 25 # Black Crown
	if voyage >= 17 and roll < 0.11:
		return 24 # Corsair
	if voyage >= 15 and roll < 0.17:
		return 23 # Nautilus
	if voyage >= 13 and roll < 0.23:
		return 22 # Storm
	if voyage >= 11 and roll < 0.29:
		return 21 # Ashen
	if voyage >= 9 and roll < 0.35:
		return 20 # Admiral
	if voyage >= 8 and roll < 0.41:
		return 19 # Iron Sail
	if voyage > 15 and roll < 0.48:
		return 18 # Bone
	if voyage > 15 and roll < 0.56:
		return 17 # Sea Hunter
	if voyage > 15 and roll < 0.63:
		return 16 # Thunderer
	if voyage >= 4 and roll < 0.12:
		return 9 # Minelayer
	if voyage >= 15 and roll < 0.20:
		return 8 # Battleship
	if voyage >= 9 and roll < 0.27:
		return 6 # Armored ship
	if voyage >= 7 and roll < 0.41:
		return 7 # Scout
	if voyage >= 5 and roll < 0.54:
		return 3 # Fast kamikaze
	if voyage >= 20 and roll < 0.66:
		return 10 # Bastion support ship
	if voyage >= 20 and roll < 0.79:
		return 11 # Broadside raider
	if voyage >= 20 and roll < 0.86:
		return 12 # Ghost clipper
	if voyage >= 20 and roll < 0.93:
		return 13 # Fire bombardier
	if voyage >= 20 and roll < 0.97:
		return 14 # Harpooner
	if voyage >= 10 and roll < 0.99:
		return 4 # Boss
	return randi_range(0, 2)

func _on_enemy_slow_hit_requested(target_ship: Node2D, duration: float) -> void:
	if is_instance_valid(target_ship):
		var harpoon_effect := SeaEffectScript.new()
		harpoon_effect.effect_type = "harpoon"
		harpoon_effect.position = target_ship.global_position
		game_layer.add_child(harpoon_effect)
		if network_mode_enabled and network_is_server and not multiplayer.get_peers().is_empty():
			rpc("_rpc_show_world_effect", "harpoon", target_ship.global_position, 1.0)
	if target_ship == player and is_instance_valid(player):
		player.apply_harpoon_slow(duration)
		return
	var target_peer := _get_peer_id_for_ship(target_ship)
	if target_peer > 1:
		rpc_id(target_peer, "_rpc_apply_harpoon_slow", duration)

@rpc("authority", "call_remote", "reliable")
func _rpc_apply_harpoon_slow(duration: float) -> void:
	if network_mode_enabled and not network_is_server and is_instance_valid(player):
		player.apply_harpoon_slow(duration)

func _on_enemy_storm_strike(target_position: Vector2, _damage: float) -> void:
	if not network_mode_enabled or not network_is_server or multiplayer.get_peers().is_empty():
		return
	rpc("_rpc_show_storm_lightning", target_position)

func _on_enemy_mine_spawned(mine: Node2D) -> void:
	if is_instance_valid(mine) and mine.has_signal("detonated"):
		mine.detonated.connect(_on_network_mine_detonated)

func _on_enemy_hit_visual(world_position: Vector2) -> void:
	if network_mode_enabled and network_is_server and not multiplayer.get_peers().is_empty():
		rpc("_rpc_show_world_effect", "hit", world_position, 1.0)

func _on_network_mine_detonated(world_position: Vector2) -> void:
	if network_mode_enabled and network_is_server and not multiplayer.get_peers().is_empty():
		rpc("_rpc_show_world_effect", "explosion", world_position, 1.25)

@rpc("authority", "call_remote", "reliable")
func _rpc_show_world_effect(effect_type: String, world_position: Vector2, effect_scale: float) -> void:
	if not network_mode_enabled or network_is_server or not game_active or not is_instance_valid(game_layer):
		return
	var effect := SeaEffectScript.new()
	effect.effect_type = effect_type
	effect.effect_scale = clampf(effect_scale, 0.4, 2.5)
	effect.position = world_position
	game_layer.add_child(effect)

func _on_enemy_projectile_fired(start_position: Vector2, direction: Vector2, damage: float, shot_color: Color) -> void:
	if not network_mode_enabled or not network_is_server or network_peer == null:
		return
	if multiplayer.get_peers().is_empty():
		return
	rpc("_rpc_show_enemy_projectile_visual", start_position, direction.normalized(), clampf(damage, 0.0, 250.0), shot_color)

@rpc("authority", "call_remote", "reliable")
func _rpc_show_enemy_projectile_visual(start_position: Vector2, direction: Vector2, damage: float, shot_color: Color) -> void:
	if not network_mode_enabled or network_is_server or not game_active or not is_instance_valid(game_layer):
		return
	var visual_shot = EnemyCannonballScript.new()
	visual_shot.direction = direction.normalized()
	visual_shot.damage = clampf(damage, 0.0, 250.0)
	visual_shot.shell_color = shot_color
	visual_shot.visual_only = true
	visual_shot.z_index = 9
	game_layer.add_child(visual_shot)
	visual_shot.global_position = start_position

func _fire_cannon() -> void:
	if not is_instance_valid(player) or fire_cooldown > 0.0 or bool(player.get("movement_locked")):
		return
	var active_ship_id := str(player.get("ship_variant"))
	var ship_stats: Dictionary = SHIP_STATS.get(active_ship_id, SHIP_STATS["standard"])
	var gunner_reload := maxf(0.75, 1.0 - float(_crew_bonus_level("gunner")) * 0.05)
	var reload_factor: float = maxf(0.20, 1.0 - float(_effective_upgrade_level("reload")) * 0.08) * float(ship_stats.get("reload", 1.0)) * gunner_reload
	if _chapter2_system_active():
		reload_factor *= 1.0 - float(_chapter2_upgrade_level("reload")) * 0.05
	if active_powerups.has("rapid_reload"):
		reload_factor *= 0.5
	if active_powerups.has("anti_reload_curse"):
		reload_factor *= 1.7
	fire_cooldown = 0.48 * maxf(0.18, reload_factor)
	var forward := Vector2.UP.rotated(player.rotation)
	var side := forward.rotated(PI / 2.0)
	var projectile_scale := 1.5 if permanent_boosts.has("big_shells") else 1.0
	var muzzle_offsets: Array[Vector2] = [Vector2.ZERO]
	var has_martin_double := story_mode_active and martin_double_cannon_unlocked
	var has_martin_ricochet := story_mode_active and martin_ricochet_unlocked
	if permanent_boosts.has("triple_cannon") and (permanent_boosts.has("double_cannon") or has_martin_double):
		muzzle_offsets = [-side * 18.0, Vector2.ZERO, side * 18.0]
	elif permanent_boosts.has("double_cannon") or has_martin_double:
		muzzle_offsets = [-side * 13.0, side * 13.0]
	if has_martin_double:
		_play_sfx("res://audio/sfx_double_cannon.ogg", -7.0)
	if has_martin_ricochet:
		_play_sfx("res://audio/sfx_ricochet.ogg", -9.0)
	for muzzle_offset in muzzle_offsets:
		var shot_position: Vector2 = player.global_position + forward * 48.0 + muzzle_offset
		var shot = CannonballScript.new()
		shot.global_position = shot_position
		shot.direction = forward
		shot.size_multiplier = projectile_scale
		shot.shell_type = selected_shell_type if _chapter2_system_active() else "standard"
		var shell_colors := {"standard":Color("#42d7c9"), "electric":Color("#64dfff"), "explosive":Color("#ff9b48"), "smoke":Color("#bfc8c8")}
		var ricochet_active: bool = permanent_boosts.has("ricochet_core") or has_martin_ricochet
		shot.shell_color = Color("#4acfff") if ricochet_active else shell_colors.get(shot.shell_type, Color("#42d7c9"))
		shot.ricochet_enabled = ricochet_active
		shot.ricochets_remaining = 3 if permanent_boosts.has("ricochet_core") else (1 if has_martin_ricochet else 0)
		var first_mate_dmg := 1.0 + float(_crew_bonus_level("first_mate")) * 0.06
		var ability_dmg: float = 1.65 if (active_ship_id == "royal_frigate" and float(player.get("ability_active_timer")) > 0.0) else 1.0
		shot.frost_slow_duration = 4.0 if (active_ship_id == "ice_blade" and float(player.get("ability_active_timer")) > 0.0) else 0.0
		var chapter2_cannon_bonus := 1.0 + float(_chapter2_upgrade_level("cannons")) * 0.05 if _chapter2_system_active() else 1.0
		shot.damage_multiplier = (2.0 if active_powerups.has("powerful_core") else 1.0) * (1.0 + float(_effective_upgrade_level("cannons")) * 0.10) * chapter2_cannon_bonus * float(ship_stats.get("damage", 1.0)) * first_mate_dmg * ability_dmg * (0.55 if story_mode_active and story_mission_id < 10 else 1.0)
		shot.z_index = 9
		if game_mode_id in ["pvp", "last_captain"]:
			shot.visual_only = true
		game_layer.add_child(shot)
		if game_mode_id in ["pvp", "last_captain"] and is_instance_valid(new_modes_controller):
			new_modes_controller.call("request_player_shot", shot_position, forward, 25.0 * float(shot.damage_multiplier))
		var muzzle := SeaEffectScript.new()
		muzzle.effect_type = "muzzle"
		muzzle.effect_scale = projectile_scale
		muzzle.position = shot_position
		muzzle.rotation = forward.angle()
		game_layer.add_child(muzzle)
		if network_mode_enabled and network_peer != null and network_peer.get_connection_status() == MultiplayerPeer.CONNECTION_CONNECTED:
			if network_is_server:
				rpc("_rpc_show_cannonball_visual", shot_position, forward, projectile_scale, shot.shell_color)
			else:
				rpc_id(1, "_rpc_request_cannonball_visual", shot_position, forward, projectile_scale, shot.shell_color)
	if active_ship_id == "stormcaller":
		stormcaller_volley_count += 1
		if stormcaller_volley_count % 4 == 0:
			_stormcaller_chain_lightning(forward)
	camera_shake = maxf(camera_shake, 3.2)

func _stormcaller_chain_lightning(_forward: Vector2) -> void:
	if not is_instance_valid(player) or not is_instance_valid(game_layer):
		return
	var targets: Array = []
	for enemy in get_tree().get_nodes_in_group("enemy_ships"):
		if is_instance_valid(enemy) and player.global_position.distance_to(enemy.global_position) <= 230.0:
			targets.append(enemy)
	targets.sort_custom(func(a, b): return player.global_position.distance_squared_to(a.global_position) < player.global_position.distance_squared_to(b.global_position))
	var chain_count := mini(2, targets.size())
	for index in range(chain_count):
		var target: Node2D = targets[index] as Node2D
		if not is_instance_valid(target):
			continue
		var bolt := Line2D.new()
		bolt.width = 5.0
		bolt.default_color = Color("#7deaff")
		bolt.add_point(player.global_position)
		var mid: Vector2 = player.global_position.lerp(target.global_position, 0.52) + Vector2(randf_range(-22.0, 22.0), randf_range(-22.0, 22.0))
		bolt.add_point(mid)
		bolt.add_point(target.global_position)
		bolt.z_index = 12
		game_layer.add_child(bolt)
		get_tree().create_timer(0.18).timeout.connect(func():
			if is_instance_valid(bolt):
				bolt.queue_free()
		)
		var chain_ship_id := str(player.get("ship_variant"))
		var chain_ship_stats: Dictionary = SHIP_STATS.get(chain_ship_id, SHIP_STATS["standard"])
		target.take_hit(22.0 * (1.0 + float(_effective_upgrade_level("cannons")) * 0.10) * float(chain_ship_stats.get("damage", 1.0)))

@rpc("authority", "call_remote", "unreliable")
func _rpc_show_cannonball_visual(shot_position: Vector2, direction: Vector2, projectile_scale: float, shell_color: Color) -> void:
	if not network_mode_enabled or network_is_server or not game_active or not is_instance_valid(game_layer):
		return
	_spawn_visual_cannonball(shot_position, direction, projectile_scale, shell_color)

@rpc("any_peer", "call_remote", "unreliable")
func _rpc_request_cannonball_visual(shot_position: Vector2, direction: Vector2, projectile_scale: float, shell_color: Color) -> void:
	if not network_mode_enabled or not network_is_server or not game_active or not is_instance_valid(game_layer):
		return
	if multiplayer.get_remote_sender_id() <= 1:
		return
	_spawn_visual_cannonball(shot_position, direction, projectile_scale, shell_color)

func _spawn_visual_cannonball(shot_position: Vector2, direction: Vector2, projectile_scale: float, shell_color: Color) -> void:
	var visual_shot = CannonballScript.new()
	visual_shot.global_position = shot_position
	visual_shot.direction = direction.normalized()
	visual_shot.size_multiplier = clampf(projectile_scale, 0.5, 2.5)
	visual_shot.shell_color = shell_color
	visual_shot.visual_only = true
	visual_shot.z_index = 9
	game_layer.add_child(visual_shot)
	var muzzle := SeaEffectScript.new()
	muzzle.effect_type = "muzzle"
	muzzle.effect_scale = clampf(projectile_scale, 0.5, 2.5)
	muzzle.position = shot_position
	muzzle.rotation = direction.angle()
	game_layer.add_child(muzzle)

func _on_powerup_collected(powerup_type: String, pos: Vector2) -> void:
	if powerup_type == "regeneration":
		if is_instance_valid(player):
			var heal_amount := float(player.get("max_hp")) * 0.20
			player.set("hp", minf(float(player.get("max_hp")), float(player.get("hp")) + heal_amount))
			player_hp = float(player.get("hp"))
			if story_mode_active and story_mission_id in [9, 19]:
				chapter2_regen_collected = true
			_show_notification(_chapter2_text("РЕГЕНЕРАЦИЯ: +%d HP" % int(round(heal_amount)), "REGENERATION: +%d HP" % int(round(heal_amount)), "ҚАЛПЫНА КЕЛУ: +%d HP" % int(round(heal_amount))))
			var regen_fx := SeaEffectScript.new()
			regen_fx.effect_type = "powerup_burst"
			regen_fx.effect_color = Color("#61e6a1")
			regen_fx.position = pos
			game_layer.add_child(regen_fx)
			_play_sfx("res://audio/pickup.ogg", -4.0)
			_update_hud()
			_save_progress()
		return
	if powerup_type == "triple_cannon" and not permanent_boosts.has("double_cannon"):
		return
	if powerup_type in ["double_cannon", "triple_cannon", "big_shells", "ricochet_core"]:
		permanent_boosts[powerup_type] = true
	else:
		var duration := 10.0
		if powerup_type == "anti_reload_curse":
			duration = 8.0
		elif powerup_type.begins_with("anti_") or powerup_type == "powerful_core" or powerup_type == "rapid_reload":
			duration = 5.0
		elif powerup_type == "protective_hull":
			duration = 7.0
		elif powerup_type == "double_coins":
			duration = 20.0
		elif powerup_type == "invincibility":
			duration = 30.0
		if not powerup_type.begins_with("anti_"):
			duration *= 1.0 + float(_crew_bonus_level("navigator")) * 0.12
		active_powerups[powerup_type] = duration
		if powerup_type == "invincibility" and is_instance_valid(player):
			player.set("invincible", true)
	if powerup_type == "anti_headwind":
		var wind_step := randi_range(0, 7)
		headwind_direction = Vector2.RIGHT.rotated(float(wind_step) * PI / 4.0)
	if powerup_type.begins_with("anti_"):
		found_anti_powerups[powerup_type] = true
		if found_anti_powerups.size() >= 1:
			_unlock("anti_first", _t("anti_first").to_upper())
		if found_anti_powerups.size() >= 4:
			_unlock("anti_all", _t("anti_all").to_upper())
	elif powerup_type not in ["double_cannon", "triple_cannon", "big_shells", "invincibility"]:
		found_powerups[powerup_type] = true
	if found_powerups.size() >= 1:
		_unlock("first_powerup", _t("first_powerup").to_upper())
	if found_powerups.size() >= 8:
		_unlock("all_powerups", _t("all_powerups").to_upper())
	_play_sfx("res://audio/pickup.ogg", -5.0)
	if network_mode_enabled and network_is_server and not multiplayer.get_peers().is_empty():
		rpc("_rpc_show_world_effect", "powerup_burst", pos, 1.0)
	_save_progress()
	_update_hud()

func _check_secret_cove() -> void:
	if not is_instance_valid(player) or story_mode_active:
		return
	var cove_discovered := player.global_position.distance_to(SECRET_COVE_POSITION) <= 105.0
	if network_mode_enabled and network_is_server:
		for remote_ship in _get_all_remote_ships():
			cove_discovered = cove_discovered or remote_ship.global_position.distance_to(SECRET_COVE_POSITION) <= 105.0
	if cove_discovered:
		if not secret_cove_found:
			secret_cove_found = true
			_unlock("secret_cove", _t("secret_cove").to_upper())
			_play_sfx("res://audio/pickup.ogg", -4.0)
			_save_progress()
		if not secret_cove_chests_spawned:
			secret_cove_chests_spawned = true
			var chest_offsets: Array[Vector2] = [
				Vector2(-84.0, 48.0), Vector2(-42.0, 62.0), Vector2(0.0, 68.0),
				Vector2(42.0, 62.0), Vector2(84.0, 48.0)
			]
			for offset in chest_offsets:
				_spawn_treasure_at(SECRET_COVE_POSITION + offset)

func _on_treasure_collected(pos: Vector2, apply_local_benefits: bool = true) -> void:
	run_chests += 1
	total_chests += 1
	if not story_mode_active and game_mode_id == "voyage" and (not network_mode_enabled or network_is_server):
		var chest_coins := maxi(1, int(round(float(15 + mini(voyage * 2, 35)) * 0.5)))
		if _has_coin_multiplier():
			chest_coins *= 2
		run_earned_coins += chest_coins
	if apply_local_benefits and is_instance_valid(player):
		player.set("hp", minf(float(player.get("max_hp")), float(player.get("hp")) + 25.0))
		active_powerups["chest_speed"] = 6.0
		player_hp = float(player.get("hp"))
	var sparkle := SparkleScript.new()
	sparkle.position = pos
	sparkle.z_index = 10
	game_layer.add_child(sparkle)
	_play_sfx("res://audio/pickup.ogg", -8.0)
	if network_mode_enabled and network_is_server and apply_local_benefits and not multiplayer.get_peers().is_empty():
		rpc("_rpc_show_world_effect", "treasure_burst", pos, 1.0)
	_update_hud()

func _has_coin_multiplier() -> bool:
	if active_powerups.has("double_coins"):
		return true
	return network_mode_enabled and network_is_server and _any_remote_has_buff("double_coins")

func _check_wave_achievements() -> void:
	if story_mode_active:
		return
	var wave_milestones := [
		{"wave": 2, "key": "wave_1"},
		{"wave": 6, "key": "wave_5"},
		{"wave": 11, "key": "wave_10"},
		{"wave": 26, "key": "wave_25"},
		{"wave": 51, "key": "wave_50"},
		{"wave": 101, "key": "wave_100"},
		{"wave": 250, "key": "wave_250"},
		{"wave": 500, "key": "wave_500"}
	]
	for milestone in wave_milestones:
		var achievement_key := str(milestone["key"])
		if voyage >= int(milestone["wave"]) or best_wave >= int(milestone["wave"]):
			_unlock(achievement_key, _t(achievement_key).to_upper())

func _check_collection_achievements() -> void:
	var all_upgrades_max := true
	for key in UPGRADE_KEYS:
		if int(upgrade_levels.get(key, 0)) < 5:
			all_upgrades_max = false
			break
	if all_upgrades_max:
		_unlock("max_ship_upgrades", _t("max_ship_upgrades").to_upper())
	var all_crew_done := true
	for cid in CREW_ORDER:
		if int(crew_levels.get(cid, 0)) < 1:
			all_crew_done = false
			break
	if all_crew_done:
		_unlock("all_crew_collected", _t("all_crew_collected").to_upper())

func _check_ship_count_achievements() -> void:
	var milestones := [
		{"count": 100, "key": "sink_100"},
		{"count": 250, "key": "sink_250"},
		{"count": 500, "key": "sink_500"},
		{"count": 1000, "key": "sink_1000"}
	]
	for milestone in milestones:
		var achievement_key := str(milestone["key"])
		if total_kills >= int(milestone["count"]):
			_unlock(achievement_key, _t(achievement_key).to_upper())

func _on_enemy_killed(pos: Vector2, enemy_type: int) -> void:
	if network_mode_enabled and network_is_server and not multiplayer.get_peers().is_empty():
		rpc("_rpc_show_world_effect", "explosion", pos, 1.6 if enemy_type == 4 else 1.0)
	score += 2 if active_powerups.has("lucky") else 1
	run_kills += 1
	if story_mode_active and not network_mode_enabled:
		story_enemy_kill_counts[enemy_type] = int(story_enemy_kill_counts.get(enemy_type, 0)) + 1
	total_kills += 1
	var new_cap_lvl := ProfileData.calculate_captain_level(total_kills)
	if new_cap_lvl > captain_level:
		captain_level = new_cap_lvl
		var new_rank := ProfileData.rank_for_level(captain_level, language)
		_show_notification(_chapter2_text(
			"НОВЫЙ УРОВЕНЬ КАПИТАНА %d! Звание: %s" % [captain_level, new_rank],
			"CAPTAIN LEVEL %d REACHED! Rank: %s" % [captain_level, new_rank],
			"КАПИТАН ДЕҢГЕЙІ %d! Атақ: %s" % [captain_level, new_rank]
		))
	if enemy_type in [4, 25, 26, 27, 28]:
		run_bosses_killed += 1
	if enemy_type in [26, 27, 28]:
		bonus_chests += 1
		var bmsg := "БОСС ПОВЕРЖЕН! +1 БОНУСНЫЙ СУНДУК!" if language == "ru" else ("БОСС ЖЕҢІЛДІ! +1 САНДЫҚ!" if language == "kk" else "BOSS DEFEATED! +1 BONUS CHEST!")
		_show_notification(bmsg)
	_check_ship_count_achievements()
	if score > high_score:
		high_score = score
	if score >= 1:
		_unlock("first", _t("first").to_upper())
	if score >= 5:
		_unlock("five", _t("five").to_upper())
	if score >= 10:
		_unlock("ten", _t("ten").to_upper())
	# The almanac contains the complete enemy roster; defeating any entry marks it as encountered.
	found_new_ships[str(enemy_type)] = true
	_save_progress()
	if enemy_type in [5, 6, 7, 8] and found_new_ships.has("6") and found_new_ships.has("7") and found_new_ships.has("8"):
		_unlock("new_fleet", _t("new_fleet").to_upper())
	if (not story_mode_active and game_mode_id == "voyage" and (not network_mode_enabled or network_is_server)) or (story_mode_active and (not network_mode_enabled or network_is_server)):
		var tier := mini(voyage, 25) if not story_mode_active else (8 + int(story_mission_id / 10) * 6)
		var kill_coins := 10 + tier
		if enemy_type in [3, 5, 6, 7, 8, 9, 29]:
			kill_coins += 10
		elif enemy_type in [4, 25, 26, 27, 28]:
			kill_coins = 150 + tier * 5
		kill_coins = maxi(1, int(round(float(kill_coins) * 0.5)))
		if _has_coin_multiplier():
			kill_coins *= 2
		run_earned_coins += kill_coins
	var story_boss_kill := story_mode_active and (not network_mode_enabled or network_is_server) and enemy_type in [4, 25, 26, 27, 28]
	if story_mode_active and (not network_mode_enabled or network_is_server):
		if story_boss_kill or randf() < 0.25:
			_spawn_powerup_at(pos, "regeneration", story_boss_kill)
	else:
		# Enemy ships can drop common positive boosts in non-story modes.
		if randf() < 0.7:
			var boost_types := ["wind", "magnet", "lucky", "powerful_core", "protective_hull", "rapid_reload", "double_coins"]
			_spawn_powerup_at(pos, boost_types[randi_range(0, boost_types.size() - 1)])
	# Rare cannon upgrades. Triple shot is eligible only after double shot has been unlocked.
	var host_has_double := permanent_boosts.has("double_cannon")
	var host_has_triple := permanent_boosts.has("triple_cannon")
	var host_has_big_shells := permanent_boosts.has("big_shells")
	var host_has_ricochet := permanent_boosts.has("ricochet_core")
	var guest_has_double := network_mode_enabled and network_is_server and _any_remote_has_buff("double_cannon")
	var guest_has_triple := network_mode_enabled and network_is_server and _any_remote_has_buff("triple_cannon")
	var guest_has_big_shells := network_mode_enabled and network_is_server and _any_remote_has_buff("big_shells")
	var guest_has_ricochet := network_mode_enabled and network_is_server and _any_remote_has_buff("ricochet_core")
	var rare_types: Array[String] = []
	var has_guest := network_mode_enabled and network_is_server and network_peer != null and not multiplayer.get_peers().is_empty()
	if not host_has_double or (has_guest and not guest_has_double):
		rare_types.append("double_cannon")
	if not host_has_big_shells or (has_guest and not guest_has_big_shells):
		rare_types.append("big_shells")
	if not host_has_ricochet or (has_guest and not guest_has_ricochet):
		rare_types.append("ricochet_core")
	var host_can_get_triple := host_has_double and not host_has_triple
	var guest_can_get_triple := has_guest and guest_has_double and not guest_has_triple
	if host_can_get_triple or guest_can_get_triple:
		rare_types.append("triple_cannon")
	if not story_mode_active:
		if not rare_types.is_empty() and randf() < 0.10:
			_spawn_powerup_at(pos + Vector2(28.0, 0.0), rare_types[randi_range(0, rare_types.size() - 1)])
		# Very rare survival drop: grants 30 seconds of invincibility.
		if randf() < 0.02:
			_spawn_powerup_at(pos + Vector2(-28.0, 0.0), "invincibility")
	camera_shake = maxf(camera_shake, 8.5 if enemy_type == 4 else 5.5)
	var sparkle := SparkleScript.new()
	sparkle.position = pos
	sparkle.z_index = 10
	game_layer.add_child(sparkle)
	_play_sfx("res://audio/pickup.ogg", -6.0)
	_save_progress()
	_update_hud()

func _check_convoy_achievements() -> void:
	if convoy_games_played >= 1:
		_unlock("convoy_1", _t("convoy_1"))
	if convoy_games_played >= 3:
		_unlock("convoy_3", _t("convoy_3"))
	if convoy_games_played >= 5:
		_unlock("convoy_5", _t("convoy_5"))
	if convoy_games_played >= 10:
		_unlock("convoy_10", _t("convoy_10"))
	if convoy_games_played >= 25:
		_unlock("convoy_25", _t("convoy_25"))

func _on_new_mode_match_finished(mode_id: String, winner_peer_id: int, rows: Array) -> void:
	if not game_active or is_instance_valid(new_mode_results_overlay):
		return
	var local_peer_id := multiplayer.get_unique_id() if network_mode_enabled else 1
	var local_kills := 0
	for row in rows:
		if row is Dictionary and int(row.get("id", -1)) == local_peer_id:
			local_kills = int(row.get("kills", 0))
			break
	var won := false
	var reward := 0
	var result_title := ""
	if mode_id == "hunt":
		new_mode_stats["hunt_runs"] = int(new_mode_stats.get("hunt_runs", 0)) + 1
		won = winner_peer_id == 0
		if won:
			new_mode_stats["hunt_bosses"] = int(new_mode_stats.get("hunt_bosses", 0)) + 1
			if network_mode_enabled and not network_is_server:
				kraken_trophy_count += 1
				_unlock("kraken_slayer", _t("kraken_achievement"))
				_record_boss_defeat("kraken")
			reward = 250
			result_title = _chapter2_text("ЧУДОВИЩЕ ПОБЕЖДЕНО!", "MONSTER DEFEATED!", "ҚҰБЫЖЫҚ ЖЕҢІЛДІ!")
		else:
			reward = 35
			result_title = _chapter2_text("ОХОТА НЕ УДАЛАСЬ", "THE HUNT FAILED", "АҢШЫЛЫҚ СӘТСІЗ АЯҚТАЛДЫ")
	elif mode_id == "pvp":
		new_mode_stats["pvp_matches"] = int(new_mode_stats.get("pvp_matches", 0)) + 1
		new_mode_stats["pvp_kills"] = int(new_mode_stats.get("pvp_kills", 0)) + local_kills
		won = winner_peer_id == local_peer_id
		if won:
			new_mode_stats["pvp_wins"] = int(new_mode_stats.get("pvp_wins", 0)) + 1
			reward = 120
			result_title = _chapter2_text("ПОБЕДА В PvP!", "PvP VICTORY!", "PvP ЖЕҢІСІ!")
		else:
			reward = 25
			result_title = _chapter2_text("СРАЖЕНИЕ ОКОНЧЕНО", "BATTLE COMPLETE", "ҰРЫС АЯҚТАЛДЫ")
	elif mode_id == "last_captain":
		new_mode_stats["last_matches"] = int(new_mode_stats.get("last_matches", 0)) + 1
		won = winner_peer_id == local_peer_id
		if won:
			new_mode_stats["last_wins"] = int(new_mode_stats.get("last_wins", 0)) + 1
			reward = 180
			result_title = _chapter2_text("ТЫ — ПОСЛЕДНИЙ КАПИТАН!", "YOU ARE THE LAST CAPTAIN!", "СЕН — СОҢҒЫ КАПИТАНСЫҢ!")
		elif winner_peer_id < 0:
			reward = 10
			result_title = _chapter2_text("ШТОРМ НЕ ОСТАВИЛ ПОБЕДИТЕЛЕЙ", "THE STORM LEFT NO WINNER", "ДАУЫЛ ЖЕҢІМПАЗ ҚАЛДЫРМАДЫ")
		else:
			reward = 30
			result_title = _chapter2_text("ШТОРМ ВЫБРАЛ ПОБЕДИТЕЛЯ", "THE STORM HAS A WINNER", "ДАУЫЛ ЖЕҢІМПАЗДЫ ТАҢДАДЫ")
	else:
		return
	coins += reward
	if network_mode_enabled:
		net_matches_played += 1
		if won:
			net_wins += 1
			total_wins += 1
		else:
			net_losses += 1
			total_losses += 1
		net_kills += local_kills
	elif won:
		total_wins += 1
	else:
		total_losses += 1
	_check_new_mode_achievements()
	run_finished = true
	_save_progress()
	_show_new_mode_results_overlay(mode_id, result_title, rows, local_kills, reward, won)

func _check_new_mode_achievements() -> void:
	var pvp_matches := int(new_mode_stats.get("pvp_matches", 0))
	var pvp_wins := int(new_mode_stats.get("pvp_wins", 0))
	var pvp_kills := int(new_mode_stats.get("pvp_kills", 0))
	var hunt_bosses := int(new_mode_stats.get("hunt_bosses", 0))
	var last_wins := int(new_mode_stats.get("last_wins", 0))
	if pvp_matches >= 1:
		_unlock("pvp_first_battle", _t("pvp_first_battle"))
	if pvp_wins >= 1:
		_unlock("pvp_first_win", _t("pvp_first_win"))
	if pvp_wins >= 10:
		_unlock("pvp_10_wins", _t("pvp_10_wins"))
	if pvp_kills >= 25:
		_unlock("pvp_25_kills", _t("pvp_25_kills"))
	if hunt_bosses >= 1:
		_unlock("hunt_first_boss", _t("hunt_first_boss"))
	if hunt_bosses >= 3:
		_unlock("hunt_3_bosses", _t("hunt_3_bosses"))
	if hunt_bosses >= 10:
		_unlock("hunt_10_bosses", _t("hunt_10_bosses"))
	if hunt_bosses >= 25:
		_unlock("hunt_abyssal_legend", _t("hunt_abyssal_legend"))
	if last_wins >= 1:
		_unlock("last_first_win", _t("last_first_win"))
	if last_wins >= 3:
		_unlock("last_3_wins", _t("last_3_wins"))
	if last_wins >= 10:
		_unlock("last_10_wins", _t("last_10_wins"))
	if last_wins >= 25:
		_unlock("last_25_wins", _t("last_25_wins"))

func _show_new_mode_results_overlay(mode_id: String, title_text: String, rows: Array, local_kills: int, reward: int, won: bool) -> void:
	if is_instance_valid(new_mode_results_overlay):
		new_mode_results_overlay.queue_free()
	var viewport_size := get_viewport_rect().size
	var panel_width := minf(720.0, viewport_size.x - 28.0)
	var panel_height := minf(430.0, viewport_size.y - 28.0)
	var overlay := Control.new()
	overlay.name = "NewModeResultsOverlay"
	overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	overlay.z_index = 120
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	overlay.process_mode = Node.PROCESS_MODE_ALWAYS
	ui_layer.add_child(overlay)
	new_mode_results_overlay = overlay
	var dim := ColorRect.new()
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.01, 0.025, 0.05, 0.86)
	dim.mouse_filter = Control.MOUSE_FILTER_STOP
	overlay.add_child(dim)
	var panel := PanelContainer.new()
	panel.position = Vector2((viewport_size.x - panel_width) * 0.5, (viewport_size.y - panel_height) * 0.5)
	panel.size = Vector2(panel_width, panel_height)
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("#0b1d33", 0.99)
	panel_style.border_color = Color("#d9b45f", 0.98)
	panel_style.border_width_left = 2
	panel_style.border_width_top = 2
	panel_style.border_width_right = 2
	panel_style.border_width_bottom = 2
	panel_style.corner_radius_top_left = 14
	panel_style.corner_radius_top_right = 14
	panel_style.corner_radius_bottom_left = 14
	panel_style.corner_radius_bottom_right = 14
	panel_style.content_margin_left = 16.0
	panel_style.content_margin_right = 16.0
	panel_style.content_margin_top = 14.0
	panel_style.content_margin_bottom = 14.0
	panel.add_theme_stylebox_override("panel", panel_style)
	overlay.add_child(panel)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 8)
	panel.add_child(content)
	var title := Label.new()
	title.text = title_text
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.add_theme_font_size_override("font_size", 23)
	title.add_theme_color_override("font_color", Color("#ffe49e") if won else Color("#d3e2ef"))
	content.add_child(title)
	var summary := Label.new()
	var mode_name := _chapter2_text("PvP-сражения", "PvP battles", "PvP шайқасы") if mode_id == "pvp" else (_chapter2_text("Охота на чудовищ", "Monster hunt", "Құбыжық аңшылығы") if mode_id == "hunt" else _chapter2_text("Последний капитан", "Last Captain", "Соңғы капитан"))
	summary.text = "%s  •  %s: %d  •  %s: %d" % [mode_name, _chapter2_text("Потоплено", "Ships sunk", "Батырылған кеме"), local_kills, _t("coins"), reward]
	summary.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	summary.add_theme_font_size_override("font_size", 15)
	summary.add_theme_color_override("font_color", Color("#bfe6ff"))
	content.add_child(summary)
	if mode_id in ["pvp", "last_captain"]:
		var scroll := ScrollContainer.new()
		scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
		content.add_child(scroll)
		var list := VBoxContainer.new()
		list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		list.add_theme_constant_override("separation", 4)
		scroll.add_child(list)
		for row in rows:
			if not (row is Dictionary):
				continue
			var row_label := Label.new()
			var state_text: String = _chapter2_text("ПОТОПЛЕН", "ELIMINATED", "БАТТЫ") if bool(row.get("eliminated", false)) else ("%d HP" % int(row.get("hp", 0)))
			row_label.text = "%s  •  %s: %d  •  %s: %d  •  %s" % [str(row.get("name", "Captain")), _chapter2_text("Потопления", "KOs", "Батырылған кеме"), int(row.get("kills", 0)), _chapter2_text("Жизни", "Lives", "ӨМІР"), int(row.get("lives", 0)), state_text]
			row_label.add_theme_font_size_override("font_size", 13)
			row_label.add_theme_color_override("font_color", Color("#e8f4ff"))
			list.add_child(row_label)
	var back_btn := _create_styled_button(_chapter2_text("ВЕРНУТЬСЯ В МЕНЮ", "RETURN TO MENU", "МӘЗІРГЕ ҚАЙТУ"), _return_to_menu, true, 44.0)
	content.add_child(back_btn)
	get_tree().paused = true

func _unlock(key: String, message: String) -> void:
	if unlocked.has(key):
		return
	unlocked[key] = true
	if ProfileData.FRAME_METADATA.has(key) and not unlocked_frames.has(key):
		unlocked_frames[key] = true
	var raw_text := _t(key)
	var parts := raw_text.split(" — ", false, 1)
	var title_txt := parts[0] if parts.size() >= 1 and raw_text != key else message
	var desc_txt := parts[1] if parts.size() >= 2 else ""
	if desc_txt == "" and ProfileData.FRAME_METADATA.has(key):
		var meta: Dictionary = ProfileData.FRAME_METADATA[key]
		desc_txt = str(meta.get("desc_" + language, meta.get("desc_en", "")))
	if is_instance_valid(achievement_toast):
		achievement_toast.call("enqueue", key, title_txt, desc_txt, language, UI_FONT)
	elif is_instance_valid(achievement_label) and is_instance_valid(achievement_panel):
		achievement_label.text = "★  " + message + "  ★"
		achievement_label.visible = true
		achievement_panel.visible = true
		achievement_timer = 8.0
	_save_progress()

func _update_hud() -> void:
	if not is_instance_valid(player) or not is_instance_valid(hud):
		return
	var max_hp := float(player.get("max_hp"))
	hud.text = "⚓ PIRATE SEA  |  HP: %d/%d\n%s: %d     %s: %d     +%d %s" % [int(player_hp), int(max_hp), _t("kills"), score, _t("record"), high_score, run_earned_coins, _t("coins")]
	if story_mode_active and is_instance_valid(story_objective_label):
		if story_mission_id == 10:
			story_objective_label.text = _chapter2_stage_objective()
			if is_instance_valid(chapter2_interact_button):
				var near_nicholas := chapter2_mission1_stage == 6 and is_instance_valid(player) and player.global_position.distance_to(Vector2(2320.0, 430.0)) <= 220.0
				chapter2_interact_button.visible = _is_mobile_platform() and near_nicholas
		elif story_mission_id >= 11 and story_mission_id <= 18:
			if chapter2_general_mission_stage == 0:
				story_objective_label.text = _chapter2_text("СЮЖЕТ: потопить %d / %d кораблей" % [run_kills, _story_mission_target(story_mission_id)], "STORY: sink %d / %d ships" % [run_kills, _story_mission_target(story_mission_id)], "ОҚИҒА: %d / %d кемені батыр" % [run_kills, _story_mission_target(story_mission_id)])
			else:
				story_objective_label.text = _chapter2_text("Флот уничтожен • Доберись до отмеченной точки и нажми E", "Fleet defeated • Reach the marked point and press E", "Флот жеңілді • Белгіленген жерге барып E бас")
			if is_instance_valid(chapter2_interact_button):
				var mission_point := _chapter2_mission_interaction_point(story_mission_id)
				chapter2_interact_button.visible = _is_mobile_platform() and chapter2_general_mission_stage == 1 and is_instance_valid(player) and player.global_position.distance_to(mission_point) <= 220.0
		elif story_mission_id == 19 and is_instance_valid(iron_king_boss) and not iron_king_defeated:
			story_objective_label.text = _chapter2_text("ПОБЕДИ ЖЕЛЕЗНОГО КОРОЛЯ • Уклоняйся от отметок атак", "DEFEAT THE IRON KING • Evade attack markers", "ТЕМІР ПАТШАНЫ ЖЕҢ • Шабуыл белгілерінен қаш")
		elif story_mission_id >= 20 and story_mission_id <= 26:
			var t_ch3 := _story_mission_target(story_mission_id)
			if story_mission_id == 22 and chapter3_martin_stage == 1:
				story_objective_label.text = _chapter2_text("Авангард разбит • Подплыви к острову Мартина Гранта и нажми E", "Vanguard cleared • Sail to Martin Grant's island and press E", "Авангард жеңілді • Мартин Грант аралына барып E бас")
			elif story_mission_id == 25 and chapter3_iron_king_v2_spawned and not chapter3_iron_king_v2_defeated:
				story_objective_label.text = _chapter2_text("БОСС: ЖЕЛЕЗНЫЙ КОРОЛЬ 2 • Уклоняйся от лавовых волн и атак ядра!", "BOSS: IRON KING 2 • Evade lava waves and molten core blasts!", "БОСС: ТЕМІР ПАТША 2 • Лава толқындарынан жалтар!")
			elif story_mission_id == 21 or story_mission_id == 26:
				story_objective_label.text = _chapter2_text("ГЛАВА III: потопить %d / %d • Конвой: доставлено %d/%d (потеряно %d)" % [run_kills, t_ch3, chapter3_convoy_completed, chapter3_convoy_target, chapter3_convoy_lost], "CHAPTER III: sink %d / %d • Convoy: %d/%d arrived (%d lost)" % [run_kills, t_ch3, chapter3_convoy_completed, chapter3_convoy_target, chapter3_convoy_lost], "III-ТАРАУ: %d / %d кеме • Конвой: %d/%d жетті (%d жоғалды)" % [run_kills, t_ch3, chapter3_convoy_completed, chapter3_convoy_target, chapter3_convoy_lost])
			else:
				story_objective_label.text = _chapter2_text("ГЛАВА III: потопить %d / %d кораблей Чёрной короны" % [run_kills, t_ch3], "CHAPTER III: sink %d / %d Black Crown ships" % [run_kills, t_ch3], "III-ТАРАУ: Қара тәждің %d / %d кемесін батыр" % [run_kills, t_ch3])
			if is_instance_valid(chapter2_interact_button):
				var near_martin := story_mission_id == 22 and chapter3_martin_stage == 1 and is_instance_valid(player) and player.global_position.distance_to(Vector2(2180.0, 620.0)) <= 240.0
				chapter2_interact_button.visible = _is_mobile_platform() and near_martin
		elif story_mission_id == 27 and is_instance_valid(chapter3_overlord_boss) and not chapter3_overlord_defeated:
			story_objective_label.text = _chapter2_text("ФИНАЛ ГЛАВЫ III: УНИЧТОЖЬ КОРАБЛЬ-УПРАВИТЕЛЬ!", "CHAPTER III FINALE: DESTROY THE OVERLORD VESSEL!", "III-ТАРАУ ФИНАЛЫ: БАСҚАРУШЫ КЕМЕСІН ЖОЙ!")
		elif story_mission_id in [2, 6, 8] and game_mode_id == "convoy":
			var repair_status := _t("convoy_repair_status") % convoy_repairs_remaining
			if convoy_repair_cooldown > 0.0:
				repair_status += " • " + str(int(ceil(convoy_repair_cooldown))) + " " + _t("seconds_short")
			story_objective_label.text = _t("convoy_objective") % [convoy_completed, CONVOY_SHIP_COUNT, convoy_lost] + "   |   " + repair_status
		elif story_mission_id == 9 and kraken_boss_spawned and not kraken_defeated:
			story_objective_label.text = _t("kraken_objective")
		elif story_mission_id == 9 and run_kills >= _story_mission_target(story_mission_id) and not kraken_boss_spawned:
			story_objective_label.text = _t("kraken_waiting")
		else:
			story_objective_label.text = "СЮЖЕТ: потопить %d / %d кораблей\nБОНУС: %s" % [run_kills, _story_mission_target(story_mission_id), _story_bonus_progress_text(story_mission_id)]
	elif game_mode_id == "convoy" and is_instance_valid(story_objective_label):
		story_objective_label.visible = true
		var convoy_repair_status: String = _t("convoy_repair_status") % convoy_repairs_remaining
		if convoy_repair_cooldown > 0.0:
			convoy_repair_status += " • " + str(int(ceil(convoy_repair_cooldown))) + " " + _t("seconds_short")
		story_objective_label.text = _t("convoy_objective") % [convoy_completed, CONVOY_SHIP_COUNT, convoy_lost] + "   |   " + convoy_repair_status
	if game_mode_id in ["pvp", "last_captain"] and is_instance_valid(story_objective_label) and is_instance_valid(new_modes_controller):
		story_objective_label.visible = true
		story_objective_label.position = Vector2(220.0, 112.0) if not _is_mobile_platform() else Vector2(226.0, 105.0)
		story_objective_label.size = Vector2(840.0, 125.0) if not _is_mobile_platform() else Vector2(468.0, 138.0)
		story_objective_label.add_theme_font_size_override("font_size", 12)
		story_objective_label.add_theme_color_override("font_outline_color", Color("#071522"))
		story_objective_label.add_theme_constant_override("outline_size", 3)
		story_objective_label.text = str(new_modes_controller.call("get_status_text"))
	elif game_mode_id == "hunt" and is_instance_valid(story_objective_label):
		story_objective_label.visible = true
		story_objective_label.text = _chapter2_text("ОХОТА НА ЧУДОВИЩ • Уничтожай щупальца и атакуй тело Кракена!", "MONSTER HUNT • Destroy tentacles and strike the Kraken's body!", "ҚҰБЫЖЫҚ АҢШЫЛЫҒЫ • Қармауыштарын жойып, Кракеннің денесіне шабуыл жаса!")
	if is_instance_valid(convoy_status_panel):
		convoy_status_panel.visible = game_mode_id == "convoy"
	if is_instance_valid(convoy_status_label):
		convoy_status_label.visible = game_mode_id == "convoy"
		if game_mode_id == "convoy":
			var convoy_lines: Array[String] = [_t("convoy_status_title")]
			var convoy_ships := get_tree().get_nodes_in_group("convoy_ships")
			convoy_ships.sort_custom(func(a, b): return int(a.get("lane_index")) < int(b.get("lane_index")))
			for convoy_ship in convoy_ships:
				if not is_instance_valid(convoy_ship):
					continue
				var ship_status: String = _t("convoy_status_lost") if float(convoy_ship.get("hp")) <= 0.0 else (_t("convoy_status_arrived") if bool(convoy_ship.get("finished")) else "%d/%d HP" % [int(convoy_ship.get("hp")), int(convoy_ship.get("max_hp"))])
				var role_key: String = "convoy_courier" if int(convoy_ship.get("lane_index")) == 0 else ("convoy_barge" if int(convoy_ship.get("lane_index")) == 1 else "convoy_galleon")
				convoy_lines.append("%s — %s" % [_t(role_key), ship_status])
			convoy_lines.append(_t("convoy_repair_instruction"))
			convoy_status_label.text = "\n".join(convoy_lines)
	var has_ship_ability = is_instance_valid(player) and player.has_method("has_active_ability") and player.has_active_ability()
	var ab_rem := float(player.get("ability_active_timer")) if has_ship_ability else 0.0
	var cd_rem := float(player.get("ability_cooldown")) if has_ship_ability else 0.0
	if is_instance_valid(ability_status_label):
		if has_ship_ability:
			ability_status_label.visible = true
			var key_prefix := "" if _is_mobile_platform() else "[R] "
			if ab_rem > 0.0:
				ability_status_label.text = key_prefix + (("АКТИВНО: %.1fс" % ab_rem) if language == "ru" else (("БЕЛСЕНДІ: %.1fс" % ab_rem) if language == "kk" else ("ACTIVE: %.1fs" % ab_rem)))
				ability_status_label.add_theme_color_override("font_color", Color("#ffe066"))
			elif cd_rem > 0.0:
				ability_status_label.text = key_prefix + (("ПЕРЕЗАРЯДКА: %.1fс" % cd_rem) if language == "ru" else (("ҚАЙТА ҚУАТТАУ: %.1fс" % cd_rem) if language == "kk" else ("COOLDOWN: %.1fs" % cd_rem)))
				ability_status_label.add_theme_color_override("font_color", Color("#9ab4c0"))
			else:
				ability_status_label.text = key_prefix + ("ГОТОВО" if language == "ru" else ("ДАЙЫН" if language == "kk" else "ABILITY READY"))
				ability_status_label.add_theme_color_override("font_color", Color("#7deaff"))
		else:
			ability_status_label.visible = false
	if is_instance_valid(mobile_ability_button):
		if has_ship_ability:
			mobile_ability_button.visible = true
			if ab_rem > 0.0:
				mobile_ability_button.text = ("АКТИВ %.1fс" % ab_rem) if language == "ru" else (("БЕЛСЕНДІ %.1fс" % ab_rem) if language == "kk" else ("ACTIVE %.1fs" % ab_rem))
				mobile_ability_button.add_theme_color_override("font_color", Color("#ffe066"))
				mobile_ability_button.modulate = Color(1.0, 0.96, 0.72, 1.0)
			elif cd_rem > 0.0:
				mobile_ability_button.text = ("КД %.1fс" % cd_rem) if language == "ru" else (("ҚАЙТА %.1fс" % cd_rem) if language == "kk" else ("CD %.1fs" % cd_rem))
				mobile_ability_button.add_theme_color_override("font_color", Color("#9ab4c0"))
				mobile_ability_button.modulate = Color(0.75, 0.80, 0.86, 0.72)
			else:
				mobile_ability_button.text = "НАВЫК" if language == "ru" else ("ҚАБІЛЕТ" if language == "kk" else "ABILITY")
				mobile_ability_button.add_theme_color_override("font_color", Color("#7deaff"))
				mobile_ability_button.modulate = Color(1.0, 1.0, 1.0, 1.0)
		else:
			mobile_ability_button.visible = false
	if is_instance_valid(shell_selector):
		shell_selector.visible = _chapter2_system_active()
		shell_selector.disabled = not _chapter2_system_active()
	if is_instance_valid(kraken_health_panel):
		var show_kraken := ((story_mode_active and story_mission_id == 9) or game_mode_id == "hunt") and kraken_boss_spawned and not kraken_defeated and is_instance_valid(kraken_boss)
		var show_iron_king := story_mode_active and story_mission_id == 19 and not iron_king_defeated and is_instance_valid(iron_king_boss)
		var show_ik2 := story_mode_active and story_mission_id == 25 and chapter3_iron_king_v2_spawned and not chapter3_iron_king_v2_defeated and is_instance_valid(chapter3_iron_king_v2_boss)
		var show_overlord := story_mode_active and story_mission_id == 27 and not chapter3_overlord_defeated and is_instance_valid(chapter3_overlord_boss)
		var show_eboss := (not show_kraken and not show_iron_king and not show_ik2 and not show_overlord) and is_instance_valid(active_endless_boss) and float(active_endless_boss.get("hp")) > 0.0
		kraken_health_panel.visible = show_kraken or show_iron_king or show_ik2 or show_overlord or show_eboss
		if show_ik2:
			var ik2_hp := float(chapter3_iron_king_v2_boss.get("hp"))
			var ik2_max := maxf(1.0, float(chapter3_iron_king_v2_boss.get("max_hp")))
			var ik2_phase := int(chapter3_iron_king_v2_boss.get("phase"))
			var ik2_w := maxf(80.0, kraken_health_panel.size.x - 24.0)
			kraken_health_fill.size = Vector2(ik2_w * clampf(ik2_hp / ik2_max, 0.0, 1.0), 11.0)
			kraken_health_label.text = _chapter2_text("ЖЕЛЕЗНЫЙ КОРОЛЬ 2 • ФАЗА %d • %d / %d HP" % [ik2_phase, int(ik2_hp), int(ik2_max)], "IRON KING 2 • PHASE %d • %d / %d HP" % [ik2_phase, int(ik2_hp), int(ik2_max)], "ТЕМІР ПАТША 2 • %d-ФАЗА • %d / %d HP" % [ik2_phase, int(ik2_hp), int(ik2_max)])
		elif show_overlord:
			var ov_hp := float(chapter3_overlord_boss.get("hp"))
			var ov_max := maxf(1.0, float(chapter3_overlord_boss.get("max_hp")))
			var ov_phase := int(chapter3_overlord_boss.get("phase"))
			var ov_w := maxf(80.0, kraken_health_panel.size.x - 24.0)
			kraken_health_fill.size = Vector2(ov_w * clampf(ov_hp / ov_max, 0.0, 1.0), 11.0)
			kraken_health_label.text = _chapter2_text("КОРАБЛЬ-УПРАВИТЕЛЬ • ФАЗА %d • %d / %d HP" % [ov_phase, int(ov_hp), int(ov_max)], "OVERLORD VESSEL • PHASE %d • %d / %d HP" % [ov_phase, int(ov_hp), int(ov_max)], "БАСҚАРУШЫ КЕМЕСІ • %d-ФАЗА • %d / %d HP" % [ov_phase, int(ov_hp), int(ov_max)])
		elif show_iron_king:
			var iron_hp := float(iron_king_boss.get("hp"))
			var iron_max := maxf(1.0, float(iron_king_boss.get("max_hp")))
			var iron_phase := int(iron_king_boss.get("phase"))
			var iron_bar_width := maxf(80.0, kraken_health_panel.size.x - 24.0)
			kraken_health_fill.size = Vector2(iron_bar_width * clampf(iron_hp / iron_max, 0.0, 1.0), 11.0)
			kraken_health_label.text = _chapter2_text("ЖЕЛЕЗНЫЙ КОРОЛЬ • ФАЗА %d • %d / %d HP" % [iron_phase, int(iron_hp), int(iron_max)], "IRON KING • PHASE %d • %d / %d HP" % [iron_phase, int(iron_hp), int(iron_max)], "ТЕМІР ПАТША • %d-ФАЗА • %d / %d HP" % [iron_phase, int(iron_hp), int(iron_max)])
		elif show_kraken:
			var boss_hp := float(kraken_boss.get("hp"))
			var boss_max_hp := maxf(1.0, float(kraken_boss.get("max_hp")))
			var bar_width := maxf(80.0, kraken_health_panel.size.x - 24.0)
			kraken_health_fill.size = Vector2(bar_width * clampf(boss_hp / boss_max_hp, 0.0, 1.0), 11.0)
			kraken_health_label.text = (_chapter2_text("ОХОТА • КРАКЕН • ФАЗА %d • %d / %d HP", "HUNT • KRAKEN • PHASE %d • %d / %d HP", "АҢШЫЛЫҚ • КРАКЕН • %d-ФАЗА • %d / %d HP") % [int(kraken_boss.get("phase")), int(boss_hp), int(boss_max_hp)]) if game_mode_id == "hunt" else (_t("kraken_health") % [int(kraken_boss.get("phase")), int(boss_hp), int(boss_max_hp)])
		elif show_eboss:
			var ehp := float(active_endless_boss.get("hp"))
			var emax := maxf(1.0, float(active_endless_boss.get("max_hp")))
			var e_bar_width: float = maxf(80.0, kraken_health_panel.size.x - 24.0)
			kraken_health_fill.size = Vector2(e_bar_width * clampf(ehp / emax, 0.0, 1.0), 11.0)
			var btype := int(active_endless_boss.get("enemy_type"))
			var bname := "БОСС ВОЛНЫ %d" % voyage if language == "ru" else ("ТОЛҚЫН БОССЫ %d" % voyage if language == "kk" else "WAVE %d BOSS" % voyage)
			if btype == 26:
				bname = "АДМИРАЛ БЕЗДНЫ" if language == "ru" else "ABYSS ADMIRAL"
			elif btype == 27:
				bname = "ОГНЕННЫЙ ЛЕВИАФАН" if language == "ru" else "FIRE LEVIATHAN"
			elif btype == 28:
				bname = "ЖЕЛЕЗНЫЙ ДРЕДНОУТ" if language == "ru" else "IRON DREADNOUGHT"
			kraken_health_label.text = "%s  —  %d / %d HP" % [bname, int(ehp), int(emax)]
	voyage_label.text = "%s %d" % [_t("wave"), voyage]
	var active_text := ""
	for key in ["wind", "magnet", "lucky", "chest_speed", "powerful_core", "protective_hull", "rapid_reload", "double_coins", "invincibility"]:
		if active_powerups.has(key):
			if active_text != "":
				active_text += ", "
			if key == "chest_speed":
				active_text += _t("boost_chest")
			elif key == "protective_hull":
				active_text += _t("boost_shield")
			elif key == "rapid_reload":
				active_text += _t("boost_reload")
			elif key == "powerful_core":
				active_text += _t("boost_core")
			else:
				active_text += _t("boost_" + key)
	if permanent_boosts.has("double_cannon"):
		if active_text != "":
			active_text += ", "
		active_text += _t("boost_double_cannon")
	if permanent_boosts.has("triple_cannon"):
		if active_text != "":
			active_text += ", "
		active_text += _t("boost_triple_cannon")
	if permanent_boosts.has("big_shells"):
		if active_text != "":
			active_text += ", "
		active_text += _t("boost_big_shells")
	if permanent_boosts.has("ricochet_core"):
		if active_text != "":
			active_text += ", "
		active_text += _t("boost_ricochet")
	for key in ["anti_anchor", "anti_headwind", "anti_fog", "anti_reload_curse"]:
		if active_powerups.has(key):
			if active_text != "":
				active_text += " | "
			active_text += _t(key)
	boost_label.text = _t("effects") + ": " + active_text if active_text != "" else ""
	if is_instance_valid(teammate_info_label):
		var teammate_lines: Array[String] = []
		for peer_id in remote_players.keys():
			var state: Dictionary = remote_players[peer_id]
			teammate_lines.append("%s — %s: %d/%d" % [str(state.get("nickname", "Captain")), _t("health"), int(state.get("hp", 0)), int(state.get("max_hp", 100))])
		var show_teammate := network_mode_enabled and not teammate_lines.is_empty()
		teammate_info_label.visible = show_teammate
		if is_instance_valid(teammate_panel):
			teammate_panel.visible = show_teammate
		if show_teammate:
			teammate_info_label.text = "\n".join(teammate_lines)
	if is_instance_valid(wind_indicator):
		wind_indicator.visible = active_powerups.has("anti_headwind")
		if wind_indicator.visible:
			var arrows := ["↑", "↗", "→", "↘", "↓", "↙", "←", "↖"]
			var arrow_index := posmod(int(round(headwind_direction.angle() / (PI / 4.0))) + 2, 8)
			wind_indicator.text = _t("wind_direction") + ": " + arrows[arrow_index]

func _load_progress() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) == OK:
		var saved_ver := str(config.get_value("meta", "save_version", ""))
		if saved_ver != SAVE_FORMAT_VERSION and not FileAccess.file_exists(SAVE_BACKUP_PATH):
			var raw_bytes := FileAccess.get_file_as_bytes(SAVE_PATH)
			if not raw_bytes.is_empty():
				var backup_file := FileAccess.open(SAVE_BACKUP_PATH, FileAccess.WRITE)
				if backup_file != null:
					backup_file.store_buffer(raw_bytes)
					backup_file.close()
		# Kill records are stored separately so old chest-based scores do not appear as kill records.
		high_score = int(config.get_value("progress", "kill_high_score", 0))
		var saved_unlocks = config.get_value("progress", "unlocked", {})
		if saved_unlocks is Dictionary:
			unlocked = saved_unlocks.duplicate()
		if not config.has_section_key("progress", "kill_high_score"):
			unlocked.erase("first")
			unlocked.erase("five")
			unlocked.erase("ten")
		var saved_powerups = config.get_value("progress", "found_powerups", {})
		if saved_powerups is Dictionary:
			found_powerups = saved_powerups
		found_powerups.erase("echo_treasure")
		var saved_anti_powerups = config.get_value("progress", "found_anti_powerups", {})
		if saved_anti_powerups is Dictionary:
			found_anti_powerups = saved_anti_powerups
		var saved_new_ships = config.get_value("progress", "found_new_ships", {})
		if saved_new_ships is Dictionary:
			found_new_ships = saved_new_ships
		var saved_events = config.get_value("progress", "seen_events", {})
		if saved_events is Dictionary:
			seen_events = saved_events
		secret_cove_found = bool(config.get_value("progress", "secret_cove_found", false))
		story_completed_missions = clampi(int(config.get_value("story", "completed_missions", 0)), 0, 28)
		martin_recruited = bool(config.get_value("chapter3", "martin_recruited", false))
		martin_double_cannon_unlocked = bool(config.get_value("chapter3", "double_cannon", false))
		martin_ricochet_unlocked = bool(config.get_value("chapter3", "ricochet", false))
		nicholas_auto_repair_level = clampi(int(config.get_value("chapter3", "auto_repair_level", 0)), 0, 3)
		nicholas_recruited = bool(config.get_value("chapter2", "nicholas_recruited", false))
		nicholas_broadside_unlocked = bool(config.get_value("chapter2", "broadside_guns", false))
		nicholas_barrier_unlocked = bool(config.get_value("chapter2", "emergency_barrier", false))
		nicholas_steam_unlocked = bool(config.get_value("chapter2", "steam_booster", false))
		chapter2_mission1_stage = clampi(int(config.get_value("chapter2", "mission1_stage", 0)), 0, 8)
		chapter2_general_mission_id = int(config.get_value("chapter2", "general_mission_id", -1))
		chapter2_general_mission_stage = clampi(int(config.get_value("chapter2", "general_mission_stage", 0)), 0, 1)
		iron_king_defeated = bool(config.get_value("chapter2", "iron_king_defeated", false))
		chapter2_regen_collected = bool(config.get_value("chapter2", "regen_collected", false))
		selected_shell_type = str(config.get_value("chapter2", "selected_shell_type", "standard"))
		if selected_shell_type not in ["standard", "electric", "explosive", "smoke"]:
			selected_shell_type = "standard"
		var saved_ch2_upgrades = config.get_value("chapter2", "upgrade_levels", chapter2_upgrade_levels)
		if saved_ch2_upgrades is Dictionary:
			for ch2_key in CH2_UPGRADE_KEYS:
				chapter2_upgrade_levels[ch2_key] = clampi(int(saved_ch2_upgrades.get(ch2_key, 0)), 0, 5)
		coins = int(config.get_value("economy", "coins", 0))
		promo_imba_redeemed = bool(config.get_value("promo_codes", "imba_redeemed", false))
		promo_many_money_uses = clampi(int(config.get_value("promo_codes", "many_money_uses", 0)), 0, 100)
		var saved_upgrades = config.get_value("economy", "upgrade_levels", upgrade_levels)
		if saved_upgrades is Dictionary:
			for upgrade_key in UPGRADE_KEYS:
				upgrade_levels[upgrade_key] = clampi(int(saved_upgrades.get(upgrade_key, 0)), 0, 5)
		total_runs = int(config.get_value("statistics", "total_runs", 0))
		convoy_games_played = maxi(0, int(config.get_value("statistics", "convoy_games_played", 0)))
		var saved_mode_stats = config.get_value("statistics", "new_mode_stats", new_mode_stats)
		if saved_mode_stats is Dictionary:
			for stat_key in new_mode_stats.keys():
				new_mode_stats[stat_key] = maxi(0, int(saved_mode_stats.get(stat_key, new_mode_stats[stat_key])))
		total_kills = int(config.get_value("statistics", "total_kills", 0))
		total_chests = int(config.get_value("statistics", "total_chests", 0))
		total_playtime = float(config.get_value("statistics", "total_playtime", 0.0))
		best_wave = int(config.get_value("statistics", "best_wave", 1))
		best_run_kills = int(config.get_value("statistics", "best_run_kills", 0))
		reward_chests_opened = maxi(0, int(config.get_value("statistics", "reward_chests_opened", 0)))
		bonus_chests = maxi(0, int(config.get_value("statistics", "bonus_chests", 0)))
		chest_pity_counter = clampi(int(config.get_value("statistics", "chest_pity_counter", 0)), 0, 9)
		var saved_crew_lvls = config.get_value("crew", "levels", {})
		crew_levels.clear()
		if saved_crew_lvls is Dictionary:
			for cid in CREW_ORDER:
				var clvl: int = clampi(int(saved_crew_lvls.get(cid, 0)), 0, CREW_MAX_LEVEL)
				if clvl > 0:
					crew_levels[cid] = clvl
		var saved_crew_active = config.get_value("crew", "active", [])
		crew_active_ids.clear()
		if saved_crew_active is Array:
			for cid in saved_crew_active:
				var clean_cid := str(cid)
				if CREW_ROLES.has(clean_cid) and int(crew_levels.get(clean_cid, 0)) > 0 and not crew_active_ids.has(clean_cid) and crew_active_ids.size() < CREW_MAX_ACTIVE:
					crew_active_ids.append(clean_cid)
		kraken_trophy_count = maxi(0, int(config.get_value("statistics", "kraken_trophy_count", 0)))
		last_run_kills = int(config.get_value("statistics", "last_run_kills", 0))
		last_run_chests = int(config.get_value("statistics", "last_run_chests", 0))
		last_run_wave = int(config.get_value("statistics", "last_run_wave", 1))
		last_run_coins = int(config.get_value("statistics", "last_run_coins", 0))
		language = str(config.get_value("settings", "language", "ru"))
		if not ["ru", "kk", "en"].has(language):
			language = "ru"
		music_enabled = bool(config.get_value("settings", "music_enabled", true))
		sfx_enabled = bool(config.get_value("settings", "sfx_enabled", true))
		music_volume = clampf(float(config.get_value("settings", "music_volume", 1.0)), 0.0, 1.0)
		sfx_volume = clampf(float(config.get_value("settings", "sfx_volume", 1.0)), 0.0, 1.0)
		_apply_audio_volumes()
		screen_resolution = str(config.get_value("settings", "screen_resolution", "1280x720"))
		target_fps = clampi(int(config.get_value("settings", "target_fps", 60)), 30, 2000)
		mobile_button_scale = clampf(float(config.get_value("settings", "mobile_button_scale", 1.0)), 0.75, 1.35)
		mobile_auto_attack_enabled = bool(config.get_value("settings", "mobile_auto_attack_enabled", true))
		if not RESOLUTION_OPTIONS.has(screen_resolution):
			screen_resolution = "1280x720"
		player_nickname = _clean_player_nickname(str(config.get_value("profile", "nickname", "")))
		player_nickname_key = str(config.get_value("profile", "nickname_key", ""))
		friend_player_id = str(config.get_value("profile", "friend_player_id", "")).to_upper()
		var saved_friend_ids = config.get_value("profile", "friend_ids", [])
		friend_ids.clear()
		if saved_friend_ids is Array:
			for saved_friend_id in saved_friend_ids:
				var clean_friend_id := str(saved_friend_id).to_upper()
				if _is_valid_friend_id(clean_friend_id) and not friend_ids.has(clean_friend_id):
					friend_ids.append(clean_friend_id)
		var saved_pending_outgoing = config.get_value("profile", "friend_pending_outgoing", [])
		friend_pending_outgoing.clear()
		if saved_pending_outgoing is Array:
			for pending_id in saved_pending_outgoing:
				var clean_pending_id := str(pending_id).to_upper()
				if _is_valid_friend_id(clean_pending_id) and not friend_pending_outgoing.has(clean_pending_id):
					friend_pending_outgoing.append(clean_pending_id)
		var saved_friend_requests = config.get_value("profile", "friend_incoming_requests", [])
		friend_incoming_requests.clear()
		if saved_friend_requests is Array:
			for saved_request in saved_friend_requests:
				if saved_request is Dictionary:
					friend_incoming_requests.append(saved_request)
		var saved_friend_profiles = config.get_value("profile", "friend_profiles", {})
		friend_profiles.clear()
		if saved_friend_profiles is Dictionary:
			friend_profiles = saved_friend_profiles.duplicate()
		var saved_room_invites = config.get_value("profile", "friend_room_invites", [])
		friend_room_invites.clear()
		if saved_room_invites is Array:
			for saved_invite in saved_room_invites:
				if saved_invite is Dictionary:
					friend_room_invites.append(saved_invite)
		selected_ship_id = str(config.get_value("profile", "selected_ship_id", "standard"))
		var saved_ships = config.get_value("profile", "owned_ships", ["standard"])
		if saved_ships is Array:
			owned_ships = saved_ships.duplicate()
		if not AUTO_NICKNAME_KEYS.has(player_nickname_key):
			player_nickname_key = AUTO_NICKNAME_KEYS[randi_range(0, AUTO_NICKNAME_KEYS.size() - 1)]
	else:
		player_nickname_key = AUTO_NICKNAME_KEYS[randi_range(0, AUTO_NICKNAME_KEYS.size() - 1)]
	if not owned_ships.has("standard"):
		owned_ships.append("standard")
	owned_ships = owned_ships.filter(func(ship_id): return SHIP_ORDER.has(str(ship_id)))
	if not SHIP_ORDER.has(selected_ship_id) or not owned_ships.has(selected_ship_id):
		selected_ship_id = "standard"
	if config != null:
		selected_avatar_id = clampi(int(config.get_value("profile", "selected_avatar_id", 1)), 1, 32)
		selected_frame_id = str(config.get_value("profile", "selected_frame_id", ""))
		var saved_frames = config.get_value("profile", "unlocked_frames", {})
		if saved_frames is Dictionary:
			unlocked_frames = saved_frames.duplicate()
		profile_created_at = str(config.get_value("profile", "created_at", ""))
		total_wins = int(config.get_value("statistics", "total_wins", 0))
		total_losses = int(config.get_value("statistics", "total_losses", 0))
		total_bosses_defeated = int(config.get_value("statistics", "total_bosses_defeated", 0))
		net_matches_played = int(config.get_value("statistics", "net_matches_played", 0))
		net_wins = int(config.get_value("statistics", "net_wins", 0))
		net_losses = int(config.get_value("statistics", "net_losses", 0))
		net_kills = int(config.get_value("statistics", "net_kills", 0))
		var saved_ship_pt = config.get_value("statistics", "ship_playtime_seconds", {})
		if saved_ship_pt is Dictionary:
			ship_playtime_seconds = saved_ship_pt.duplicate()
		strongest_defeated_boss = str(config.get_value("statistics", "strongest_defeated_boss", "none"))
	if profile_created_at == "":
		profile_created_at = Time.get_date_string_from_system()
	for ach_key in unlocked.keys():
		if ProfileData.FRAME_METADATA.has(ach_key):
			unlocked_frames[ach_key] = true
	if selected_frame_id != "" and not unlocked_frames.has(selected_frame_id):
		selected_frame_id = ""
	captain_level = ProfileData.calculate_captain_level(total_kills)
	_check_ship_count_achievements()
	_check_wave_achievements()
	_check_collection_achievements()
	_save_progress()

func _save_progress() -> void:
	var config := ConfigFile.new()
	if FileAccess.file_exists(SAVE_PATH):
		var _load_err := config.load(SAVE_PATH)
	config.set_value("meta", "save_version", SAVE_FORMAT_VERSION)
	config.set_value("progress", "high_score", high_score)
	config.set_value("progress", "kill_high_score", high_score)
	config.set_value("progress", "unlocked", unlocked)
	config.set_value("progress", "found_powerups", found_powerups)
	config.set_value("progress", "found_anti_powerups", found_anti_powerups)
	config.set_value("progress", "found_new_ships", found_new_ships)
	config.set_value("progress", "seen_events", seen_events)
	config.set_value("progress", "secret_cove_found", secret_cove_found)
	config.set_value("story", "completed_missions", story_completed_missions)
	config.set_value("chapter3", "martin_recruited", martin_recruited)
	config.set_value("chapter3", "double_cannon", martin_double_cannon_unlocked)
	config.set_value("chapter3", "ricochet", martin_ricochet_unlocked)
	config.set_value("chapter3", "auto_repair_level", nicholas_auto_repair_level)
	config.set_value("chapter2", "nicholas_recruited", nicholas_recruited)
	config.set_value("chapter2", "broadside_guns", nicholas_broadside_unlocked)
	config.set_value("chapter2", "emergency_barrier", nicholas_barrier_unlocked)
	config.set_value("chapter2", "steam_booster", nicholas_steam_unlocked)
	config.set_value("chapter2", "mission1_stage", chapter2_mission1_stage)
	config.set_value("chapter2", "general_mission_id", chapter2_general_mission_id)
	config.set_value("chapter2", "general_mission_stage", chapter2_general_mission_stage)
	config.set_value("chapter2", "iron_king_defeated", iron_king_defeated)
	config.set_value("chapter2", "regen_collected", chapter2_regen_collected)
	config.set_value("chapter2", "selected_shell_type", selected_shell_type)
	config.set_value("chapter2", "upgrade_levels", chapter2_upgrade_levels)
	config.set_value("economy", "coins", coins)
	config.set_value("economy", "upgrade_levels", upgrade_levels)
	config.set_value("promo_codes", "imba_redeemed", promo_imba_redeemed)
	config.set_value("promo_codes", "many_money_uses", promo_many_money_uses)
	config.set_value("statistics", "total_runs", total_runs)
	config.set_value("statistics", "convoy_games_played", convoy_games_played)
	config.set_value("statistics", "new_mode_stats", new_mode_stats.duplicate(true))
	config.set_value("statistics", "total_kills", total_kills)
	config.set_value("statistics", "total_chests", total_chests)
	config.set_value("statistics", "total_playtime", total_playtime)
	config.set_value("statistics", "best_wave", best_wave)
	config.set_value("statistics", "best_run_kills", best_run_kills)
	config.set_value("statistics", "reward_chests_opened", reward_chests_opened)
	config.set_value("statistics", "bonus_chests", bonus_chests)
	config.set_value("statistics", "chest_pity_counter", chest_pity_counter)
	config.set_value("crew", "levels", crew_levels)
	config.set_value("crew", "active", crew_active_ids)
	config.set_value("statistics", "kraken_trophy_count", kraken_trophy_count)
	config.set_value("statistics", "last_run_kills", last_run_kills)
	config.set_value("statistics", "last_run_chests", last_run_chests)
	config.set_value("statistics", "last_run_wave", last_run_wave)
	config.set_value("statistics", "last_run_coins", last_run_coins)
	config.set_value("settings", "language", language)
	config.set_value("settings", "music_enabled", music_enabled)
	config.set_value("settings", "sfx_enabled", sfx_enabled)
	config.set_value("settings", "music_volume", music_volume)
	config.set_value("settings", "sfx_volume", sfx_volume)
	config.set_value("settings", "screen_resolution", screen_resolution)
	config.set_value("settings", "target_fps", target_fps)
	config.set_value("settings", "mobile_button_scale", mobile_button_scale)
	config.set_value("settings", "mobile_auto_attack_enabled", mobile_auto_attack_enabled)
	config.set_value("profile", "nickname", player_nickname)
	config.set_value("profile", "nickname_key", player_nickname_key)
	config.set_value("profile", "friend_player_id", friend_player_id)
	config.set_value("profile", "friend_ids", friend_ids)
	config.set_value("profile", "friend_profiles", friend_profiles)
	config.set_value("profile", "friend_pending_outgoing", friend_pending_outgoing)
	config.set_value("profile", "friend_incoming_requests", friend_incoming_requests)
	config.set_value("profile", "friend_room_invites", friend_room_invites)
	config.set_value("profile", "owned_ships", owned_ships)
	config.set_value("profile", "selected_avatar_id", selected_avatar_id)
	config.set_value("profile", "selected_frame_id", selected_frame_id)
	config.set_value("profile", "unlocked_frames", unlocked_frames)
	config.set_value("profile", "created_at", profile_created_at)
	config.set_value("statistics", "total_wins", total_wins)
	config.set_value("statistics", "total_losses", total_losses)
	config.set_value("statistics", "total_bosses_defeated", total_bosses_defeated)
	config.set_value("statistics", "net_matches_played", net_matches_played)
	config.set_value("statistics", "net_wins", net_wins)
	config.set_value("statistics", "net_losses", net_losses)
	config.set_value("statistics", "net_kills", net_kills)
	config.set_value("statistics", "ship_playtime_seconds", ship_playtime_seconds)
	config.set_value("statistics", "strongest_defeated_boss", strongest_defeated_boss)
	config.save("user://pirate_sea_save_backup.cfg")
	config.set_value("profile", "selected_ship_id", selected_ship_id)
	config.save(SAVE_PATH)


func _activate_player_ability() -> void:
	if not is_instance_valid(player) or not game_active or get_tree().paused:
		return
	if player.has_method("trigger_ability"):
		player.trigger_ability()

func _on_player_ability_activated(variant: String) -> void:
	_play_sfx("res://audio/pickup.ogg", -4.0)
	if variant == "ice_blade" and is_instance_valid(player):
		for enemy in get_tree().get_nodes_in_group("enemy_ships"):
			if is_instance_valid(enemy) and enemy.global_position.distance_to(player.global_position) <= 460.0:
				if enemy.has_method("apply_frost"):
					enemy.apply_frost(4.0, true)
	elif variant == "wave_lord" and is_instance_valid(player):
		for enemy in get_tree().get_nodes_in_group("enemy_ships"):
			if is_instance_valid(enemy) and enemy.global_position.distance_to(player.global_position) <= 520.0:
				var push_dir: Vector2 = (enemy.global_position - player.global_position).normalized()
				if push_dir == Vector2.ZERO:
					push_dir = Vector2.RIGHT
				if enemy.has_method("apply_knockback"):
					enemy.apply_knockback(push_dir * 420.0)
				if enemy.has_method("take_hit"):
					enemy.take_hit(45.0)
	if network_mode_enabled and network_peer != null and network_peer.get_connection_status() == MultiplayerPeer.CONNECTION_CONNECTED:
		if network_is_server:
			rpc("_rpc_sync_ability_visual", 1, variant)
		else:
			rpc_id(1, "_rpc_request_ability_visual", variant)

@rpc("any_peer", "reliable")
func _rpc_request_ability_visual(variant: String) -> void:
	if not network_is_server:
		return
	var sender := multiplayer.get_remote_sender_id()
	rpc("_rpc_sync_ability_visual", sender, variant)

@rpc("authority", "call_remote", "reliable")
func _rpc_sync_ability_visual(peer_id: int, variant: String) -> void:
	var ship := _get_valid_remote_ship(peer_id)
	if is_instance_valid(ship) and ship.has_method("trigger_ability_visual"):
		ship.trigger_ability_visual(variant)

func _count_alive_endless_bosses() -> int:
	var count := 0
	for node in get_tree().get_nodes_in_group("enemy_ships"):
		if is_instance_valid(node) and int(node.get("enemy_type")) in [26, 27, 28] and float(node.get("hp")) > 0.0:
			count += 1
	return count

func _spawn_endless_boss(wave: int) -> void:
	if not is_instance_valid(player):
		return
	if wave < 20:
		return
	if wave < 50 and _count_alive_endless_bosses() >= 1:
		return
	var boss_types := [26, 27, 28]
	var idx := ((wave - 20) / 4) % boss_types.size()
	var boss_kind: int = boss_types[maxi(0, idx)]
	var boss = EnemyScript.new()
	boss.position = Vector2(randf_range(400.0, 2480.0), 120.0)
	boss.setup(boss_kind, player, wave)
	boss.network_id = next_network_enemy_id
	next_network_enemy_id += 1
	boss.remote_target_ref = _get_nearest_remote_ship(boss.global_position)
	boss.hit_requested.connect(_on_enemy_hit_requested)
	boss.projectile_fired.connect(_on_enemy_projectile_fired)
	boss.storm_strike.connect(_on_enemy_storm_strike)
	boss.mine_spawned.connect(_on_enemy_mine_spawned)
	boss.slow_hit_requested.connect(_on_enemy_slow_hit_requested)
	boss.hit_visual.connect(_on_enemy_hit_visual)
	boss.reinforcement_requested.connect(_on_enemy_reinforcement_requested)
	boss.killed.connect(_on_enemy_killed)
	boss.z_index = 9
	game_layer.add_child(boss)
	active_endless_boss = boss
	var warn := "⚠ ПРИБЛИЖАЕТСЯ БОСС ВОЛНЫ %d!" % wave if language == "ru" else ("⚠ %d-ТОЛҚЫН БОССЫ ЖАҚЫНДАДЫ!" % wave if language == "kk" else "⚠ WAVE %d BOSS APPROACHING!" % wave)
	_show_notification(warn)

func _on_enemy_reinforcement_requested(world_pos: Vector2) -> void:
	if (network_mode_enabled and not network_is_server) or not is_instance_valid(player):
		return
	if get_tree().get_nodes_in_group("enemy_ships").size() >= 36:
		return
	var escort = EnemyScript.new()
	escort.position = world_pos + Vector2(randf_range(-90.0, 90.0), randf_range(-90.0, 90.0))
	escort.setup(randi_range(0, 2), player, voyage)
	if story_mode_active and network_mode_enabled:
		escort.hp *= 1.5
		escort.max_hp *= 1.5
	escort.network_id = next_network_enemy_id
	next_network_enemy_id += 1
	escort.hit_requested.connect(_on_enemy_hit_requested)
	escort.projectile_fired.connect(_on_enemy_projectile_fired)
	escort.hit_visual.connect(_on_enemy_hit_visual)
	escort.killed.connect(_on_enemy_killed)
	escort.z_index = 8
	game_layer.add_child(escort)

func _retry_current_run() -> void:
	if is_instance_valid(defeat_overlay):
		defeat_overlay.queue_free()
	defeat_overlay = null
	if is_instance_valid(pause_overlay):
		pause_overlay.queue_free()
	pause_overlay = null
	get_tree().paused = false
	_start_game()

func _show_defeat_menu() -> void:
	if game_mode_id == "hunt" and not network_mode_enabled and is_instance_valid(new_modes_controller):
		new_modes_controller.call("complete_hunt", false)
		return
	if is_instance_valid(defeat_overlay):
		return
	_release_mobile_inputs()
	game_active = false
	get_tree().paused = false
	if is_instance_valid(pause_overlay):
		pause_overlay.queue_free()
	pause_overlay = null
	if is_instance_valid(mobile_controls):
		mobile_controls.visible = false
	_finish_run()

	defeat_overlay = Control.new()
	defeat_overlay.name = "DefeatOverlay"
	defeat_overlay.process_mode = Node.PROCESS_MODE_ALWAYS
	defeat_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	defeat_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	defeat_overlay.z_index = 100
	defeat_overlay.modulate = Color(1, 1, 1, 0)
	ui_layer.add_child(defeat_overlay)

	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.005, 0.016, 0.032, 0.88)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	defeat_overlay.add_child(shade)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	defeat_overlay.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(460.0, 0.0)
	panel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	panel.mouse_filter = Control.MOUSE_FILTER_PASS
	var pstyle := StyleBoxFlat.new()
	pstyle.bg_color = Color("#092735")
	pstyle.border_color = Color("#c8934b")
	pstyle.set_border_width_all(3)
	pstyle.set_corner_radius_all(14)
	pstyle.content_margin_left = 28.0
	pstyle.content_margin_right = 28.0
	pstyle.content_margin_top = 24.0
	pstyle.content_margin_bottom = 24.0
	panel.add_theme_stylebox_override("panel", pstyle)
	center.add_child(panel)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 10)
	panel.add_child(content)

	var emblem := TextureRect.new()
	emblem.texture = _icon_tex("icon_skull")
	emblem.custom_minimum_size = Vector2(52, 52)
	emblem.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	emblem.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	emblem.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	content.add_child(emblem)

	var title := Label.new()
	title.text = "КОРАБЛЬ ПОТОПЛЕН" if language == "ru" else ("КЕМЕ БАТЫРЫЛДЫ" if language == "kk" else "SHIP SUNK")
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", Color("#ff9c8e"))
	content.add_child(title)

	var sep := HSeparator.new()
	content.add_child(sep)

	var mins := int(run_time / 60.0)
	var secs := int(fmod(run_time, 60.0))
	var stats := Label.new()
	stats.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	stats.add_theme_font_size_override("font_size", 16)
	stats.add_theme_color_override("font_color", Color("#e8f4ff"))
	if language == "en":
		stats.text = "Wave Reached: %d\nEnemies Destroyed: %d\nBosses Defeated: %d\nChests Collected: %d\nTime Survived: %02d:%02d" % [voyage, run_kills, run_bosses_killed, run_chests, mins, secs]
	elif language == "kk":
		stats.text = "Жеткен толқын: %d\nЖойылған жаулар: %d\nЖеңілген босстар: %d\nЖиналған сандықтар: %d\nУақыт: %02d:%02d" % [voyage, run_kills, run_bosses_killed, run_chests, mins, secs]
	else:
		stats.text = "Достигнутая волна: %d\nУничтожено врагов: %d\nПобеждённые боссы: %d\nСобрано сундуков: %d\nВремя в бою: %02d:%02d" % [voyage, run_kills, run_bosses_killed, run_chests, mins, secs]
	content.add_child(stats)

	var retry_txt := "ПОВТОРИТЬ" if language == "ru" else ("ҚАЙТАЛАУ" if language == "kk" else "RETRY")
	content.add_child(_create_styled_button(retry_txt, _retry_current_run, true, 46.0))
	content.add_child(_create_styled_button(_t("main_menu"), _return_to_menu, false, 46.0))

	var tw := defeat_overlay.create_tween()
	tw.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tw.tween_property(defeat_overlay, "modulate:a", 1.0, 0.25)

func _show_chest_reward_card(title_text: String, desc_text: String, accent: Color) -> void:
	if is_instance_valid(chest_reward_popup):
		chest_reward_popup.queue_free()
	chest_reward_popup = Control.new()
	chest_reward_popup.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	chest_reward_popup.mouse_filter = Control.MOUSE_FILTER_STOP
	chest_reward_popup.z_index = 120
	ui_layer.add_child(chest_reward_popup)
	var dim := ColorRect.new()
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.0, 0.01, 0.02, 0.78)
	chest_reward_popup.add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	chest_reward_popup.add_child(center)
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(400, 0)
	var st := StyleBoxFlat.new()
	st.bg_color = Color("#0b2636")
	st.border_color = accent
	st.set_border_width_all(3)
	st.set_corner_radius_all(14)
	st.set_content_margin_all(22)
	card.add_theme_stylebox_override("panel", st)
	center.add_child(card)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 10)
	card.add_child(box)
	var hdr := Label.new()
	hdr.text = "✨  " + ("НОВАЯ НАГРАДА!" if language == "ru" else ("ЖАҢА СЫЙЛЫҚ!" if language == "kk" else "NEW REWARD!"))
	hdr.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hdr.add_theme_font_size_override("font_size", 22)
	hdr.add_theme_color_override("font_color", accent)
	box.add_child(hdr)
	var ttl := Label.new()
	ttl.text = title_text
	ttl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ttl.add_theme_font_size_override("font_size", 24)
	ttl.add_theme_color_override("font_color", Color("#ffe49e"))
	box.add_child(ttl)
	var dsc := Label.new()
	dsc.text = desc_text
	dsc.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dsc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dsc.add_theme_font_size_override("font_size", 14)
	dsc.add_theme_color_override("font_color", Color("#d9e9e5"))
	box.add_child(dsc)
	var ok_btn := _create_styled_button("OK", func():
		if is_instance_valid(chest_reward_popup):
			chest_reward_popup.queue_free()
		chest_reward_popup = null
	, true, 44.0)
	box.add_child(ok_btn)

func _show_loser_confirm_dialog() -> void:
	if is_instance_valid(loser_confirm_overlay):
		loser_confirm_overlay.queue_free()
	loser_confirm_overlay = Control.new()
	loser_confirm_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	loser_confirm_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	loser_confirm_overlay.z_index = 120
	ui_layer.add_child(loser_confirm_overlay)
	var dim := ColorRect.new()
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.0, 0.01, 0.02, 0.82)
	loser_confirm_overlay.add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	loser_confirm_overlay.add_child(center)
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(440, 0)
	var st := StyleBoxFlat.new()
	st.bg_color = Color("#1e1218")
	st.border_color = Color("#ff5e5e")
	st.set_border_width_all(3)
	st.set_corner_radius_all(12)
	st.set_content_margin_all(22)
	card.add_theme_stylebox_override("panel", st)
	center.add_child(card)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 12)
	card.add_child(box)
	var hdr := Label.new()
	hdr.text = "⚠  " + ("СБРОС ПРОГРЕССА (LOSER)" if language == "ru" else ("ПРОГРЕСТІ ӨШІРУ (LOSER)" if language == "kk" else "RESET ALL PROGRESS (LOSER)"))
	hdr.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hdr.add_theme_font_size_override("font_size", 20)
	hdr.add_theme_color_override("font_color", Color("#ff8a8a"))
	box.add_child(hdr)
	var warn := Label.new()
	warn.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	warn.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	warn.add_theme_font_size_override("font_size", 14)
	warn.add_theme_color_override("font_color", Color("#f2dede"))
	if language == "en":
		warn.text = "This will permanently delete ALL saved ships, crew, upgrades, achievements, records, story progress, and coins!"
	elif language == "kk":
		warn.text = "Барлық кемелер, экипаж, деңгейлер, жетістіктер, рекордтар, оқиға және тиындар толығымен өшіріледі!"
	else:
		warn.text = "Будут безвозвратно удалены ВСЕ корабли, экипаж, улучшения, достижения, рекорды, сюжет и монеты!"
	box.add_child(warn)
	var yes_btn := _create_styled_button("ПОДТВЕРДИТЬ СБРОС" if language == "ru" else ("ӨШІРУДІ РАСТАУ" if language == "kk" else "CONFIRM RESET"), _wipe_all_progress, false, 44.0)
	var no_btn := _create_styled_button(_t("back"), func():
		if is_instance_valid(loser_confirm_overlay):
			loser_confirm_overlay.queue_free()
		loser_confirm_overlay = null
	, true, 44.0)
	box.add_child(yes_btn)
	box.add_child(no_btn)

func _wipe_all_progress() -> void:
	if is_instance_valid(loser_confirm_overlay):
		loser_confirm_overlay.queue_free()
	loser_confirm_overlay = null
	coins = 0
	high_score = 0
	total_runs = 0
	convoy_games_played = 0
	total_kills = 0
	total_chests = 0
	total_playtime = 0.0
	best_wave = 1
	best_run_kills = 0
	reward_chests_opened = 0
	bonus_chests = 0
	chest_pity_counter = 0
	kraken_trophy_count = 0
	story_completed_missions = 0
	story_mission_id = 0
	story_mode_active = false
	story_mission_complete = false
	nicholas_recruited = false
	nicholas_broadside_unlocked = false
	nicholas_barrier_unlocked = false
	nicholas_steam_unlocked = false
	nicholas_auto_repair_level = 0
	martin_recruited = false
	martin_double_cannon_unlocked = false
	martin_ricochet_unlocked = false
	chapter2_mission1_stage = 0
	chapter2_general_mission_id = -1
	chapter2_general_mission_stage = 0
	iron_king_defeated = false
	chapter2_regen_collected = false
	selected_shell_type = "standard"
	chapter2_upgrade_levels = {"hull":0, "cannons":0, "sails":0, "reload":0, "maneuverability":0}
	chapter3_iron_king_v2_defeated = false
	chapter3_overlord_defeated = false
	promo_imba_redeemed = false
	promo_many_money_uses = 0
	unlocked.clear()
	unlocked_frames.clear()
	selected_frame_id = ""
	selected_avatar_id = 1
	found_powerups.clear()
	found_anti_powerups.clear()
	found_new_ships.clear()
	seen_events.clear()
	secret_cove_found = false
	crew_levels.clear()
	crew_active_ids.clear()
	owned_ships = ["standard"]
	selected_ship_id = "standard"
	total_wins = 0
	total_losses = 0
	total_bosses_defeated = 0
	net_matches_played = 0
	net_wins = 0
	net_losses = 0
	net_kills = 0
	ship_playtime_seconds.clear()
	strongest_defeated_boss = "none"
	last_run_kills = 0
	last_run_chests = 0
	last_run_wave = 1
	last_run_coins = 0
	for k in UPGRADE_KEYS:
		upgrade_levels[k] = 0
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(SAVE_PATH))
	if FileAccess.file_exists("user://pirate_sea_save_backup.cfg"):
		DirAccess.remove_absolute(ProjectSettings.globalize_path("user://pirate_sea_save_backup.cfg"))
	_save_progress()
	_show_notification(_t("promo_success"))
	_show_main_menu()


# -----------------------------------------------------------------------------
# CHAPTER II — MISSION 1: THE ABANDONED SHIPYARD
# -----------------------------------------------------------------------------
func _chapter2_text(ru: String, en: String, kk: String) -> String:
	if language == "en":
		return en
	if language == "kk":
		return kk
	return ru

func _chapter2_upgrade_name(key: String) -> String:
	var names_ru := {"hull":"Корпус", "cannons":"Пушки", "sails":"Паруса", "reload":"Перезарядка", "maneuverability":"Манёвренность"}
	var names_en := {"hull":"Hull", "cannons":"Cannons", "sails":"Sails", "reload":"Reload", "maneuverability":"Maneuverability"}
	var names_kk := {"hull":"Корпус", "cannons":"Зеңбіректер", "sails":"Желкендер", "reload":"Қайта оқтау", "maneuverability":"Маневрлік"}
	if language == "en":
		return str(names_en.get(key, key))
	if language == "kk":
		return str(names_kk.get(key, key))
	return str(names_ru.get(key, key))

func _chapter2_system_active() -> bool:
	# Nicholas and his workshop upgrades belong exclusively to Story Mode.
	# Never leak saved Chapter II/III bonuses into Endless, Convoy or other modes.
	return story_mode_active and nicholas_recruited

func _chapter2_upgrade_level(key: String) -> int:
	if not _chapter2_system_active():
		return 0
	return clampi(int(chapter2_upgrade_levels.get(key, 0)), 0, 5)

func _chapter2_upgrade_cost(key: String, level: int) -> int:
	var base_cost := int(CH2_UPGRADE_BASE_COSTS.get(key, 500))
	return base_cost * (level + 1)

func _chapter2_bonus_text(key: String, level: int) -> String:
	var amount: int = level * int(CH2_UPGRADE_PER_LEVEL.get(key, 5))
	match key:
		"hull":
			return _chapter2_text("+%d%% к максимальному HP" % amount, "+%d%% maximum HP" % amount, "Максималды HP +%d%%" % amount)
		"cannons":
			return _chapter2_text("+%d%% к урону пушек" % amount, "+%d%% cannon damage" % amount, "Зеңбірек зақымы +%d%%" % amount)
		"sails":
			return _chapter2_text("+%d%% к скорости" % amount, "+%d%% ship speed" % amount, "Кеме жылдамдығы +%d%%" % amount)
		"reload":
			return _chapter2_text("перезарядка быстрее на %d%%" % amount, "%d%% faster reload" % amount, "Қайта оқтау %d%% жылдамырақ" % amount)
		"maneuverability":
			return _chapter2_text("+%d%% к манёвренности" % amount, "+%d%% maneuverability" % amount, "Маневрлік +%d%%" % amount)
	return ""

func _show_chapter2_upgrade_menu() -> void:
	if not nicholas_recruited:
		_show_campaign()
		return
	_clear_menu()
	_make_title(_chapter2_text("МАСТЕРСКАЯ НИКОЛАСА «ИСКРЫ»", "NICHOLAS 'SPARK' WORKSHOP", "НИКОЛАС ШЕБЕРХАНАСЫ"))
	_add_info_line(_chapter2_text("Монеты: %d • улучшения сохраняются навсегда. Каждый уровень сразу меняет внешний вид корабля." % coins, "Coins: %d • upgrades are saved permanently. Each level changes the ship's appearance." % coins, "Тиындар: %d • жаңартулар сақталады. Әр деңгей кеменің сыртқы көрінісін өзгертеді." % coins), Color("#ffe49e"))
	# Large Ship Preview + Engineer Status Card
	var preview_card := PanelContainer.new()
	var pstyle := StyleBoxFlat.new()
	pstyle.bg_color = Color("#081a2a", 0.96)
	pstyle.border_color = Color("#d8ad58", 0.9)
	pstyle.set_border_width_all(2)
	pstyle.set_corner_radius_all(12)
	pstyle.content_margin_left = 14; pstyle.content_margin_right = 14; pstyle.content_margin_top = 10; pstyle.content_margin_bottom = 10
	preview_card.add_theme_stylebox_override("panel", pstyle)
	menu_content.add_child(preview_card)
	var p_row := HBoxContainer.new()
	p_row.add_theme_constant_override("separation", 14)
	preview_card.add_child(p_row)
	var ship_tex := TextureRect.new()
	ship_tex.custom_minimum_size = Vector2(96, 128)
	ship_tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ship_tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ship_tex.texture = load("res://textures/player_ship.png")
	p_row.add_child(ship_tex)
	var p_col := VBoxContainer.new()
	p_col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	p_col.add_theme_constant_override("separation", 4)
	p_row.add_child(p_col)
	var p_title := Label.new()
	p_title.text = _chapter2_text("ОСМОТР КОРАБЛЯ: %s" % _ship_display_name(selected_ship_id), "SHIP INSPECTION: %s" % _ship_display_name(selected_ship_id), "КЕМЕНІ ТЕКСЕРУ: %s" % _ship_display_name(selected_ship_id))
	p_title.add_theme_font_size_override("font_size", 15)
	p_title.add_theme_color_override("font_color", Color("#ffe49e"))
	p_col.add_child(p_title)
	var p_summary := Label.new()
	p_summary.text = _chapter2_text(
		"Характеристики и уровни улучшений показаны полосками ниже.\\nИзобретения: Авторемонт %s | Бортовые орудия %s | Барьер %s | Паровой ускоритель %s" % [
			"✓" if nicholas_auto_repair_level > 0 else "—", "✓" if nicholas_broadside_unlocked else "—", "✓" if nicholas_barrier_unlocked else "—", "✓" if nicholas_steam_unlocked else "—"
		],
		"Upgrade levels are shown by the bars below.\\nInventions: Auto-Repair %s | Broadside %s | Barrier %s | Steam Boost %s" % [
			"✓" if nicholas_auto_repair_level > 0 else "—", "✓" if nicholas_broadside_unlocked else "—", "✓" if nicholas_barrier_unlocked else "—", "✓" if nicholas_steam_unlocked else "—"
		],
		"Жаңарту деңгейлері төмендегі жолақтармен көрсетіледі.\\nӨнертабыстар: Автожөндеу %s | Борттық зеңбірек %s | Қалқан %s | Бу үдеткіші %s" % [
			"✓" if nicholas_auto_repair_level > 0 else "—", "✓" if nicholas_broadside_unlocked else "—", "✓" if nicholas_barrier_unlocked else "—", "✓" if nicholas_steam_unlocked else "—"
		]
	)
	p_summary.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	p_summary.add_theme_font_size_override("font_size", 12)
	p_summary.add_theme_color_override("font_color", Color("#bfe6ff"))
	p_col.add_child(p_summary)
	var upgrade_icons := {"hull":"icon_hull", "cannons":"icon_cannons", "sails":"icon_sails", "reload":"icon_reload", "maneuverability":"icon_maneuver"}
	for key in CH2_UPGRADE_KEYS:
		var level := _chapter2_upgrade_level(key)
		var next_level := mini(level + 1, 5)
		var card := PanelContainer.new()
		var style := StyleBoxFlat.new()
		style.bg_color = Color("#102d3b", 0.94) if level < 5 else Color("#12382f", 0.94)
		style.border_color = Color("#c9a66b", 0.86) if level < 5 else Color("#62d69b", 0.86)
		style.set_border_width_all(2)
		style.set_corner_radius_all(12)
		style.content_margin_left = 14
		style.content_margin_right = 14
		style.content_margin_top = 11
		style.content_margin_bottom = 11
		style.shadow_color = Color(0.0, 0.0, 0.0, 0.28)
		style.shadow_size = 4
		card.add_theme_stylebox_override("panel", style)
		menu_content.add_child(card)
		var box := VBoxContainer.new()
		box.add_theme_constant_override("separation", 5)
		card.add_child(box)
		var heading_row := HBoxContainer.new()
		heading_row.add_theme_constant_override("separation", 10)
		box.add_child(heading_row)
		var icon_rect := TextureRect.new()
		icon_rect.texture = _icon_tex(str(upgrade_icons.get(key, "icon_voyage")))
		icon_rect.custom_minimum_size = Vector2(36.0, 36.0)
		icon_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		heading_row.add_child(icon_rect)
		var heading := Label.new()
		heading.text = _chapter2_upgrade_name(key)
		heading.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		heading.add_theme_font_size_override("font_size", 18)
		heading.add_theme_color_override("font_color", Color("#ffe4a3"))
		heading.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		heading_row.add_child(heading)
		var progress := ProgressBar.new()
		progress.min_value = 0.0
		progress.max_value = 5.0
		progress.value = level
		progress.show_percentage = false
		progress.custom_minimum_size = Vector2(0.0, 11.0)
		var progress_bg := StyleBoxFlat.new()
		progress_bg.bg_color = Color("#071923")
		progress_bg.set_corner_radius_all(6)
		var progress_fill := StyleBoxFlat.new()
		progress_fill.bg_color = Color("#54d69a") if level >= 5 else Color("#d2a75d")
		progress_fill.set_corner_radius_all(6)
		progress.add_theme_stylebox_override("background", progress_bg)
		progress.add_theme_stylebox_override("fill", progress_fill)
		box.add_child(progress)
		var current := Label.new()
		current.text = _chapter2_text("Текущий бонус: " + _chapter2_bonus_text(key, level), "Current bonus: " + _chapter2_bonus_text(key, level), "Қазіргі бонус: " + _chapter2_bonus_text(key, level))
		current.add_theme_font_size_override("font_size", 13)
		current.add_theme_color_override("font_color", Color("#d3e8ec"))
		box.add_child(current)
		if level < 5:
			var cost := _chapter2_upgrade_cost(key, level)
			var next_label := Label.new()
			next_label.text = _chapter2_text("Следующий уровень: %s • Стоимость: %d монет" % [_chapter2_bonus_text(key, next_level), cost], "Next level: %s • Cost: %d coins" % [_chapter2_bonus_text(key, next_level), cost], "Келесі деңгей: %s • Бағасы: %d тиын" % [_chapter2_bonus_text(key, next_level), cost])
			next_label.add_theme_font_size_override("font_size", 12)
			next_label.add_theme_color_override("font_color", Color("#a9d9ca"))
			box.add_child(next_label)
			var upgrade_button := _create_styled_button(_chapter2_text("УЛУЧШИТЬ • %d МОНЕТ" % cost, "UPGRADE • %d COINS" % cost, "ЖАҢАРТУ • %d ТИЫН" % cost), Callable(self, "_buy_chapter2_upgrade").bind(key), true, 38.0)
			upgrade_button.disabled = coins < cost
			box.add_child(upgrade_button)
		else:
			var max_label := Label.new()
			max_label.text = _chapter2_text("МАКСИМАЛЬНЫЙ УРОВЕНЬ — УЛУЧШЕНИЕ УСТАНОВЛЕНО", "MAXIMUM LEVEL — UPGRADE INSTALLED", "ЕҢ ЖОҒАРЫ ДЕҢГЕЙ — ЖАҢАРТУ ОРНАТЫЛДЫ")
			max_label.add_theme_font_size_override("font_size", 13)
			max_label.add_theme_color_override("font_color", Color("#75e1ae"))
			box.add_child(max_label)
	if story_completed_missions >= 20 or nicholas_auto_repair_level > 0:
		var ar_panel := PanelContainer.new()
		var ar_style := StyleBoxFlat.new()
		ar_style.bg_color = Color(0.03, 0.11, 0.16, 0.90)
		ar_style.border_color = Color("#54d69a") if nicholas_auto_repair_level >= 3 else Color(0.35, 0.78, 0.72, 0.65)
		ar_style.set_border_width_all(2)
		ar_style.set_corner_radius_all(10)
		ar_style.content_margin_left = 14
		ar_style.content_margin_right = 14
		ar_style.content_margin_top = 10
		ar_style.content_margin_bottom = 10
		ar_panel.add_theme_stylebox_override("panel", ar_style)
		menu_content.add_child(ar_panel)
		var ar_box := VBoxContainer.new()
		ar_box.add_theme_constant_override("separation", 6)
		ar_panel.add_child(ar_box)
		var ar_title := Label.new()
		ar_title.text = _chapter2_text("ИЗОБРЕТЕНИЕ #1: АВТОМАТИЧЕСКИЙ РЕМОНТ • УР. %d / 3" % nicholas_auto_repair_level, "INVENTION #1: AUTO-REPAIR • LV %d / 3" % nicholas_auto_repair_level, "ӨНЕРТАБЫС #1: АВТОЖӨНДЕУ • %d / 3 ДЕҢГЕЙ" % nicholas_auto_repair_level)
		ar_title.add_theme_font_size_override("font_size", 16)
		ar_title.add_theme_color_override("font_color", Color("#8ff5c6"))
		ar_box.add_child(ar_title)
		var ar_rates := [_chapter2_text("Не установлено", "Not installed", "Орнатылмаған"), "+1 HP / 3s", "+1 HP / 2s", "+1 HP / 1s"]
		var ar_cur := Label.new()
		ar_cur.text = _chapter2_text("Текущий эффект: " + ar_rates[nicholas_auto_repair_level], "Current effect: " + ar_rates[nicholas_auto_repair_level], "Қазіргі әсері: " + ar_rates[nicholas_auto_repair_level])
		ar_cur.add_theme_font_size_override("font_size", 13)
		ar_cur.add_theme_color_override("font_color", Color("#d3e8ec"))
		ar_box.add_child(ar_cur)
		if nicholas_auto_repair_level < 3:
			var req_missions := [21, 24, 26]
			var req_m: int = req_missions[nicholas_auto_repair_level]
			if story_completed_missions >= req_m:
				var ar_btn := _create_styled_button(_chapter2_text("УСТАНОВИТЬ УР. %d • 1500 МОНЕТ" % (nicholas_auto_repair_level + 1), "INSTALL LV %d • 1500 COINS" % (nicholas_auto_repair_level + 1), "%d-ДЕҢГЕЙДІ ОРНАТУ • 1500 ТИЫН" % (nicholas_auto_repair_level + 1)), _buy_nicholas_auto_repair, true, 38.0)
				ar_btn.disabled = coins < 1500
				ar_box.add_child(ar_btn)
			else:
				var req_lbl := Label.new()
				var need_ch3_m := req_m - 20
				req_lbl.text = _chapter2_text("Чертёж откроется после миссии %d Главы III" % need_ch3_m, "Blueprint unlocks after Chapter III Mission %d" % need_ch3_m, "Сызба III-тараудың %d-миссиясынан кейін ашылады" % need_ch3_m)
				req_lbl.add_theme_font_size_override("font_size", 12)
				req_lbl.add_theme_color_override("font_color", Color("#ffcf87"))
				ar_box.add_child(req_lbl)
		else:
			var ar_max := Label.new()
			ar_max.text = _chapter2_text("МАКСИМАЛЬНЫЙ УРОВЕНЬ — АВТОРЕМОНТ АКТИВЕН", "MAXIMUM LEVEL — AUTO-REPAIR ACTIVE", "ЕҢ ЖОҒАРЫ ДЕҢГЕЙ — АВТОЖӨНДЕУ БЕЛСЕНДІ")
			ar_max.add_theme_font_size_override("font_size", 13)
			ar_max.add_theme_color_override("font_color", Color("#75e1ae"))
			ar_box.add_child(ar_max)
	var inventions_data := [
		{
			"id": "broadside",
			"unlocked": nicholas_broadside_unlocked,
			"title": _chapter2_text("БОРТОВЫЕ ОРУДИЯ [R]", "BROADSIDE GUNS [R]", "БҮЙІР ЗЕҢБІРЕКТЕРІ [R]"),
			"desc": _chapter2_text(
				"Дополнительные орудия по обоим бортам. Залп по врагам с двух сторон (клавиша R или кнопка на экране). Перезарядка: %d сек." % int(NICHOLAS_BROADSIDE_COOLDOWN),
				"Additional cannons mounted on both sides. Fires a dual broadside volley (R key or screen button). Cooldown: %ds." % int(NICHOLAS_BROADSIDE_COOLDOWN),
				"Екі жақ бортқа орнатылатын қосымша зеңбіректер. Екі жақтан дүркін оқ атады (R пернесі немесе экран батырмасы). Қайта зарядтау: %d сек." % int(NICHOLAS_BROADSIDE_COOLDOWN)
			),
			"color": Color("#ffcf87")
		},
		{
			"id": "barrier",
			"unlocked": nicholas_barrier_unlocked,
			"title": _chapter2_text("АВАРИЙНЫЙ БАРЬЕР [F]", "EMERGENCY BARRIER [F]", "АПАТТЫҚ ҚАЛҚАН [F]"),
			"desc": _chapter2_text(
				"Голубой энергетический купол на %d сек, поглощающий до %d урона (клавиша F или кнопка на экране). Перезарядка: %d сек." % [int(NICHOLAS_BARRIER_DURATION), int(NICHOLAS_BARRIER_SHIELD_HP), int(NICHOLAS_BARRIER_COOLDOWN)],
				"Blue technological energy dome for %ds absorbing up to %d damage (F key or screen button). Cooldown: %ds." % [int(NICHOLAS_BARRIER_DURATION), int(NICHOLAS_BARRIER_SHIELD_HP), int(NICHOLAS_BARRIER_COOLDOWN)],
				"%d сек ішінде %d зақымды жұтатын көгілдір энергетикалық күмбез (F пернесі немесе экран батырмасы). Қайта зарядтау: %d сек." % [int(NICHOLAS_BARRIER_DURATION), int(NICHOLAS_BARRIER_SHIELD_HP), int(NICHOLAS_BARRIER_COOLDOWN)]
			),
			"color": Color("#7deaff")
		},
		{
			"id": "steam",
			"unlocked": nicholas_steam_unlocked,
			"title": _chapter2_text("ПАРОВОЙ УСКОРИТЕЛЬ [C]", "STEAM BOOSTER [C]", "БУ ҮДЕТКІШІ [C]"),
			"desc": _chapter2_text(
				"Паровая установка на корме, ускоряющая корабль на %d%% на %d сек для уклонения от атак (клавиша C или кнопка на экране). Перезарядка: %d сек." % [int(round((NICHOLAS_STEAM_SPEED_MULT - 1.0) * 100.0)), int(NICHOLAS_STEAM_DURATION), int(NICHOLAS_STEAM_COOLDOWN)],
				"Stern steam engine boosting ship speed by %d%% for %ds to dodge attacks (C key or screen button). Cooldown: %ds." % [int(round((NICHOLAS_STEAM_SPEED_MULT - 1.0) * 100.0)), int(NICHOLAS_STEAM_DURATION), int(NICHOLAS_STEAM_COOLDOWN)],
				"Кеме жылдамдығын %d%%-ға %d сек арттыратын бу қондырғысы (C пернесі немесе экран батырмасы). Қайта зарядтау: %d сек." % [int(round((NICHOLAS_STEAM_SPEED_MULT - 1.0) * 100.0)), int(NICHOLAS_STEAM_DURATION), int(NICHOLAS_STEAM_COOLDOWN)]
			),
			"color": Color("#9ef7c8")
		}
	]
	for inv in inventions_data:
		var inv_panel := PanelContainer.new()
		var inv_style := StyleBoxFlat.new()
		var is_bought := bool(inv["unlocked"])
		inv_style.bg_color = Color(0.03, 0.11, 0.16, 0.92)
		inv_style.border_color = Color("#54d69a") if is_bought else Color(inv["color"], 0.72)
		inv_style.set_border_width_all(2)
		inv_style.set_corner_radius_all(10)
		inv_style.content_margin_left = 14
		inv_style.content_margin_right = 14
		inv_style.content_margin_top = 10
		inv_style.content_margin_bottom = 10
		inv_panel.add_theme_stylebox_override("panel", inv_style)
		menu_content.add_child(inv_panel)
		var inv_box := VBoxContainer.new()
		inv_box.add_theme_constant_override("separation", 5)
		inv_panel.add_child(inv_box)
		var inv_title := Label.new()
		inv_title.text = str(inv["title"])
		inv_title.add_theme_font_size_override("font_size", 16)
		inv_title.add_theme_color_override("font_color", inv["color"])
		inv_box.add_child(inv_title)
		var inv_desc := Label.new()
		inv_desc.text = str(inv["desc"])
		inv_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		inv_desc.add_theme_font_size_override("font_size", 13)
		inv_desc.add_theme_color_override("font_color", Color("#d3e8ec"))
		inv_box.add_child(inv_desc)
		if is_bought:
			var bought_lbl := Label.new()
			bought_lbl.text = _chapter2_text("КУПЛЕНО", "PURCHASED", "САТЫП АЛЫНДЫ")
			bought_lbl.add_theme_font_size_override("font_size", 14)
			bought_lbl.add_theme_color_override("font_color", Color("#75e1ae"))
			inv_box.add_child(bought_lbl)
		else:
			var buy_btn := _create_styled_button(
				_chapter2_text("КУПИТЬ • %d МОНЕТ" % NICHOLAS_INVENTION_COST, "BUY • %d COINS" % NICHOLAS_INVENTION_COST, "САТЫП АЛУ • %d ТИЫН" % NICHOLAS_INVENTION_COST),
				Callable(self, "_buy_nicholas_invention").bind(str(inv["id"])),
				true,
				38.0
			)
			buy_btn.disabled = coins < NICHOLAS_INVENTION_COST
			inv_box.add_child(buy_btn)
	_add_menu_button(_t("back"), _show_campaign)
	_add_menu_button(_chapter2_text("ГЛАВНОЕ МЕНЮ", "MAIN MENU", "БАСТЫ МӘЗІР"), _show_main_menu)

func _buy_nicholas_invention(inv_id: String) -> void:
	if not nicholas_recruited:
		return
	if inv_id == "broadside" and nicholas_broadside_unlocked:
		return
	if inv_id == "barrier" and nicholas_barrier_unlocked:
		return
	if inv_id == "steam" and nicholas_steam_unlocked:
		return
	if coins < NICHOLAS_INVENTION_COST:
		_show_notification(_chapter2_text("Недостаточно монет (нужно %d)." % NICHOLAS_INVENTION_COST, "Not enough coins (%d required)." % NICHOLAS_INVENTION_COST, "Тиын жеткіліксіз (%d керек)." % NICHOLAS_INVENTION_COST))
		return
	coins -= NICHOLAS_INVENTION_COST
	match inv_id:
		"broadside":
			nicholas_broadside_unlocked = true
		"barrier":
			nicholas_barrier_unlocked = true
		"steam":
			nicholas_steam_unlocked = true
	_play_sfx("res://audio/sfx_workshop.ogg", -6.0)
	_save_progress()
	_show_notification(_chapter2_text("Изобретение куплено и установлено!", "Invention purchased and installed!", "Өнертабыс сатып алынды және орнатылды!"))
	_show_chapter2_upgrade_menu()

func _make_invention_hud_button(caption: String, pos: Vector2, sz: Vector2, accent: Color, callback: Callable) -> Button:
	var btn := Button.new()
	btn.text = caption
	btn.position = pos
	btn.size = sz
	btn.focus_mode = Control.FOCUS_NONE
	btn.add_theme_font_size_override("font_size", 12)
	btn.add_theme_color_override("font_color", Color("#eef8ff"))
	var st := StyleBoxFlat.new()
	st.bg_color = Color(0.05, 0.14, 0.21, 0.88)
	st.border_color = accent
	st.set_border_width_all(2)
	st.set_corner_radius_all(8)
	btn.add_theme_stylebox_override("normal", st)
	btn.add_theme_stylebox_override("hover", st)
	btn.add_theme_stylebox_override("focus", st)
	var st_dis := st.duplicate()
	st_dis.bg_color = Color(0.04, 0.08, 0.12, 0.65)
	st_dis.border_color = Color(0.42, 0.50, 0.56, 0.55)
	btn.add_theme_stylebox_override("disabled", st_dis)
	btn.z_index = 48
	btn.pressed.connect(callback)
	battle_ui.add_child(btn)
	return btn

func _build_nicholas_invention_buttons() -> void:
	if not is_instance_valid(battle_ui) or not _chapter2_system_active():
		return
	var is_mob := _is_mobile_platform()
	var base_x := 640.0 if is_mob else 18.0
	var base_y := 18.0 if is_mob else 108.0
	var btn_w := 148.0 if is_mob else 174.0
	var btn_h := 44.0 if is_mob else 34.0
	var step_y := btn_h + 6.0
	var idx := 0
	nicholas_hud_broadside_btn = null
	nicholas_hud_barrier_btn = null
	nicholas_hud_steam_btn = null
	if nicholas_broadside_unlocked:
		nicholas_hud_broadside_btn = _make_invention_hud_button("", Vector2(base_x, base_y + step_y * float(idx)), Vector2(btn_w, btn_h), Color("#ffcf87"), _activate_nicholas_broadside)
		idx += 1
	if nicholas_barrier_unlocked:
		nicholas_hud_barrier_btn = _make_invention_hud_button("", Vector2(base_x, base_y + step_y * float(idx)), Vector2(btn_w, btn_h), Color("#7deaff"), _activate_nicholas_barrier)
		idx += 1
	if nicholas_steam_unlocked:
		nicholas_hud_steam_btn = _make_invention_hud_button("", Vector2(base_x, base_y + step_y * float(idx)), Vector2(btn_w, btn_h), Color("#9ef7c8"), _activate_nicholas_steam)
	_update_nicholas_invention_buttons()

func _update_nicholas_invention_buttons() -> void:
	if is_instance_valid(nicholas_hud_broadside_btn):
		var lbl_b := _chapter2_text("БОРТ [R]", "BROADSIDE [R]", "БОРТ [R]")
		if nicholas_broadside_cd > 0.0:
			nicholas_hud_broadside_btn.text = "%s • %dс" % [lbl_b, int(ceil(nicholas_broadside_cd))] if language != "en" else "%s • %ds" % [lbl_b, int(ceil(nicholas_broadside_cd))]
			nicholas_hud_broadside_btn.disabled = true
		else:
			nicholas_hud_broadside_btn.text = "%s • %s" % [lbl_b, _chapter2_text("ГОТОВО", "READY", "ДАЙЫН")]
			nicholas_hud_broadside_btn.disabled = false
	if is_instance_valid(nicholas_hud_barrier_btn):
		var lbl_sh := _chapter2_text("БАРЬЕР [F]", "BARRIER [F]", "ҚАЛҚАН [F]")
		if nicholas_barrier_active > 0.0:
			nicholas_hud_barrier_btn.text = "%s • %d HP" % [lbl_sh, int(ceil(float(player.get("barrier_hp")) if is_instance_valid(player) else 0.0))]
			nicholas_hud_barrier_btn.disabled = true
		elif nicholas_barrier_cd > 0.0:
			nicholas_hud_barrier_btn.text = "%s • %dс" % [lbl_sh, int(ceil(nicholas_barrier_cd))] if language != "en" else "%s • %ds" % [lbl_sh, int(ceil(nicholas_barrier_cd))]
			nicholas_hud_barrier_btn.disabled = true
		else:
			nicholas_hud_barrier_btn.text = "%s • %s" % [lbl_sh, _chapter2_text("ГОТОВО", "READY", "ДАЙЫН")]
			nicholas_hud_barrier_btn.disabled = false
	if is_instance_valid(nicholas_hud_steam_btn):
		var lbl_st := _chapter2_text("ПАР [C]", "STEAM [C]", "БУ [C]")
		if nicholas_steam_active > 0.0:
			nicholas_hud_steam_btn.text = "%s • %.1fs" % [lbl_st, nicholas_steam_active]
			nicholas_hud_steam_btn.disabled = true
		elif nicholas_steam_cd > 0.0:
			nicholas_hud_steam_btn.text = "%s • %dс" % [lbl_st, int(ceil(nicholas_steam_cd))] if language != "en" else "%s • %ds" % [lbl_st, int(ceil(nicholas_steam_cd))]
			nicholas_hud_steam_btn.disabled = true
		else:
			nicholas_hud_steam_btn.text = "%s • %s" % [lbl_st, _chapter2_text("ГОТОВО", "READY", "ДАЙЫН")]
			nicholas_hud_steam_btn.disabled = false

func _activate_nicholas_broadside() -> void:
	if not _chapter2_system_active() or not nicholas_broadside_unlocked or not game_active or get_tree().paused or story_dialogue_active:
		return
	if nicholas_broadside_cd > 0.0 or not is_instance_valid(player) or not is_instance_valid(game_layer):
		return
	nicholas_broadside_cd = NICHOLAS_BROADSIDE_COOLDOWN
	player.set("broadside_flash", 1.0)
	var forward := Vector2.UP.rotated(player.rotation)
	var right_dir := forward.rotated(PI * 0.5)
	var spreads := [-0.18, 0.0, 0.18]
	for side_sign in [-1.0, 1.0]:
		var base_dir: Vector2 = (right_dir * side_sign).normalized()
		var smoke_fx := SeaEffectScript.new()
		smoke_fx.effect_type = "powerup_burst"
		smoke_fx.effect_color = Color(0.85, 0.88, 0.90, 0.70)
		smoke_fx.effect_scale = 0.85
		smoke_fx.position = player.global_position + base_dir * 32.0
		game_layer.add_child(smoke_fx)
		for i in range(mini(NICHOLAS_BROADSIDE_SHOTS_PER_SIDE, spreads.size())):
			var shot_dir: Vector2 = base_dir.rotated(float(spreads[i])).normalized()
			var shot_pos: Vector2 = player.global_position + base_dir * 30.0 + forward * float(i - 1) * 14.0
			var shot = CannonballScript.new()
			shot.global_position = shot_pos
			shot.direction = shot_dir
			shot.speed = NICHOLAS_BROADSIDE_SPEED
			shot.size_multiplier = 1.15
			shot.shell_color = Color("#ffcf68")
			shot.damage_multiplier = NICHOLAS_BROADSIDE_DAMAGE / 25.0
			shot.z_index = 9
			game_layer.add_child(shot)
			var muzzle := SeaEffectScript.new()
			muzzle.effect_type = "muzzle"
			muzzle.effect_scale = 1.05
			muzzle.position = shot_pos
			muzzle.rotation = shot_dir.angle()
			game_layer.add_child(muzzle)
	camera_shake = maxf(camera_shake, 5.5)
	_play_sfx("res://audio/sfx_double_cannon.ogg", -4.0)
	_update_nicholas_invention_buttons()

func _activate_nicholas_barrier() -> void:
	if not _chapter2_system_active() or not nicholas_barrier_unlocked or not game_active or get_tree().paused or story_dialogue_active:
		return
	if nicholas_barrier_active > 0.0 or nicholas_barrier_cd > 0.0 or not is_instance_valid(player):
		return
	nicholas_barrier_active = NICHOLAS_BARRIER_DURATION
	player.set("barrier_max_hp", NICHOLAS_BARRIER_SHIELD_HP)
	player.set("barrier_hp", NICHOLAS_BARRIER_SHIELD_HP)
	player.set("barrier_active_timer", NICHOLAS_BARRIER_DURATION)
	player.set("barrier_hit_flash", 0.85)
	_play_sfx("res://audio/sfx_barrier.ogg", -4.0)
	_update_nicholas_invention_buttons()

func _on_nicholas_barrier_hit(_remaining_hp: float) -> void:
	if is_instance_valid(player) and is_instance_valid(game_layer):
		var wave_fx := SeaEffectScript.new()
		wave_fx.effect_type = "powerup_burst"
		wave_fx.effect_color = Color("#6be8ff")
		wave_fx.effect_scale = 1.1
		wave_fx.position = player.global_position
		game_layer.add_child(wave_fx)
		_play_sfx("res://audio/sfx_barrier.ogg", -10.0)
	_update_nicholas_invention_buttons()

func _on_nicholas_barrier_broken() -> void:
	nicholas_barrier_active = 0.0
	nicholas_barrier_cd = NICHOLAS_BARRIER_COOLDOWN
	_update_nicholas_invention_buttons()

func _activate_nicholas_steam() -> void:
	if not _chapter2_system_active() or not nicholas_steam_unlocked or not game_active or get_tree().paused or story_dialogue_active:
		return
	if nicholas_steam_active > 0.0 or nicholas_steam_cd > 0.0 or not is_instance_valid(player):
		return
	nicholas_steam_active = NICHOLAS_STEAM_DURATION
	nicholas_steam_trail_timer = 0.0
	player.set("steam_speed_mult", NICHOLAS_STEAM_SPEED_MULT)
	player.set("steam_active_timer", NICHOLAS_STEAM_DURATION)
	_play_sfx("res://audio/sfx_steam_boost.ogg", -4.0)
	_update_nicholas_invention_buttons()

func _buy_nicholas_auto_repair() -> void:
	if not nicholas_recruited or nicholas_auto_repair_level >= 3:
		return
	var req_missions := [21, 24, 26]
	if story_completed_missions < int(req_missions[nicholas_auto_repair_level]):
		return
	if coins < 1500:
		_show_notification(_chapter2_text("Недостаточно монет (нужно 1500).", "Not enough coins (1500 required).", "Тиын жеткіліксіз (1500 керек)."))
		return
	coins -= 1500
	nicholas_auto_repair_level += 1
	_play_sfx("res://audio/sfx_workshop.ogg", -6.0)
	_save_progress()
	_show_notification(_chapter2_text("Авто-ремонт улучшен до уровня %d!" % nicholas_auto_repair_level, "Auto-Repair upgraded to Level %d!" % nicholas_auto_repair_level, "Автожөндеу %d-деңгейге жаңартылды!" % nicholas_auto_repair_level))
	_show_chapter2_upgrade_menu()

func _buy_chapter2_upgrade(key: String) -> void:
	if not nicholas_recruited or key not in CH2_UPGRADE_KEYS:
		return
	var level := _chapter2_upgrade_level(key)
	if level >= 5:
		_show_notification(_chapter2_text("Это улучшение уже максимальное.", "This upgrade is already maxed.", "Бұл жаңарту ең жоғары деңгейде."))
		return
	var cost := _chapter2_upgrade_cost(key, level)
	if coins < cost:
		_show_notification(_chapter2_text("Недостаточно монет.", "Not enough coins.", "Тиын жеткіліксіз."))
		return
	coins -= cost
	chapter2_upgrade_levels[key] = level + 1
	_save_progress()
	_show_notification(_chapter2_text("Улучшено: %s • уровень %d/5" % [_chapter2_upgrade_name(key), level + 1], "%s upgraded • level %d/5" % [_chapter2_upgrade_name(key), level + 1], "%s жаңартылды • деңгей %d/5" % [_chapter2_upgrade_name(key), level + 1]))
	_show_chapter2_upgrade_menu()
func _chapter2_mission_destination_name(mission_id: int) -> String:
	var names := [
		_chapter2_text("торговой гавани", "the trading harbor", "сауда айлағына"),
		_chapter2_text("островного порта", "the island port", "арал портына"),
		_chapter2_text("исследовательской станции", "the research station", "зерттеу станциясына"),
		_chapter2_text("командного корабля", "the command ship", "басқару кемесіне"),
		_chapter2_text("энергетического узла", "the energy core", "энергия торабына"),
		_chapter2_text("места встречи", "the meeting point", "кездесу орнына"),
		_chapter2_text("командного центра крепости", "the fortress command center", "бекіністің басқару орталығына"),
		_chapter2_text("морской платформы", "the sea platform", "теңіз платформасына")
	]
	return names[clampi(mission_id - 11, 0, names.size() - 1)]

func _chapter2_mission_interaction_point(mission_id: int) -> Vector2:
	# The fortress objective is placed outside its blocking wall, by the southern gate.
	if mission_id == 17:
		return Vector2(1620.0, 690.0)
	var points := [
		Vector2(2240.0, 430.0), Vector2(2050.0, 1120.0), Vector2(1210.0, 400.0),
		Vector2(2380.0, 800.0), Vector2(1510.0, 470.0), Vector2(2240.0, 1190.0),
		Vector2(1620.0, 430.0), Vector2(2380.0, 760.0)
	]
	if mission_id < 11 or mission_id > 18:
		return Vector2(1440.0, 810.0)
	return points[mission_id - 11]

func _build_chapter2_map_for_mission(mission_id: int) -> void:
	# Every chapter mission gets its own recognizable landmark layout and waypoint.
	var dock_positions: Array[Vector2] = []
	var wreck_positions: Array[Vector2] = []
	var island_positions: Array[Vector2] = []
	match mission_id:
		11: # Trading harbor: merchant quay and loading docks.
			dock_positions = [Vector2(2240, 430), Vector2(2100, 560)]
			wreck_positions = [Vector2(1880, 780), Vector2(2420, 960), Vector2(1710, 340)]
			island_positions = [Vector2(2460, 260), Vector2(1860, 1210)]
		12: # Island port with warehouse stores.
			dock_positions = [Vector2(2050, 1120)]
			wreck_positions = [Vector2(1720, 920), Vector2(2320, 930), Vector2(2440, 1270)]
			island_positions = [Vector2(2160, 1320), Vector2(1800, 700), Vector2(2530, 560)]
		13: # Research station.
			dock_positions = [Vector2(1210, 400)]
			wreck_positions = [Vector2(940, 620), Vector2(1460, 690), Vector2(1720, 300), Vector2(760, 1080)]
			island_positions = [Vector2(1200, 210), Vector2(1530, 1180)]
		14: # Black Fleet: open water with a wreck corridor.
			wreck_positions = [Vector2(780, 500), Vector2(1110, 1120), Vector2(1540, 480), Vector2(1820, 1070), Vector2(2250, 650)]
			island_positions = [Vector2(430, 280), Vector2(2600, 1320)]
		15: # Secret harbor and power station.
			dock_positions = [Vector2(1510, 470), Vector2(1700, 560)]
			wreck_positions = [Vector2(1170, 770), Vector2(1940, 850), Vector2(2220, 410)]
			island_positions = [Vector2(1060, 320), Vector2(2070, 1220)]
		16: # Traitor meeting point: isolated wreck field.
			wreck_positions = [Vector2(720, 400), Vector2(1040, 850), Vector2(1460, 1160), Vector2(1990, 430), Vector2(2340, 1040)]
			island_positions = [Vector2(650, 1280), Vector2(2420, 250)]
		17: # Iron Fortress: layered defense docks.
			dock_positions = [Vector2(1620, 430)]
			wreck_positions = [Vector2(1100, 980), Vector2(2190, 870), Vector2(2380, 350)]
			island_positions = [Vector2(1550, 180), Vector2(1920, 1180), Vector2(2490, 710)]
		18: # Last passage and sea platform.
			dock_positions = [Vector2(2380, 760)]
			wreck_positions = [Vector2(1960, 460), Vector2(2180, 1190), Vector2(2600, 480), Vector2(1730, 1080)]
			island_positions = [Vector2(650, 320), Vector2(980, 1300), Vector2(2600, 1320)]
		19: # Large isolated boss arena: open, readable water with distant reefs.
			wreck_positions = [Vector2(620, 460), Vector2(2200, 410), Vector2(660, 1180), Vector2(2260, 1190)]
			island_positions = [Vector2(320, 250), Vector2(2560, 250), Vector2(320, 1380), Vector2(2560, 1380)]
	var mission_setpiece_type := "ruined_dock"
	match mission_id:
		11:
			mission_setpiece_type = "trading_harbor"
		12:
			mission_setpiece_type = "warehouse_port"
		13:
			mission_setpiece_type = "research_station"
		15:
			mission_setpiece_type = "energy_harbor"
		17:
			mission_setpiece_type = "fortress"
		18:
			mission_setpiece_type = "energy_platform"
	for index in range(dock_positions.size()):
		var dock := Chapter2SetpieceScript.new()
		dock.name = "Chapter2Mission%dLandmark%d" % [mission_id, index + 1]
		dock.setpiece_type = mission_setpiece_type if index == 0 else "ruined_dock"
		dock.is_dockyard = dock.setpiece_type != "fortress"
		dock.position = dock_positions[index]
		game_layer.add_child(dock)
	for index in range(wreck_positions.size()):
		var scale_value := Vector2(105.0 + float(index % 3) * 24.0, 38.0 + float(index % 2) * 12.0)
		_create_map_decor("wreck_shadow", wreck_positions[index], scale_value, float(index) * 0.31, Color.WHITE, 2 + index % 2)
	for index in range(island_positions.size()):
		var texture: Texture2D = [ISLAND_A, ISLAND_B, ISLAND_C][index % 3]
		_create_blocking_island(texture, island_positions[index], 0.25 + float(index % 2) * 0.025, 36.0 + float(index % 3) * 4.0)
	# Scene-specific markers: cranes, mine buoys, warning lights and crown pennants.
	for index in range(4):
		var marker_position := Vector2(520.0 + float(index) * 570.0, 350.0 + float((index % 2)) * 760.0)
		var kind := "buoy" if mission_id in [13, 18] else ("fishing_net" if mission_id in [14, 16] else "sandbar")
		_create_map_decor(kind, marker_position, Vector2(90.0 + float(index) * 5.0, 28.0), float(index) * 0.4, Color.WHITE, 3)
	var waypoint := StoryMarkerScript.new()
	waypoint.name = "Chapter2ObjectiveMarker"
	waypoint.marker_text = _chapter2_mission_destination_name(mission_id).to_upper()
	waypoint.global_position = _chapter2_mission_interaction_point(mission_id)
	waypoint.z_index = 14
	game_layer.add_child(waypoint)

func _start_chapter2_general_intro(mission_id: int) -> void:
	var lines: Array[Dictionary] = []
	var edward := Color("#ffe49e")
	var nicholas := Color("#91e8c1")
	match mission_id:
		11:
			lines = [
				{"speaker":"Николас «Искра»", "text":_chapter2_text("Торговая гавань впереди. Мне нужны металл и хорошие доски для укрепления корпуса.", "The trading harbor is ahead. I need metal and good timber to reinforce the hull.", "Алда сауда айлағы. Корпусты күшейту үшін металл мен сапалы тақтай керек."), "color":nicholas},
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Там слишком много кораблей с чёрной короной. Сначала расчистим проход.", "There are too many Black Crown ships there. We'll clear the way first.", "Онда Қара тәж кемелері көп. Алдымен жолды ашамыз."), "color":edward}
			]
		12:
			lines = [
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("В записях Томаса указан этот порт. Возможно, здесь сохранились его документы.", "Thomas' notes point to this port. His documents may still be here.", "Томастың жазбаларында осы порт көрсетілген. Құжаттары осында болуы мүмкін."), "color":edward},
				{"speaker":"Николас «Искра»", "text":_chapter2_text("Тогда ищем склад. Если письмо говорит правду, источник энергии может питать целый флот.", "Then we search the warehouse. If the letter is true, that energy source could power an entire fleet.", "Онда қойманы іздейік. Хат рас болса, энергия көзі тұтас флотты қуаттай алады."), "color":nicholas}
			]
		13:
			lines = [
				{"speaker":"Николас «Искра»", "text":_chapter2_text("Эта станция построена по моим чертежам. Я узнаю форму башни и силовые узлы.", "This station was built from my designs. I recognize the tower and power nodes.", "Бұл станция менің сызбаларым бойынша салынған. Мұнара мен қуат тораптарын таныдым."), "color":nicholas},
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Значит, здесь найдём доказательства. Держи оружие наготове.", "Then we'll find proof here. Keep your weapons ready.", "Демек, дәлел осында. Қаруыңды дайын ұста."), "color":edward}
			]
		14:
			lines = [
				{"speaker":"Николас «Искра»", "text":_chapter2_text("Это Чёрный флот. Их корабли используют мои украденные механизмы.", "That's the Black Fleet. Their ships are using my stolen mechanisms.", "Бұл — Қара флот. Кемелері менің ұрланған тетіктерімді қолданады."), "color":nicholas},
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Найдём командный корабль. Его журнал расскажет, кто отдаёт приказы.", "We'll find the command ship. Its log will tell us who gives the orders.", "Басқару кемесін табамыз. Оның журналы бұйрықты кім беретінін айтады."), "color":edward}
			]
		15:
			lines = [
				{"speaker":"Николас «Искра»", "text":_chapter2_text("Энергетическая установка должна быть в центре гавани. Не трогай её, пока я не отключу питание.", "The energy reactor should be in the center of the harbor. Don't touch it until I shut it down.", "Энергия қондырғысы айлақтың ортасында болуы керек. Мен қуатты өшірмейінше оған тиме."), "color":nicholas},
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Сначала уберём охрану. Потом займёшься механизмом.", "We'll take out the guards first. Then you can handle the mechanism.", "Алдымен күзетті жоямыз. Содан кейін механизмге кірісесің."), "color":edward}
			]
		16:
			lines = [
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Офицер обещал рассказать правду о Томасе. Но место встречи выглядит подозрительно.", "The officer promised to tell us the truth about Thomas. But this meeting point looks suspicious.", "Офицер Томас туралы шындықты айтамын деді. Бірақ кездесу орны күмәнді көрінеді."), "color":edward},
				{"speaker":"Николас «Искра»", "text":_chapter2_text("Я прикрою тебя. Если это ловушка, нам придётся выбираться боем.", "I'll cover you. If this is a trap, we'll have to fight our way out.", "Мен сені қорғаймын. Бұл тұзақ болса, шайқасып шығамыз."), "color":nicholas}
			]
		17:
			lines = [
				{"speaker":"Николас «Искра»", "text":_chapter2_text("Вот и главная крепость. Их броня сделана по моим чертежам — я знаю слабые места.", "The main fortress. Its armor is based on my blueprints — I know its weak points.", "Міне, басты бекініс. Бронясы менің сызбаларыммен жасалған — әлсіз жерлерін білемін."), "color":nicholas},
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Доберёмся до командного пункта и заберём записи Томаса.", "We'll reach the command center and recover Thomas' records.", "Басқару орталығына жетіп, Томастың жазбаларын аламыз."), "color":edward}
			]
		18:
			lines = [
				{"speaker":"Николас «Искра»", "text":_chapter2_text("Платформа впереди. Если двигатель запустят на полную мощность, остановить флот будет почти невозможно.", "The platform is ahead. If the engine reaches full power, the fleet may be almost impossible to stop.", "Алда платформа. Қозғалтқыш толық қуатқа шықса, флотты тоқтату өте қиын болады."), "color":nicholas},
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Тогда это наш последний переход. Подготовь всё к решающему бою.", "Then this is our last passage. Prepare everything for the decisive battle.", "Онда бұл — соңғы өткеліміз. Шешуші шайқасқа бәрін дайында."), "color":edward}
			]
	_start_story_dialogue_lines(lines, "chapter2_intro_complete")

func _handle_chapter2_general_interaction() -> void:
	if not story_mode_active or story_mission_id < 11 or story_mission_id > 18 or chapter2_general_mission_stage != 1 or not is_instance_valid(player):
		return
	var target_point := _chapter2_mission_interaction_point(story_mission_id)
	if player.global_position.distance_to(target_point) > 225.0:
		_show_notification(_chapter2_text("Подойди ближе к отмеченной точке.", "Move closer to the marked objective.", "Подойди ближе к отмеченной точке."))
		return
	var lines: Array[Dictionary] = []
	var dialogue_by_mission := [
		[_chapter2_text("Материалов достаточно. Теперь я смогу усилить корпус и пушки.", "That's enough material. I can reinforce the hull and cannons now.", "Материал жеткілікті. Енді корпус пен зеңбіректерді күшейте аламын."), _chapter2_text("Следующий след — в записях Томаса.", "The next clue is in Thomas' notes.", "Келесі із Томастың жазбаларында." )],
		[_chapter2_text("В письме говорится о неизвестном источнике энергии.", "The letter mentions an unknown energy source.", "Хатта белгісіз энергия көзі туралы жазылған."), _chapter2_text("Если не остановим установку, флот Чёрной короны станет сильнее.", "If we don't stop the reactor, the Black Crown fleet will grow stronger.", "Қондырғыны тоқтатпасақ, Қара тәж флоты күшейе береді.")],
		[_chapter2_text("Это часть моего утраченного чертежа.", "This is part of my missing blueprint.", "Бұл — жоғалған сызбамның бір бөлігі."), _chapter2_text("Остальное найдём у Железного короля.", "We'll find the rest with the Iron King.", "Қалғанын Темір патшадан табамыз.")],
		[_chapter2_text("В журнале написано имя — Железный король.", "The log names him: the Iron King.", "Журналда Железный король деген есім бар."), _chapter2_text("Теперь мы знаем, с кем имеем дело.", "Now we know who we're dealing with.", "Енді кіммен күресіп жатқанымызды білеміз.")],
		[_chapter2_text("Питание отключено, но сигнал уже ушёл.", "The power is down, but the signal has already been sent.", "Қуат өшті, бірақ белгі жіберіліп үлгерді."), _chapter2_text("Значит, они нас ждут.", "Then they'll be expecting us.", "Демек, олар бізді күтіп отыр.")],
		[_chapter2_text("Офицер оказался предателем.", "The officer was a traitor.", "Офицер сатқын болып шықты."), _chapter2_text("В документах есть координаты крепости.", "The documents contain the fortress coordinates.", "Құжаттарда бекіністің координаттары бар.")],
		[_chapter2_text("Томас знал о короле задолго до нас. Здесь скрыто нечто большее.", "Thomas knew about the King long before us. There's more to this.", "Томас патша туралы бізден әлдеқайда бұрын білген. Мұнда үлкен құпия бар."), _chapter2_text("Найдём Железного короля.", "Let's find the Iron King.", "Темір патшаны табайық.")],
		[_chapter2_text("Корабль готов. Проверю орудия и проложу последний маршрут.", "The ship is ready. I'll check the guns and chart our final route.", "Кеме дайын. Зеңбіректерді тексеріп, соңғы бағытты белгілеймін."), _chapter2_text("Тогда отправляемся за самим королём.", "Then we're going after the King himself.", "Онда патшаның өзін іздеуге аттанамыз.")]
	]
	var pair: Array = dialogue_by_mission[story_mission_id - 11]
	for index in range(pair.size()):
		var speaker := "Николас «Искра»" if index == 0 and story_mission_id not in [12, 16] else ("Эдвард Рейн" if index == 0 else ("Николас «Искра»" if story_mission_id in [12, 16] else "Эдвард Рейн"))
		if story_mission_id == 11 or story_mission_id in [13, 14, 15, 17, 18]:
			speaker = "Николас «Искра»" if index == 0 else "Эдвард Рейн"
		lines.append({"speaker":speaker, "text":str(pair[index]), "color":Color("#91e8c1") if speaker.begins_with("Николас") else Color("#ffe49e")})
	_start_story_dialogue_lines(lines, "complete_ch2_general_mission")

func _complete_chapter2_general_mission() -> void:
	chapter2_general_mission_stage = 2
	story_mission_complete = true
	_release_mobile_inputs()
	if is_instance_valid(mobile_controls):
		mobile_controls.visible = false
	_save_progress()
	if network_mode_enabled and network_is_server:
		rpc("_rpc_story_mission_complete", story_mission_id)
	get_tree().paused = true
	_show_story_mission_complete()


func _build_chapter2_mission1_map() -> void:
	# Open sea approach: isolated wrecks and buoys frame the route without blocking navigation.
	_create_map_decor("wreck_shadow", Vector2(560.0, 500.0), Vector2(100.0, 45.0), -0.18, Color.WHITE, 2)
	_create_map_decor("buoy", Vector2(760.0, 1090.0), Vector2(26.0, 26.0), 0.0, Color.WHITE, 3)
	_create_map_decor("fishing_net", Vector2(900.0, 410.0), Vector2(110.0, 32.0), 0.15, Color.WHITE, 2)
	_create_map_decor("wreck_shadow", Vector2(1030.0, 1180.0), Vector2(125.0, 52.0), 0.32, Color.WHITE, 2)

	var docks := Chapter2SetpieceScript.new()
	docks.name = "Chapter2AbandonedDocks"
	docks.is_dockyard = true
	docks.position = Vector2(1280.0, 860.0)
	game_layer.add_child(docks)
	_create_map_decor("wreck_shadow", Vector2(1535.0, 930.0), Vector2(115.0, 44.0), -0.22, Color.WHITE, 3)
	_create_map_decor("buoy", Vector2(1110.0, 1080.0), Vector2(26.0, 26.0), 0.0, Color.WHITE, 4)
	_create_map_decor("fishing_net", Vector2(1500.0, 610.0), Vector2(100.0, 26.0), -0.4, Color.WHITE, 3)

	var island := Chapter2SetpieceScript.new()
	island.name = "NicholasWorkshopIsland"
	island.is_dockyard = false
	island.position = Vector2(2320.0, 430.0)
	game_layer.add_child(island)
	if not nicholas_recruited:
		var island_nicholas := NicholasDeckScript.new()
		island_nicholas.name = "NicholasAtWorkshop"
		island_nicholas.position = Vector2(18.0, -25.0)
		island_nicholas.scale = Vector2(1.25, 1.25)
		island.add_child(island_nicholas)
		chapter2_island_actor = island_nicholas
	else:
		chapter2_island_actor = null
	_create_map_decor("sandbar", Vector2(2320.0, 430.0), Vector2(245.0, 190.0), 0.0, Color("#cbb17a"), 1)
	_create_map_decor("wreck_shadow", Vector2(2110.0, 590.0), Vector2(82.0, 36.0), 0.3, Color.WHITE, 3)
	_create_map_decor("buoy", Vector2(2515.0, 575.0), Vector2(26.0, 26.0), 0.0, Color.WHITE, 3)
	_create_map_decor("fishing_net", Vector2(2455.0, 260.0), Vector2(86.0, 24.0), 0.2, Color.WHITE, 2)

func _start_chapter2_wave(stage: int) -> void:
	if not is_instance_valid(player):
		return
	chapter2_mission1_stage = stage
	match stage:
		0:
			chapter2_spawn_center = player.global_position + Vector2(320.0, 0.0)
			story_spawn_queue = [0, 0, 2]
		2:
			chapter2_spawn_center = Vector2(1300.0, 900.0)
			story_spawn_queue = [0, 1, 0, 2, 2]
		5:
			chapter2_spawn_center = Vector2(2320.0, 610.0)
			story_spawn_queue = [0, 1, 0, 1, 2, 2]
		_:
			return
	enemy_spawn_timer = 0.0
	var opening_count := mini(4, story_spawn_queue.size())
	for spawn_index in range(opening_count):
		var next_kind: int = story_spawn_queue.pop_front()
		_spawn_enemy_of_kind(next_kind)
	_save_progress()
	_update_hud()

func _resume_chapter2_mission_stage() -> void:
	if not is_instance_valid(player):
		return
	match chapter2_mission1_stage:
		0, 2, 5:
			_start_chapter2_wave(chapter2_mission1_stage)
		1:
			story_spawn_queue.clear()
			chapter2_spawn_center = Vector2(1280.0, 860.0)
		3:
			story_spawn_queue.clear()
			chapter2_spawn_center = Vector2(2320.0, 430.0)
		4:
			_start_chapter2_intro_dialogue()
		6:
			story_spawn_queue.clear()
			if is_instance_valid(chapter2_interact_button):
				chapter2_interact_button.visible = _is_mobile_platform() and player.global_position.distance_to(Vector2(2320.0, 430.0)) <= 220.0
		7:
			_start_chapter2_joined_dialogue()
		8:
			story_mission_complete = true
			get_tree().paused = true
			_show_story_mission_complete()
		_:
			chapter2_mission1_stage = 0
			_start_chapter2_wave(0)

func _process_chapter2_mission() -> void:
	if not is_instance_valid(player):
		return
	var enemies := get_tree().get_nodes_in_group("enemy_ships")
	if chapter2_mission1_stage in [0, 2, 5] and story_spawn_queue.is_empty() and enemies.is_empty():
		if chapter2_mission1_stage == 0:
			chapter2_mission1_stage = 1
			_save_progress()
			_show_notification(_chapter2_text("Первый отряд разбит. Следуй к заброшенным докам.", "The first squad is defeated. Head for the abandoned docks.", "Бірінші топ жеңілді. Қараусыз қалған доктарға бет ал."))
			_update_hud()
		elif chapter2_mission1_stage == 2:
			chapter2_mission1_stage = 3
			_save_progress()
			_start_story_dialogue_lines([
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Странно... Там кто-то есть.", "Strange... Someone is over there.", "Қызық... Онда біреу бар."), "color":Color("#ffe49e")},
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Может быть, это выжившие. Нужно проверить.", "Maybe they're survivors. We should check.", "Мүмкін, олар аман қалғандар шығар. Тексеру керек."), "color":Color("#ffe49e")}
			], "notify_island_route")
			_update_hud()
		else:
			_start_story_dialogue_lines([
				{"speaker":"Николас «Искра»", "text":_chapter2_text("Неплохо справляешься с пушками.", "You're pretty good with those cannons.", "Зеңбіректерді жақсы меңгерген екенсің."), "color":Color("#91e8c1")},
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Я могу предложить тебе место на своём корабле.", "I can offer you a place aboard my ship.", "Саған кемемнен орын ұсына аламын."), "color":Color("#ffe49e")},
				{"speaker":"Николас «Искра»", "text":_chapter2_text("А что я получу взамен?", "And what do I get in return?", "Ал мен оның орнына не аламын?"), "color":Color("#91e8c1")},
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Безопасность, команду и возможность продолжать свои изобретения.", "Safety, a crew, and a chance to continue your inventions.", "Қауіпсіздік, экипаж және өнертабыстарыңды жалғастыру мүмкіндігі."), "color":Color("#ffe49e")},
				{"speaker":"Николас «Искра»", "text":_chapter2_text("Звучит неплохо... Но сначала я должен забрать свои инструменты и чертежи.", "Sounds fair... But first I need to collect my tools and blueprints.", "Жаман емес... Бірақ алдымен құралдарым мен сызбаларымды алуым керек."), "color":Color("#91e8c1")},
				{"speaker":"Эдвард Рейн", "text":_chapter2_text("Тогда поторопимся.", "Then let's hurry.", "Онда асығайық."), "color":Color("#ffe49e")}
			], "post_battle")
			return
	if chapter2_mission1_stage == 1 and player.global_position.distance_to(Vector2(1280.0, 860.0)) <= 220.0:
		_start_chapter2_wave(2)
	elif chapter2_mission1_stage == 3 and player.global_position.distance_to(Vector2(2320.0, 430.0)) <= 215.0:
		chapter2_mission1_stage = 4
		_save_progress()
		_start_chapter2_intro_dialogue()
	elif chapter2_mission1_stage == 6:
		var near_workshop := player.global_position.distance_to(Vector2(2320.0, 430.0)) <= 220.0
		if is_instance_valid(chapter2_interact_button):
			chapter2_interact_button.visible = near_workshop

func _chapter2_stage_objective() -> String:
	match chapter2_mission1_stage:
		0:
			return _chapter2_text("ЗОНА 1: уничтожь 2 слабых корабля и 1 канонерку.", "AREA 1: defeat 2 light ships and 1 gunship.", "1-АЙМАҚ: 2 әлсіз кемені және 1 зеңбіректі кемені жең.")
		1:
			return _chapter2_text("ЗОНА 2: доберись до заброшенных доков.", "AREA 2: reach the abandoned docks.", "2-АЙМАҚ: қараусыз қалған доктарға жет.")
		2:
			return _chapter2_text("ЗОНА 2: уничтожь 3 обычных корабля и 2 канонерки.", "AREA 2: defeat 3 regular ships and 2 gunships.", "2-АЙМАҚ: 3 қарапайым кемені және 2 зеңбіректі кемені жең.")
		3:
			return _chapter2_text("ЗОНА 3: найди небольшой остров, откуда идёт дым.", "AREA 3: find the small island with smoke rising from it.", "3-АЙМАҚ: түтін шығып жатқан шағын аралды тап.")
		4:
			return _chapter2_text("ЗОНА 3: познакомься с Николасом.", "AREA 3: meet Nicholas.", "3-АЙМАҚ: Николаспен таныс.")
		5:
			return _chapter2_text("ЗОНА 4: защити Николаса — 4 обычных корабля и 2 канонерки.", "AREA 4: defend Nicholas — 4 regular ships and 2 gunships.", "4-АЙМАҚ: Николасты қорға — 4 қарапайым кеме және 2 зеңбіректі кеме.")
		6:
			return _chapter2_text("ПОДОЙДИ К НИКОЛАСУ И НАЖМИ E, ЧТОБЫ ПОГОВОРИТЬ.", "APPROACH NICHOLAS AND PRESS E TO TALK.", "НИКОЛАСҚА ЖАҚЫНДАП, СӨЙЛЕСУ ҮШІН E БАС.")
		7:
			return _chapter2_text("НИКОЛАС СОБИРАЕТ ИНСТРУМЕНТЫ И ЧЕРТЕЖИ...", "NICHOLAS IS PACKING HIS TOOLS AND BLUEPRINTS...", "НИКОЛАС ҚҰРАЛДАРЫ МЕН СЫЗБАЛАРЫН ЖИНАП ЖАТЫР...")
		_:
			return _chapter2_text("МИССИЯ ВЫПОЛНЕНА.", "MISSION COMPLETE.", "МИССИЯ ОРЫНДАЛДЫ.")

func _start_chapter2_intro_dialogue() -> void:
	if story_dialogue_active:
		return
	var lines: Array[Dictionary] = [
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Похоже, здесь кто-то живёт.", "Looks like someone lives here.", "Мұнда біреу тұратын сияқты."), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Да чтоб тебя! Опять сломалось!", "Damn it! Broken again!", "Әттеген-ай! Тағы бұзылды!"), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Кажется, мы нашли хозяина острова.", "I think we've found the island's owner.", "Аралдың иесін тапқан сияқтымыз."), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Эй! Ты кто такой?!", "Hey! Who are you?!", "Әй! Сен кімсің?!"), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Спокойно. Я не собираюсь причинять тебе вред.", "Easy. I'm not here to hurt you.", "Сабыр. Мен саған зиян келтірмеймін."), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Последний раз те, кто так говорил, попытались украсть мои чертежи!", "The last people who said that tried to steal my blueprints!", "Мұны соңғы айтқандар сызбаларымды ұрламақ болды!"), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Какие ещё чертежи?", "What blueprints?", "Қандай сызбалар?"), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Мои изобретения. Я Николас. Но можешь называть меня Искрой.", "My inventions. I'm Nicholas, but you can call me Spark.", "Өнертабыстарым. Мен Николаспын, бірақ мені Ұшқын деп атай бер."), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Эдвард. Что ты здесь делаешь один?", "Edward. What are you doing here alone?", "Эдвард. Мұнда жалғыз не істеп жүрсің?"), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Мой корабль уничтожили пираты. Я сумел добраться до этого острова, но теперь они знают, где меня искать.", "Pirates destroyed my ship. I made it to this island, but now they know where to find me.", "Қарақшылар кемемді жойды. Осы аралға әрең жеттім, бірақ енді олар менің қайда екенімді біледі."), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("И чего они хотят?", "What do they want?", "Оларға не керек?"), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Мои разработки. Особенно чертежи новых корабельных механизмов.", "My designs — especially the blueprints for new ship mechanisms.", "Менің жобаларым. Әсіресе жаңа кеме механизмдерінің сызбалары."), "color":Color("#91e8c1")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Только не говори, что это твои друзья...", "Please don't tell me those are your friends...", "Тек бұлар сенің достарың емес деп айтшы..."), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Нет. Похоже, они пришли за тобой.", "No. Looks like they're here for you.", "Жоқ. Олар сен үшін келген сияқты."), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Тогда нам нужно отсюда выбираться!", "Then we need to get out of here!", "Онда бұл жерден кетуіміз керек!"), "color":Color("#91e8c1")}
	]
	_start_story_dialogue_lines(lines, "start_island_defense")

func _show_chapter2_join_choice() -> void:
	if chapter2_mission1_stage != 6 or nicholas_recruited:
		return
	if is_instance_valid(chapter2_join_panel):
		chapter2_join_panel.queue_free()
	get_tree().paused = true
	if is_instance_valid(mobile_controls):
		mobile_controls.visible = false
	chapter2_join_panel = Control.new()
	chapter2_join_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	chapter2_join_panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	ui_layer.add_child(chapter2_join_panel)
	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.005, 0.02, 0.035, 0.84)
	chapter2_join_panel.add_child(shade)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	chapter2_join_panel.add_child(center)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(540.0, 0.0)
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.025, 0.085, 0.13, 0.97)
	panel_style.border_color = Color("#d4ae70")
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(14)
	panel_style.content_margin_left = 24
	panel_style.content_margin_right = 24
	panel_style.content_margin_top = 20
	panel_style.content_margin_bottom = 20
	panel.add_theme_stylebox_override("panel", panel_style)
	center.add_child(panel)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 10)
	panel.add_child(box)
	var title := Label.new()
	title.text = _chapter2_text("НИКОЛАС «ИСКРА»", "NICHOLAS 'SPARK'", "НИКОЛАС «ҰШҚЫН»")
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 22)
	title.add_theme_color_override("font_color", Color("#ffe49e"))
	box.add_child(title)
	var prompt := Label.new()
	prompt.text = _chapter2_text("Николас ждёт твоего решения. Что ответит Эдвард?", "Nicholas is waiting for your answer. What will Edward say?", "Николас шешіміңді күтіп тұр. Эдвард не дейді?")
	prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	prompt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	prompt.add_theme_font_size_override("font_size", 15)
	prompt.add_theme_color_override("font_color", Color("#e5f1f5"))
	box.add_child(prompt)
	box.add_child(_create_styled_button(_chapter2_text("1. ПРИГЛАСИТЬ НИКОЛАСА", "1. INVITE NICHOLAS", "1. НИКОЛАСТЫ ШАҚЫРУ"), _on_chapter2_invite_choice, true, 44.0))
	box.add_child(_create_styled_button(_chapter2_text("2. СНАЧАЛА УЗНАТЬ ПОДРОБНЕЕ", "2. LEARN MORE FIRST", "2. АЛДЫМЕН ТОЛЫҒЫРАҚ БІЛУ"), _on_chapter2_details_choice, false, 42.0))
	box.add_child(_create_styled_button(_chapter2_text("3. ПОЗЖЕ", "3. MAYBE LATER", "3. КЕЙІНІРЕК"), _on_chapter2_later_choice, false, 42.0))

func _close_chapter2_join_choice() -> void:
	if is_instance_valid(chapter2_join_panel):
		chapter2_join_panel.queue_free()
	chapter2_join_panel = null
	get_tree().paused = false
	if is_instance_valid(mobile_controls):
		mobile_controls.visible = true

func _on_chapter2_invite_choice() -> void:
	_close_chapter2_join_choice()
	var lines: Array[Dictionary] = [
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Отправляйся с нами. На моём корабле найдётся место для хорошего мастера.", "Come with us. There's room aboard my ship for a skilled shipwright.", "Бізбен бірге жүр. Кемемде жақсы шеберге орын табылады."), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Договорились! Только предупреждаю: без моей мастерской твой корабль долго не протянет.", "Deal! But fair warning: your ship won't last long without my workshop.", "Келістік! Бірақ ескертемін: менің шеберханамсыз кемең ұзаққа бармайды."), "color":Color("#91e8c1")}
	]
	_start_story_dialogue_lines(lines, "invite_nicholas")

func _on_chapter2_details_choice() -> void:
	_close_chapter2_join_choice()
	var lines: Array[Dictionary] = [
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Расскажи сначала о своих изобретениях.", "Tell me about your inventions first.", "Алдымен өнертабыстарың туралы айтып бер."), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Я занимаюсь корабельными механизмами. Могу усилить корпус, улучшить пушки, установить новые паруса и ускорить перезарядку.", "I build ship mechanisms. I can reinforce the hull, improve cannons, fit better sails and speed up reloading.", "Мен кеме механизмдерін жасаймын. Корпусты күшейтіп, зеңбіректерді, желкендерді және қайта оқтауды жақсарта аламын."), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Пожалуй, такой специалист нам пригодится.", "I think we could use a specialist like you.", "Бізге сендей маман керек сияқты."), "color":Color("#ffe49e")}
	]
	_start_story_dialogue_lines(lines, "reopen_nicholas_choice")

func _on_chapter2_later_choice() -> void:
	_close_chapter2_join_choice()
	_show_notification(_chapter2_text("Николас останется на острове. Вернись и поговори с ним, когда будешь готов.", "Nicholas will stay on the island. Return and talk to him when you're ready.", "Николас аралда қалады. Дайын болғанда оралып, онымен сөйлес."))

func _handle_chapter2_interaction() -> void:
	if story_mode_active and story_mission_id == 22:
		_handle_chapter3_martin_interaction()
		return
	if story_mode_active and story_mission_id >= 11 and story_mission_id <= 18:
		_handle_chapter2_general_interaction()
		return
	if not story_mode_active or story_mission_id != 10 or chapter2_mission1_stage != 6 or nicholas_recruited or not is_instance_valid(player):
		return
	if player.global_position.distance_to(Vector2(2320.0, 430.0)) > 235.0:
		_show_notification(_chapter2_text("Подойди ближе к мастерской Николаса.", "Move closer to Nicholas' workshop.", "Николастың шеберханасына жақында."))
		return
	_show_chapter2_join_choice()

func _on_chapter2_dialogue_finished(action: String) -> void:
	match action:
		"start_island_defense":
			_start_chapter2_wave(5)
		"notify_island_route":
			_show_notification(_chapter2_text("На карте отмечен небольшой остров с мастерской.", "A small island workshop has been marked on your map.", "Картада шеберханасы бар шағын арал белгіленді."))
			_update_hud()
		"post_battle":
			chapter2_mission1_stage = 6
			_save_progress()
			_show_notification(_chapter2_text("Поговори с Николасом у мастерской. Нажми E.", "Talk to Nicholas by the workshop. Press E.", "Шеберхана жанында Николаспен сөйлес. E бас."))
			_update_hud()
		"reopen_nicholas_choice":
			_show_chapter2_join_choice()
		"invite_nicholas":
			nicholas_recruited = true
			chapter2_mission1_stage = 7
			_save_progress()
			if is_instance_valid(chapter2_island_actor):
				chapter2_island_actor.queue_free()
			chapter2_island_actor = null
			_attach_nicholas_to_player()
			_show_notification(_chapter2_text("НИКОЛАС «ИСКРА» ПРИСОЕДИНИЛСЯ К ЭКИПАЖУ! Модификация корабля открыта.", "NICHOLAS 'SPARK' JOINED THE CREW! Ship modification unlocked.", "НИКОЛАС «ҰШҚЫН» ЭКИПАЖҒА ҚОСЫЛДЫ! Кемені жаңарту ашылды."))
			_update_hud()
			_start_chapter2_joined_dialogue()
		"complete_ch2_mission":
			chapter2_mission1_stage = 8
			story_mission_complete = true
			_release_mobile_inputs()
			if is_instance_valid(mobile_controls):
				mobile_controls.visible = false
			_save_progress()
			get_tree().paused = true
			_show_story_mission_complete()
		"complete_ch2_general_mission":
			_complete_chapter2_general_mission()
		"complete_iron_king_finale":
			story_mission_complete = true
			_release_mobile_inputs()
			if is_instance_valid(mobile_controls):
				mobile_controls.visible = false
			_save_progress()
			get_tree().paused = true
			_show_story_mission_complete()
		"ch3_intro_done":
			pass
		"ch3_martin_choice":
			_show_chapter3_martin_choice()
		"ch3_martin_joined":
			martin_recruited = true
			chapter3_martin_stage = 2
			if is_instance_valid(chapter3_martin_actor):
				chapter3_martin_actor.queue_free()
			chapter3_martin_actor = null
			_attach_martin_to_player()
			_save_progress()
			_show_notification(_chapter2_text("МАРТИН ГРАНТ ПРИСОЕДИНИЛСЯ К ЭКИПАЖУ! Мастерская Мартина открыта.", "MARTIN GRANT JOINED THE CREW! Martin's Workshop unlocked.", "МАРТИН ГРАНТ ЭКИПАЖҒА ҚОСЫЛДЫ! Мартин шеберханасы ашылды."))
			_start_story_dialogue_lines(Chapter3Data.scene_dialogue(22, "s5", language), "ch3_post_scene_done")
		"ch3_ik2_intro_done":
			_spawn_iron_king_v2_boss()
			_start_story_dialogue_lines(Chapter3Data.scene_dialogue(25, "s2", language), "ch3_intro_done")
		"ch3_post_scene_done":
			_finish_chapter3_mission_now()
		_:
			pass

func _start_chapter2_joined_dialogue() -> void:
	var lines: Array[Dictionary] = [
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Погоди, я ещё должен забрать инструменты и чертежи.", "Wait, I still need to collect my tools and blueprints.", "Күте тұр, құралдарым мен сызбаларымды алуым керек."), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Бери самое важное. Мы подождём у корабля.", "Take what matters most. We'll wait by the ship.", "Ең керектісін ал. Біз кеменің жанында күтеміз."), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Готово! Теперь у тебя на борту есть корабельный мастер. А когда накопишь монеты, смогу заняться модификациями.", "Done! You now have a shipwright aboard. Save some coins and I'll start modifying the ship.", "Дайын! Енді кемеңде шебер бар. Тиын жинасаң, кемені жаңартамын."), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Добро пожаловать в экипаж, Николас.", "Welcome aboard, Nicholas.", "Экипажға қош келдің, Николас."), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Ну что, капитан, куда теперь?", "So, captain, where to now?", "Ал, капитан, енді қайда барамыз?"), "color":Color("#91e8c1")},
		{"speaker":"Эдвард Рейн", "text":_chapter2_text("Сначала приведём корабль в порядок. А потом продолжим путешествие.", "First, we'll get the ship in shape. Then we'll continue the journey.", "Алдымен кемені жөнге келтіреміз. Сосын сапарды жалғастырамыз."), "color":Color("#ffe49e")},
		{"speaker":"Николас «Искра»", "text":_chapter2_text("Тогда у меня для тебя хорошая новость. Я уже придумал несколько улучшений.", "Then I have good news. I've already thought of a few upgrades.", "Онда жақсы жаңалығым бар. Мен бірнеше жаңарту ойлап қойдым."), "color":Color("#91e8c1")}
	]
	_start_story_dialogue_lines(lines, "complete_ch2_mission")

func _attach_nicholas_to_player() -> void:
	if not is_instance_valid(player):
		return
	if is_instance_valid(chapter2_nicholas_deck):
		chapter2_nicholas_deck.queue_free()
	chapter2_nicholas_deck = NicholasDeckScript.new()
	chapter2_nicholas_deck.name = "NicholasOnDeck"
	chapter2_nicholas_deck.position = Vector2(8.0, 6.0)
	chapter2_nicholas_deck.scale = Vector2(0.58, 0.58)
	player.add_child(chapter2_nicholas_deck)

# ==============================================================================
# CHAPTER III: IRON SHADOW / BLACK CROWN / MARTIN GRANT / OVERLORD
# ==============================================================================

func _build_chapter3_map_for_mission(mission_id: int) -> void:
	_create_secret_cove_landmark(SECRET_COVE_POSITION)
	if mission_id == 21 or mission_id == 26:
		# Convoy lanes clear, islands placed away from central merchant routes
		_create_blocking_island(ISLAND_B, Vector2(680.0, 260.0), 0.25, 36.0)
		_create_blocking_island(ISLAND_C, Vector2(2150.0, 270.0), 0.26, 38.0)
		_create_blocking_island(ISLAND_A, Vector2(1420.0, 1380.0), 0.28, 40.0)
		return
	if mission_id == 22:
		_create_blocking_island(ISLAND_A, Vector2(820.0, 380.0), 0.26, 38.0)
		_create_blocking_island(ISLAND_B, Vector2(1240.0, 1280.0), 0.28, 40.0)
		_create_blocking_island(ISLAND_C, Vector2(2180.0, 620.0), 0.34, 48.0)
		return
	if mission_id == 27:
		# Boss arena: open sea with distant perimeter reefs
		_create_blocking_island(ISLAND_B, Vector2(360.0, 260.0), 0.24, 34.0)
		_create_blocking_island(ISLAND_B, Vector2(2520.0, 1360.0), 0.24, 34.0)
		return
	_create_blocking_island(ISLAND_A, Vector2(760.0, 350.0), 0.27, 39.0)
	_create_blocking_island(ISLAND_B, Vector2(1140.0, 1240.0), 0.29, 42.0)
	_create_blocking_island(ISLAND_C, Vector2(1960.0, 390.0), 0.26, 38.0)
	_create_blocking_island(ISLAND_A, Vector2(2280.0, 1080.0), 0.28, 40.0)
	# Small outer reefs vary by mission and create extra navigation choices
	# without narrowing the central combat space.
	var reef_variant := mission_id - 20
	_create_blocking_island(ISLAND_C, Vector2(390.0 + float(reef_variant % 3) * 95.0, 900.0 + float(reef_variant % 2) * 110.0), 0.16, 23.0)
	_create_blocking_island(ISLAND_B, Vector2(2490.0 - float(reef_variant % 3) * 90.0, 760.0 + float(reef_variant % 2) * 125.0), 0.17, 25.0)

func _spawn_chapter3_convoy(count: int) -> void:
	chapter3_convoy_total = count
	chapter3_convoy_target = count
	chapter3_convoy_completed = 0
	chapter3_convoy_lost = 0
	for idx in range(count):
		var ship = ConvoyShipScript.new()
		ship.setup(idx)
		if count >= 5:
			ship.position = Vector2(140.0 + float(idx % 2) * 85.0, 360.0 + float(idx) * 210.0)
			ship.set("destination_x", 2720.0)
			ship.set("travel_speed", 21.0)
		else:
			ship.position = Vector2(180.0, 460.0 + float(idx) * 320.0)
			ship.set("destination_x", 2680.0)
		ship.arrived.connect(_on_chapter3_convoy_arrived)
		ship.destroyed.connect(_on_chapter3_convoy_destroyed)
		game_layer.add_child(ship)

func _on_chapter3_convoy_arrived() -> void:
	chapter3_convoy_completed += 1
	_update_hud()

func _on_chapter3_convoy_destroyed() -> void:
	chapter3_convoy_lost += 1
	_update_hud()
	if story_mode_active and (story_mission_id == 21 or story_mission_id == 26):
		if chapter3_convoy_lost >= chapter3_convoy_target and chapter3_convoy_completed == 0:
			_show_defeat_menu()

func _spawn_chapter3_martin_island_actor() -> void:
	if is_instance_valid(chapter3_martin_actor):
		chapter3_martin_actor.queue_free()
	var marker := StoryMarkerScript.new()
	marker.position = Vector2(2180.0, 620.0)
	marker.set("label_text", _chapter2_text("МАРТИН ГРАНТ [E]", "MARTIN GRANT [E]", "МАРТИН ГРАНТ [E]"))
	marker.set("marker_color", Color("#ff9c7a"))
	game_layer.add_child(marker)
	chapter3_martin_actor = marker

func _handle_chapter3_martin_interaction() -> void:
	if story_mission_id != 22 or chapter3_martin_stage != 1 or not is_instance_valid(player):
		return
	if player.global_position.distance_to(Vector2(2180.0, 620.0)) > 250.0:
		_show_notification(_chapter2_text("Подплыви ближе к острову Мартина Гранта.", "Sail closer to Martin Grant's island.", "Мартин Грант аралына жақында."))
		return
	_start_story_dialogue_lines(Chapter3Data.scene_dialogue(22, "s2_3_4", language), "ch3_martin_choice")

func _show_chapter3_martin_choice() -> void:
	if is_instance_valid(chapter3_martin_choice_panel):
		chapter3_martin_choice_panel.queue_free()
	_release_mobile_inputs()
	get_tree().paused = true
	chapter3_martin_choice_panel = Control.new()
	chapter3_martin_choice_panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	chapter3_martin_choice_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	ui_layer.add_child(chapter3_martin_choice_panel)
	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.01, 0.03, 0.06, 0.82)
	chapter3_martin_choice_panel.add_child(shade)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	chapter3_martin_choice_panel.add_child(center)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(560, 0)
	var st := StyleBoxFlat.new()
	st.bg_color = Color(0.025, 0.08, 0.13, 0.96)
	st.border_color = Color("#ff9c7a")
	st.set_border_width_all(2)
	st.set_corner_radius_all(12)
	st.content_margin_left = 22
	st.content_margin_right = 22
	st.content_margin_top = 18
	st.content_margin_bottom = 18
	panel.add_theme_stylebox_override("panel", st)
	center.add_child(panel)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 12)
	panel.add_child(box)
	var title := Label.new()
	title.text = _chapter2_text("ОТВЕТ МАРТИНУ ГРАНТУ", "REPLY TO MARTIN GRANT", "МАРТИН ГРАНТҚА ЖАУАП")
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 20)
	title.add_theme_color_override("font_color", Color("#ff9c7a"))
	box.add_child(title)
	var desc := Label.new()
	desc.text = _chapter2_text("Как Эдвард ответит внуку лучшего друга Томаса?", "How will Edward respond to Thomas's best friend's grandson?", "Эдвард Томастың ең жақын досының немересіне не айтады?")
	desc.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	box.add_child(desc)
	box.add_child(_create_styled_button(_chapter2_text("1. Рассказать правду о Томасе и Железном короле", "1. Tell him the truth about Thomas and the Iron King", "1. Томас пен Темір патша туралы шындықты айту"), Callable(self, "_on_chapter3_martin_choice").bind("truth"), true, 44.0))
	box.add_child(_create_styled_button(_chapter2_text("2. Сказать, что у нас общая цель — победить Чёрную корону", "2. Say we share one goal — defeating the Black Crown", "2. Ортақ мақсатымыз — Қара тәжді жеңу екенін айту"), Callable(self, "_on_chapter3_martin_choice").bind("goal"), false, 44.0))
	box.add_child(_create_styled_button(_chapter2_text("3. Пригласить в команду и пообещать найти Артура", "3. Invite him aboard and promise to search for Arthur", "3. Экипажға шақырып, Артурды іздеуге уәде беру"), Callable(self, "_on_chapter3_martin_choice").bind("promise"), false, 44.0))

func _on_chapter3_martin_choice(choice_id: String) -> void:
	if is_instance_valid(chapter3_martin_choice_panel):
		chapter3_martin_choice_panel.queue_free()
	chapter3_martin_choice_panel = null
	_start_story_dialogue_lines(Chapter3Data.martin_choice_reaction(choice_id, language), "ch3_martin_joined")

func _attach_martin_to_player() -> void:
	if not is_instance_valid(player):
		return
	if is_instance_valid(chapter3_martin_deck):
		chapter3_martin_deck.queue_free()
	chapter3_martin_deck = MartinDeckScript.new()
	chapter3_martin_deck.name = "MartinOnDeck"
	chapter3_martin_deck.position = Vector2(-8.0, 8.0)
	chapter3_martin_deck.scale = Vector2(0.58, 0.58)
	player.add_child(chapter3_martin_deck)

func _check_chapter3_objective(target: int) -> void:
	if story_mission_id in [20, 21, 23, 24, 26] and not chapter3_mid_scene_shown and target > 0 and run_kills >= int(target * 0.45):
		chapter3_mid_scene_shown = true
		_start_story_dialogue_lines(Chapter3Data.scene_dialogue(story_mission_id, "s2", language), "ch3_intro_done")
		return
	if story_mission_id == 21 or story_mission_id == 26:
		if chapter3_convoy_lost >= chapter3_convoy_target and chapter3_convoy_target > 0:
			_show_defeat_menu()
			return
		if run_kills >= target and story_spawn_queue.is_empty() and get_tree().get_nodes_in_group("enemy_ships").is_empty():
			if chapter3_convoy_completed + chapter3_convoy_lost >= chapter3_convoy_target and chapter3_convoy_completed >= 1:
				run_earned_coins += chapter3_convoy_completed * 50
				if chapter3_pending_research_dialogue != story_mission_id:
					chapter3_pending_research_dialogue = story_mission_id
					_start_story_dialogue_lines(Chapter3Data.scene_dialogue(story_mission_id, "s3", language), "ch3_post_scene_done")
				return
		return
	if story_mission_id == 22:
		if chapter3_martin_stage == 0 and run_kills >= target and story_spawn_queue.is_empty() and get_tree().get_nodes_in_group("enemy_ships").is_empty():
			chapter3_martin_stage = 1
			_show_notification(_chapter2_text("Враги отброшены! Подплыви к острову Мартина Гранта и нажми E.", "Enemies cleared! Sail to Martin Grant's island and press E.", "Жау шегінді! Мартин Грант аралына барып E бас."))
			_update_hud()
		return
	if story_mission_id == 25:
		if not chapter3_iron_king_v2_spawned and run_kills >= target and story_spawn_queue.is_empty() and get_tree().get_nodes_in_group("enemy_ships").is_empty():
			chapter3_iron_king_v2_spawned = true
			_play_track(CH3_IK2_MUSIC)
			_start_story_dialogue_lines(Chapter3Data.scene_dialogue(25, "s1", language), "ch3_ik2_intro_done")
		elif chapter3_iron_king_v2_spawned and is_instance_valid(chapter3_iron_king_v2_boss) and not chapter3_ik2_phase_scene_shown and int(chapter3_iron_king_v2_boss.get("phase")) >= 2:
			chapter3_ik2_phase_scene_shown = true
			_start_story_dialogue_lines(Chapter3Data.scene_dialogue(25, "s3", language), "ch3_intro_done")
		return
	if run_kills >= target and story_spawn_queue.is_empty() and get_tree().get_nodes_in_group("enemy_ships").is_empty():
		if chapter3_pending_research_dialogue != story_mission_id:
			chapter3_pending_research_dialogue = story_mission_id
			_start_story_dialogue_lines(Chapter3Data.scene_dialogue(story_mission_id, "s3", language), "ch3_post_scene_done")
			return
		_finish_chapter3_mission_now()

func _finish_chapter3_mission_now() -> void:
	story_mission_complete = true
	_release_mobile_inputs()
	if is_instance_valid(mobile_controls):
		mobile_controls.visible = false
	_save_progress()
	if network_mode_enabled and network_is_server:
		rpc("_rpc_story_mission_complete", story_mission_id)
	get_tree().paused = true
	_show_story_mission_complete()

func _spawn_iron_king_v2_boss() -> void:
	if is_instance_valid(chapter3_iron_king_v2_boss) or not is_instance_valid(player):
		return
	var boss = IronKingV2BossScript.new()
	boss.position = Vector2(clampf(player.global_position.x + 480.0, 280.0, 2600.0), clampf(player.global_position.y - 240.0, 240.0, 1380.0))
	boss.setup(player)
	if story_mode_active and network_mode_enabled:
		boss.hp *= 1.5
		boss.max_hp *= 1.5
	boss.defeated.connect(_on_iron_king_v2_defeated)
	boss.player_hit.connect(_on_ch3_boss_player_hit)
	boss.sfx_requested.connect(_on_ch3_boss_sfx)
	game_layer.add_child(boss)
	chapter3_iron_king_v2_boss = boss
	_update_hud()

func _on_iron_king_v2_defeated() -> void:
	_record_boss_defeat("iron_king_v2")
	chapter3_iron_king_v2_defeated = true
	run_earned_coins += 600
	_start_story_dialogue_lines(Chapter3Data.scene_dialogue(25, "s4", language), "ch3_post_scene_done")

func _spawn_overlord_boss() -> void:
	if is_instance_valid(chapter3_overlord_boss) or not is_instance_valid(player):
		return
	var boss = OverlordBossScript.new()
	boss.position = Vector2(clampf(player.global_position.x + 500.0, 320.0, 2560.0), clampf(player.global_position.y - 220.0, 260.0, 1360.0))
	boss.setup(player)
	if story_mode_active and network_mode_enabled:
		boss.hp *= 1.5
		boss.max_hp *= 1.5
	boss.defeated.connect(_on_overlord_defeated)
	boss.player_hit.connect(_on_ch3_boss_player_hit)
	boss.sfx_requested.connect(_on_ch3_boss_sfx)
	game_layer.add_child(boss)
	chapter3_overlord_boss = boss
	_update_hud()

func _on_overlord_defeated() -> void:
	_record_boss_defeat("overlord")
	chapter3_overlord_defeated = true
	run_earned_coins += 1000
	_start_story_dialogue_lines(Chapter3Data.scene_dialogue(27, "s3_4", language), "ch3_post_scene_done")

func _on_ch3_boss_player_hit(_amount: float) -> void:
	if is_instance_valid(player):
		player_hp = float(player.get("hp"))
		_update_hud()
		if player_hp <= 0.0:
			_show_defeat_menu()

func _on_ch3_boss_sfx(path: String, volume: float) -> void:
	_play_sfx(path, volume)

func _show_martin_workshop_menu() -> void:
	_clear_menu()
	_make_title(_chapter2_text("МАСТЕРСКАЯ МАРТИНА ГРАНТА", "MARTIN GRANT'S WORKSHOP", "МАРТИН ГРАНТ ШЕБЕРХАНАСЫ"))
	_add_info_line(_chapter2_text("Монеты: %d • Артиллерийские разработки рода Грант" % coins, "Coins: %d • Grant Family Artillery Blueprints" % coins, "Тиындар: %d • Грант әулетінің артиллерия сызбалары" % coins), Color("#ffcf87"))
	var scroll := _create_touch_scroll()
	scroll.custom_minimum_size = Vector2(0, 300)
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	menu_content.add_child(scroll)
	var content := VBoxContainer.new()
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 12)
	scroll.add_child(content)

	# Double Cannon card
	var dc_panel := PanelContainer.new()
	var dc_style := StyleBoxFlat.new()
	dc_style.bg_color = Color(0.06, 0.08, 0.13, 0.92)
	dc_style.border_color = Color("#54d69a") if martin_double_cannon_unlocked else Color("#ff9c7a")
	dc_style.set_border_width_all(2)
	dc_style.set_corner_radius_all(10)
	dc_style.content_margin_left = 14
	dc_style.content_margin_right = 14
	dc_style.content_margin_top = 12
	dc_style.content_margin_bottom = 12
	dc_panel.add_theme_stylebox_override("panel", dc_style)
	content.add_child(dc_panel)
	var dc_row := HBoxContainer.new()
	dc_row.add_theme_constant_override("separation", 14)
	dc_panel.add_child(dc_row)
	var dc_icon := TextureRect.new()
	dc_icon.texture = BP_DOUBLE_CANNON_TEX
	dc_icon.custom_minimum_size = Vector2(64, 64)
	dc_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	dc_row.add_child(dc_icon)
	var dc_box := VBoxContainer.new()
	dc_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dc_box.add_theme_constant_override("separation", 6)
	dc_row.add_child(dc_box)
	var dc_title := Label.new()
	dc_title.text = _chapter2_text("ДВОЙНАЯ ПУШКА (DOUBLE CANNON)", "DOUBLE CANNON", "ҚОС ЗЕҢБІРЕК (DOUBLE CANNON)")
	dc_title.add_theme_font_size_override("font_size", 16)
	dc_title.add_theme_color_override("font_color", Color("#ffcf87"))
	dc_box.add_child(dc_title)
	var dc_desc := Label.new()
	dc_desc.text = _chapter2_text("Позволяет стрелять двумя параллельными ядрами за один залп. Оба ядра наносят полный урон.", "Fires two parallel cannonballs per volley. Both shells deal full damage.", "Бір атыста екі параллель оқ атады. Екі оқ та толық зақым келтіреді.")
	dc_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dc_box.add_child(dc_desc)
	if martin_double_cannon_unlocked:
		var dc_ok := Label.new()
		dc_ok.text = _chapter2_text("УСТАНОВЛЕНО НА КОРАБЛЬ", "INSTALLED ON SHIP", "КЕМЕГЕ ОРНАТЫЛҒАН")
		dc_ok.add_theme_color_override("font_color", Color("#75e1ae"))
		dc_box.add_child(dc_ok)
	else:
		var dc_btn := _create_styled_button(_chapter2_text("КУПИТЬ • 2000 МОНЕТ", "BUY • 2000 COINS", "САТЫП АЛУ • 2000 ТИЫН"), _buy_martin_double_cannon, true, 38.0)
		dc_btn.disabled = coins < 2000
		dc_box.add_child(dc_btn)

	# Ricochet card
	var rc_panel := PanelContainer.new()
	var rc_style := StyleBoxFlat.new()
	rc_style.bg_color = Color(0.06, 0.08, 0.13, 0.92)
	rc_style.border_color = Color("#54d69a") if martin_ricochet_unlocked else Color("#ff9c7a")
	rc_style.set_border_width_all(2)
	rc_style.set_corner_radius_all(10)
	rc_style.content_margin_left = 14
	rc_style.content_margin_right = 14
	rc_style.content_margin_top = 12
	rc_style.content_margin_bottom = 12
	rc_panel.add_theme_stylebox_override("panel", rc_style)
	content.add_child(rc_panel)
	var rc_row := HBoxContainer.new()
	rc_row.add_theme_constant_override("separation", 14)
	rc_panel.add_child(rc_row)
	var rc_icon := TextureRect.new()
	rc_icon.texture = BP_RICOCHET_TEX
	rc_icon.custom_minimum_size = Vector2(64, 64)
	rc_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	rc_row.add_child(rc_icon)
	var rc_box := VBoxContainer.new()
	rc_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rc_box.add_theme_constant_override("separation", 6)
	rc_row.add_child(rc_box)
	var rc_title := Label.new()
	rc_title.text = _chapter2_text("РИКОШЕТ (RICOCHET)", "RICOCHET", "РИКОШЕТ")
	rc_title.add_theme_font_size_override("font_size", 16)
	rc_title.add_theme_color_override("font_color", Color("#7deaff"))
	rc_box.add_child(rc_title)
	var rc_desc := Label.new()
	rc_desc.text = _chapter2_text("При попадании во врага ядро отскакивает во вторую ближайшую цель (до 1 отскока за выстрел).", "After hitting an enemy, the cannonball bounces to a nearby second target (1 bounce per shot).", "Жауға тигеннен кейін оқ жақын маңдағы екінші нысанаға секіреді.")
	rc_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	rc_box.add_child(rc_desc)
	if martin_ricochet_unlocked:
		var rc_ok := Label.new()
		rc_ok.text = _chapter2_text("УСТАНОВЛЕНО НА КОРАБЛЬ", "INSTALLED ON SHIP", "КЕМЕГЕ ОРНАТЫЛҒАН")
		rc_ok.add_theme_color_override("font_color", Color("#75e1ae"))
		rc_box.add_child(rc_ok)
	else:
		var rc_btn := _create_styled_button(_chapter2_text("КУПИТЬ • 2000 МОНЕТ", "BUY • 2000 COINS", "САТЫП АЛУ • 2000 ТИЫН"), _buy_martin_ricochet, true, 38.0)
		rc_btn.disabled = coins < 2000
		rc_box.add_child(rc_btn)

	_add_menu_button(_t("back"), _show_campaign)
	_add_menu_button(_chapter2_text("ГЛАВНОЕ МЕНЮ", "MAIN MENU", "БАСТЫ МӘЗІР"), _show_main_menu)

func _buy_martin_double_cannon() -> void:
	if not martin_recruited or martin_double_cannon_unlocked:
		return
	if coins < 2000:
		_show_notification(_chapter2_text("Недостаточно монет (нужно 2000).", "Not enough coins (2000 required).", "Тиын жеткіліксіз (2000 керек)."))
		return
	coins -= 2000
	martin_double_cannon_unlocked = true
	_play_sfx("res://audio/sfx_workshop.ogg", -6.0)
	_save_progress()
	_show_notification(_chapter2_text("Двойная пушка установлена!", "Double Cannon installed!", "Қос зеңбірек орнатылды!"))
	_show_martin_workshop_menu()

func _buy_martin_ricochet() -> void:
	if not martin_recruited or martin_ricochet_unlocked:
		return
	if coins < 2000:
		_show_notification(_chapter2_text("Недостаточно монет (нужно 2000).", "Not enough coins (2000 required).", "Тиын жеткіліксіз (2000 керек)."))
		return
	coins -= 2000
	martin_ricochet_unlocked = true
	_play_sfx("res://audio/sfx_workshop.ogg", -6.0)
	_save_progress()
	_show_notification(_chapter2_text("Рикошет установлен!", "Ricochet installed!", "Рикошет орнатылды!"))
	_show_martin_workshop_menu()


func _show_blueprints_menu() -> void:
	_clear_menu()
	_make_title(_chapter2_text("МЕНЮ ЧЕРТЕЖЕЙ", "BLUEPRINTS MENU", "СЫЗБАЛАР МӘЗІРІ"))
	_add_info_line(_chapter2_text("Изученные технологии Николы и Мартина, а также предварительные концепты.", "Researched blueprints by Nicholas & Martin, plus preliminary concepts.", "Николас пен Мартин зерттеген сызбалар және алдын ала жобалар."), Color("#b9e3ff"))
	var scroll := _create_touch_scroll()
	scroll.custom_minimum_size = Vector2(0, 310)
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	menu_content.add_child(scroll)
	var content := VBoxContainer.new()
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 8)
	scroll.add_child(content)

	var entries: Array[Dictionary] = [
		{"title":_chapter2_text("Авто-ремонт (Ур. I)", "Auto-Repair (Lv I)", "Автожөндеу (I деңгей)"), "tex":BP_AUTO_REPAIR_TEX, "state":("purchased" if nicholas_auto_repair_level >= 1 else ("available" if story_completed_missions >= 21 else "locked")), "req":_chapter2_text("Открывается после Миссии 1 Главы III", "Unlocks after Chapter III Mission 1", "III-тараудың 1-миссиясынан кейін ашылады")},
		{"title":_chapter2_text("Авто-ремонт (Ур. II)", "Auto-Repair (Lv II)", "Автожөндеу (II деңгей)"), "tex":BP_AUTO_REPAIR_TEX, "state":("purchased" if nicholas_auto_repair_level >= 2 else ("available" if story_completed_missions >= 24 else "locked")), "req":_chapter2_text("Открывается после Миссии 4 Главы III", "Unlocks after Chapter III Mission 4", "III-тараудың 4-миссиясынан кейін ашылады")},
		{"title":_chapter2_text("Авто-ремонт (Ур. III)", "Auto-Repair (Lv III)", "Автожөндеу (III деңгей)"), "tex":BP_AUTO_REPAIR_TEX, "state":("purchased" if nicholas_auto_repair_level >= 3 else ("available" if story_completed_missions >= 26 else "locked")), "req":_chapter2_text("Открывается после Миссии 6 Главы III", "Unlocks after Chapter III Mission 6", "III-тараудың 6-миссиясынан кейін ашылады")},
		{"title":_chapter2_text("Двойная пушка (Мартин)", "Double Cannon (Martin)", "Қос зеңбірек (Мартин)"), "tex":BP_DOUBLE_CANNON_TEX, "state":("purchased" if martin_double_cannon_unlocked else ("available" if martin_recruited else "locked")), "req":_chapter2_text("Открывается после Миссии 3 Главы III", "Unlocks after Chapter III Mission 3", "III-тараудың 3-миссиясынан кейін ашылады")},
		{"title":_chapter2_text("Рикошет (Мартин)", "Ricochet (Martin)", "Рикошет (Мартин)"), "tex":BP_RICOCHET_TEX, "state":("purchased" if martin_ricochet_unlocked else ("available" if martin_recruited else "locked")), "req":_chapter2_text("Открывается после Миссии 3 Главы III", "Unlocks after Chapter III Mission 3", "III-тараудың 3-миссиясынан кейін ашылады")},
		{"title":_chapter2_text("Энергетический барьер [Концепт]", "Energy Barrier [Concept]", "Энергия қалқаны [Жоба]"), "tex":BP_LOCKED_TEX, "state":"concept", "req":_chapter2_text("Предварительная идея — ожидает одобрения", "Preliminary concept — pending approval", "Алдын ала идея — мақұлдауды күтуде")},
		{"title":_chapter2_text("Электрический разряд [Концепт]", "Electric Discharge [Concept]", "Электр разряды [Жоба]"), "tex":BP_LOCKED_TEX, "state":"concept", "req":_chapter2_text("Предварительная идея — ожидает одобрения", "Preliminary concept — pending approval", "Алдын ала идея — мақұлдауды күтуде")},
		{"title":_chapter2_text("Аварийная система [Концепт]", "Emergency System [Concept]", "Апаттық жүйе [Жоба]"), "tex":BP_LOCKED_TEX, "state":"concept", "req":_chapter2_text("Предварительная идея — ожидает одобрения", "Preliminary concept — pending approval", "Алдын ала идея — мақұлдауды күтуде")},
		{"title":_chapter2_text("Дымовой генератор [Концепт]", "Smoke Generator [Concept]", "Түтін генераторы [Жоба]"), "tex":BP_LOCKED_TEX, "state":"concept", "req":_chapter2_text("Предварительная идея — ожидает одобрения", "Preliminary concept — pending approval", "Алдын ала идея — мақұлдауды күтуде")},
		{"title":_chapter2_text("Сборщик трофеев [Концепт]", "Trophy Collector [Concept]", "Олжа жинағыш [Жоба]"), "tex":BP_LOCKED_TEX, "state":"concept", "req":_chapter2_text("Предварительная идея — ожидает одобрения", "Preliminary concept — pending approval", "Алдын ала идея — мақұлдауды күтуде")}
	]
	for item in entries:
		var card := PanelContainer.new()
		var st := StyleBoxFlat.new()
		var state_str := str(item["state"])
		st.bg_color = Color(0.03, 0.08, 0.13, 0.90)
		st.border_color = Color("#54d69a") if state_str == "purchased" else (Color("#ffe49e") if state_str == "available" else Color("#556677"))
		st.set_border_width_all(1)
		st.set_corner_radius_all(8)
		st.content_margin_left = 10
		st.content_margin_right = 10
		st.content_margin_top = 8
		st.content_margin_bottom = 8
		card.add_theme_stylebox_override("panel", st)
		content.add_child(card)
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 12)
		card.add_child(row)
		var icon := TextureRect.new()
		icon.texture = item["tex"]
		icon.custom_minimum_size = Vector2(44, 44)
		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		row.add_child(icon)
		var info := VBoxContainer.new()
		info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(info)
		var t_lbl := Label.new()
		t_lbl.text = str(item["title"])
		t_lbl.add_theme_font_size_override("font_size", 14)
		info.add_child(t_lbl)
		var s_lbl := Label.new()
		var badge := _chapter2_text("УСТАНОВЛЕНО", "PURCHASED", "ОРНАТЫЛҒАН") if state_str == "purchased" else (_chapter2_text("ДОСТУПНО В МАСТЕРСКОЙ", "AVAILABLE IN WORKSHOP", "ШЕБЕРХАНАДА ҚОЛЖЕТІМДІ") if state_str == "available" else (_chapter2_text("ЗАБЛОКИРОВАНО (КОНЦЕПТ)", "LOCKED (CONCEPT)", "ЖАБЫҚ (ЖОБА)") if state_str == "concept" else _chapter2_text("ЗАБЛОКИРОВАНО", "LOCKED", "ЖАБЫҚ")))
		s_lbl.text = "%s • %s" % [badge, str(item["req"])]
		s_lbl.add_theme_font_size_override("font_size", 12)
		s_lbl.add_theme_color_override("font_color", Color("#75e1ae") if state_str == "purchased" else (Color("#ffe49e") if state_str == "available" else Color("#95a7b8")))
		info.add_child(s_lbl)
	_add_menu_button(_t("back"), _show_campaign)
	_add_menu_button(_chapter2_text("ГЛАВНОЕ МЕНЮ", "MAIN MENU", "БАСТЫ МӘЗІР"), _show_main_menu)



func _show_cloud_account_menu() -> void:
	_clear_menu()
	_make_title(_chapter2_text("АККАУНТ И ОБЛАЧНЫЕ СЕРВЕРЫ", "ACCOUNT & CLOUD SERVERS", "АККАУНТ ЖӘНЕ БҰЛТ СЕРВЕРЛЕР"))
	var logged: bool = is_instance_valid(net_manager) and bool(net_manager.get("is_logged_in"))
	var status_msg := _chapter2_text(
		"Статус: Вход выполнен (%s)" % str(net_manager.get("account_email")) if logged else "Статус: Гостевой / Локальный режим",
		"Status: Signed in (%s)" % str(net_manager.get("account_email")) if logged else "Status: Guest / Local mode",
		"Мәртебе: Кіру орындалды" if logged else "Мәртебе: Қонақ режимі"
	)
	_add_info_line(status_msg, Color("#91e8c1") if logged else Color("#ffe49e"))

	var email_in := LineEdit.new()
	email_in.placeholder_text = "Email"
	email_in.text = str(net_manager.get("account_email")) if is_instance_valid(net_manager) else ""
	email_in.custom_minimum_size = Vector2(360, 40)
	menu_content.add_child(email_in)

	var pass_in := LineEdit.new()
	pass_in.placeholder_text = _chapter2_text("Пароль (мин. 6 символов)", "Password (min 6 chars)", "Құпия сөз")
	pass_in.secret = true
	pass_in.custom_minimum_size = Vector2(360, 40)
	menu_content.add_child(pass_in)

	if not logged:
		_add_menu_button(_chapter2_text("ВОЙТИ В АККАУНТ", "SIGN IN", "КІРУ"), func():
			if is_instance_valid(net_manager):
				net_manager.call("login_account", email_in.text, pass_in.text)
				_show_notification(_chapter2_text("Выполняется вход через Nakama...", "Signing in via Nakama...", "Кіру орындалуда..."))
		)
		_add_menu_button(_chapter2_text("РЕГИСТРАЦИЯ", "REGISTER", "ТІРКЕЛУ"), func():
			if is_instance_valid(net_manager):
				net_manager.call("register_account", email_in.text, pass_in.text, _display_player_name())
				_show_notification(_chapter2_text("Регистрация аккаунта...", "Registering account...", "Тіркеу..."))
		)
		_add_menu_button(_chapter2_text("ВОССТАНОВИТЬ ДОСТУП", "RECOVER PASSWORD", "ҚАЛПЫНА КЕЛТІРУ"), func():
			if is_instance_valid(net_manager):
				net_manager.call("request_password_recovery", email_in.text)
				_show_notification(_chapter2_text("Запрос восстановления отправлен.", "Recovery request sent.", "Қалпына келтіру сұралды."))
		)
	else:
		_add_menu_button(_chapter2_text("ВЫЙТИ ИЗ АККАУНТА", "SIGN OUT", "ШЫҒУ"), func():
			if is_instance_valid(net_manager):
				net_manager.call("logout_account")
			_show_cloud_account_menu()
		)

	_add_info_line(_chapter2_text("Настройки сервера Nakama и Supabase (без зашитых ключей в игре):", "Nakama & Supabase Server Config (no hardcoded keys):", "Nakama және Supabase сервер баптаулары:"), Color("#bfe6ff"))
	var host_in := LineEdit.new()
	host_in.placeholder_text = "Nakama Host (e.g. 127.0.0.1)"
	host_in.text = str(net_manager.get("server_host")) if is_instance_valid(net_manager) else ""
	host_in.custom_minimum_size = Vector2(360, 38)
	menu_content.add_child(host_in)

	var key_in := LineEdit.new()
	key_in.placeholder_text = "Nakama Client Key"
	key_in.secret = true
	key_in.text = str(net_manager.get("client_key")) if is_instance_valid(net_manager) else ""
	key_in.custom_minimum_size = Vector2(360, 38)
	menu_content.add_child(key_in)

	var sb_url_in := LineEdit.new()
	sb_url_in.placeholder_text = "Supabase URL (https://xxx.supabase.co)"
	sb_url_in.text = str(supabase_client.get("project_url")) if is_instance_valid(supabase_client) else ""
	sb_url_in.custom_minimum_size = Vector2(360, 38)
	menu_content.add_child(sb_url_in)

	var sb_key_in := LineEdit.new()
	sb_key_in.placeholder_text = "Supabase Anon Key"
	sb_key_in.secret = true
	sb_key_in.text = str(supabase_client.get("anon_key")) if is_instance_valid(supabase_client) else ""
	sb_key_in.custom_minimum_size = Vector2(360, 38)
	menu_content.add_child(sb_key_in)

	_add_menu_button(_chapter2_text("СОХРАНИТЬ НАСТРОЙКИ СЕРВЕРА", "SAVE SERVER CONFIG", "СЕРВЕР БАПТАУЛАРЫН САҚТАУ"), func():
		if is_instance_valid(net_manager):
			net_manager.call("set_server_endpoint", host_in.text, 7350, host_in.text.begins_with("https"), key_in.text)
		if is_instance_valid(supabase_client):
			supabase_client.call("save_config", sb_url_in.text, sb_key_in.text)
		_show_notification(_chapter2_text("Настройки серверов сохранены!", "Server settings saved!", "Сервер баптаулары сақталды!"))
	)
	_add_menu_button(_t("back"), _show_network_menu)
