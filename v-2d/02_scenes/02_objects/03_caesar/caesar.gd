extends Area2D
@onready var caesar: Area2D = $"."
@onready var arrow_wheel_sprite: Sprite2D = $ArrowWheelSprite
@onready var area_2d: Area2D = $Area2D

var is_dragging : bool = false
var mouse_click : bool = false

#ROTACION
func _on_button_pressed() -> void:
	$caesarInt.rotate(TAU/27)

func _on_button_2_pressed() -> void:
	$caesarInt.rotate((TAU/27)*-1)
#ARRASTRAR EL ITEM
var arrastrando: bool = false
var offset_raton: Vector2 = Vector2.ZERO

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			arrastrando = true
			offset_raton = global_position - get_global_mouse_position()

func _input(event: InputEvent) -> void:

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if not event.pressed and arrastrando:
			arrastrando = false
			comprobar_area()
			#flechaGuia
		if event.pressed:
			is_dragging = true
		else: 
			is_dragging = false
			mouse_click = false
			arrow_wheel_sprite.reparent(caesar)
			
	if is_dragging and mouse_click:
		area_2d.look_at(get_global_mouse_position())
		arrow_wheel_sprite.reparent(area_2d) 

#masFlechaGuia
func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			mouse_click = true
			
			
			
func _process(_delta: float) -> void:
	if arrastrando:
		global_position = get_global_mouse_position() + offset_raton

func comprobar_area() -> void:
	# Obtiene todas las áreas que están tocando este objeto en este preciso instante
	var _areas_superpuestas = get_overlapping_areas()
