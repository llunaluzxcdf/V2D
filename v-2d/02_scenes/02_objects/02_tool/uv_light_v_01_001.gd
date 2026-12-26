extends Area2D


var arrastrando: bool = false
var offset_raton: Vector2 = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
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
			

func _process(_delta: float) -> void:
	if arrastrando:
		global_position = get_global_mouse_position() + offset_raton

func comprobar_area() -> void:
	# Obtiene todas las áreas que están tocando este objeto en este preciso instante
	var areas_superpuestas = get_overlapping_areas()
	
