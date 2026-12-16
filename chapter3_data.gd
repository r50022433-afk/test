extends RefCounted
class_name Chapter3Data

static func txt(lang: String, ru: String, en: String, kk: String) -> String:
	if lang == "en":
		return en
	if lang == "kk":
		return kk
	return ru

static func chapter_name(lang: String) -> String:
	return txt(lang, "Глава III. Тайны океана", "Chapter III. Secrets of the Ocean", "III-тарау. Мұхит құпиялары")

static func chapter_region(lang: String) -> String:
	return txt(lang, "Северные воды и Проклятый архипелаг", "Northern Waters & Cursed Archipelago", "Солтүстік сулар және Қарғыс атқан архипелаг")

static func mission_names(lang: String) -> Array[String]:
	return [
		txt(lang, "Неизвестные воды", "Unknown Waters", "Белгісіз сулар"),
		txt(lang, "Последний конвой", "The Last Convoy", "Соңғы конвой"),
		txt(lang, "Забытый остров", "Forgotten Island", "Ұмытылған арал"),
		txt(lang, "Старые чертежи", "Old Blueprints", "Ескі сызбалар"),
		txt(lang, "Голоса из тумана", "Voices from the Fog", "Тұман ішіндегі дауыстар"),
		txt(lang, "Возвращение Железного короля", "Return of the Iron King", "Темір патшаның оралуы"),
		txt(lang, "Последняя надежда", "Last Hope", "Соңғы үміт"),
		txt(lang, "Хозяин океана", "Master of the Ocean", "Мұхит қожайыны")
	]

static func mission_description(mission_id: int, lang: String) -> String:
	var idx := mission_id - 20
	var list := [
		txt(lang, "Корабль Эдварда входит в северные воды. Исследуйте обломки со странными расплавленными следами и отбейте атаку организованной эскадры Чёрной короны.", "Edward's ship enters the northern waters. Investigate the melted wreckage and repel an organized Black Crown squadron.", "Эдвардтың кемесі солтүстік суларға кіреді. Еріген іздері бар қалдықтарды зерттеп, Қара тәж эскадрасының шабуылына тойтарыс беріңіз."),
		txt(lang, "Торговый конвой окружён пиратами. Защитите три торговых судна, не дайте им прорваться к самому медленному кораблю и узнайте о таинственном чёрном судне.", "A merchant convoy is surrounded. Protect three trading vessels from focused enemy attacks and learn about the mysterious black warship.", "Сауда конвойы қоршауда қалды. Үш сауда кемесін қорғап, ең баяу кемеге жауды жібермеңіз және жұмбақ қара кеме туралы біліңіз."),
		txt(lang, "На забытом острове экипаж находит механика Мартина Гранта — внука старого мастера Артура Гранта. Отбейте нападение и примите Мартина в команду.", "On a forgotten island, the crew meets mechanic Martin Grant, grandson of master shipwright Arthur Grant. Repel the attack and recruit Martin.", "Ұмытылған аралда экипаж шебер Артур Гранттың немересі механик Мартин Грантты кездестіреді. Шабуылды тойтарып, Мартинді экипажға қосыңыз."),
		txt(lang, "Мартин и Николас изучают старые чертежи распределения энергии, но на горизонте снова появляются чёрные паруса. Защитите корабль и сохраните чертежи.", "Martin and Nicholas examine old energy-distribution blueprints when black sails appear again. Defend the ship and protect the plans.", "Мартин мен Николас энергия таратудың ескі сызбаларын зерттеп жатқанда қара желкендер қайта көрінеді. Кемені қорғап, сызбаларды сақтаңыз."),
		txt(lang, "Корабль входит в светящийся туман Проклятого архипелага. Найдите источник странного голоса и древний механизм, связанный с чертежами Артура Гранта.", "The ship enters the glowing fog of the Cursed Archipelago. Track down the mysterious voice and the ancient mechanism tied to Arthur Grant's plans.", "Кеме Қарғыс атқан архипелагтың жарқыраған тұманына кіреді. Жұмбақ дауыстың көзін және Артур Гранттың сызбаларымен байланысты көне тетікті табыңыз."),
		txt(lang, "Из тумана возвращается перестроенный Железный Король 2 с раскалённым ядром. Пробейтесь через авангард и остановите обновлённого дредноута.", "Rebuilt from the shadows, Iron King 2 emerges from the fog with a molten core. Break through the vanguard and defeat the upgraded dreadnought.", "Тұманнан балқыған өзегі бар қайта салынған Темір Патша 2 шығады. Авангардты бұзып өтіп, жаңартылған дредноутты тоқтатыңыз."),
		txt(lang, "Большой торговый конвой из 5 судов атакуют сразу с нескольких направлений. Защитите корабли и перехватите координаты Корабля-управителя.", "A 5-ship Grand Convoy is under multi-direction attack. Protect the vessels and intercept the coordinates of the Overlord Vessel.", "5 кемеден тұратын үлкен конвойға бірнеше бағыттан шабуыл жасалуда. Кемелерді қорғап, Басқарушы кемесінің координаттарын алыңыз."),
		txt(lang, "Финал Главы III. Сразитесь один на один с Кораблём-управителем и раскройте, кто стоит за атаками Чёрной короны.", "Chapter III Finale. Face the Overlord Vessel alone and uncover who stands behind the Black Crown's attacks.", "III-тарау финалы. Басқарушы кемесімен жекпе-жекте шайқасып, Қара тәж шабуылдарының артында кім тұрғанын ашыңыз.")
	]
	if idx >= 0 and idx < list.size():
		return list[idx]
	return ""

static func mission_outro(mission_id: int, lang: String) -> String:
	var idx := mission_id - 20
	var list := [
		txt(lang, "Вражеский отряд разбит. Николас сохраняет загадочную металлическую деталь, не похожую на обычные механизмы, — и открывает первый чертёж авто-ремонта.", "The enemy squadron is defeated. Nicholas secures the strange metallic part and unlocks the first Auto-Repair blueprint.", "Жау тобы талқандалды. Николас ерекше металл бөлшекті сақтап, автожөндеудің алғашқы сызбасын ашады."),
		txt(lang, "Торговый конвой спасён! Спасённые капитаны предупреждают об огромном чёрном корабле, появляющемся в тумане.", "The merchant convoy is saved! The grateful captains warn of a massive black warship lurking in the fog.", "Сауда конвойы құтқарылды! Капитандар тұман ішінде пайда болатын алып қара кеме туралы ескертеді."),
		txt(lang, "Мартин Грант присоединяется к экипажу Эдварда. Теперь в сюжетном меню открыта Мастерская Мартина с Двойной пушкой и Рикошетом!", "Martin Grant joins Edward's crew! Martin's Workshop is now unlocked with Double Cannon and Ricochet upgrades.", "Мартин Грант Эдвардтың экипажына қосылды! Енді Мартин шеберханасы мен Қос зеңбірек және Рикошет жаңартулары ашық."),
		txt(lang, "Чертежи Артура Гранта в безопасности, а Николас раскрывает второй этап чертежей авто-ремонта.", "Arthur Grant's blueprints are safe, and Nicholas unlocks the second Auto-Repair blueprint tier.", "Артур Гранттың сызбалары аман қалды, ал Николас автожөндеудің екінші деңгейін ашты."),
		txt(lang, "Экипаж обнаруживает древний механизм, совпадающий с чертежами Артура Гранта. Голос из тумана ведёт к центру архипелага.", "The crew uncovers an ancient mechanism matching Arthur Grant's plans. The voice in the fog points toward the archipelago's heart.", "Экипаж Артур Гранттың сызбаларына сәйкес келетін көне тетікті тапты. Тұмандағы дауыс архипелаг орталығына бастайды."),
		txt(lang, "Железный Король 2 повержен! Неизвестный капитан обрывает связь, а Николас завершает чертёж авто-ремонта III уровня.", "Iron King 2 is defeated! The unknown captain cuts the link as Nicholas completes the Level III Auto-Repair blueprint.", "Темір Патша 2 жеңілді! Белгісіз капитан байланысты үзді, ал Николас III деңгейлі автожөндеу сызбасын аяқтады."),
		txt(lang, "Большой конвой спасён! Перехваченный сигнал указывает на логово Корабля-управителя.", "The Grand Convoy is saved! An intercepted signal reveals the Overlord Vessel's position.", "Үлкен конвой құтқарылды! Ұсталған сигнал Басқарушы кемесінің орнын көрсетті."),
		txt(lang, "Корабль-управитель побеждён, но среди обломков вспыхивает неизвестный символ... «Первый этап завершён...» — КОНЕЦ ГЛАВЫ III.", "The Overlord Vessel is defeated, yet a strange symbol glows among the wreckage... 'Phase one is complete...' — END OF CHAPTER III.", "Басқарушы кемесі жеңілді, бірақ қалдықтар арасынан белгісіз таңба жарқырайды... «Бірінші кезең аяқталды...» — III-ТАРАУДЫҢ СОҢЫ.")
	]
	if idx >= 0 and idx < list.size():
		return list[idx]
	return ""

static func _append_many(arr: Array[int], kind: int, count: int) -> void:
	# Preserve fleet composition while reducing repetitive filler waves.
	var scaled_count := maxi(2, int(round(float(count) * 0.38)))
	for _i in range(scaled_count):
		arr.append(kind)

static func mission_fleet(mission_id: int) -> Array[int]:
	var raw: Array[int] = []
	match mission_id:
		20: # Миссия 1 — 120 кораблей
			_append_many(raw, 0, 15)
			_append_many(raw, 2, 15)
			_append_many(raw, 7, 15)
			_append_many(raw, 1, 10)
			_append_many(raw, 11, 10)
			_append_many(raw, 0, 25)
			_append_many(raw, 2, 25)
			_append_many(raw, 29, 5)
		21: # Миссия 2 — 130 кораблей (Малый конвой)
			_append_many(raw, 3, 15)
			_append_many(raw, 2, 15)
			_append_many(raw, 6, 15)
			_append_many(raw, 9, 10)
			_append_many(raw, 14, 10)
			_append_many(raw, 0, 30)
			_append_many(raw, 7, 25)
			_append_many(raw, 29, 10)
		22: # Миссия 3 — 140 кораблей (Забытый остров / Мартин Грант)
			_append_many(raw, 5, 15)
			_append_many(raw, 2, 15)
			_append_many(raw, 7, 15)
			_append_many(raw, 10, 15)
			_append_many(raw, 12, 10)
			_append_many(raw, 0, 35)
			_append_many(raw, 1, 30)
			_append_many(raw, 29, 5)
		23: # Миссия 4 — 150 кораблей
			_append_many(raw, 8, 15)
			_append_many(raw, 13, 15)
			_append_many(raw, 1, 15)
			_append_many(raw, 9, 15)
			_append_many(raw, 11, 10)
			_append_many(raw, 0, 35)
			_append_many(raw, 2, 35)
			_append_many(raw, 29, 10)
		24: # Миссия 5 — 160 кораблей
			_append_many(raw, 16, 15)
			_append_many(raw, 17, 15)
			_append_many(raw, 18, 15)
			_append_many(raw, 19, 15)
			_append_many(raw, 20, 10)
			_append_many(raw, 0, 40)
			_append_many(raw, 7, 40)
			_append_many(raw, 29, 10)
		25: # Миссия 6 — 170 кораблей (+ Железный Король 2)
			_append_many(raw, 21, 15)
			_append_many(raw, 22, 15)
			_append_many(raw, 23, 15)
			_append_many(raw, 24, 15)
			_append_many(raw, 25, 15)
			_append_many(raw, 0, 45)
			_append_many(raw, 2, 40)
			_append_many(raw, 29, 10)
		26: # Миссия 7 — 180 кораблей (Большой конвой)
			_append_many(raw, 16, 15)
			_append_many(raw, 9, 15)
			_append_many(raw, 20, 15)
			_append_many(raw, 13, 15)
			_append_many(raw, 25, 15)
			_append_many(raw, 0, 50)
			_append_many(raw, 7, 45)
			_append_many(raw, 29, 10)
		_: # Миссия 8 (27) — 0 обычных кораблей (только Корабль-управитель)
			return []
	var elites: Array[int] = []
	var regulars: Array[int] = []
	for k in raw:
		if k == 29:
			elites.append(k)
		else:
			regulars.append(k)
	var result: Array[int] = []
	var step := maxi(1, int(regulars.size() / maxi(1, elites.size())))
	var e_idx := 0
	for i in range(regulars.size()):
		result.append(regulars[i])
		if (i + 1) % step == 0 and e_idx < elites.size():
			result.append(elites[e_idx])
			e_idx += 1
	while e_idx < elites.size():
		result.append(elites[e_idx])
		e_idx += 1
	return result

static func _line(speaker: String, text: String, col: Color, emotion: String, camera: String, portrait: String, anim: String) -> Dictionary:
	return {
		"speaker": speaker,
		"text": text,
		"color": col,
		"emotion": emotion,
		"camera": camera,
		"portrait": portrait,
		"anim": anim
	}

static func scene_dialogue(mission_id: int, scene_id: String, lang: String) -> Array[Dictionary]:
	var lines: Array[Dictionary] = []
	if mission_id == 20 and scene_id == "s1":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Корабль Эдварда плывёт по открытому морю. Погода постепенно ухудшается. Экипаж замечает на горизонте тёмные облака.]", "[Edward's ship sails across the open sea. The weather worsens as dark clouds gather on the horizon.]", "[Эдвардтың кемесі ашық теңізде жүзіп келеді. Ауа райы бұзылып, көкжиекте қара бұлттар жиналады.]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Наконец-то мы добрались до северных вод. Не думал, что путешествие приведёт нас настолько далеко.", "We've finally reached the northern waters. I never thought our journey would take us this far.", "Ақыры солтүстік суларға жеттік. Сапарымыз бізді мұншалықты алысқа әкеледі деп ойламаппын."), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Эти места мне не нравятся. Слишком тихо. Даже птиц почти не видно.", "I don't like these waters. Too quiet. Not even a bird in sight.", "Бұл жерлер маған ұнамайды. Тым тыныш. Тіпті құстар да көрінбейді."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "А мне нравится! Новые места, новые механизмы, новые возможности для изобретений!", "I love it! New places, new mechanisms, new opportunities for inventions!", "Ал маған ұнайды! Жаңа жерлер, жаңа тетіктер, өнертабыстарға жаңа мүмкіндіктер!"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Ты так говоришь, будто мы отправились на прогулку.", "You talk as if we set out on a pleasure cruise.", "Біз серуенге шыққандай сөйлейсің ғой."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Ну, если не считать вероятности встретить пиратов, утонуть или попасть в шторм, прогулка вполне неплохая.", "Well, aside from pirates, sinking, or hitting a storm, it's quite a pleasant cruise.", "Қарақшыларға тап болу, суға бату немесе дауылға түсу қаупін санамағанда, жаман серуен емес."), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Хватит. Нам нужно выяснить, что происходит в этих водах.", "Enough. We need to find out what's happening in these waters.", "Жетер. Бұл суларда не болып жатқанын анықтауымыз керек."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан, впереди что-то есть. Похоже на обломки корабля.", "Captain, there's something ahead. Looks like ship wreckage.", "Капитан, алда бірдеңе бар. Кеме қалдықтарына ұқсайды."), Color("#91e8c1"), "neutral", "zoom_in", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Подойдём поближе. Возможно, кто-то выжил.", "Let's move closer. Maybe someone survived.", "Жақындайық. Бәлкім, біреу аман қалған шығар."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 20 and scene_id == "s2":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Экипаж обнаруживает обломки нескольких кораблей.]", "[The crew discovers the wreckage of several ships.]", "[Экипаж бірнеше кеменің қалдықтарын табады.]"), Color("#b8d0e0"), "normal", "zoom_in", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Вот это да... Посмотрите на металл. Некоторые детали словно расплавились.", "Whoa... Look at the metal. Some parts look like they melted.", "Мәссаған... Мына металға қараңдар. Кейбір бөлшектер еріп кеткендей."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Обычные пушки такого не оставляют.", "Ordinary cannons don't leave marks like this.", "Қарапайым зеңбіректер мұндай із қалдырмайды."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Значит, здесь произошло что-то необычное.", "Then something unusual happened here.", "Демек, бұл жерде ерекше бір жағдай болған."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан, на одном из обломков есть символ. Я видел похожий знак раньше, но не могу вспомнить где.", "Captain, there's a symbol on the wreckage. I've seen a mark like this before, though I can't place where.", "Капитан, қалдықтардың бірінде белгі бар. Мұндай таңбаны бұрын көргенмін, бірақ қайда екені есіме түспей тұр."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Отлично! Загадочные символы, разрушенные корабли... Именно так обычно начинаются неприятности.", "Great! Mysterious symbols, wrecked ships... That's usually how trouble begins.", "Тамаша! Жұмбақ белгілер, қираған кемелер... Қиындық әдетте осылай басталады."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Заберём всё, что может пригодиться. Затем продолжим путь.", "Take whatever might be useful. Then we press on.", "Қажет болатынның бәрін алайық. Содан кейін жолды жалғастырамыз."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 20 and scene_id == "s3":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[После уничтожения вражеских кораблей экипаж замечает неизвестный сигнал на горизонте.]", "[After destroying the enemy ships, the crew spots an unknown signal on the horizon.]", "[Жау кемелерін жойғаннан кейін экипаж көкжиектен белгісіз сигналды байқайды.]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Мы победили, но мне кажется, это только начало.", "We won, but I have a feeling this is only the beginning.", "Біз жеңдік, бірақ бұл тек бастамасы сияқты."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Почему ты так думаешь?", "Why do you think so?", "Неге олай ойлайсың?"), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Эти корабли действовали слишком организованно. Будто кто-то направлял их.", "Those ships moved too cleanly. Almost as if someone was directing them.", "Бұл кемелер тым ұйымдасқан түрде қимылдады. Оларды біреу басқарып отырғандай."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "А ещё я обнаружил странную металлическую деталь. Она совершенно не похожа на обычные корабельные механизмы.", "And I found a strange metal part. It looks nothing like standard ship machinery.", "Ал мен біртүрлі металл бөлшек таптым. Ол кәдімгі кеме тетіктеріне мүлде ұқсамайды."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "blueprint"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Сохрани её. Возможно, она поможет нам понять, с чем мы столкнулись.", "Keep it safe. It may help us understand what we're up against.", "Оны сақтап қой. Біздің немен бетпе-бет келгенімізді түсінуге көмектесуі мүмкін."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 21 and scene_id == "s1":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Эдвард замечает несколько торговых кораблей, окружённых противниками.]", "[Edward spots several merchant ships surrounded by enemies.]", "[Эдвард жаулар қоршауында қалған бірнеше сауда кемесін байқайды.]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		lines.append(_line(txt(lang, "Торговец", "Merchant", "Саудагер"), txt(lang, "Эй! На помощь! Пираты атакуют наши корабли!", "Hey! Help us! Pirates are attacking our ships!", "Ей! Көмектесіңдер! Қарақшылар кемелерімізге шабуыл жасауда!"), Color("#f6d37a"), "neutral", "normal", "res://textures/portraits/merchant_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Держитесь! Мы поможем вам!", "Hold on! We'll help you!", "Шыдаңдар! Біз көмектесеміз!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан, противников слишком много для обычного нападения.", "Captain, there are too many enemies for an ordinary raid.", "Капитан, қарапайым шабуыл үшін жау тым көп."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Они явно хотят не просто ограбить конвой. Посмотрите, как они окружают торговые корабли!", "They clearly want more than just loot. Look how they're boxing in the merchant ships!", "Олар конвойды жай ғана тонағысы келмейді. Сауда кемелерін қалай қоршап жатқанын қараңдар!"), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Тогда нельзя терять время. Подготовить пушки!", "Then we have no time to lose. Ready the cannons!", "Онда уақыт жоғалтуға болмайды. Зеңбіректерді дайындаңдар!"), Color("#ffe49e"), "determined", "zoom_in", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Приказ принят!", "Aye, Captain!", "Бұйрық қабылданды!"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		return lines
	if mission_id == 21 and scene_id == "s2":
		lines.append(_line(txt(lang, "Торговец", "Merchant", "Саудагер"), txt(lang, "Они приближаются! Если мы потеряем эти корабли, весь маршрут будет закрыт!", "They're closing in! If we lose these ships, the whole route will be shut down!", "Олар жақындап келеді! Егер бұл кемелерден айырылсақ, бүкіл бағыт жабылады!"), Color("#f6d37a"), "neutral", "normal", "res://textures/portraits/merchant_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Не волнуйтесь. Пока мы здесь, они до вас не доберутся!", "Don't worry. As long as we're here, they won't touch you!", "Уайымдамаңыздар. Біз осында болғанда, олар сіздерге жете алмайды!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан, я заметил, что враги атакуют один и тот же корабль. Они пытаются прорваться к самому медленному судну!", "Captain, they're focusing on one ship—trying to break through to the slowest vessel!", "Капитан, жаулар бір ғана кемеге шабуылдап жатыр. Ең баяу кемеге жетуге тырысуда!"), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Тогда сосредоточим огонь на тех, кто приближается к нему!", "Then focus fire on anyone getting close to it!", "Онда оған жақындағандарға оқ жаудырайық!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Слева ещё одна группа противников!", "Another enemy group to port!", "Сол жақтан тағы бір жау тобы келеді!"), Color("#91e8c1"), "neutral", "shake", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Не дать им пройти!", "Don't let them pass!", "Оларды өткізбеңдер!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 21 and scene_id == "s3":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Последний вражеский корабль отступает.]", "[The last enemy ship retreats.]", "[Соңғы жау кемесі шегінеді.]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		lines.append(_line(txt(lang, "Торговец", "Merchant", "Саудагер"), txt(lang, "Вы спасли нас! Мы никогда этого не забудем!", "You saved us! We'll never forget this!", "Сіздер бізді құтқардыңыздар! Мұны ешқашан ұмытпаймыз!"), Color("#f6d37a"), "neutral", "normal", "res://textures/portraits/merchant_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Главное, что ваши корабли целы.", "What matters is that your ships are safe.", "Ең бастысы — кемелеріңіз аман."), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Торговец", "Merchant", "Саудагер"), txt(lang, "Но я должен предупредить вас. В последнее время в этих водах появляется странный чёрный корабль.", "Still, I must warn you. Lately, a strange black ship has been appearing in these waters.", "Бірақ сіздерді ескертуім керек. Соңғы кезде бұл суларда біртүрлі қара кеме пайда болып жүр."), Color("#f6d37a"), "neutral", "normal", "res://textures/portraits/merchant_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Чёрный корабль?", "A black ship?", "Қара кеме?"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Торговец", "Merchant", "Саудагер"), txt(lang, "Огромный. Его почти невозможно разглядеть в тумане. После его появления пропадают целые команды.", "Massive. Almost impossible to see through the fog. Whole crews vanish after it appears.", "Алып кеме. Тұман ішінде оны көру мүмкін емес. Ол көрінгеннен кейін бүкіл экипаждар жоғалып кетеді."), Color("#f6d37a"), "neutral", "normal", "res://textures/portraits/merchant_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Вот теперь мне действительно интересно.", "Now that really has my attention.", "Міне, енді маған шынымен қызық болды."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Мы выясним, что это за корабль.", "We'll find out what that ship is.", "Бұл қандай кеме екенін анықтаймыз."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 22 and scene_id == "s1":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Корабль подходит к небольшому острову. На берегу видны следы недавнего пребывания людей.]", "[The ship approaches a small island. Fresh tracks are visible along the shore.]", "[Кеме шағын аралға жақындайды. Жағада адамдардың жақында болған іздері көрінеді.]"), Color("#b8d0e0"), "normal", "pan_island", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан, на острове кто-то был. Следы ещё свежие.", "Captain, someone was on this island. The tracks are still fresh.", "Капитан, аралда біреу болған. Іздері әлі жаңа."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Проверим берег. Но осторожно.", "Let's check the shore. Carefully.", "Жағаны тексерейік. Бірақ сақ болыңдар."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Может, найдём что-нибудь полезное для корабля?", "Maybe we'll find something useful for the ship?", "Бәлкім, кемеге пайдалы бірдеңе табармыз?"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Ты даже на неизвестном острове думаешь о механизмах?", "Even on an uncharted island, all you think about is machinery?", "Тіпті белгісіз аралда да тетіктер туралы ойлайсың ба?"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Конечно. А о чём ещё думать?", "Of course. What else is there to think about?", "Әрине. Тағы не туралы ойлауға болады?"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Экипаж высаживается и начинает исследовать остров.]", "[The crew lands and begins exploring the island.]", "[Экипаж жағаға шығып, аралды зерттей бастайды.]"), Color("#b8d0e0"), "normal", "normal", "", ""))
		return lines
	if mission_id == 22 and scene_id == "s2_3_4":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[За разрушенной постройкой слышится металлический стук.]", "[A metallic clanking echoes from behind a ruined structure.]", "[Қираған ғимараттың артынан металл соғылған дыбыс естіледі.]"), Color("#b8d0e0"), "normal", "zoom_in", "", ""))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Кто здесь?", "Who's there?", "Мұнда кім бар?"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Незнакомец", "Stranger", "Бейтаныс"), txt(lang, "Стойте! Ещё шаг — и я решу, что вы пришли за мной!", "Stop! One more step and I'll assume you came for me!", "Тоқтаңдар! Тағы бір қадам жасасаңдар, мені іздеп келдіңдер деп ойлаймын!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_determined.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Мы не враги. Покажись!", "We're not enemies. Show yourself!", "Біз жау емеспіз. Көрін!"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Из-за укрытия выходит молодой мужчина.]", "[A young man steps out from cover.]", "[Тасадан жас жігіт шығады.]"), Color("#b8d0e0"), "normal", "normal", "", ""))
		lines.append(_line(txt(lang, "Незнакомец", "Stranger", "Бейтаныс"), txt(lang, "Вы не похожи на людей, которые работают на них.", "You don't look like the people working for them.", "Сендер оларға жұмыс істейтін адамдарға ұқсамайсыңдар."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_determined.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Кто ты?", "Who are you?", "Сен кімсің?"), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Незнакомец", "Stranger", "Бейтаныс"), txt(lang, "Мартин Грант. Механик. По крайней мере, раньше я работал на кораблях.", "Martin Grant. Mechanic. At least, I used to work on ships.", "Мартин Грант. Механик. Кем дегенде бұрын кемелерде жұмыс істедім."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_determined.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Механик? Наконец-то человек, с которым можно нормально поговорить!", "A mechanic? Finally, someone I can have a proper conversation with!", "Механик? Ақыры жөні түзу сөйлесетін адам табылды-ау!"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Не думаю, что сейчас подходящее время для знакомства.", "I don't think now is the best time for introductions.", "Қазір танысуға қолайлы уақыт емес сияқты."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Почему ты один на этом острове?", "Why are you alone on this island?", "Бұл аралда неге жалғызсың?"), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Мой корабль уничтожили. Я успел добраться до берега, но остальные...", "My ship was destroyed. I made it ashore, but the others...", "Менің кемем жойылды. Жағаға жетіп үлгердім, ал қалғандары..."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Кто напал на вас?", "Who attacked you?", "Сендерге кім шабуыл жасады?"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Корабли с чёрными парусами. Они искали какие-то детали. Старые чертежи и механизмы.", "Ships with black sails. They were searching for parts. Old blueprints and mechanisms.", "Қара желкенді кемелер. Олар қандай да бір бөлшектерді, ескі сызбалар мен тетіктерді іздеді."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Перед тем как мой дедушка умер, он рассказывал мне о необычном механическом корабле.", "Before my grandfather passed away, he told me about an unusual mechanical ship.", "Атам қайтыс болар алдында маған ерекше механикалық кеме туралы айтқан еді."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Как звали твоего дедушку?", "What was your grandfather's name?", "Атаңның аты кім еді?"), Color("#91e8c1"), "neutral", "zoom_in", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Артур Грант.", "Arthur Grant.", "Артур Грант."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Томас на мгновение замолкает.]", "[Thomas falls silent for a moment.]", "[Томас бір сәтке үнсіз қалады.]"), Color("#b8d0e0"), "normal", "normal", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Артур?.. Подожди. Ты сказал Грант?", "Arthur?.. Wait. Did you say Grant?", "Артур?.. Тоқта. Грант дедің бе?"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Да. А что?", "Yes. Why?", "Иә. Не болды?"), Color("#ff9c7a"), "neutral", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Я знал человека с таким именем. Мы когда-то пересекались в море. Он был отличным корабельным мастером.", "I knew a man by that name. Our paths crossed at sea once. He was a brilliant shipwright.", "Мен ондай есімді адамды білгенмін. Бір кездері теңізде жолымыз түйіскен. Ол тамаша кеме шебері еді."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Значит, это действительно был он...", "Then it really was him...", "Демек, ол шынымен сол кісі екен..."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Томас, ты знаешь его?", "Thomas, you knew him?", "Томас, сен оны танисың ба?"), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Давно. Он однажды помог мне выбраться из очень неприятной ситуации. Я даже не знал, что у него осталась семья.", "Long ago. He once pulled me out of a very nasty spot. I never even knew he had family.", "Ертеде. Ол бірде мені өте қиын жағдайдан алып шыққан. Оның отбасы қалғанын да білмеппін."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Он часто рассказывал о своих старых морских путешествиях. Но никогда не говорил, что у него были такие знакомые.", "He often spoke of his old sea voyages. He never mentioned knowing people like you.", "Ол ескі теңіз сапарлары туралы жиі айтатын. Бірақ мұндай таныстары барын ешқашан айтпаған."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Так вот откуда у тебя интерес к механизмам?", "So that's where your knack for machinery comes from?", "Тетіктерге деген қызығушылығың содан екен ғой?"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Дедушка научил меня разбираться в кораблях. Он оставил мне кое-какие чертежи. Но после нападения я потерял почти всё.", "Grandfather taught me how ships work. He left me some blueprints, though I lost almost everything in the attack.", "Атам маған кемелерді түсінуді үйретті. Біраз сызба қалдырды. Бірақ шабуылдан кейін бәрінен дерлік айырылдым."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "blueprint"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Мартин, нам нужны люди, которые умеют разбираться в корабельных механизмах. Ты можешь пойти с нами.", "Martin, we need people who understand ship machinery. You can come with us.", "Мартин, бізге кеме тетіктерін түсінетін адамдар керек. Бізбен бірге жүрсең болады."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Почему я должен вам доверять?", "Why should I trust you?", "Сендерге неге сенуім керек?"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Потому что мы не собираемся бросать тебя здесь.", "Because we're not leaving you stranded here.", "Өйткені біз сені мұнда тастап кетпейміз."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Я знал твоего дедушку. И могу сказать, что он бы не хотел видеть тебя в одиночестве на этом острове.", "I knew your grandfather. He wouldn't want to see you stranded alone on this island.", "Мен атаңды білетінмін. Ол сенің мына аралда жалғыз қалғаныңды қаламас еді."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "А ещё у нас есть свободное место для человека, который понимает разницу между хорошей пушкой и великолепной пушкой!", "Besides, we've got room for someone who knows the difference between a good cannon and a magnificent cannon!", "Оның үстіне, бізде жақсы зеңбірек пен керемет зеңбіректің айырмашылығын білетін адамға орын бар!"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Вы странная команда...", "You're a strange crew...", "Сендер біртүрлі экипаж екенсіңдер..."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Но надёжная.", "A reliable one.", "Бірақ сенімдіміз."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Хорошо. Я присоединюсь. Но у меня есть одно условие.", "Alright. I'll join you. On one condition.", "Жарайды. Қосыламын. Бірақ бір шартым бар."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Какое?", "What is it?", "Қандай шарт?"), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Мы должны выяснить, кто уничтожил мой корабль и зачем им понадобились чертежи моего деда.", "We find out who destroyed my ship and why they wanted my grandfather's blueprints.", "Менің кемемді кім жойғанын және атамның сызбалары оларға не үшін керек болғанын анықтауымыз керек."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Договорились.", "Deal.", "Келістік."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 22 and scene_id == "s5":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Мартин поднимается на борт корабля.]", "[Martin steps aboard the ship.]", "[Мартин кеменің бортына көтеріледі.]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Добро пожаловать! Только сразу предупреждаю: в моей мастерской ничего не трогать без разрешения!", "Welcome aboard! Just one warning: don't touch anything in my workshop without asking!", "Қош келдің! Тек бірден ескертейін: менің шеберханамда рұқсатсыз ештеңеге тиіспе!"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "А если я предложу улучшить твои механизмы?", "What if I offer to improve your mechanisms?", "Ал егер тетіктеріңді жақсартуды ұсынсам ше?"), Color("#ff9c7a"), "happy", "normal", "res://textures/portraits/martin_neutral.png", "blueprint"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Тогда можешь трогать почти всё!", "Then you can touch almost anything!", "Онда бәріне дерлік тиісе бер!"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Рад снова встретить кого-то из семьи Артура.", "Good to meet someone from Arthur's family.", "Артурдың отбасынан біреуді кездестіргеніме қуаныштымын."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Надеюсь, мы сможем узнать больше о его прошлом.", "I hope we can learn more about his past.", "Оның өткені туралы көбірек білеміз деп үміттенемін."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Теперь мы одна команда. И мы обязательно найдём ответы.", "We're one crew now. And we will find the answers.", "Енді біз бір командамыз. Жауаптарды міндетті түрде табамыз."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 23 and scene_id == "s1":
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Николас, можешь посмотреть на этот чертёж?", "Nicholas, can you take a look at this blueprint?", "Николас, мына сызбаны қарап көресің бе?"), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "blueprint"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Хм... Интересно. Здесь используется необычная система распределения энергии.", "Hmm... Interesting. It uses an unusual power distribution system.", "Хм... Қызық екен. Мұнда энергияны таратудың ерекше жүйесі қолданылған."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Мой дедушка говорил, что эта конструкция могла значительно увеличить мощность корабельных пушек.", "My grandfather said this design could dramatically boost a ship's cannon output.", "Атам бұл құрылым кеме зеңбіректерінің қуатын айтарлықтай арттыра алады деген."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "blueprint"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "А я всё думал, что мы просто будем чинить корабль. Похоже, впереди много работы!", "And here I thought we'd just be patching the hull. Looks like we've got plenty of work ahead!", "Ал мен жай ғана кемені жөндейміз деп ойлаппын. Алда жұмыс көп сияқты!"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Вы нашли что-нибудь полезное?", "Find anything useful?", "Пайдалы бірдеңе таптыңдар ма?"), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Возможно. Но мне нужно время, чтобы разобраться.", "Maybe. I just need time to study it.", "Мүмкін. Бірақ түсіну үшін уақыт керек."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Артур всегда любил сложные механизмы. Не удивлён, что оставил такие чертежи.", "Arthur always loved complex machinery. No surprise he left plans like these.", "Артур әрқашан күрделі тетіктерді жақсы көретін. Мұндай сызба қалдырғанына таңғалмаймын."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		return lines
	if mission_id == 23 and scene_id == "s2":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[На горизонте появляются вражеские корабли.]", "[Enemy ships appear on the horizon.]", "[Көкжиекте жау кемелері пайда болады.]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан! Нас обнаружили!", "Captain! We've been spotted!", "Капитан! Бізді байқап қойды!"), Color("#91e8c1"), "neutral", "shake", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Это они! Я узнаю эти чёрные паруса!", "It's them! I recognize those black sails!", "Осылар! Мына қара желкендерді танимын!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Значит, они действительно охотятся за чертежами.", "Then they really are hunting the blueprints.", "Демек, олар шынымен сызбаларды аңдып жүр."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Тогда постараемся сохранить их в целости!", "Then let's keep them in one piece!", "Онда оларды аман сақтап қалуға тырысайық!"), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Я не собираюсь снова терять всё, что оставил мне дедушка.", "I'm not losing everything my grandfather left me again.", "Атам қалдырғанның бәрінен тағы айырылғым келмейді."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "И не потеряешь. Открыть огонь!", "You won't. Open fire!", "Айырылмайсың. Оқ атыңдар!"), Color("#ffe49e"), "determined", "zoom_in", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 23 and scene_id == "s3":
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Они отступили...", "They retreated...", "Олар шегінді..."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Ты хорошо держался.", "You held your own out there.", "Сен өзіңді жақсы ұстадың."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Спасибо. Но теперь я уверен, что эти люди знают о чертежах гораздо больше, чем говорят.", "Thanks. Now I'm certain these people know far more about the blueprints than they let on.", "Рақмет. Енді бұл адамдар сызбалар туралы айтқандарынан әлдеқайда көп білетініне сенімдімін."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Значит, будем искать дальше.", "Then we keep searching.", "Онда іздеуді жалғастырамыз."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "А пока я хочу проверить одну деталь. Кажется, мы можем использовать её для новой модификации пушек.", "Meanwhile, I want to test a component. I think we can use it for a new cannon upgrade.", "Ал әзірге бір бөлшекті тексергім келеді. Оны зеңбіректерді жаңартуға қолдануға болатын сияқты."), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "blueprint"))
		return lines
	if mission_id == 24 and scene_id == "s1":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Корабль входит в густой туман. Видимость резко ухудшается.]", "[The ship enters a dense fog. Visibility drops sharply.]", "[Кеме қою тұманға кіреді. Көру мүмкіндігі күрт төмендейді.]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Я почти ничего не вижу.", "I can barely see anything.", "Ештеңе көрінбейді дерлік."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Приборы тоже работают странно. Компас постоянно меняет направление.", "The instruments are acting strangely too. The compass won't stop spinning.", "Құралдар да біртүрлі жұмыс істеп тұр. Компас бағытын үнемі өзгертуде."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Это не обычный туман. Посмотрите на воду.", "This isn't ordinary fog. Look at the water.", "Бұл жай тұман емес. Суға қараңдар."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Что с ней?", "What's wrong with it?", "Оған не болған?"), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Она светится. Словно под нами работает какой-то механизм.", "It's glowing. Like some kind of mechanism is running beneath us.", "Ол жарқырап тұр. Астымызда бір тетік жұмыс істеп жатқандай."), Color("#ff9c7a"), "determined", "zoom_in", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Мне всё это напоминает рассказы Артура.", "This reminds me of Arthur's stories.", "Мұның бәрі Артурдың әңгімелерін еске салады."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Какие рассказы?", "What stories?", "Қандай әңгімелер?"), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Он говорил о месте, где море будто бы живёт собственной жизнью. Я тогда не поверил.", "He spoke of a place where the sea seemed alive. I didn't believe him back then.", "Ол теңіз өз бетінше өмір сүретіндей көрінетін жер туралы айтатын. Сол кезде сенбеп едім."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "А теперь я начинаю жалеть, что вообще люблю исследования.", "And now I'm starting to regret loving exploration.", "Ал енді зерттеуді жақсы көретініме өкіне бастадым."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		return lines
	if mission_id == 24 and scene_id == "s2":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Из тумана доносится неизвестный голос.]", "[An unknown voice echoes out of the fog.]", "[Тұман ішінен белгісіз дауыс естіледі.]"), Color("#b8d0e0"), "normal", "shake", "", ""))
		lines.append(_line(txt(lang, "Неизвестный голос", "Unknown Voice", "Белгісіз дауыс"), txt(lang, "Вы не должны были сюда приходить...", "You should not have come here...", "Сендер мұнда келмеулерің керек еді..."), Color("#ff6a6a"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Кто это сказал?!", "Who said that?!", "Мұны кім айтты?!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Всем сохранять спокойствие!", "Everyone stay calm!", "Бәрің сабыр сақтаңдар!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Неизвестный голос", "Unknown Voice", "Белгісіз дауыс"), txt(lang, "Океан уже выбрал свою сторону...", "The ocean has already chosen its side...", "Мұхит өз тарапын таңдап қойды..."), Color("#ff6a6a"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Мне совершенно не нравится, когда море разговаривает.", "I really don't like it when the sea starts talking.", "Теңіз сөйлегені маған мүлде ұнамайды."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Это может быть сигнал с другого корабля.", "It could be a signal from another vessel.", "Бұл басқа кемеден келген сигнал болуы мүмкін."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Продолжаем движение. Мы должны найти источник сигнала.", "Keep moving. We have to find the source of that signal.", "Жолды жалғастырамыз. Сигнал көзін табуымыз керек."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 24 and scene_id == "s3":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Экипаж обнаруживает старую металлическую конструкцию.]", "[The crew discovers an ancient metallic structure.]", "[Экипаж ескі металл құрылымды табады.]"), Color("#b8d0e0"), "normal", "zoom_in", "", ""))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Это невозможно...", "This is impossible...", "Бұл мүмкін емес..."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Что ты нашёл?", "What did you find?", "Не таптың?"), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Этот механизм похож на конструкцию из чертежей моего дедушки.", "This mechanism matches a design from my grandfather's blueprints.", "Бұл тетік атамның сызбаларындағы құрылымға ұқсайды."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "blueprint"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Значит, Артур действительно знал об этом месте.", "Then Arthur really did know about this place.", "Демек, Артур бұл жерді шынымен білген екен."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Можно его запустить?", "Can we activate it?", "Оны іске қосуға бола ма?"), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Теоретически — да. Но я не уверен, что нам понравится результат.", "Theoretically, yes. Though I'm not sure we'll like the result.", "Теориялық тұрғыда — иә. Бірақ нәтижесі бізге ұнайтынына сенімді емеспін."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Если механизм связан с исчезнувшими кораблями, мы должны узнать правду.", "If this device is tied to the missing ships, we have to know the truth.", "Егер бұл тетік жоғалған кемелермен байланысты болса, шындықты білуіміз керек."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Тогда приступайте. Но будьте осторожны.", "Then get to work. Carefully.", "Онда кірісіңдер. Бірақ сақ болыңдар."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 25 and scene_id == "s1":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Из густого тумана появляется огромный тёмный механический корабль. Его корпус покрыт тяжёлой бронёй, а между металлическими пластинами видны раскалённые красные линии.]", "[A colossal dark mechanical warship emerges from the fog, clad in heavy armor with molten red seams glowing between its plates.]", "[Қою тұманнан алып қара механикалық кеме шығады. Корпусы ауыр сауытпен қапталған, ал металл тақталардың арасынан қызыл балқыған жолақтар жарқырайды.]"), Color("#b8d0e0"), "normal", "pan_boss", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Нет... Этого не может быть.", "No... That's impossible.", "Жоқ... Бұл мүмкін емес."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Что это за конструкция?", "What kind of machine is that?", "Мынау қандай құрылым?"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Я узнаю этот силуэт...", "I recognize that silhouette...", "Мына сұлбаны танимын..."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Ты видел его раньше?", "You've seen it before?", "Оны бұрын көрдің бе?"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Да. Но я был уверен, что он уничтожен.", "Yes. I was sure it had been destroyed.", "Иә. Бірақ ол жойылды деп сенімді едім."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Это Железный Король. Но он выглядит совершенно иначе!", "It's the Iron King. But it looks completely rebuilt!", "Бұл Темір Патша! Бірақ ол мүлде басқаша көрінеді!"), Color("#91e8c1"), "serious", "zoom_in", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Его корпус изменён. Внутри установлена новая система питания.", "Its hull is modified. There's a new power core inside.", "Оның корпусы өзгертілген. Ішінде жаңа қуат жүйесі орнатылған."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Значит, кто-то восстановил его.", "So someone rebuilt it.", "Демек, біреу оны қайта қалпына келтірген."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[На корабле включается система связи.]", "[A radio transmission crackles across the ship.]", "[Кемеде байланыс жүйесі іске қосылады.]"), Color("#b8d0e0"), "normal", "normal", "", ""))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Как трогательно. Столько людей собрались посмотреть на моё творение.", "How touching. So many gathered to admire my creation.", "Қандай әсерлі көрініс. Менің туындымды тамашалауға сонша адам жиналыпты."), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Кто ты?!", "Who are you?!", "Сен кімсің?!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Тот, кто исправил ошибки прошлого.", "The one who corrected the mistakes of the past.", "Өткеннің қателіктерін түзеткен жанмын."), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Ты превратил этот корабль в настоящую машину разрушения!", "You turned that ship into a pure engine of destruction!", "Сен бұл кемені нағыз қирату машинасына айналдырыпсың!"), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Железный Король был несовершенен. Теперь он стал тем, чем всегда должен был быть.", "The Iron King was flawed. Now it has become what it was always meant to be.", "Темір Патша мінсіз емес еді. Енді ол әу бастан болуы тиіс қалпына келді."), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		return lines
	if mission_id == 25 and scene_id == "s2":
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Всем приготовиться! Это будет тяжёлое сражение!", "Battle stations! This will be a hard fight!", "Бәрің дайындалыңдар! Бұл ауыр шайқас болады!"), Color("#ffe49e"), "determined", "zoom_in", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Его броня значительно толще!", "Its armor is far thicker!", "Оның сауыты әлдеқайда қалың!"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Нужно искать слабые места. Лобовая атака может оказаться бесполезной!", "Look for weak spots. A head-on assault might bounce right off!", "Әлсіз тұстарын іздеу керек. Тікелей шабуыл пайдасыз болуы мүмкін!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "И постарайтесь не подпускать его слишком близко!", "And try not to let it get too close!", "Және оны тым жақын жібермеуге тырысыңдар!"), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Покажите мне, на что способны. Я хочу увидеть, как долго вы продержитесь.", "Show me what you're capable of. Let's see how long you last.", "Қолдарыңнан не келетінін көрсетіңдер. Қанша уақытқа шыдайтындарыңды көрейін."), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		return lines
	if mission_id == 25 and scene_id == "s3":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Железный Король 2 активирует раскалённые энергетические линии корпуса.]", "[Iron King 2 ignites the molten energy seams across its hull.]", "[Темір Патша 2 корпусындағы қызған энергия желілерін іске қосады.]"), Color("#b8d0e0"), "normal", "shake", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан! Его энергия резко увеличивается!", "Captain! Its power output is spiking!", "Капитан! Оның қуаты күрт артып жатыр!"), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Он перегружает систему питания! Сейчас его атаки станут сильнее!", "It's overloading its power core! Its attacks are about to get fiercer!", "Ол қуат жүйесін шамадан тыс жүктеп жатыр! Қазір шабуылдары күшейеді!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Держитесь! Он готовит мощный залп!", "Brace yourselves! It's charging a massive volley!", "Шыдаңдар! Ол қуатты соққы дайындап жатыр!"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Всему экипажу уклоняться!", "All hands, evade!", "Бәрің жалтарыңдар!"), Color("#ffe49e"), "determined", "zoom_in", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[После получения серьёзного урона босс меняет тактику.]", "[After taking heavy damage, the boss shifts tactics.]", "[Ауыр зақым алғаннан кейін босс тактикасын өзгертеді.]"), Color("#b8d0e0"), "normal", "normal", "", ""))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Невозможно... Вы всё ещё сопротивляетесь?", "Impossible... You're still standing?", "Мүмкін емес... Сендер әлі қарсыласып жатырсыңдар ма?"), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Мы ещё не закончили!", "We're not done yet!", "Біз әлі біткен жоқпыз!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 25 and scene_id == "s4":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Железный Король 2 теряет энергию и перестаёт атаковать.]", "[Iron King 2 loses power and ceases fire.]", "[Темір Патша 2 қуатын жоғалтып, шабуылын тоқтатады.]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Мы... действительно победили?", "Did we... actually win?", "Біз... шынымен жеңдік пе?"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Его система питания отключилась. Но конструкция всё ещё работает.", "Its power system shut down, though the frame is still holding together.", "Оның қуат жүйесі өшті. Бірақ құрылым әлі де істеп тұр."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан, посмотрите! На корпусе есть ещё один символ.", "Captain, look! There's another symbol on the hull.", "Капитан, қараңыз! Корпуста тағы бір белгі бар."), Color("#91e8c1"), "neutral", "zoom_in", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Значит, это не самостоятельный корабль.", "Then this wasn't an independent vessel.", "Демек, бұл өз бетінше жүрген кеме емес."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Вы думаете, что победили? Глупцы...", "You think you've won? Fools...", "Жеңдік деп ойлайсыңдар ма? Ақымақтар..."), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Что тебе нужно?", "What do you want?", "Саған не керек?"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Скоро вы узнаете. Океан принадлежит не вам.", "You'll find out soon enough. The ocean does not belong to you.", "Жақында білесіңдер. Мұхит сендерге тиесілі емес."), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Связь обрывается.]", "[The transmission cuts out.]", "[Байланыс үзіледі.]"), Color("#b8d0e0"), "normal", "normal", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Он сбежал.", "He slipped away.", "Ол қашып кетті."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Тогда мы найдём его.", "Then we'll track him down.", "Онда біз оны табамыз."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 26 and scene_id == "s1":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Экипаж встречает большой торговый конвой.]", "[The crew encounters a large merchant convoy.]", "[Экипаж үлкен сауда конвойын кездестіреді.]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		lines.append(_line(txt(lang, "Торговец", "Merchant", "Саудагер"), txt(lang, "Вы должны помочь нам! На этот раз атакуют сразу с нескольких направлений!", "You have to help us! This time they're attacking from multiple directions at once!", "Бізге көмектесулеріңіз керек! Бұл жолы олар бірден бірнеше бағыттан шабуыл жасауда!"), Color("#f6d37a"), "neutral", "normal", "res://textures/portraits/merchant_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Что происходит?", "What's going on?", "Не болып жатыр?"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Торговец", "Merchant", "Саудагер"), txt(lang, "Все морские маршруты перекрыты. Корабли пропадают один за другим. Мы последние, кто пытается пройти через эти воды.", "All sea lanes are cut off. Ships are vanishing one after another. We're the last ones trying to get through.", "Барлық теңіз жолдары жабылды. Кемелер бірінен соң бірі жоғалуда. Бұл сулардан өтуге тырысып жатқан соңғы кемелер бізбіз."), Color("#f6d37a"), "neutral", "normal", "res://textures/portraits/merchant_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Значит, это уже не обычные нападения.", "So these aren't ordinary raids anymore.", "Демек, бұл енді жай шабуылдар емес."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Корабль-управитель собирает силы.", "The Overlord Vessel is gathering its forces.", "Басқарушы кемесі күштерін жинап жатыр."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Если мы потеряем этот конвой, у нас останется гораздо меньше возможностей получить помощь.", "If we lose this convoy, we'll have far fewer allies left to rely on.", "Егер осы конвойдан айырылсақ, көмек алу мүмкіндігіміз әлдеқайда азаяды."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Тогда мы не имеем права проиграть.", "Then we cannot afford to fail.", "Онда жеңілуге хақымыз жоқ."), Color("#ffe49e"), "determined", "zoom_in", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 26 and scene_id == "s2":
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Враги приближаются с правого борта!", "Enemies closing in on the starboard side!", "Жаулар оң жақ борттан жақындап келеді!"), Color("#91e8c1"), "neutral", "shake", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Ещё несколько кораблей идут прямо на конвой!", "More ships heading straight for the convoy!", "Тағы бірнеше кеме тікелей конвойға беттеп келеді!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан, механизмы работают на пределе!", "Captain, our systems are running at their limit!", "Капитан, тетіктер шегіне дейін жұмыс істеп тұр!"), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Продолжайте защищать торговые корабли!", "Keep protecting the merchant ships!", "Сауда кемелерін қорғауды жалғастырыңдар!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Торговец", "Merchant", "Саудагер"), txt(lang, "Один из наших кораблей получил повреждения!", "One of our ships is taking heavy damage!", "Біздің кемелердің бірі зақым алды!"), Color("#f6d37a"), "neutral", "normal", "res://textures/portraits/merchant_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Не дать противникам приблизиться к нему!", "Keep the enemy away from it!", "Жауларды оған жақындатпаңдар!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Я могу перераспределить мощность пушек!", "I can reroute power to the cannons!", "Мен зеңбіректердің қуатын қайта бөле аламын!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "blueprint"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "А я попробую поддержать работу механизмов!", "And I'll keep the engines holding together!", "Ал мен тетіктердің жұмысын қолдап тұрамын!"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Действуйте!", "Do it!", "Іске кірісіңдер!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 26 and scene_id == "s3":
		lines.append(_line(txt(lang, "Торговец", "Merchant", "Саудагер"), txt(lang, "Вы спасли весь конвой. Я не знаю, как вас благодарить.", "You saved the entire convoy. I don't know how to thank you.", "Сіздер бүкіл конвойды құтқардыңыздар. Қалай алғыс айтарымды білмеймін."), Color("#f6d37a"), "neutral", "zoom_out", "res://textures/portraits/merchant_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Просто продолжайте помогать другим кораблям.", "Just keep helping other ships out there.", "Тек басқа кемелерге көмектесуді жалғастыра беріңіздер."), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан, у меня плохие новости. Мы получили сообщение.", "Captain, bad news. We just intercepted a message.", "Капитан, жаман жаңалығым бар. Біз хабарлама алдық."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "От кого?", "From whom?", "Кімнен?"), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "От неизвестного корабля. Он направляется к центральной части архипелага.", "From the unknown warship. It's heading toward the heart of the archipelago.", "Белгісіз кемеден. Ол архипелагтың орталық бөлігіне бет алды."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Это корабль-управитель.", "That's the Overlord Vessel.", "Бұл — Басқарушы кемесі."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Похоже, он больше не собирается прятаться.", "Looks like it's done hiding.", "Енді ол тығылмайтын сияқты."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Тогда пора закончить это.", "Then it's time to end this.", "Онда мұны аяқтайтын кез келді."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 27 and scene_id == "s1":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Корабль Эдварда приближается к огромному тёмному судну. Вокруг него находятся остатки механизмов Железного Короля.]", "[Edward's ship approaches a colossal dark vessel surrounded by salvaged fragments of the Iron King's machinery.]", "[Эдвардтың кемесі алып қара кемеге жақындайды. Айналасында Темір Патша тетіктерінің қалдықтары бар.]"), Color("#b8d0e0"), "normal", "pan_boss", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Вот он...", "There it is...", "Міне, өзі де..."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Значит, все чертежи и нападения вели именно сюда.", "So every blueprint and every attack led right here.", "Демек, барлық сызба мен шабуыл дәл осы жерге әкелді."), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Никогда не видел настолько сложной конструкции.", "I've never seen a structure this complex.", "Мұншалықты күрделі құрылымды ешқашан көрмеппін."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Сегодня всё закончится.", "It ends today.", "Бүгін бәрі аяқталады."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Включается связь.]", "[The radio channel opens.]", "[Байланыс іске қосылады.]"), Color("#b8d0e0"), "normal", "normal", "", ""))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Эдвард Рейн. Наконец-то мы встретились.", "Edward Rayne. At last, we meet.", "Эдвард Рейн. Ақыры кездестік."), Color("#ff5544"), "serious", "zoom_in", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Ты разрушал корабли, нападал на людей и отправлял Железного Короля против нас. Зачем?", "You sank ships, attacked innocents, and sent the Iron King after us. Why?", "Сен кемелерді қираттың, адамдарға шабуыл жасадың, бізге қарсы Темір Патшаны жібердің. Не үшін?"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Потому что океан погряз в хаосе. Пираты, торговцы, королевства... Каждый считает себя хозяином моря.", "Because the ocean is drowning in chaos. Pirates, merchants, kingdoms... Everyone claims to rule the sea.", "Өйткені мұхит бейберекетсіздікке батты. Қарақшылар, саудагерлер, патшалықтар... Әрқайсысы өзін теңіздің қожайыны санайды."), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "И ты решил, что можешь управлять всеми?", "And you decided you could control them all?", "Ал сен бәрін басқара аламын деп шештің бе?"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Я решил, что порядок должен принадлежать тому, кто способен его установить.", "I decided order belongs to the one strong enough to enforce it.", "Тәртіп оны орната алатын жанға тиесілі болуы керек деп шештім."), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Ты использовал разработки моего дедушки!", "You used my grandfather's designs!", "Сен атамның еңбектерін пайдаландың!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Артур Грант был талантливым человеком. Жаль, что он не захотел закончить начатое.", "Arthur Grant was a gifted man. A pity he refused to finish what he started.", "Артур Грант дарынды адам еді. Бастаған ісін аяқтағысы келмегені өкінішті."), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Он никогда бы не согласился на то, что ты сделал!", "He would never have agreed to what you've done!", "Ол сенің істегеніңе ешқашан келіспес еді!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Именно поэтому его чертежи пришлось забрать.", "Which is precisely why his blueprints had to be taken.", "Дәл сол себепті оның сызбаларын тартып алуға тура келді."), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Ты больше никого не будешь использовать.", "You won't use anyone else ever again.", "Сен енді ешкімді пайдаланбайсың."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Тогда попробуй остановить меня.", "Then try to stop me.", "Онда мені тоқтатып көр."), Color("#ff5544"), "serious", "zoom_out", "res://textures/portraits/overlord_shadow.png", "idle"))
		return lines
	if mission_id == 27 and scene_id == "s2":
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан, его корабль намного мощнее всего, с чем мы сталкивались!", "Captain, this vessel is far stronger than anything we've faced!", "Капитан, оның кемесі біз көргеннің бәрінен әлдеқайда қуатты!"), Color("#91e8c1"), "serious", "shake", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "У него несколько защитных систем. Нужно уничтожить их по очереди!", "It has multiple defense systems. We have to break them down one by one!", "Оның бірнеше қорғаныс жүйесі бар. Оларды кезекпен жою керек!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Внимание! Он начинает атаку!", "Watch out! It's starting its attack!", "Назар аударыңдар! Ол шабуыл бастады!"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Всем держать позиции!", "Hold your positions!", "Бәрің орындарыңда тұрыңдар!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Вы слишком упрямы, чтобы понять очевидное!", "You're too stubborn to see the obvious!", "Анық нәрсені түсінуге тым қырсық екенсіңдер!"), Color("#ff5544"), "serious", "normal", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "А ты слишком самоуверен, чтобы заметить собственные ошибки!", "And you're too arrogant to see your own flaws!", "Ал сен өз қателіктеріңді байқамайтындай тым тәкаппарсың!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Капитан! Его защита ослабла!", "Captain! Its shields are weakening!", "Капитан! Оның қорғанысы әлсіреді!"), Color("#91e8c1"), "happy", "zoom_in", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Сейчас! Открывайте огонь!", "Now! Open fire!", "Қазір! Оқ жаудырыңдар!"), Color("#ff9c7a"), "determined", "normal", "res://textures/portraits/martin_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Неизвестный капитан", "Unknown Captain", "Белгісіз капитан"), txt(lang, "Нет! Моя система не может отключиться!", "No! My system cannot shut down!", "Жоқ! Менің жүйем өшуі мүмкін емес!"), Color("#ff5544"), "serious", "shake", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Всё кончено!", "It's over!", "Бәрі бітті!"), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		return lines
	if mission_id == 27 and scene_id == "s3_4":
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Корабль-управитель теряет энергию. Его механизмы постепенно отключаются.]", "[The Overlord Vessel loses power as its systems shut down one by one.]", "[Басқарушы кемесі қуатын жоғалтады. Оның тетіктері біртіндеп өшеді.]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Мы сделали это...", "We did it...", "Біз мұны істедік..."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Я никогда не думал, что увижу настолько сложную машину.", "I never thought I'd see a machine that intricate.", "Мұндай күрделі машинаны көремін деп ешқашан ойламаппын."), Color("#91e8c1"), "serious", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Теперь всё закончено. Чертежи моего дедушки больше не будут использовать для разрушения.", "It's finally over. My grandfather's blueprints will never be used for destruction again.", "Енді бәрі аяқталды. Атамның сызбалары бұдан былай қирату үшін қолданылмайды."), Color("#ff9c7a"), "happy", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Мы прошли долгий путь. И каждый из вас помог нам добраться сюда.", "We've come a long way. And every one of you helped get us here.", "Біз ұзақ жолдан өттік. Осында жетуге әрқайсың көмектестіңдер."), Color("#ffe49e"), "determined", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Но что теперь?", "What now?", "Ал енді не істейміз?"), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Эдвард", "Edward", "Эдвард"), txt(lang, "Теперь мы возвращаемся домой. Хотя, зная нашу команду, спокойного путешествия ждать не стоит.", "Now we head home. Though knowing this crew, we shouldn't expect a quiet voyage.", "Енді үйге қайтамыз. Бірақ біздің экипажды біле тұра, тыныш сапар күтудің қажеті жоқ."), Color("#ffe49e"), "neutral", "normal", "res://textures/portraits/edward_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Я уже придумал три новых механизма!", "I've already thought of three new contraptions!", "Мен үш жаңа тетік ойлап тауып та қойдым!"), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Мартин", "Martin", "Мартин"), txt(lang, "Только не говори, что собираешься устанавливать их без испытаний.", "Don't tell me you plan to install them without testing first.", "Оларды сынақсыз орнатамын деп айта көрме."), Color("#ff9c7a"), "thoughtful", "normal", "res://textures/portraits/martin_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Ну... Я собирался предложить именно это.", "Well... That was literally my plan.", "Енді... Дәл соны ұсынбақ едім."), Color("#91e8c1"), "happy", "normal", "res://textures/portraits/nicholas_neutral.png", "talk"))
		lines.append(_line(txt(lang, "Николас", "Nicholas", "Николас"), txt(lang, "Вот теперь я точно знаю, что путешествие продолжается.", "Now I know for certain the journey goes on.", "Міне, енді сапардың жалғасатынын нақты білемін."), Color("#91e8c1"), "neutral", "normal", "res://textures/portraits/nicholas_neutral.png", "idle"))
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Камера показывает обломки корабля-управителя. Среди металла начинает светиться неизвестный символ.]", "[The camera pans to the wreckage of the Overlord Vessel. Amid the twisted metal, an unknown symbol begins to glow.]", "[Камера Басқарушы кемесінің қалдықтарын көрсетеді. Металл арасынан белгісіз таңба жарқырай бастайды.]"), Color("#b8d0e0"), "normal", "pan_boss", "", ""))
		lines.append(_line(txt(lang, "Неизвестный голос", "Unknown Voice", "Белгісіз дауыс"), txt(lang, "Первый этап завершён...", "Phase one is complete...", "Бірінші кезең аяқталды..."), Color("#ff6a6a"), "serious", "zoom_in", "res://textures/portraits/overlord_shadow.png", "idle"))
		lines.append(_line(txt(lang, "Рассказчик", "Narrator", "Баяндаушы"), txt(lang, "[Экран постепенно темнеет. КОНЕЦ ГЛАВЫ III]", "[The screen slowly fades to black. END OF CHAPTER III]", "[Экран біртіндеп қараңғыланады. III-ТАРАУДЫҢ СОҢЫ]"), Color("#b8d0e0"), "normal", "zoom_out", "", ""))
		return lines
	return lines

static func intro_dialogue(mission_id: int, lang: String) -> Array[Dictionary]:
	return scene_dialogue(mission_id, "s1", lang)

static func martin_choice_reaction(choice_id: String, lang: String) -> Array[Dictionary]:
	var lines: Array[Dictionary] = []
	var mar_sp := txt(lang, "Мартин", "Martin", "Мартин")
	var ed_sp := txt(lang, "Эдвард", "Edward", "Эдвард")
	var mar_col := Color("#ff9c7a")
	var ed_col := Color("#ffe49e")
	if choice_id == "truth":
		lines.append(_line(ed_sp, txt(lang, "Мы уже сражались с Железным Королём. Мой дядя Томас знал о нём давно, а теперь Чёрная корона охотится и за нами.", "We already fought the Iron King. My uncle Thomas knew about him long ago, and now the Black Crown hunts us too.", "Біз Темір Патшамен шайқасқанбыз. Ағам Томас ол туралы ертеден білген, енді Қара тәж бізді де аңдып жүр."), ed_col, "determined", "normal", "res://textures/portraits/edward_determined.png", "idle"))
		lines.append(_line(mar_sp, txt(lang, "Значит, слухи о Железном Короле — правда... Тем более нам по пути.", "Then the rumors about the Iron King are true... All the more reason to sail together.", "Демек, Темір Патша туралы сыбыстар рас... Ендеше жолымыз бір екен."), mar_col, "determined", "normal", "res://textures/portraits/martin_determined.png", "talk"))
	elif choice_id == "goal":
		lines.append(_line(ed_sp, txt(lang, "У нас один враг — Чёрная корона. Вместе мы остановим их быстрее.", "We share the same enemy — the Black Crown. Together we'll stop them faster.", "Біздің жауымыз ортақ — Қара тәж. Бірге оларды тезірек тоқтатамыз."), ed_col, "determined", "normal", "res://textures/portraits/edward_determined.png", "idle"))
		lines.append(_line(mar_sp, txt(lang, "Согласен. Мои пушки и чертежи пригодятся в этом бою.", "Agreed. My cannons and blueprints will be useful in this fight.", "Келісемін. Менің зеңбіректерім мен сызбаларым бұл шайқаста кәдеге жарайды."), mar_col, "happy", "normal", "res://textures/portraits/martin_happy.png", "blueprint"))
	else:
		lines.append(_line(ed_sp, txt(lang, "Поднимайся на борт, Мартин. Мы найдём, кто стоит за этими нападениями и что случилось с твоим дедом.", "Come aboard, Martin. We'll uncover who is behind these attacks and what happened to your grandfather.", "Бортқа көтеріл, Мартин. Бұл шабуылдардың артында кім тұрғанын және атаңа не болғанын анықтаймыз."), ed_col, "determined", "normal", "res://textures/portraits/edward_determined.png", "idle"))
		lines.append(_line(mar_sp, txt(lang, "Спасибо, капитан. Я не подведу.", "Thank you, Captain. I won't let you down.", "Рақмет, капитан. Сеніміңді ақтаймын."), mar_col, "happy", "normal", "res://textures/portraits/martin_happy.png", "talk"))
	return lines
