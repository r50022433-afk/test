extends RefCounted
class_name ProfileData

const AVATARS := [
	{"id": 1, "ru": "Эдвард Рейн-младший", "en": "Edward Rein Jr.", "kk": "Кіші Эдвард Рейн", "unlock": "free"},
	{"id": 2, "ru": "Николас «Искра»", "en": "Nicholas 'Spark'", "kk": "Николас «Ұшқын»", "unlock": "free"},
	{"id": 3, "ru": "Мартин Грант", "en": "Martin Grant", "kk": "Мартин Грант", "unlock": "free"},
	{"id": 4, "ru": "Дядя Томас", "en": "Uncle Thomas", "kk": "Томас аға", "unlock": "free"},
	{"id": 5, "ru": "Пират-капитан", "en": "Pirate Captain", "kk": "Қарақшы капитан", "unlock": "free"},
	{"id": 6, "ru": "Морской разбойник", "en": "Sea Rogue", "kk": "Теңіз қарақшысы", "unlock": "free"},
	{"id": 7, "ru": "Пират с повязкой", "en": "Eyepatch Corsair", "kk": "Көзтаңғышты қарақшы", "unlock": "free"},
	{"id": 8, "ru": "Корабельный механик", "en": "Ship Mechanic", "kk": "Кеме механигі", "unlock": "free"},
	{"id": 9, "ru": "Портовый торговец", "en": "Port Merchant", "kk": "Порт саудагері", "unlock": "free"},
	{"id": 10, "ru": "Морской офицер", "en": "Naval Officer", "kk": "Теңіз офицері", "unlock": "free"},
	{"id": 11, "ru": "Опытный моряк", "en": "Veteran Sailor", "kk": "Тәжірибелі теңізші", "unlock": "free"},
	{"id": 12, "ru": "Корсар в красной бандане", "en": "Red Bandana Corsair", "kk": "Қызыл орамалды корсар", "unlock": "free"},
	{"id": 13, "ru": "Беловолосый дуэлянт", "en": "Silver-Haired Duelist", "kk": "Ақ шашты дуэлянт", "unlock": "ach:first"},
	{"id": 14, "ru": "Бородатый капитан", "en": "Dark-Bearded Captain", "kk": "Қара сақалды капитан", "unlock": "ach:wave_10"},
	{"id": 15, "ru": "Золотая бандана", "en": "Golden Bandana", "kk": "Алтын орамал", "unlock": "ach:sink_100"},
	{"id": 16, "ru": "Таинственный путник", "en": "Mysterious Traveler", "kk": "Жұмбақ саяхатшы", "unlock": "ach:secret_cove"},
	{"id": 17, "ru": "Офицер Чёрной короны", "en": "Black Crown Officer", "kk": "Қара тәж офицері", "unlock": "ach:story_chapter1_complete"},
	{"id": 18, "ru": "Элитный корсар", "en": "Elite Corsair", "unlock": "ach:new_fleet", "kk": "Элиталы корсар"},
	{"id": 19, "ru": "Легендарный адмирал", "en": "Legendary Admiral", "kk": "Аңызға айналған адмирал", "unlock": "ach:sink_500"},
	{"id": 20, "ru": "Владыка глубин", "en": "Abyssal Sea Lord", "kk": "Тұңғиық әміршісі", "unlock": "ach:kraken_slayer"},
	{"id": 21, "ru": "Дуэлянт Синего знамени", "en": "Blue Banner Duelist", "kk": "Көк ту дуэлянты", "unlock": "ach:pvp_first_battle"},
	{"id": 22, "ru": "Алый корсар", "en": "Scarlet Corsair", "kk": "Қызыл корсар", "unlock": "ach:pvp_first_win"},
	{"id": 23, "ru": "Адмирал Золотого флота", "en": "Golden Fleet Admiral", "kk": "Алтын флот адмиралы", "unlock": "ach:pvp_10_wins"},
	{"id": 24, "ru": "Серебряный ветеран", "en": "Silver Veteran", "kk": "Күміс ардагер", "unlock": "ach:pvp_25_kills"},
	{"id": 25, "ru": "Охотник на бездну", "en": "Abyss Hunter", "kk": "Тұңғиық аңшысы", "unlock": "ach:hunt_first_boss"},
	{"id": 26, "ru": "Заклинатель приливов", "en": "Tidecaller", "kk": "Толқын шақырушы", "unlock": "ach:hunt_3_bosses"},
	{"id": 27, "ru": "Покоритель Кракена", "en": "Kraken Conqueror", "kk": "Кракенді бағындырушы", "unlock": "ach:hunt_10_bosses"},
	{"id": 28, "ru": "Страж глубин", "en": "Abyssal Warden", "kk": "Тұңғиық сақшысы", "unlock": "ach:hunt_abyssal_legend"},
	{"id": 29, "ru": "Последний флагман", "en": "Last Flagship", "kk": "Соңғы флагман", "unlock": "ach:last_first_win"},
	{"id": 30, "ru": "Капитан Багровой бури", "en": "Crimson Storm Captain", "kk": "Қызыл дауыл капитаны", "unlock": "ach:last_3_wins"},
	{"id": 31, "ru": "Король выживших", "en": "King of Survivors", "kk": "Тірі қалғандар патшасы", "unlock": "ach:last_10_wins"},
	{"id": 32, "ru": "Легенда последнего моря", "en": "Legend of the Last Sea", "kk": "Соңғы теңіздің аңызы", "unlock": "ach:last_25_wins"},
]

const FRAME_METADATA := {
	"first": {"ru": "Бронзовый дебют", "en": "Bronze Debut", "kk": "Қола дебют", "desc_ru": "Простая бронзовая рамка за первый потопленный корабль.", "desc_en": "Bronze frame for your first sunk ship.", "desc_kk": "Алғашқы батырылған кеме үшін қола жақтау."},
	"five": {"ru": "Шеврон налётчика", "en": "Raider Chevron", "kk": "Шабуылшы шевроны", "desc_ru": "Бронзовая рамка с нашивками за 5 побед в бою.", "desc_en": "Chevron frame for sinking 5 enemy ships.", "desc_kk": "5 кеме батырғаны үшін жақтау."},
	"ten": {"ru": "Серебряные якоря", "en": "Silver Anchors", "kk": "Күміс зәкірлер", "desc_ru": "Серебряная рамка с морскими якорями.", "desc_en": "Silver frame adorned with naval anchors.", "desc_kk": "Теңіз зәкірлері бар күміс жақтау."},
	"sink_100": {"ru": "Прицел канонира", "en": "Gunner's Sight", "kk": "Зеңбірекші нысанасы", "desc_ru": "Стальная рамка за 100 потопленных судов.", "desc_en": "Steel frame for 100 sunk vessels.", "desc_kk": "100 кеме батырғаны үшін болат жақтау."},
	"sink_250": {"ru": "Бортовой залп", "en": "Broadside Volley", "kk": "Борттық дүркін", "desc_ru": "Морская лазурная рамка канонира.", "desc_en": "Azure cannon frame for 250 kills.", "desc_kk": "250 жеңіс үшін көгілдір жақтау."},
	"sink_500": {"ru": "Золотые якоря", "en": "Golden Anchors", "kk": "Алтын зәкірлер", "desc_ru": "Золотая офицерская рамка с якорями.", "desc_en": "Golden officer frame with anchors.", "desc_kk": "Зәкірлі алтын офицер жақтауы."},
	"sink_1000": {"ru": "Корона океана", "en": "Ocean Crown", "kk": "Мұхит тәжі", "desc_ru": "Королевская золотая рамка за 1000 потоплений.", "desc_en": "Royal gold frame for 1,000 sunk ships.", "desc_kk": "1000 кеме үшін патшалық алтын жақтау."},
	"wave_1": {"ru": "Первый прилив", "en": "First Tide", "kk": "Алғашқы толқын", "desc_ru": "Изумрудная рамка покорителя первой волны.", "desc_en": "Emerald frame for surviving Wave 1.", "desc_kk": "Алғашқы толқын жақтауы."},
	"wave_5": {"ru": "Компас штурмана", "en": "Navigator's Compass", "kk": "Штурман компасы", "desc_ru": "Бирюзовая рамка с отметками компаса.", "desc_en": "Teal compass frame for Wave 5.", "desc_kk": "Компас белгісі бар жақтау."},
	"wave_10": {"ru": "Звёздный горизонт", "en": "Starry Horizon", "kk": "Жұлдызды көкжиек", "desc_ru": "Небесно-синяя рамка за 10 волн.", "desc_en": "Sky-blue frame for reaching Wave 10.", "desc_kk": "10-толқын үшін көк жақтау."},
	"wave_25": {"ru": "Сапфировый шторм", "en": "Sapphire Storm", "kk": "Сапфир дауылы", "desc_ru": "Сапфировая рамка с огранёнными камнями.", "desc_en": "Sapphire gem-set frame for Wave 25.", "desc_kk": "Сапфир тасты жақтау."},
	"wave_50": {"ru": "Грозовой разряд", "en": "Thunderbolt", "kk": "Найзағай жарқылы", "desc_ru": "Фиолетовая штормовая рамка за 50 волн.", "desc_en": "Violet lightning frame for Wave 50.", "desc_kk": "50-толқын үшін найзағай жақтауы."},
	"wave_100": {"ru": "Огненный вал", "en": "Blazing Surge", "kk": "Отты толқын", "desc_ru": "Пламенная рамка ветерана 100 волн.", "desc_en": "Fiery veteran frame for Wave 100.", "desc_kk": "100-толқын ардагерінің отты жақтауы."},
	"wave_250": {"ru": "Алый бастион", "en": "Crimson Bastion", "kk": "Алқызыл бекініс", "desc_ru": "Шипованная рубиновая рамка за 250 волн.", "desc_en": "Spiked crimson frame for Wave 250.", "desc_kk": "250-толқын үшін рубин жақтау."},
	"wave_500": {"ru": "Солнечный ореол", "en": "Solar Halo", "kk": "Күн сәулесі", "desc_ru": "Сияющая легендарная рамка за 500 волн.", "desc_en": "Radiant mythic frame for Wave 500.", "desc_kk": "500-толқын үшін аңызға айналған жақтау."},
	"max_ship_upgrades": {"ru": "Шестерни мастера", "en": "Master Gears", "kk": "Шебер тісті доңғалақтары", "desc_ru": "Инженерная латунная рамка полной прокачки.", "desc_en": "Brass engineer frame for max ship upgrades.", "desc_kk": "Толық жетілдіруге арналған жез жақтау."},
	"all_crew_collected": {"ru": "Венок братства", "en": "Crew Laurel", "kk": "Бауырластық гүлі", "desc_ru": "Зелёный венок за сбор всей команды.", "desc_en": "Laurel frame for recruiting the full crew.", "desc_kk": "Бүкіл экипажды жинағаны үшін жақтау."},
	"story_first_mission": {"ru": "Морской канат", "en": "Sea Rope", "kk": "Теңіз арқаны", "desc_ru": "Тросовая рамка начала сюжетного пути.", "desc_en": "Rope-bound frame for your first story mission.", "desc_kk": "Алғашқы сюжеттік тапсырма жақтауы."},
	"story_chapter1_level10": {"ru": "Щит прорыва", "en": "Breakthrough Shield", "kk": "Серпіліс қалқаны", "desc_ru": "Защитная рамка за прорыв 10-й миссии.", "desc_en": "Shield frame for clearing Story Mission 10.", "desc_kk": "10-миссияны өткені үшін қалқан жақтауы."},
	"story_chapter1_complete": {"ru": "Трофей Главы I", "en": "Chapter I Trophy", "kk": "I тарау олжасы", "desc_ru": "Золотая трофейная рамка за финал Главы I.", "desc_en": "Gold trophy frame for completing Chapter I.", "desc_kk": "I тарауды аяқтағаны үшін алтын жақтау."},
	"first_powerup": {"ru": "Сфера удачи", "en": "Fortune Orb", "kk": "Сәттілік шары", "desc_ru": "Бирюзовая рамка с морскими жемчужинами.", "desc_en": "Pearl-accented frame for your first power-up.", "desc_kk": "Алғашқы күшейткіш үшін інжу жақтау."},
	"all_powerups": {"ru": "Морская призма", "en": "Ocean Prism", "kk": "Теңіз призмасы", "desc_ru": "Кристальная рамка коллекционера бонусов.", "desc_en": "Prism frame for collecting all power-ups.", "desc_kk": "Барлық күшейткіштерді жинау жақтауы."},
	"secret_cove": {"ru": "Изумруд бухты", "en": "Cove Emerald", "kk": "Шығанақ зүміреті", "desc_ru": "Тайная изумрудная рамка Секретной бухты.", "desc_en": "Emerald frame of the Secret Cove.", "desc_kk": "Құпия шығанақтың зүмірет жақтауы."},
	"anti_first": {"ru": "Железные цепи", "en": "Iron Chains", "kk": "Темір шынжырлар", "desc_ru": "Тёмно-бордовая рамка первого проклятия.", "desc_en": "Chain-forged frame for your first curse.", "desc_kk": "Алғашқы қарғыс үшін темір жақтау."},
	"anti_all": {"ru": "Руны проклятий", "en": "Curse Runes", "kk": "Қарғыс руналары", "desc_ru": "Мистическая фиолетовая рамка всех антибонусов.", "desc_en": "Mystic rune frame for surviving all curses.", "desc_kk": "Барлық қарғыстарды жинағаны үшін руна жақтауы."},
	"new_fleet": {"ru": "Паруса армады", "en": "Armada Sails", "kk": "Армада желкендері", "desc_ru": "Золочёная рамка владельца полного флота.", "desc_en": "Gilded frame for unlocking the full fleet.", "desc_kk": "Толық флот иесінің алтын жақтауы."},
	"sea_events": {"ru": "Покоритель стихий", "en": "Storm Tamer", "kk": "Дүлейді бағындырушы", "desc_ru": "Штормовая рамка за все морские события.", "desc_en": "Storm frame for witnessing all sea events.", "desc_kk": "Барлық теңіз оқиғаларын көргені үшін жақтау."},
	"kraken_slayer": {"ru": "Щупальца Кракена", "en": "Kraken Tentacles", "kk": "Кракен қармауыштары", "desc_ru": "Редкая неоново-фиолетовая рамка победителя Кракена.", "desc_en": "Rare abyssal frame for slaying the Kraken.", "desc_kk": "Кракенді жеңгені үшін сирек жақтау."},
	"pvp_first_battle": {"ru": "Рамка первого вызова", "en": "First Challenge Frame", "kk": "Алғашқы сынақ жақтауы", "desc_ru": "Сине-стальная рамка за первый завершённый PvP-матч.", "desc_en": "Blue-steel frame for completing your first PvP match.", "desc_kk": "Алғашқы PvP матчы үшін көк болат жақтау."},
	"pvp_first_win": {"ru": "Рамка победного залпа", "en": "Victory Broadside Frame", "kk": "Жеңіс дүркін жақтауы", "desc_ru": "Алый корсарский ободок за первую победу в PvP.", "desc_en": "Scarlet corsair frame for your first PvP victory.", "desc_kk": "Алғашқы PvP жеңісі үшін қызыл корсар жақтауы."},
	"pvp_10_wins": {"ru": "Адмиральская корона", "en": "Admiral's Crown", "kk": "Адмирал тәжі", "desc_ru": "Золотая адмиральская рамка за 10 побед в PvP.", "desc_en": "Golden admiral frame for 10 PvP victories.", "desc_kk": "10 PvP жеңісі үшін алтын адмирал жақтауы."},
	"pvp_25_kills": {"ru": "Стальная слава", "en": "Steel Glory", "kk": "Болат даңқ", "desc_ru": "Серебряная рамка за 25 потопленных кораблей в PvP.", "desc_en": "Silver frame for sinking 25 ships in PvP.", "desc_kk": "PvP режимінде 25 кеме батырғаны үшін күміс жақтау."},
	"hunt_first_boss": {"ru": "Рамка охотника", "en": "Hunter's Frame", "kk": "Аңшы жақтауы", "desc_ru": "Бирюзовая рамка за первое побеждённое морское чудовище.", "desc_en": "Teal frame for defeating your first sea monster.", "desc_kk": "Алғашқы теңіз құбыжығын жеңгені үшін көгілдір жақтау."},
	"hunt_3_bosses": {"ru": "Трезубец приливов", "en": "Tide Trident", "kk": "Толқын үштігі", "desc_ru": "Фиолетовая рамка за три победы над чудовищами.", "desc_en": "Violet frame for defeating three sea monsters.", "desc_kk": "Үш теңіз құбыжығын жеңгені үшін күлгін жақтау."},
	"hunt_10_bosses": {"ru": "Глаз Кракена", "en": "Kraken Eye", "kk": "Кракен көзі", "desc_ru": "Морская рамка с сиянием бездны за 10 побед над боссами.", "desc_en": "Abyss-glow frame for 10 monster victories.", "desc_kk": "10 құбыжықты жеңгені үшін тұңғиық сәулелі жақтау."},
	"hunt_abyssal_legend": {"ru": "Печать бездны", "en": "Abyssal Seal", "kk": "Тұңғиық мөрі", "desc_ru": "Легендарная фиолетовая рамка за 25 побеждённых чудовищ.", "desc_en": "Legendary violet frame for defeating 25 sea monsters.", "desc_kk": "25 теңіз құбыжығын жеңгені үшін аңыздық күлгін жақтау."},
	"last_first_win": {"ru": "Рамка последнего флага", "en": "Last Flag Frame", "kk": "Соңғы ту жақтауы", "desc_ru": "Чёрно-золотая рамка за первую победу в режиме «Последний капитан».", "desc_en": "Black-and-gold frame for your first Last Captain victory.", "desc_kk": "«Соңғы капитан» режиміндегі алғашқы жеңіс үшін қара-алтын жақтау."},
	"last_3_wins": {"ru": "Багровая буря", "en": "Crimson Tempest", "kk": "Қызыл дауыл", "desc_ru": "Огненная рамка за три победы в режиме «Последний капитан».", "desc_en": "Ember frame for three Last Captain victories.", "desc_kk": "«Соңғы капитан» режиміндегі үш жеңіс үшін жалынды жақтау."},
	"last_10_wins": {"ru": "Корона выжившего", "en": "Survivor's Crown", "kk": "Тірі қалған тәжі", "desc_ru": "Золотая королевская рамка за 10 побед в режиме «Последний капитан».", "desc_en": "Royal gold frame for 10 Last Captain victories.", "desc_kk": "«Соңғы капитан» режиміндегі 10 жеңіс үшін алтын жақтау."},
	"last_25_wins": {"ru": "Владыка последнего моря", "en": "Lord of the Last Sea", "kk": "Соңғы теңіз әміршісі", "desc_ru": "Сияющая легендарная рамка за 25 побед в режиме выживания.", "desc_en": "Radiant legendary frame for 25 survival victories.", "desc_kk": "Тірі қалу режиміндегі 25 жеңіс үшін аңыздық жақтау."},
}

const CAPTAIN_RANKS := [
	{"level": 0, "ru": "Новичок", "en": "Novice", "kk": "Жаңа бастаушы"},
	{"level": 1, "ru": "Юнга", "en": "Cabin Boy", "kk": "Юнга"},
	{"level": 2, "ru": "Матрос", "en": "Sailor", "kk": "Матрос"},
	{"level": 3, "ru": "Старший матрос", "en": "Able Seaman", "kk": "Аға матрос"},
	{"level": 4, "ru": "Боцман", "en": "Boatswain", "kk": "Боцман"},
	{"level": 5, "ru": "Старший боцман", "en": "Chief Boatswain", "kk": "Аға боцман"},
	{"level": 6, "ru": "Младший офицер", "en": "Junior Officer", "kk": "Кіші офицер"},
	{"level": 7, "ru": "Офицер", "en": "Officer", "kk": "Офицер"},
	{"level": 8, "ru": "Лейтенант", "en": "Lieutenant", "kk": "Лейтенант"},
	{"level": 9, "ru": "Капитан", "en": "Captain", "kk": "Капитан"},
	{"level": 10, "ru": "Опытный капитан", "en": "Veteran Captain", "kk": "Тәжірибелі капитан"},
	{"level": 11, "ru": "Командор", "en": "Commodore", "kk": "Командор"},
	{"level": 12, "ru": "Адмирал", "en": "Admiral", "kk": "Адмирал"},
	{"level": 13, "ru": "Гранд-Адмирал", "en": "Grand Admiral", "kk": "Гранд-Адмирал"},
	{"level": 14, "ru": "Легенда морей", "en": "Legend of the Seas", "kk": "Теңіздер аңызы"},
]

const BOSS_POWER_RANK := {
	"none": 0,
	"kraken": 1,
	"iron_king": 2,
	"iron_king_v2": 3,
	"overlord": 4,
}

static func calculate_captain_level(kills: int) -> int:
	if kills <= 0:
		return 0
	var lvl := 0
	var req := 1
	while kills >= req and lvl < 30:
		lvl += 1
		req *= 2
	return lvl

static func next_level_requirement(current_level: int) -> int:
	# Level 1 -> 1 kill, Level 2 -> 2, Level 3 -> 4, Level 4 -> 8 ... Formula: 2^(N-1)
	if current_level <= 0:
		return 1
	if current_level >= 30:
		return 1 << 29
	return 1 << current_level

static func rank_for_level(level: int, lang: String) -> String:
	var best: Dictionary = CAPTAIN_RANKS[0]
	for r in CAPTAIN_RANKS:
		if level >= int(r["level"]):
			best = r
	return str(best.get(lang, best["ru"]))

static func boss_display_name(boss_id: String, lang: String) -> String:
	match boss_id:
		"kraken":
			return "Kraken" if lang == "en" else ("Кракен" if lang == "kk" else "Кракен")
		"iron_king":
			return "Iron King" if lang == "en" else ("Темір Патша" if lang == "kk" else "Железный Король")
		"iron_king_v2":
			return "Iron King 2" if lang == "en" else ("Темір Патша 2" if lang == "kk" else "Железный Король 2")
		"overlord":
			return "Overlord Vessel" if lang == "en" else ("Басқарушы кеме" if lang == "kk" else "Корабль-управитель")
		_:
			return "None yet" if lang == "en" else ("Әзірге жоқ" if lang == "kk" else "Пока нет")

static func is_avatar_unlocked(avatar_id: int, unlocked_map: Dictionary) -> bool:
	for a in AVATARS:
		if int(a["id"]) == avatar_id:
			var cond := str(a.get("unlock", "free"))
			if cond == "free":
				return true
			if cond.begins_with("ach:"):
				return unlocked_map.has(cond.substr(4))
	return false

static func avatar_name(avatar_id: int, lang: String) -> String:
	for a in AVATARS:
		if int(a["id"]) == avatar_id:
			return str(a.get(lang, a["ru"]))
	return "Edward Rein Jr." if lang == "en" else "Эдвард Рейн-младший"

static func avatar_unlock_hint(avatar_id: int, lang: String) -> String:
	for a in AVATARS:
		if int(a["id"]) == avatar_id:
			var cond := str(a.get("unlock", "free"))
			if cond == "free":
				return "Available" if lang == "en" else ("Қолжетімді" if lang == "kk" else "Доступна")
			if cond.begins_with("ach:"):
				var ach_key := cond.substr(4)
				var fmeta: Dictionary = FRAME_METADATA.get(ach_key, {})
				var title := str(fmeta.get(lang, fmeta.get("ru", ach_key)))
				return ("Unlock achievement: " + title) if lang == "en" else (("Жетістікті ашыңыз: " + title) if lang == "kk" else ("Откройте достижение: " + title))
	return ""
