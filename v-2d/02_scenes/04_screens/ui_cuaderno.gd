extends CanvasLayer

@export var cuaderno_path: NodePath

@onready var panel: Control = $Panel
@onready var editor: TextEdit = $Panel/notes
@onready var cerrar_btn: Button = $Panel/close

var cuaderno: Area2D

func _ready() -> void:
	panel.visible = false

	if not cuaderno_path.is_empty():
		cuaderno = get_node_or_null(cuaderno_path)
	if cuaderno == null:
		cuaderno = get_tree().get_first_node_in_group("cuaderno") as Area2D

	if cuaderno != null and cuaderno.has_signal("cuaderno_solicitado"):
		cuaderno.cuaderno_solicitado.connect(_abrir_cuaderno)

	if cerrar_btn != null:
		cerrar_btn.pressed.connect(cerrar)

	if editor != null:
		editor.text_changed.connect(_on_texto_cambiado)

func _unhandled_input(event: InputEvent) -> void:
	if not panel.visible:
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		cerrar()
		get_viewport().set_input_as_handled()

func _abrir_cuaderno(notas_actuales: String) -> void:
	editor.text = notas_actuales
	panel.visible = true
	editor.grab_focus() # Pone el cursor listo para escribir

func _on_texto_cambiado() -> void:
	if cuaderno != null:
		cuaderno.notas = editor.text

func cerrar() -> void:
	if cuaderno != null:
		cuaderno.notas = editor.text
	panel.visible = false
