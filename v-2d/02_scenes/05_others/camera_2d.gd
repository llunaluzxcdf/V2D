extends Camera2D

var zoomSpeed = Vector2(0.5,0.5)
var zoom3 = Vector2(1.75,1.75)
var zoom2 = Vector2 (1.5,1.5)
var zoom1 = Vector2(1.1,1.1)
var nivel = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	## MOVIMIENTO WASD DE LA CÁMARA##
	#print (position.x)
	if position.x <=1:
		position.x = 1
	if Input.is_action_pressed("der"):
		position.x = position.x - 2.5
	if Input.is_action_pressed("izq"):
		position.x = position.x + 2.5
	if Input.is_action_pressed("arriba"):
		position.y = position.y - 2.5
	if Input.is_action_pressed("abajo"):
		position.y = position.y + 2.5
