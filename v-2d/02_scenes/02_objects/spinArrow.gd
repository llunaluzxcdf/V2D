extends Node2D
#ROTACION DE LA FLECHA DE SELECCIÓN
@onready var node_2d: Node2D = $Node2D
@onready var arrow_wheel: Sprite2D = $Node2D/ArrowWheel
@onready var arrow_wheel_area: Area2D = $Node2D/ArrowWheel_area


var is_dragging : bool = false 
var mouse_click : bool = false 
func _input_mouse(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				is_dragging = true
			else:
				is_dragging = false
				mouse_click = false
				arrow_wheel.reparent(node_2d)
	if is_dragging and mouse_click:
		arrow_wheel_area.look_at(get_global_mouse_position())
		arrow_wheel.reparent(arrow_wheel_area)
		
func _on_arrow_wheel_area_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				mouse_click = true
