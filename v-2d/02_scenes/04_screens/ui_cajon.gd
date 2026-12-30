extends CanvasLayer

@export var cajon_path: NodePath
@export var destino_mesa_path: NodePath

@onready var panel: Control = $panel
@onready var grid: GridContainer = $panel/items
@onready var boton_cerrar: Button = $panel/close

var cajon: Area2D
var destino_mesa: Node

func _ready() -> void:
	panel.visible = false
	cajon = get_node_or_null(cajon_path)
	destino_mesa = get_node_or_null(destino_mesa_path)

	if cajon and cajon.has_signal("inventario_solicitado"):
		cajon.inventario_solicitado.connect(_on_inventario_solicitado)

	if boton_cerrar:
		boton_cerrar.pressed.connect(cerrar_inventario)

func _unhandled_input(event: InputEvent) -> void:
	if not panel.visible:
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		cerrar_inventario()
		get_viewport().set_input_as_handled()

func cerrar_inventario() -> void:
	panel.visible = false

func _on_inventario_solicitado(items: Array) -> void:
	if panel.visible:
		cerrar_inventario()
		return
	_refrescar_grid(items)
	panel.visible = true

func _refrescar_grid(items: Array) -> void:
	for child in grid.get_children():
		child.queue_free()

	for item in items:
		var btn := Button.new()
		btn.custom_minimum_size = Vector2(64, 64)
		btn.tooltip_text = item.nombre_item if "nombre_item" in item else item.name
		if "icono" in item and item.icono != null:
			btn.icon = item.icono
			btn.expand_icon = true
		else:
			btn.text = item.name.left(3)

		btn.pressed.connect(_on_item_clickeado.bind(item))
		grid.add_child(btn)

func _on_item_clickeado(item: Area2D) -> void:
	if cajon and destino_mesa:
		cajon.sacar_item(item, destino_mesa)
		_refrescar_grid(cajon.items_guardados)
		if cajon.items_guardados.is_empty():
			cerrar_inventario()
