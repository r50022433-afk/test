extends ScrollContainer

const DRAG_THRESHOLD := 10.0
const INERTIA_DECAY := 8.0

var _touch_index := -1
var _touch_start_pos := Vector2.ZERO
var _last_touch_pos := Vector2.ZERO
var _is_dragging := false
var _suppress_mouse_release := false
var _velocity := Vector2.ZERO
var _last_drag_time := 0.0
var _pressed_control: Control = null


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	mouse_filter = Control.MOUSE_FILTER_PASS


func _process(delta: float) -> void:
	if _touch_index != -1 or _velocity.length_squared() < 4.0:
		if _touch_index == -1:
			_velocity = Vector2.ZERO
		return
	var moved := false
	if _can_scroll_v() and absf(_velocity.y) >= 2.0:
		var prev_v := scroll_vertical
		scroll_vertical = clampi(int(round(float(scroll_vertical) + _velocity.y * delta)), 0, _max_scroll_v())
		if scroll_vertical != prev_v:
			moved = true
		else:
			_velocity.y = 0.0
	if _can_scroll_h() and absf(_velocity.x) >= 2.0:
		var prev_h := scroll_horizontal
		scroll_horizontal = clampi(int(round(float(scroll_horizontal) + _velocity.x * delta)), 0, _max_scroll_h())
		if scroll_horizontal != prev_h:
			moved = true
		else:
			_velocity.x = 0.0
	if not moved:
		_velocity = Vector2.ZERO
	else:
		_velocity = _velocity.lerp(Vector2.ZERO, clampf(INERTIA_DECAY * delta, 0.0, 1.0))


func _input(event: InputEvent) -> void:
	if not is_visible_in_tree():
		if _touch_index != -1 or _is_dragging or _suppress_mouse_release:
			_reset_touch_state()
		return

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if _suppress_mouse_release:
			if not event.pressed:
				_suppress_mouse_release = false
				get_viewport().set_input_as_handled()
			elif not _is_dragging and _touch_index == -1:
				_suppress_mouse_release = false
		return

	if event is InputEventMouseMotion and _is_dragging:
		get_viewport().set_input_as_handled()
		return

	if event is InputEventScreenTouch:
		var touch_event := event as InputEventScreenTouch
		if touch_event.pressed:
			if _touch_index != -1:
				return
			var local_pos := get_global_transform_with_canvas().affine_inverse() * touch_event.position
			if not Rect2(Vector2.ZERO, size).has_point(local_pos):
				return
			if not (_can_scroll_v() or _can_scroll_h()):
				return
			if _has_scrollable_child_at(touch_event.position):
				return
			_touch_index = touch_event.index
			_touch_start_pos = local_pos
			_last_touch_pos = local_pos
			_is_dragging = false
			_suppress_mouse_release = false
			_velocity = Vector2.ZERO
			_last_drag_time = float(Time.get_ticks_msec()) / 1000.0
			_pressed_control = get_viewport().gui_get_hovered_control()
		elif touch_event.index == _touch_index:
			_touch_index = -1
			if _is_dragging:
				_is_dragging = false
				_suppress_mouse_release = true
				get_viewport().set_input_as_handled()
		return

	if event is InputEventScreenDrag:
		var drag_event := event as InputEventScreenDrag
		if drag_event.index != _touch_index:
			return
		var local_pos := get_global_transform_with_canvas().affine_inverse() * drag_event.position
		if not _is_dragging:
			var total := local_pos - _touch_start_pos
			var should_start := false
			if _can_scroll_v() and not _can_scroll_h():
				should_start = absf(total.y) >= DRAG_THRESHOLD and absf(total.y) >= absf(total.x)
			elif _can_scroll_h() and not _can_scroll_v():
				should_start = absf(total.x) >= DRAG_THRESHOLD and absf(total.x) >= absf(total.y)
			else:
				should_start = total.length() >= DRAG_THRESHOLD
			if not should_start:
				return
			_is_dragging = true
			_suppress_mouse_release = true
			_cancel_pressed_controls()
			_last_touch_pos = local_pos
			_last_drag_time = float(Time.get_ticks_msec()) / 1000.0
			get_viewport().set_input_as_handled()
			return

		var delta := local_pos - _last_touch_pos
		_last_touch_pos = local_pos
		var now := float(Time.get_ticks_msec()) / 1000.0
		var dt := maxf(0.001, now - _last_drag_time)
		_last_drag_time = now
		if _can_scroll_v():
			scroll_vertical = clampi(scroll_vertical - int(round(delta.y)), 0, _max_scroll_v())
			_velocity.y = clampf(-delta.y / dt, -2400.0, 2400.0)
		if _can_scroll_h():
			scroll_horizontal = clampi(scroll_horizontal - int(round(delta.x)), 0, _max_scroll_h())
			_velocity.x = clampf(-delta.x / dt, -2400.0, 2400.0)
		get_viewport().set_input_as_handled()


func _reset_touch_state() -> void:
	_touch_index = -1
	_is_dragging = false
	_suppress_mouse_release = false
	_velocity = Vector2.ZERO
	_pressed_control = null


func _cancel_pressed_controls() -> void:
	if is_instance_valid(_pressed_control):
		_pressed_control.notification(Control.NOTIFICATION_MOUSE_EXIT)
		if _pressed_control is BaseButton:
			_pressed_control.release_focus()
	var hovered := get_viewport().gui_get_hovered_control()
	if is_instance_valid(hovered) and hovered != _pressed_control:
		hovered.notification(Control.NOTIFICATION_MOUSE_EXIT)
		if hovered is BaseButton:
			hovered.release_focus()
	_pressed_control = null


func _max_scroll_v() -> int:
	var v_bar := get_v_scroll_bar()
	if not is_instance_valid(v_bar):
		return 0
	return maxi(0, int(ceil(v_bar.max_value - v_bar.page)))


func _max_scroll_h() -> int:
	var h_bar := get_h_scroll_bar()
	if not is_instance_valid(h_bar):
		return 0
	return maxi(0, int(ceil(h_bar.max_value - h_bar.page)))


func _can_scroll_v() -> bool:
	return vertical_scroll_mode != SCROLL_MODE_DISABLED and _max_scroll_v() > 0


func _can_scroll_h() -> bool:
	return horizontal_scroll_mode != SCROLL_MODE_DISABLED and _max_scroll_h() > 0


func _has_scrollable_child_at(screen_pos: Vector2) -> bool:
	for node in find_children("", "ScrollContainer", true, false):
		var child := node as ScrollContainer
		if child == null or child == self or not child.is_visible_in_tree():
			continue
		var child_local := child.get_global_transform_with_canvas().affine_inverse() * screen_pos
		if not Rect2(Vector2.ZERO, child.size).has_point(child_local):
			continue
		var v_bar := child.get_v_scroll_bar()
		var can_v := child.vertical_scroll_mode != SCROLL_MODE_DISABLED and is_instance_valid(v_bar) and v_bar.max_value > v_bar.page
		var h_bar := child.get_h_scroll_bar()
		var can_h := child.horizontal_scroll_mode != SCROLL_MODE_DISABLED and is_instance_valid(h_bar) and h_bar.max_value > h_bar.page
		if can_v or can_h:
			return true
	return false
