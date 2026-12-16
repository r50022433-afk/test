extends Area2D

signal defeated
signal phase_changed(phase: int)
signal player_hit(amount: float)

const EnemyCannonballScript = preload("res://enemy_cannonball.gd")
const SeaEffectScript = preload("res://sea_effect.gd")
const SeaMineScript = preload("res://sea_mine.gd")
const BOSS_TEXTURE: Texture2D = preload("res://textures/ships/boss_iron_dreadnought.png")

var hp := 12000.0
var max_hp := 12000.0
var attack_damage := 45.0
var boss_speed := 35.0
var phase := 1
var previous_phase := 1
var player_ref: Node2D
var visual_time := 0.0
var attack_timer := 2.8
var warning_timer := 0.0
var warning_positions: Array[Vector2] = []
var warning_radius := 86.0
var warning_kind := ""
var warning_pulse := 0.0
var shield_remaining := 0.0
var ram_remaining := 0.0
var ram_direction := Vector2.ZERO
var ram_impact_pending := false
var hit_flash := 0.0
var intro_remaining := 1.6
var defeat_remaining := 0.0
var defeated_sent := false
var mobile_accumulator := 0.0

func setup(target: Node2D) -> void:
    player_ref = target
    hp = 12000.0
    max_hp = 12000.0
    attack_timer = 2.8

func _ready() -> void:
    collision_layer = 2
    collision_mask = 4
    add_to_group("enemy_ships")
    var shape := CollisionShape2D.new()
    var circle := CircleShape2D.new()
    circle.radius = 118.0
    shape.shape = circle
    add_child(shape)

func _process(delta: float) -> void:
    if OS.has_feature("mobile"):
        mobile_accumulator += delta
        if mobile_accumulator < 1.0 / 30.0:
            return
        delta = mobile_accumulator
        mobile_accumulator = 0.0
    visual_time += delta
    hit_flash = maxf(0.0, hit_flash - delta)
    shield_remaining = maxf(0.0, shield_remaining - delta)
    warning_pulse += delta * 7.0

    if defeat_remaining > 0.0:
        defeat_remaining -= delta
        modulate.a = clampf(defeat_remaining / 2.0, 0.0, 1.0)
        scale = Vector2.ONE * (0.82 + 0.18 * clampf(defeat_remaining / 2.0, 0.0, 1.0))
        queue_redraw()
        if defeat_remaining <= 0.0 and not defeated_sent:
            defeated_sent = true
            defeated.emit()
            queue_free()
        return
    if intro_remaining > 0.0:
        intro_remaining = maxf(0.0, intro_remaining - delta)
        var intro_ratio := 1.0 - intro_remaining / 1.6
        scale = Vector2.ONE * (0.45 + 0.55 * intro_ratio)
        modulate.a = clampf(intro_ratio * 1.3, 0.0, 1.0)
        queue_redraw()
        return
    scale = Vector2.ONE
    modulate.a = 1.0
    if not is_instance_valid(player_ref):
        return

    var hp_ratio := hp / maxf(1.0, max_hp)
    phase = 1 if hp_ratio > 0.65 else (2 if hp_ratio > 0.30 else 3)
    if phase != previous_phase:
        previous_phase = phase
        phase_changed.emit(phase)
        hit_flash = 0.55
        attack_timer = 0.8
        _spawn_effect(global_position, "explosion", Color("#eea34b"), 2.1)

    if ram_remaining > 0.0:
        global_position += ram_direction * 250.0 * delta
        ram_remaining = maxf(0.0, ram_remaining - delta)
        if ram_remaining <= 0.0 and ram_impact_pending:
            ram_impact_pending = false
            if is_instance_valid(player_ref) and player_ref.global_position.distance_to(global_position) <= 145.0:
                _hit_player(attack_damage)
            _spawn_effect(global_position, "splash", Color("#e6c18b"), 1.7)
    elif warning_timer <= 0.0:
        var follow_point := player_ref.global_position + Vector2(260.0, -28.0 + sin(visual_time * 0.75) * 30.0)
        follow_point.x = clampf(follow_point.x, 230.0, 2650.0)
        follow_point.y = clampf(follow_point.y, 200.0, 1420.0)
        global_position = global_position.move_toward(follow_point, (boss_speed + float(phase - 1) * 8.0) * delta)

    if warning_timer > 0.0:
        warning_timer -= delta
        if warning_timer <= 0.0:
            _resolve_attack()
    else:
        attack_timer -= delta
        if attack_timer <= 0.0:
            _begin_attack()
    queue_redraw()

func take_hit(damage: float) -> void:
    if defeat_remaining > 0.0 or intro_remaining > 0.0 or damage <= 0.0:
        return
    var actual_damage := damage * (0.28 if shield_remaining > 0.0 else 1.0)
    hp = maxf(0.0, hp - actual_damage)
    hit_flash = 0.16
    if hp <= 0.0:
        _begin_defeat()
    queue_redraw()

func _begin_defeat() -> void:
    if defeat_remaining > 0.0:
        return
    defeat_remaining = 2.0
    warning_timer = 0.0
    warning_positions.clear()
    collision_layer = 0
    collision_mask = 0
    _spawn_effect(global_position, "explosion", Color("#f3b35c"), 3.0)

func _begin_attack() -> void:
    if not is_instance_valid(player_ref):
        return
    var options: Array[String] = []
    if phase == 1:
        options = ["triple_broadside", "circular_volley", "heavy_shell", "shield"]
    elif phase == 2:
        options = ["electric", "fire_rain", "mines", "spinning", "ram"]
    else:
        options = ["triple_broadside", "circular_volley", "heavy_shell", "electric", "fire_rain", "mines", "spinning", "ram", "last_volley"]
    warning_kind = options[randi_range(0, options.size() - 1)]
    warning_positions.clear()
    var target := player_ref.global_position
    warning_radius = 92.0
    match warning_kind:
        "heavy_shell":
            warning_positions.append(target)
            warning_radius = 132.0
        "electric":
            warning_positions = [target + Vector2(-82.0, -30.0), target + Vector2(82.0, 30.0), target]
            warning_radius = 72.0
        "fire_rain":
            warning_positions = [target + Vector2(-115.0, -56.0), target + Vector2(96.0, -32.0), target + Vector2(12.0, 96.0)]
            warning_radius = 76.0
        "mines":
            warning_positions = [target + Vector2(-118.0, 0.0), target + Vector2(118.0, 0.0), target + Vector2(0.0, 112.0)]
            warning_radius = 64.0
        "ram":
            warning_positions.append(global_position)
            warning_radius = 126.0
        "last_volley":
            warning_positions = [target + Vector2(-150.0, -48.0), target + Vector2(150.0, -48.0), target + Vector2(0.0, 122.0), target]
            warning_radius = 72.0
        _:
            warning_positions.append(global_position)
            warning_radius = 112.0
    warning_timer = 1.05 if phase == 1 else (0.82 if phase == 2 else 0.62)
    attack_timer = 99.0
    _spawn_effect(target, "splash", Color("#f4d36f"), 1.15)

func _resolve_attack() -> void:
    var player_position := player_ref.global_position if is_instance_valid(player_ref) else Vector2.ZERO
    match warning_kind:
        "triple_broadside":
            var forward := (player_position - global_position).normalized()
            for volley in range(3):
                for side in [-1.0, 0.0, 1.0]:
                    var direction := forward.rotated(side * 0.18 + float(volley - 1) * 0.055)
                    _spawn_projectile(direction, 9.0, 375.0)
        "circular_volley":
            _fire_radial_volley(12 if phase < 3 else 18, 8.0 if phase < 3 else 10.0)
        "heavy_shell":
            if not warning_positions.is_empty():
                var heavy_direction := (warning_positions[0] - global_position).normalized()
                _spawn_projectile(heavy_direction, attack_damage, 255.0, 2.25)
                _spawn_effect(warning_positions[0], "splash", Color("#f17b43"), 1.65)
        "shield":
            shield_remaining = 3.2
            _spawn_effect(global_position, "powerup_burst", Color("#84dce8"), 2.0)
        "electric":
            _damage_warning_zones(18.0, 0.0)
            for zone in warning_positions:
                _spawn_effect(zone, "lightning", Color("#75d9ff"), 1.2)
        "fire_rain":
            _damage_warning_zones(15.0, 0.0)
            for zone in warning_positions:
                _spawn_effect(zone, "explosion", Color("#ff8b42"), 1.25)
        "mines":
            for zone in warning_positions:
                var mine: Area2D = SeaMineScript.new()
                mine.damage = 22.0
                mine.blast_radius = 92.0
                mine.lifetime = 12.0
                mine.arm_time = 0.8
                mine.global_position = zone
                get_parent().add_child(mine)
                _spawn_effect(zone, "splash", Color("#d2d5dc"), 1.5)
        "spinning":
            _fire_radial_volley(16 if phase == 2 else 22, 7.0)
        "ram":
            if is_instance_valid(player_ref):
                ram_direction = (player_ref.global_position - global_position).normalized()
                ram_remaining = 1.15
                ram_impact_pending = true
        "last_volley":
            _fire_radial_volley(22, 9.0)
            _damage_warning_zones(22.0, 0.0)
            for zone in warning_positions:
                _spawn_effect(zone, "explosion", Color("#ff7851"), 1.4)
    warning_positions.clear()
    var base_delay := 3.8 if phase == 1 else (2.75 if phase == 2 else 1.7)
    attack_timer = base_delay + randf_range(-0.25, 0.35)
    if phase == 3 and warning_kind == "last_volley":
        attack_timer = 1.1

func _damage_warning_zones(amount: float, extra_radius: float) -> void:
    if not is_instance_valid(player_ref):
        return
    for zone in warning_positions:
        if player_ref.global_position.distance_to(zone) <= warning_radius + extra_radius:
            _hit_player(amount)

func _fire_radial_volley(count: int, shot_damage: float) -> void:
    for index in range(count):
        var angle := TAU * float(index) / float(count) + visual_time * 0.10
        _spawn_projectile(Vector2.RIGHT.rotated(angle), shot_damage, 320.0 + float(phase) * 22.0)

func _spawn_projectile(direction: Vector2, damage: float, shot_speed: float, size_scale: float = 1.0) -> void:
    if get_parent() == null:
        return
    var shot = EnemyCannonballScript.new()
    shot.global_position = global_position + direction.normalized() * 116.0
    shot.direction = direction.normalized()
    shot.damage = damage
    shot.speed = shot_speed
    shot.size_multiplier = clampf(size_scale, 1.0, 3.0)
    shot.shell_color = Color("#d7a34f") if phase == 1 else (Color("#54d9f0") if phase == 2 else Color("#f06b55"))
    shot.z_index = 9
    get_parent().add_child(shot)

func _hit_player(amount: float) -> void:
    if not is_instance_valid(player_ref):
        return
    player_ref.call("take_damage", amount)
    player_hit.emit(amount)

func _spawn_effect(pos: Vector2, effect: String, color: Color, scale_value: float) -> void:
    if get_parent() == null:
        return
    var fx = SeaEffectScript.new()
    fx.effect_type = effect
    fx.effect_color = color
    fx.effect_scale = scale_value
    fx.global_position = pos
    fx.z_index = 12
    get_parent().add_child(fx)

func _draw() -> void:
    var bob := sin(visual_time * 1.8) * 2.0
    var texture_rect := Rect2(-214.0, -214.0 + bob, 428.0, 428.0)
    # Layered wake and soft cast shadow make the large hull sit naturally on the sea.
    draw_arc(Vector2(0.0, 8.0), 205.0 + sin(visual_time * 2.0) * 5.0, 0.0, TAU, 80, Color(0.52, 0.82, 0.88, 0.20), 5.0, true)
    draw_arc(Vector2(0.0, 10.0), 188.0, 0.0, TAU, 72, Color(0.82, 0.93, 0.95, 0.12), 2.0, true)
    draw_texture_rect(BOSS_TEXTURE, Rect2(texture_rect.position + Vector2(9.0, 13.0), texture_rect.size), false, Color(0.01, 0.025, 0.04, 0.48))
    var hull_tint := Color(1.0, 0.72, 0.62, 1.0) if hit_flash > 0.0 else Color.WHITE
    if phase == 2:
        hull_tint = Color(0.82, 0.96, 1.0, 1.0) if hit_flash <= 0.0 else hull_tint
    elif phase == 3:
        hull_tint = Color(1.0, 0.76, 0.68, 1.0) if hit_flash <= 0.0 else hull_tint
    draw_texture_rect(BOSS_TEXTURE, texture_rect, false, hull_tint)

    # Black Crown insignia and illuminated reactor vents are readable at gameplay scale.
    draw_circle(Vector2(0.0, -8.0 + bob), 20.0, Color("#151c22", 0.92))
    draw_circle(Vector2(0.0, -8.0 + bob), 14.0, Color("#796044", 0.96))
    draw_colored_polygon(PackedVector2Array([
        Vector2(-12.0, -4.0 + bob), Vector2(-10.0, -17.0 + bob), Vector2(-4.0, -8.0 + bob),
        Vector2(0.0, -20.0 + bob), Vector2(4.0, -8.0 + bob), Vector2(10.0, -17.0 + bob), Vector2(12.0, -4.0 + bob)
    ]), Color("#e0bd76"))
    var reactor_color := Color("#d8a35a") if phase == 1 else (Color("#5adcf0") if phase == 2 else Color("#ff6347"))
    for reactor_pos in [Vector2(-52.0, -80.0), Vector2(52.0, -80.0), Vector2(-52.0, 70.0), Vector2(52.0, 70.0)]:
        var reactor_glow := 0.55 + 0.25 * sin(visual_time * 5.0 + reactor_pos.x)
        draw_circle(reactor_pos + Vector2(0.0, bob), 12.0, Color(reactor_color.r, reactor_color.g, reactor_color.b, 0.14 * reactor_glow))
        draw_circle(reactor_pos + Vector2(0.0, bob), 5.0, Color(reactor_color.r, reactor_color.g, reactor_color.b, 0.82 * reactor_glow))
        draw_circle(reactor_pos + Vector2(0.0, bob), 2.0, Color(1.0, 0.95, 0.82, 0.95))

    # Phase three: cracked armor, exposed hot machinery and persistent damage glow.
    if phase == 3:
        var crack_color := Color("#ff9b68")
        draw_polyline(PackedVector2Array([Vector2(-100, -100 + bob), Vector2(-72, -74 + bob), Vector2(-84, -45 + bob), Vector2(-52, -20 + bob)]), crack_color, 3.2, true)
        draw_polyline(PackedVector2Array([Vector2(96, 26 + bob), Vector2(68, 48 + bob), Vector2(78, 82 + bob), Vector2(43, 111 + bob)]), crack_color, 3.2, true)
        draw_polyline(PackedVector2Array([Vector2(-40, 118 + bob), Vector2(-18, 96 + bob), Vector2(9, 124 + bob), Vector2(32, 104 + bob)]), Color("#d76b4e"), 2.4, true)
        for spark_index in range(5):
            var spark_angle := visual_time * 1.7 + float(spark_index) * TAU / 5.0
            var spark_pos := Vector2(cos(spark_angle) * 98.0, sin(spark_angle * 1.2) * 118.0 + bob)
            draw_circle(spark_pos, 3.0 + 1.5 * sin(visual_time * 8.0 + float(spark_index)), Color("#ff724a", 0.82))

    if shield_remaining > 0.0:
        var shield_alpha := 0.22 + 0.08 * sin(visual_time * 8.0)
        draw_arc(Vector2.ZERO, 218.0, 0.0, TAU, 80, Color(0.42, 0.86, 0.98, shield_alpha), 8.0, true)
        draw_arc(Vector2.ZERO, 204.0, 0.0, TAU, 80, Color(0.76, 0.94, 1.0, shield_alpha * 0.8), 2.5, true)

    # Attack markers stay visible before every dangerous attack resolves.
    if warning_timer > 0.0:
        var pulse := 0.75 + 0.25 * sin(warning_pulse)
        for pos in warning_positions:
            var local_pos := pos - global_position
            var warning_color := Color("#f2c75c") if phase == 1 else (Color("#63dcf1") if phase == 2 else Color("#ff765d"))
            draw_circle(local_pos, warning_radius, Color(warning_color.r, warning_color.g, warning_color.b, 0.10 * pulse))
            draw_arc(local_pos, warning_radius, 0.0, TAU, 48, Color(warning_color.r, warning_color.g, warning_color.b, 0.92 * pulse), 4.0, true)
            draw_arc(local_pos, warning_radius + 11.0, 0.0, TAU, 48, Color(warning_color.r, warning_color.g, warning_color.b, 0.45 * pulse), 2.0, true)
