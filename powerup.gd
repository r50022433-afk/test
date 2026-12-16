extends Area2D

signal collected(powerup_type: String, position: Vector2)
signal pickup_requested(powerup_id: int)

const SeaEffectScript = preload("res://sea_effect.gd")
const ICONS: Dictionary = {
	"wind": preload("res://textures/powerup_wind.png"),
	"magnet": preload("res://textures/powerup_magnet.png"),
	"lucky": preload("res://textures/powerup_lucky.png"),
	"double_cannon": preload("res://textures/powerup_double_cannon.png"),
	"triple_cannon": preload("res://textures/powerup_triple_cannon.png"),
	"big_shells": preload("res://textures/powerup_big_shells.png"),
	"double_coins": preload("res://textures/powerup_double_coins.png"),
	"invincibility": preload("res://textures/powerup_invincibility.png"),
	"powerful_core": preload("res://textures/powerup_powerful_core.png"),
	"protective_hull": preload("res://textures/powerup_protective_hull.png"),
	"rapid_reload": preload("res://textures/powerup_rapid_reload.png"),
	"ricochet_core": preload("res://textures/powerup_ricochet_core.png"),
	"regeneration": preload("res://textures/powerup_regeneration.png"),
	"anti_anchor": preload("res://textures/anti_anchor.png"),
	"anti_headwind": preload("res://textures/anti_headwind.png"),
	"anti_fog": preload("res://textures/anti_fog.png"),
	"anti_reload_curse": preload("res://textures/anti_reload_curse.png")
}

var powerup_type := "wind"
var bob := 0.0
var pulse := 0.0
var was_collected := false
var network_id := 0
var network_replica := false
var draw_refresh_timer := 0.0

func _ready() -> void:
	collision_layer = 16
	collision_mask = 1
	monitoring = true
	monitorable = false
	bob = randf() * TAU
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 23.0
	shape.shape = circle
	add_child(shape)
	body_entered.connect(_on_body_entered)
	add_to_group("powerups")

func _process(delta: float) -> void:
	bob += delta * 2.8
	pulse += delta * 3.5
	draw_refresh_timer += delta
	var draw_interval := 1.0 / 20.0 if OS.has_feature("mobile") else 1.0 / 60.0
	if draw_refresh_timer >= draw_interval:
		draw_refresh_timer = 0.0
		queue_redraw()

func _glow_color() -> Color:
	var is_anti := powerup_type.begins_with("anti_")
	var is_rare := powerup_type in ["double_cannon", "triple_cannon", "big_shells", "ricochet_core", "invincibility"]
	if is_anti:
		return Color(0.88, 0.28, 0.28, 1.0)
	if powerup_type == "powerful_core":
		return Color(1.0, 0.46, 0.14, 1.0)
	if powerup_type == "regeneration":
		return Color(0.38, 0.92, 0.62, 1.0)
	if is_rare:
		return Color(0.42, 0.88, 1.0, 1.0)
	return Color(1.0, 0.84, 0.36, 1.0)

func _on_body_entered(body: Node2D) -> void:
	if was_collected or not body.is_in_group("player"):
		return
	if body.get("network_remote") == true:
		return
	if powerup_type == "double_cannon" and body.get("can_collect_double_cannon") != true:
		return
	if powerup_type == "triple_cannon" and body.get("can_collect_triple_cannon") != true:
		return
	if powerup_type == "big_shells" and body.get("can_collect_big_shells") != true:
		return
	if powerup_type == "ricochet_core" and body.get("can_collect_ricochet_core") != true:
		return
	was_collected = true
	if get_parent():
		var burst := SeaEffectScript.new()
		burst.effect_type = "powerup_burst"
		burst.effect_color = _glow_color()
		burst.position = global_position
		get_parent().add_child(burst)
	if network_replica:
		pickup_requested.emit(network_id)
	else:
		collected.emit(powerup_type, global_position)
	queue_free()

func _draw() -> void:
	var y := sin(bob) * 4.0
	var p_norm := 0.5 + 0.5 * sin(pulse)
	var base_col := _glow_color()
	# Water ripple ring
	var rip := 26.0 + fposmod(bob * 4.2, 12.0)
	draw_arc(Vector2(0, 6), rip, 0.0, TAU, 32, Color(0.75, 0.94, 1.0, 0.22 * (1.0 - (rip - 26.0) / 12.0)), 1.5, true)
	# Soft aura + rotating orbital arcs
	draw_circle(Vector2(0, y), 34.0, Color(base_col.r, base_col.g, base_col.b, 0.16 + p_norm * 0.12))
	draw_arc(Vector2(0, y), 34.0, pulse * 0.4, pulse * 0.4 + 1.8, 24, Color(base_col.r, base_col.g, base_col.b, 0.58), 2.2, true)
	draw_arc(Vector2(0, y), 34.0, pulse * 0.4 + PI, pulse * 0.4 + PI + 1.8, 24, Color(base_col.r, base_col.g, base_col.b, 0.58), 2.2, true)
	# Hand-painted medallion icon with soft water drop-shadow
	var icon: Texture2D = ICONS.get(powerup_type, ICONS["wind"])
	draw_texture_rect(icon, Rect2(-29 + 3, -29 + y + 5, 58, 58), false, Color(0.01, 0.04, 0.08, 0.36))
	draw_texture_rect(icon, Rect2(-29, -29 + y, 58, 58), false)
