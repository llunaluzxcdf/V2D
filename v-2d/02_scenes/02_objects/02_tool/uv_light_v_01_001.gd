extends Area2D
#CODIGO PARA PARA MOVER LA LINTERNA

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
			if arrastrando == true:
				print ("enciendete")
				$PointLight2D.enabled = true

func _input(event: InputEvent) -> void:

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if not event.pressed and arrastrando:
			arrastrando = false
			comprobar_area()
			if arrastrando == false:
				print ("enciendete")
				$PointLight2D.enabled = false
			

func _process(_delta: float) -> void:
	if arrastrando:
		global_position = get_global_mouse_position() + offset_raton

func comprobar_area() -> void:
	# Obtiene todas las áreas que están tocando este objeto en este preciso instante
	var areas_superpuestas = get_overlapping_areas()
	

#CODIGO PARA DESCUBRIR EL MENSAJE

func _on_u_vlight_area_area_entered(area):
	if area.is_in_group("UV"):
		print ("te veo")
		print ("hidden material")
		#hidden.material.set_shader_parameter("energy", 100)
	else:
		print ("Huh?")
		
func _on_energy_value_changed(value: float) -> void:
	# Sets the shader material energy, not the light energy
	for hidden in [$"../Meshintance2D"]:
		hidden.material_override.set_shader_parameter("energy", value)

	
