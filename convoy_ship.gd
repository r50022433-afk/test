extends CharacterBody2D

signal arrived
signal destroyed

const SHIP_TEXTURES := [
    preload("res://textures/ships/merchant_courier.png"),
    preload("res://textures/ships/merchant_bark.png"),
    preload("res://textures/ships/merchant_galleon.png"),
    preload("res://textures/ships/merchant_armored.png"),
    preload("res://textures/ships/merchant_frigate.png")
]
const CannonballScript = preload("res://cannonball.gd")

var hp := 520.0
var max_hp := 520.0
var travel_speed := 26.0
var bob_phase := 0.0
var lane_index := 0
var ship_role := "ТОРГОВЫЙ КОРАБЛЬ"
var damage_reduction := 0.25
var fire_cooldown := 0.0
var _redraw_timer := 0.0
var network_replica := false
var finished := false
var destination_x := 2700.0
var hit_flash := 0.0
var ship_variant_index := 0

func setup(lane: int) -> void:
    lane_index = lane
    ship_variant_index = lane % SHIP_TEXTURES.size()
    match lane_index:
        0:
            ship_role = "БЫСТРЫЙ КУРЬЕР"
            hp = 440.0
            travel_speed = 38.0
            damage_reduction = 0.15
        1:
            ship_role = "ТОРГОВЫЙ БАРКАС"
            hp = 520.0
            travel_speed = 33.0
            damage_reduction = 0.25
        _:
            ship_role = "ГРУЗОВОЙ ГАЛЕОН"
            hp = 640.0
            travel_speed = 30.0
            damage_reduction = 0.35
    max_hp = hp
    global_position = Vector2(220.0, 620.0 + float(lane) * 190.0)

func _ready() -> void:
    collision_layer = 1
    collision_mask = 0
    add_to_group("convoy_ships")
    var shape := CollisionShape2D.new()
    var circle := CircleShape2D.new()
    circle.radius = 42.0
    shape.shape = circle
    add_child(shape)

func _physics_process(delta: float) -> void:
    bob_phase += delta * 2.0
    if not network_replica and not finished:
        global_position.x += travel_speed * delta
        if hp < max_hp:
            hp = minf(max_hp, hp + 2.0 * delta)
        fire_cooldown = maxf(0.0, fire_cooldown - delta)
        if fire_cooldown <= 0.0:
            _try_defensive_fire()
        hit_flash = maxf(0.0, hit_flash - delta)
        if global_position.x >= destination_x and not finished:
            finished = true
            visible = false
            collision_layer = 0
            arrived.emit()
            return
    _redraw_timer += delta
    if _redraw_timer >= 0.065:
        _redraw_timer = 0.0
        queue_redraw()

func _try_defensive_fire() -> void:
    if not get_parent():
        return
    var nearest: Node2D = null
    var nearest_dist := 340.0
    for enemy in get_tree().get_nodes_in_group("enemy_ships"):
        if not is_instance_valid(enemy):
            continue
        var d := global_position.distance_to(enemy.global_position)
        if d < nearest_dist:
            nearest_dist = d
            nearest = enemy
    if nearest == null:
        return
    fire_cooldown = 2.4
    var shot := CannonballScript.new()
    shot.position = global_position + (nearest.global_position - global_position).normalized() * 34.0
    shot.direction = (nearest.global_position - global_position).normalized()
    shot.speed = 500.0
    shot.lifetime = 0.9
    shot.damage_multiplier = 0.85
    shot.shell_color = Color("#ffd56b")
    get_parent().add_child(shot)

func take_damage(amount: float) -> void:
    if network_replica or finished:
        return
    hp = maxf(0.0, hp - amount * (1.0 - damage_reduction))
    hit_flash = 0.22
    if hp <= 0.0:
        finished = true
        visible = false
        collision_layer = 0
        destroyed.emit()
    else:
        queue_redraw()

func repair(amount: float) -> void:
    if finished:
        return
    hp = minf(max_hp, hp + maxf(0.0, amount))
    queue_redraw()

func apply_network_state(world_position: Vector2, current_hp: float, is_finished: bool) -> void:
    network_replica = true
    global_position = global_position.lerp(world_position, 0.45)
    hp = clampf(current_hp, 0.0, max_hp)
    finished = is_finished
    visible = not finished
    collision_layer = 0 if finished else 1
    queue_redraw()

func _draw() -> void:
    var y := sin(bob_phase) * 2.5
    draw_set_transform(Vector2(0.0, y), PI * 0.5, Vector2.ONE)
    var tex: Texture2D = SHIP_TEXTURES[clampi(ship_variant_index, 0, SHIP_TEXTURES.size() - 1)]
    var tint := Color(1.6, 0.75, 0.75, 1.0) if hit_flash > 0.0 else (Color(0.85, 0.85, 0.85, 1.0) if hp < max_hp * 0.4 else Color.WHITE)
    draw_texture_rect(tex, Rect2(-52.0, -64.0, 104.0, 128.0), false, tint)
    draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
    var bar_width := 86.0
    draw_rect(Rect2(-bar_width * 0.5, -68.0, bar_width, 7.0), Color("#321d1b"))
    draw_rect(Rect2(-bar_width * 0.5, -68.0, bar_width * clampf(hp / max_hp, 0.0, 1.0), 7.0), Color("#78d69a"))
    draw_string(ThemeDB.fallback_font, Vector2(-72.0, 66.0), ship_role, HORIZONTAL_ALIGNMENT_CENTER, 144.0, 11, Color("#fff0c7"))
