extends Node2D

var marker_text := ""
var pulse_time := 0.0

func _ready() -> void:
    z_index = 14
    set_process(true)
    var label := Label.new()
    label.text = marker_text
    label.position = Vector2(-145.0, -82.0)
    label.size = Vector2(290.0, 30.0)
    label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    label.add_theme_font_size_override("font_size", 15)
    label.add_theme_color_override("font_color", Color("#ffe49e"))
    label.add_theme_color_override("font_outline_color", Color("#101b21"))
    label.add_theme_constant_override("outline_size", 4)
    add_child(label)

func _process(delta: float) -> void:
    pulse_time += delta
    queue_redraw()

func _draw() -> void:
    var pulse := 0.5 + 0.5 * sin(pulse_time * 3.4)
    var radius := 25.0 + pulse * 5.0
    draw_circle(Vector2.ZERO, radius + 10.0, Color(1.0, 0.72, 0.25, 0.07 + pulse * 0.05))
    draw_arc(Vector2.ZERO, radius, 0.0, TAU, 40, Color(1.0, 0.78, 0.34, 0.65 + pulse * 0.25), 3.0, true)
    draw_arc(Vector2.ZERO, radius + 8.0, 0.0, TAU, 40, Color(1.0, 0.9, 0.62, 0.28 + pulse * 0.2), 1.5, true)
    draw_colored_polygon(PackedVector2Array([Vector2(0.0, -13.0 - pulse * 3.0), Vector2(-8.0, -28.0 - pulse * 3.0), Vector2(8.0, -28.0 - pulse * 3.0)]), Color("#ffe49e"))
    draw_circle(Vector2.ZERO, 5.0, Color("#fff4d2"))
