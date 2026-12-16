extends Area2D

var boss_ref: Node2D
var tentacle_index := -1

func _ready() -> void:
    collision_layer = 2
    collision_mask = 0
    add_to_group("kraken_tentacles")
    var hit_shape := CollisionShape2D.new()
    var circle := CircleShape2D.new()
    circle.radius = 27.0
    hit_shape.shape = circle
    add_child(hit_shape)

func take_hit(damage: float) -> void:
    if is_instance_valid(boss_ref) and boss_ref.has_method("take_tentacle_hit"):
        boss_ref.call("take_tentacle_hit", tentacle_index, damage)
