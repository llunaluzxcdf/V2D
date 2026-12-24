extends Camera2D

var slected_camera = preload("res://02_scenes/05_others/escena_prueba.gd")
var CamMid = false
var CamSmall = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	if slected_camera == $"../CamFull":
		print("full")
		
	if slected_camera == 	$"../CamMid":
		print("mid")
		
	if slected_camera == $"../CamSmall":
		print("small")

	if Input.is_action_pressed("der"):
		position.x = position.x - 2.5
	if Input.is_action_pressed("izq"):
		position.x = position.x + 2.5
	if Input.is_action_pressed("arriba"):
		position.y = position.y - 2.5
	if Input.is_action_pressed("abajo"):
		position.y = position.y + 2.5
