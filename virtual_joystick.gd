extends Control

signal direction_changed(direction: Vector2)

const BASE_RADIUS := 74.0
const KNOB_RADIUS := 30.0
const MAX_TRAVEL := 54.0
const DEADZONE := 0.14

var value := Vector2.ZERO

var _touch_index := -1
var _mouse_dragging := false
var _knob_offset := Vector2.ZERO


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	custom_minimum_size = Vector2(176.0, 176.0)
	size = Vector2(176.0, 176.0)
	z_index = 50


func reset() -> void:
	_touch_index = -1
	_mouse_dragging = false
	_knob_offset = Vector2.ZERO
	if value != Vector2.ZERO:
		value = Vector2.ZERO
		direction_changed.emit(Vector2.ZERO)
	queue_redraw()


func _notification(what: int) -> void:
	if what == NOTIFICATION_VISIBILITY_CHANGED and not is_visible_in_tree():
		reset()


func _input(event: InputEvent) -> void:
	if not is_visible_in_tree():
		return

	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		var local_pos := get_global_transform_with_canvas().affine_inverse() * touch.position
		if touch.pressed:
			if _touch_index == -1 and _is_in_hit_area(local_pos):
				_touch_index = touch.index
				_update_stick(local_pos)
				get_viewport().set_input_as_handled()
		elif touch.index == _touch_index:
			reset()
			get_viewport().set_input_as_handled()
		return

	if event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		if drag.index == _touch_index:
			var local_pos := get_global_transform_with_canvas().affine_inverse() * drag.position
			_update_stick(local_pos)
			get_viewport().set_input_as_handled()
		return

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.device != InputEvent.DEVICE_ID_EMULATION:
		var mb := event as InputEventMouseButton
		var local_pos := get_global_transform_with_canvas().affine_inverse() * mb.position
		if mb.pressed:
			if not _mouse_dragging and _is_in_hit_area(local_pos):
				_mouse_dragging = true
				_update_stick(local_pos)
				get_viewport().set_input_as_handled()
		elif _mouse_dragging:
			reset()
			get_viewport().set_input_as_handled()
		return

	if event is InputEventMouseMotion and _mouse_dragging and event.device != InputEvent.DEVICE_ID_EMULATION:
		var mm := event as InputEventMouseMotion
		var local_pos := get_global_transform_with_canvas().affine_inverse() * mm.position
		_update_stick(local_pos)
		get_viewport().set_input_as_handled()


func _is_in_hit_area(local_pos: Vector2) -> bool:
	var center := size * 0.5
	return local_pos.distance_to(center) <= BASE_RADIUS + 18.0


func _update_stick(local_pos: Vector2) -> void:
	var center := size * 0.5
	var offset := local_pos - center
	if offset.length() > MAX_TRAVEL:
		offset = offset.normalized() * MAX_TRAVEL
	_knob_offset = offset
	var normalized := offset / MAX_TRAVEL
	var new_value := Vector2.ZERO
	if normalized.length() >= DEADZONE:
		new_value = normalized.normalized()
	if new_value != value:
		value = new_value
		direction_changed.emit(value)
	queue_redraw()


func _draw() -> void:
	var center := size * 0.5
	var active := _touch_index != -1 or _mouse_dragging
	var base_fill := Color(0.018, 0.105, 0.145, 0.68 if active else 0.54)
	var border_col := Color(0.86, 0.75, 0.48, 0.92 if active else 0.78)
	draw_circle(center, BASE_RADIUS, base_fill)
	draw_arc(center, BASE_RADIUS, 0.0, TAU, 48, border_col, 2.5, true)
	draw_arc(center, BASE_RADIUS * 0.52, 0.0, TAU, 36, Color(0.78, 0.68, 0.45, 0.25), 1.5, true)

	for angle in [0.0, PI * 0.5, PI, PI * 1.5]:
		var dir := Vector2.from_angle(angle)
		draw_line(center + dir * (BASE_RADIUS - 12.0), center + dir * (BASE_RADIUS - 4.0), Color(0.88, 0.76, 0.48, 0.55), 2.0, true)

	var knob_pos := center + _knob_offset
	var knob_fill := Color(0.32, 0.24, 0.13, 0.94) if active else Color(0.14, 0.18, 0.20, 0.86)
	var knob_border := Color(1.0, 0.88, 0.56, 0.96) if active else Color(0.82, 0.70, 0.46, 0.90)
	draw_circle(knob_pos, KNOB_RADIUS, knob_fill)
	draw_arc(knob_pos, KNOB_RADIUS, 0.0, TAU, 36, knob_border, 2.5, true)
