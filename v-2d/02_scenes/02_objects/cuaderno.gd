extends Area2D

signal cuaderno_solicitado(notas_actuales: String)

var notas: String = ""

func _ready() -> void:
	if not is_in_group("cuaderno"):
		add_to_group("cuaderno")

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		cuaderno_solicitado.emit(notas)
