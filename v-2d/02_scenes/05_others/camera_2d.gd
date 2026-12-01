extends Camera2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	## MOVIMIENTO WASD DE LA CÁMARA##
	if Input.is_action_pressed("der"):
		position.x = position.x - 2.5
	if Input.is_action_pressed("izq"):
		position.x = position.x + 2.5
	if Input.is_action_pressed("arriba"):
		position.y = position.y - 2.5
	if Input.is_action_pressed("abajo"):
		position.y = position.y + 2.5
