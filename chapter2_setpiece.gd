extends StaticBody2D

var is_dockyard := false
var setpiece_type := "ruined_dock"
var smoke_phase := 0.0
var detail_seed := 0

func _ready() -> void:
	z_index = 4
	collision_layer = 0 if is_dockyard else 1
	collision_mask = 0
	if not is_dockyard:
		var shape := CollisionShape2D.new()
		var circle := CircleShape2D.new()
		circle.radius = 232.0 if setpiece_type == "fortress" else 132.0
		shape.shape = circle
		add_child(shape)
	set_process(setpiece_type not in ["fortress", "research_station"])

func _process(delta: float) -> void:
	smoke_phase += delta
	if int(smoke_phase * 8.0) != int((smoke_phase - delta) * 8.0):
		queue_redraw()

func _draw() -> void:
	match setpiece_type:
		"fortress":
			_draw_fortress()
		"trading_harbor":
			_draw_trading_harbor()
		"warehouse_port":
			_draw_warehouse_port()
		"research_station":
			_draw_research_station()
		"energy_harbor":
			_draw_energy_harbor()
		"energy_platform":
			_draw_energy_platform()
		_:
			if is_dockyard:
				_draw_dockyard()
			else:
				_draw_workshop_island()

func _draw_workshop_island() -> void:
	# Shallow-water halo and irregular sand shoreline.
	draw_colored_polygon(PackedVector2Array([
		Vector2(-166, -20), Vector2(-144, -104), Vector2(-76, -151), Vector2(44, -158),
		Vector2(142, -105), Vector2(166, -18), Vector2(137, 91), Vector2(44, 151),
		Vector2(-74, 142), Vector2(-151, 77)
	]), Color("#4f9c9a"))
	draw_colored_polygon(PackedVector2Array([
		Vector2(-150, -18), Vector2(-130, -92), Vector2(-68, -137), Vector2(35, -143),
		Vector2(126, -91), Vector2(148, -15), Vector2(121, 79), Vector2(37, 132),
		Vector2(-66, 126), Vector2(-134, 67)
	]), Color("#c5ae77"))
	draw_colored_polygon(PackedVector2Array([
		Vector2(-125, -14), Vector2(-109, -82), Vector2(-54, -117), Vector2(29, -122),
		Vector2(103, -75), Vector2(124, -12), Vector2(100, 68), Vector2(28, 111),
		Vector2(-55, 105), Vector2(-111, 58)
	]), Color("#557b45"))
	# Grass patches and beach stones.
	for patch in [Vector2(-88, -68), Vector2(82, -72), Vector2(-78, 72), Vector2(82, 58), Vector2(0, 91)]:
		draw_rect(Rect2(patch, Vector2(18, 8)), Color("#719354"))
	for stone in [Vector2(-128, -24), Vector2(118, 22), Vector2(-84, 113), Vector2(58, -126), Vector2(137, -52)]:
		draw_rect(Rect2(stone, Vector2(10, 7)), Color("#777c70"))
		draw_rect(Rect2(stone + Vector2(2, 1), Vector2(4, 2)), Color("#a5a18a"))
	# Workshop foundation, timber walls and roof.
	draw_rect(Rect2(-43, -39, 100, 76), Color("#493a2b"))
	draw_rect(Rect2(-38, -45, 91, 73), Color("#90613c"))
	draw_rect(Rect2(-33, -40, 80, 60), Color("#b17a48"))
	for y in [-28, -13, 2, 17]:
		draw_line(Vector2(-31, y), Vector2(45, y), Color("#70462f"), 2.0)
	draw_colored_polygon(PackedVector2Array([Vector2(-51, -43), Vector2(8, -82), Vector2(67, -43)]), Color("#3d3029"))
	draw_colored_polygon(PackedVector2Array([Vector2(-43, -47), Vector2(8, -77), Vector2(59, -47)]), Color("#754638"))
	draw_line(Vector2(-43, -43), Vector2(59, -43), Color("#c29157"), 3.0)
	# Door, lit windows and chimney.
	draw_rect(Rect2(-5, -4, 23, 32), Color("#493226"))
	draw_rect(Rect2(-2, -1, 17, 27), Color("#9f7048"))
	draw_rect(Rect2(-31, -31, 14, 13), Color("#f4cb75"))
	draw_rect(Rect2(31, -31, 12, 13), Color("#f4cb75"))
	draw_rect(Rect2(34, -73, 16, 31), Color("#655044"))
	draw_rect(Rect2(32, -77, 20, 7), Color("#3d3029"))
	var smoke_alpha := 0.42 + 0.18 * sin(smoke_phase * 2.0)
	for i in range(3):
		var rise := fposmod(smoke_phase * 17.0 + float(i) * 16.0, 54.0)
		draw_circle(Vector2(43.0 + sin(smoke_phase + float(i)) * 5.0, -82.0 - rise), 5.5 + rise * 0.05, Color(0.70, 0.75, 0.74, smoke_alpha * (1.0 - rise / 70.0)))
	# Workshop sign and black-crown pennant.
	draw_rect(Rect2(-58, -10, 13, 25), Color("#4b3626"))
	draw_rect(Rect2(-56, -8, 9, 18), Color("#e3c27a"))
	draw_line(Vector2(73, -58), Vector2(73, -4), Color("#5a402c"), 3.0)
	draw_colored_polygon(PackedVector2Array([Vector2(75, -55), Vector2(111, -48), Vector2(75, -34)]), Color("#22272c"))
	draw_polyline(PackedVector2Array([Vector2(82, -48), Vector2(87, -53), Vector2(92, -48), Vector2(97, -53), Vector2(102, -48)]), Color("#c7a96d"), 2.0, true)
	# Crates, tools and palm silhouettes.
	for crate_pos in [Vector2(-81, 18), Vector2(72, 48), Vector2(35, 77)]:
		draw_rect(Rect2(crate_pos, Vector2(24, 19)), Color("#79502f"))
		draw_rect(Rect2(crate_pos + Vector2(3, 3), Vector2(18, 13)), Color("#a87946"))
		draw_line(crate_pos + Vector2(3, 4), crate_pos + Vector2(20, 15), Color("#5d402a"), 2.0)
	_draw_palm(Vector2(-101, -82), 0.82)
	_draw_palm(Vector2(104, 77), 0.68)
	# A small path leads from the workshop to the landing.
	for i in range(5):
		draw_rect(Rect2(-10.0 + float(i % 2) * 8.0, 45.0 + float(i) * 11.0, 12, 7), Color("#b59a69"))
	# Tiny wreckage at the shore.
	draw_line(Vector2(-144, 38), Vector2(-113, 61), Color("#59402f"), 5.0)
	draw_line(Vector2(-137, 34), Vector2(-130, 70), Color("#76533a"), 3.0)

func _draw_palm(base: Vector2, scale_value: float) -> void:
	var top := base + Vector2(0, -30.0 * scale_value)
	draw_line(base, top, Color("#70482d"), 5.0 * scale_value)
	for direction in [Vector2(-1.0, -0.25), Vector2(-0.65, -0.78), Vector2(0.0, -1.0), Vector2(0.72, -0.72), Vector2(1.0, -0.18)]:
		var end_point = top + direction * 24.0 * scale_value
		draw_line(top, end_point, Color("#426d3c"), 5.0 * scale_value)
		draw_line(top + direction * 9.0 * scale_value, end_point, Color("#82a34e"), 2.0 * scale_value)

func _draw_dockyard() -> void:
	# Broken quay and old wooden piers, viewed from above.
	draw_colored_polygon(PackedVector2Array([
		Vector2(-210, -78), Vector2(185, -78), Vector2(215, -28), Vector2(170, 70),
		Vector2(-190, 70), Vector2(-220, 12)
	]), Color("#b6a27c"))
	draw_rect(Rect2(-176, -54, 350, 108), Color("#5b4938"))
	draw_rect(Rect2(-168, -47, 337, 93), Color("#92704a"))
	for x in range(-160, 170, 24):
		draw_line(Vector2(x, -45), Vector2(x + 4, 44), Color("#59432f"), 2.0)
		draw_rect(Rect2(x + 2, -42, 2, 5), Color("#d0ae76"))
	# Pier projects north from the quay.
	draw_rect(Rect2(-38, -210, 76, 182), Color("#523e2d"))
	draw_rect(Rect2(-32, -205, 64, 171), Color("#987149"))
	for y in range(-198, -36, 18):
		draw_line(Vector2(-29, y), Vector2(29, y + 1), Color("#62482f"), 2.0)
	for x in [-31.0, 28.0]:
		for y in [-185.0, -115.0, -45.0]:
			draw_rect(Rect2(x, y, 8, 8), Color("#51402f"))
	# Ruined shed and a collapsed crane.
	draw_rect(Rect2(-184, -24, 84, 66), Color("#6b5038"))
	draw_rect(Rect2(-177, -18, 70, 52), Color("#9d7044"))
	draw_colored_polygon(PackedVector2Array([Vector2(-194, -22), Vector2(-145, -62), Vector2(-94, -22)]), Color("#4a3930"))
	draw_line(Vector2(112, -65), Vector2(183, -168), Color("#4b4034"), 8.0)
	draw_line(Vector2(176, -169), Vector2(206, -169), Color("#d1b27a"), 5.0)
	draw_line(Vector2(183, -169), Vector2(183, -111), Color("#4b4034"), 3.0)
	draw_line(Vector2(183, -111), Vector2(171, -97), Color("#4b4034"), 3.0)
	# Half-sunken old hull and cargo.
	draw_colored_polygon(PackedVector2Array([Vector2(70, 106), Vector2(153, 91), Vector2(194, 124), Vector2(126, 151), Vector2(72, 139)]), Color("#46372e"))
	draw_line(Vector2(83, 116), Vector2(170, 124), Color("#96704c"), 5.0)
	for crate_pos in [Vector2(-120, 72), Vector2(-84, 78), Vector2(52, -74)]:
		draw_rect(Rect2(crate_pos, Vector2(25, 22)), Color("#6f4b30"))
		draw_rect(Rect2(crate_pos + Vector2(3, 3), Vector2(19, 15)), Color("#a47a4a"))
	# Rusted mooring posts and black-crown marks.
	for post in [Vector2(-187, -77), Vector2(185, 70), Vector2(-185, 65), Vector2(170, -80)]:
		draw_rect(Rect2(post, Vector2(12, 14)), Color("#3e342b"))
	draw_rect(Rect2(116, -40, 28, 23), Color("#252a2e"))
	draw_polyline(PackedVector2Array([Vector2(120, -28), Vector2(125, -36), Vector2(131, -28), Vector2(137, -36), Vector2(141, -28)]), Color("#c4a66a"), 2.0, true)


func _draw_fortress() -> void:
	# A complete fortified island compound, not a stack of generic piers.
	draw_colored_polygon(PackedVector2Array([
		Vector2(-260, -12), Vector2(-224, -178), Vector2(-88, -245), Vector2(96, -238),
		Vector2(236, -150), Vector2(264, 8), Vector2(220, 184), Vector2(74, 250),
		Vector2(-112, 235), Vector2(-238, 132)
	]), Color("#397e83"))
	draw_colored_polygon(PackedVector2Array([
		Vector2(-238, -12), Vector2(-205, -158), Vector2(-78, -218), Vector2(88, -212),
		Vector2(211, -132), Vector2(238, 8), Vector2(198, 162), Vector2(63, 218),
		Vector2(-99, 206), Vector2(-213, 116)
	]), Color("#b5a17a"))
	# Rocky shore and a dry moat.
	for rock in [Vector2(-208, -90), Vector2(-172, 166), Vector2(189, -164), Vector2(214, 106), Vector2(16, 211), Vector2(-32, -205)]:
		draw_colored_polygon(PackedVector2Array([rock, rock + Vector2(18, -8), rock + Vector2(30, 8), rock + Vector2(12, 20)]), Color("#68706a"))
		draw_line(rock + Vector2(4, 1), rock + Vector2(17, 7), Color("#9da093"), 2.0)
	# Outer curtain wall with layered masonry and crenellations.
	draw_rect(Rect2(-190, -148, 380, 296), Color("#3b3b3a"))
	draw_rect(Rect2(-180, -139, 360, 278), Color("#777b78"))
	draw_rect(Rect2(-163, -121, 326, 242), Color("#a1a095"))
	draw_rect(Rect2(-151, -109, 302, 218), Color("#6a6d68"))
	draw_rect(Rect2(-139, -97, 278, 194), Color("#b49f7a"))
	for x in range(-170, 171, 22):
		draw_rect(Rect2(float(x), -148, 12, 13), Color("#a6a49a"))
		draw_rect(Rect2(float(x), 135, 12, 13), Color("#a6a49a"))
	for y in range(-128, 129, 22):
		draw_rect(Rect2(-190, float(y), 13, 12), Color("#a6a49a"))
		draw_rect(Rect2(177, float(y), 13, 12), Color("#a6a49a"))
	# Stone courses and individual blocks make the wall read as masonry.
	for y in range(-128, 129, 18):
		draw_line(Vector2(-178, y), Vector2(178, y), Color("#4f5351", 0.72), 1.5)
	for x in range(-162, 163, 36):
		draw_line(Vector2(x, -137), Vector2(x - 12, 134), Color("#575b58", 0.55), 1.0)
	# Four round bastions with raised inner platforms and cannon ports.
	for tower_pos in [Vector2(-174, -132), Vector2(174, -132), Vector2(-174, 132), Vector2(174, 132)]:
		draw_circle(tower_pos + Vector2(4, 6), 39.0, Color("#303436", 0.72))
		draw_circle(tower_pos, 38.0, Color("#4e5555"))
		draw_circle(tower_pos, 31.0, Color("#b4aa91"))
		draw_circle(tower_pos, 23.0, Color("#737a76"))
		draw_circle(tower_pos, 11.0, Color("#4b514f"))
		draw_circle(tower_pos, 5.0, Color("#c8b68e"))
		for notch in range(8):
			var angle := TAU * float(notch) / 8.0
			var notch_pos = tower_pos + Vector2.RIGHT.rotated(angle) * 27.0
			draw_rect(Rect2(notch_pos - Vector2(4, 4), Vector2(8, 8)), Color("#d1c4a5"))
	# Central courtyard, paved path and main keep.
	draw_rect(Rect2(-116, -82, 232, 164), Color("#796f5c"))
	for y in range(-70, 72, 18):
		for x in range(-105, 108, 24):
			draw_rect(Rect2(float(x), float(y), 20, 13), Color("#9c927c", 0.55))
			draw_line(Vector2(x + 2, y + 11), Vector2(x + 18, y + 2), Color("#5f625c", 0.35), 1.0)
	draw_rect(Rect2(-52, -55, 104, 112), Color("#3c3632"))
	draw_rect(Rect2(-45, -61, 90, 108), Color("#8f8069"))
	draw_rect(Rect2(-35, -48, 70, 84), Color("#b8a88a"))
	# Keep roof sections, ridge, dormers, and lit windows.
	draw_colored_polygon(PackedVector2Array([Vector2(-54, -62), Vector2(-35, -101), Vector2(0, -112), Vector2(35, -101), Vector2(54, -62)]), Color("#5a3430"))
	draw_colored_polygon(PackedVector2Array([Vector2(-43, -63), Vector2(-28, -91), Vector2(0, -100), Vector2(28, -91), Vector2(43, -63)]), Color("#9a4b3d"))
	draw_line(Vector2(-32, -90), Vector2(32, -90), Color("#d1ae75"), 3.0)
	for window in [Vector2(-27, -29), Vector2(16, -29), Vector2(-27, 17), Vector2(16, 17)]:
		draw_rect(Rect2(window, Vector2(11, 16)), Color("#343537"))
		draw_rect(Rect2(window + Vector2(2, 2), Vector2(7, 11)), Color("#f2cb78"))
	draw_rect(Rect2(-13, 23, 26, 24), Color("#49352a"))
	draw_rect(Rect2(-9, 26, 18, 21), Color("#c19a63"))
	# Gatehouse and bridge on the southern wall.
	draw_rect(Rect2(-44, 105, 88, 43), Color("#4c4b47"))
	draw_rect(Rect2(-36, 111, 72, 29), Color("#a19a88"))
	draw_rect(Rect2(-19, 112, 38, 28), Color("#38342f"))
	draw_rect(Rect2(-14, 115, 28, 25), Color("#6b432f"))
	draw_rect(Rect2(-27, 148, 54, 66), Color("#6b543d"))
	for plank_y in range(154, 207, 10):
		draw_line(Vector2(-25, plank_y), Vector2(25, plank_y), Color("#c49a62"), 2.0)
	# Red-and-black Crown standards and wall-mounted cannon emplacements.
	for banner_pos in [Vector2(-105, -102), Vector2(104, -102), Vector2(-105, 103), Vector2(106, 104)]:
		draw_line(banner_pos, banner_pos + Vector2(0, 34), Color("#49352b"), 3.0)
		draw_colored_polygon(PackedVector2Array([banner_pos, banner_pos + Vector2(28, 5), banner_pos + Vector2(23, 22), banner_pos + Vector2(0, 17)]), Color("#24262b"))
		draw_polyline(PackedVector2Array([banner_pos + Vector2(4, 12), banner_pos + Vector2(9, 4), banner_pos + Vector2(14, 12), banner_pos + Vector2(19, 4), banner_pos + Vector2(24, 12)]), Color("#d4b16d"), 1.8, true)
	for cannon_pos in [Vector2(-72, -137), Vector2(72, -137), Vector2(-72, 137), Vector2(72, 137)]:
		draw_circle(cannon_pos, 8.0, Color("#303338"))
		draw_circle(cannon_pos, 5.0, Color("#b9a078"))
		draw_line(cannon_pos, cannon_pos + Vector2(0, -12 if cannon_pos.y < 0 else 12), Color("#242b30"), 4.0)
	# Small shoreline landing, mooring posts and supply stores.
	draw_rect(Rect2(196, 26, 34, 102), Color("#674a32"))
	draw_rect(Rect2(201, 31, 24, 92), Color("#aa7d4b"))
	for y in range(36, 119, 13):
		draw_line(Vector2(203, y), Vector2(223, y), Color("#5e442f"), 1.5)
	for crate_pos in [Vector2(-126, 159), Vector2(116, -165), Vector2(126, 159)]:
		draw_rect(Rect2(crate_pos, Vector2(22, 18)), Color("#765033"))
		draw_rect(Rect2(crate_pos + Vector2(3, 3), Vector2(16, 12)), Color("#bd9258"))

func _draw_trading_harbor() -> void:
	_draw_dockyard()
	# Busy merchant quay: warehouse roofs, striped market awnings and cargo stacks.
	draw_rect(Rect2(-208, -102, 82, 68), Color("#43382f"))
	draw_rect(Rect2(-201, -109, 68, 58), Color("#a98a61"))
	draw_colored_polygon(PackedVector2Array([Vector2(-215, -108), Vector2(-169, -150), Vector2(-119, -108)]), Color("#754b3b"))
	draw_rect(Rect2(108, 67, 88, 54), Color("#544033"))
	draw_rect(Rect2(115, 73, 75, 43), Color("#c0a178"))
	draw_colored_polygon(PackedVector2Array([Vector2(103, 73), Vector2(151, 34), Vector2(199, 73)]), Color("#49616a"))
	for awning_x in [-96.0, -55.0, 54.0]:
		draw_rect(Rect2(awning_x, -30, 35, 24), Color("#e2c28a"))
		for stripe in range(3):
			draw_rect(Rect2(awning_x + float(stripe) * 11.0, -30, 6, 24), Color("#8b4d3e"))
	for cargo in [Vector2(-105, 68), Vector2(-72, 70), Vector2(38, 82), Vector2(74, 86)]:
		draw_rect(Rect2(cargo, Vector2(21, 18)), Color("#69492f"))
		draw_rect(Rect2(cargo + Vector2(3, 3), Vector2(15, 12)), Color("#c08e50"))
		draw_line(cargo + Vector2(4, 4), cargo + Vector2(16, 14), Color("#68442b"), 1.5)
	draw_line(Vector2(196, -72), Vector2(222, -154), Color("#4b4236"), 7.0)
	draw_line(Vector2(222, -154), Vector2(245, -154), Color("#bfa16d"), 4.0)
	draw_line(Vector2(233, -154), Vector2(233, -103), Color("#4b4236"), 2.0)

func _draw_warehouse_port() -> void:
	_draw_dockyard()
	# Two long storehouses with separate roof ridges and loading doors.
	for building in [Rect2(-205, -145, 112, 62), Rect2(88, 71, 112, 62)]:
		draw_rect(building.grow(5.0), Color("#44372f"))
		draw_rect(building, Color("#a47a4d"))
		draw_colored_polygon(PackedVector2Array([
			building.position + Vector2(-5, 0), building.position + Vector2(building.size.x * 0.5, -34),
			building.position + Vector2(building.size.x + 5, 0)
		]), Color("#4e4140"))
		for door_index in range(3):
			var door_pos = building.position + Vector2(12.0 + float(door_index) * 31.0, 28.0)
			draw_rect(Rect2(door_pos, Vector2(17, 28)), Color("#45342b"))
			draw_line(door_pos + Vector2(3, 4), door_pos + Vector2(14, 24), Color("#a98151"), 1.5)
	for barrel_pos in [Vector2(-69, -83), Vector2(-43, -81), Vector2(43, 116), Vector2(67, 116)]:
		draw_circle(barrel_pos, 9.0, Color("#6a4b35"))
		draw_arc(barrel_pos, 8.0, 0.0, TAU, 24, Color("#c29a64"), 2.0)

func _draw_research_station() -> void:
	# Scientific outpost with a central observatory, antenna mast and instrument pads.
	draw_circle(Vector2(0, 0), 176.0, Color("#b8a47c"))
	draw_circle(Vector2(0, 0), 157.0, Color("#555d5c"))
	draw_circle(Vector2(0, 0), 143.0, Color("#9b9b88"))
	for angle_index in range(12):
		var angle := TAU * float(angle_index) / 12.0
		var point := Vector2.RIGHT.rotated(angle) * 151.0
		draw_rect(Rect2(point - Vector2(7, 7), Vector2(14, 14)), Color("#555b5b"))
	draw_rect(Rect2(-76, -64, 152, 128), Color("#5a5042"))
	draw_rect(Rect2(-66, -55, 132, 110), Color("#a18b6a"))
	draw_colored_polygon(PackedVector2Array([Vector2(-84, -57), Vector2(0, -110), Vector2(84, -57)]), Color("#3c4b55"))
	draw_colored_polygon(PackedVector2Array([Vector2(-69, -59), Vector2(0, -99), Vector2(69, -59)]), Color("#637b80"))
	draw_circle(Vector2(0, 2), 34.0, Color("#293c46"))
	draw_circle(Vector2(0, 2), 25.0, Color("#64c4cc"))
	draw_circle(Vector2(0, 2), 13.0, Color("#d7f6dc"))
	for instrument in [Vector2(-119, -5), Vector2(119, -5), Vector2(-90, 104), Vector2(90, 104)]:
		draw_circle(instrument, 18.0, Color("#39484f"))
		draw_circle(instrument, 12.0, Color("#c4b28c"))
		draw_line(instrument, instrument + Vector2(0, -27), Color("#4a4a43"), 3.0)
	draw_line(Vector2(0, -171), Vector2(0, -111), Color("#454a4d"), 5.0)
	draw_line(Vector2(-25, -153), Vector2(25, -153), Color("#7f8b8c"), 3.0)
	draw_circle(Vector2(0, -177), 8.0, Color("#80e5ef"))

func _draw_energy_harbor() -> void:
	_draw_dockyard()
	# Restricted industrial yard with a fenced reactor shed and heavy cable runs.
	draw_rect(Rect2(-100, -112, 176, 146), Color("#34383b"))
	draw_rect(Rect2(-90, -103, 156, 128), Color("#697377"))
	draw_rect(Rect2(-78, -91, 132, 104), Color("#303b40"))
	draw_colored_polygon(PackedVector2Array([Vector2(-98, -91), Vector2(-12, -142), Vector2(86, -91)]), Color("#4a3534"))
	draw_colored_polygon(PackedVector2Array([Vector2(-79, -94), Vector2(-12, -132), Vector2(68, -94)]), Color("#80604e"))
	draw_circle(Vector2(-12, -38), 30.0, Color("#172d36"))
	draw_circle(Vector2(-12, -38), 22.0, Color("#1b7890"))
	draw_circle(Vector2(-12, -38), 13.0, Color("#63dff0"))
	for cable_end in [Vector2(-160, -30), Vector2(153, -27), Vector2(-136, 128), Vector2(140, 125)]:
		draw_line(Vector2(-12, -38), cable_end, Color("#252d30"), 8.0)
		draw_line(Vector2(-12, -38), cable_end, Color("#a27b4d"), 2.0)
		draw_circle(cable_end, 11.0, Color("#39464a"))
		draw_circle(cable_end, 5.0, Color("#f3b75a"))

func _draw_energy_platform() -> void:
	# A floating steel energy platform with a luminous central reactor.
	draw_colored_polygon(PackedVector2Array([
		Vector2(-212, -154), Vector2(-132, -218), Vector2(132, -218), Vector2(212, -154),
		Vector2(212, 154), Vector2(132, 218), Vector2(-132, 218), Vector2(-212, 154)
	]), Color("#263941"))
	draw_colored_polygon(PackedVector2Array([
		Vector2(-196, -142), Vector2(-124, -200), Vector2(124, -200), Vector2(196, -142),
		Vector2(196, 142), Vector2(124, 200), Vector2(-124, 200), Vector2(-196, 142)
	]), Color("#6a7474"))
	for x in range(-176, 177, 24):
		draw_line(Vector2(float(x), -138), Vector2(float(x), 138), Color("#3f4c50"), 2.0)
	for y in range(-168, 169, 24):
		draw_line(Vector2(-186, float(y)), Vector2(186, float(y)), Color("#8d9690", 0.45), 1.0)
	draw_rect(Rect2(-70, -108, 140, 216), Color("#303a3d"))
	draw_rect(Rect2(-59, -96, 118, 192), Color("#9b8d6b"))
	draw_circle(Vector2(0, 0), 76.0 + sin(smoke_phase * 2.0) * 3.0, Color(0.21, 0.86, 0.94, 0.12))
	draw_arc(Vector2.ZERO, 76.0, 0.0, TAU, 72, Color("#55d7e7"), 7.0, true)
	draw_circle(Vector2.ZERO, 56.0, Color("#1b333e"))
	draw_circle(Vector2.ZERO, 43.0, Color("#1d758b"))
	draw_circle(Vector2.ZERO, 27.0, Color("#8ef3e6"))
	draw_circle(Vector2.ZERO, 13.0, Color("#e0fff0"))
	for arm in range(8):
		var angle := TAU * float(arm) / 8.0
		var direction := Vector2.RIGHT.rotated(angle)
		var anchor := direction * 120.0
		draw_line(direction * 74.0, anchor, Color("#283438"), 12.0)
		draw_line(direction * 74.0, anchor, Color("#c0a16e"), 3.0)
		draw_circle(anchor, 13.0, Color("#3e4c4f"))
		draw_circle(anchor, 6.0, Color("#ffb950"))
	for warning_pos in [Vector2(-178, -180), Vector2(178, -180), Vector2(-178, 180), Vector2(178, 180)]:
		draw_circle(warning_pos, 10.0, Color("#d34d3d"))
		draw_circle(warning_pos, 5.0, Color("#ffe08c"))
