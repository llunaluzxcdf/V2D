extends Area2D

var arrastrando: bool = false
var offset_raton: Vector2 = Vector2.ZERO

signal adios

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
	
	for area in areas_superpuestas:
		if area.is_in_group("papelera"):
			Suspicion.suspicion = Suspicion.suspicion - 40
			carta_fuera()
			queue_free() # Elimina el elemento de la escena
			break
			
		if area.is_in_group("cinta"):
			Suspicion.suspicion = Suspicion.suspicion + 40
			carta_fuera()
			queue_free() # Elimina el elemento de la escena
			break
			
		if area.is_in_group("cajon") and area.has_method("guardar_item"):
			area.guardar_item(self)
			return
			
func carta_fuera() -> void:
	emit_signal("adios")
	queue_free()
