extends Area2D

signal inventario_solicitado(items: Array)
signal item_guardado

var items_guardados: Array[Area2D] = []

func _ready() -> void:
	if not is_in_group("cajon"):
		add_to_group("cajon")

func guardar_item(item: Area2D) -> void:
	if item in items_guardados:
		return
	items_guardados.append(item)
	item.arrastrando = false
	item.visible = false
	item.input_pickable = false
	if item.get_parent():
		item.get_parent().remove_child(item)
	item_guardado.emit()

func sacar_item(item: Area2D, destino_mesa: Node) -> void:
	if item not in items_guardados:
		return
	items_guardados.erase(item)
	destino_mesa.add_child(item)
	
	var offset_x := randf_range(-200.0, 60.0)
	item.global_position = global_position + Vector2(offset_x, 200)
	item.visible = true
	item.input_pickable = true
	item.z_index = 10

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		inventario_solicitado.emit(items_guardados)
