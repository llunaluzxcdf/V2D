extends Camera2D

var CamMidActive
var CamSmallActive

func _process(_delta: float):
	if Input.is_action_pressed("der"):
		position.x = position.x - 3
	if Input.is_action_pressed("izq"):
		position.x = position.x + 3
	if Input.is_action_pressed("arriba"):
		position.y = position.y - 3
	if Input.is_action_pressed("abajo"):
		position.y = position.y + 3
		
	if CamMidActive == true:
		if position.x < 640:
			position.x = 640
		if position.x > 1280:
			position.x = 1280
		if position.y < 360:
			position.y = 360
		if position.y > 720:
			position.y = 720
			
	if CamSmallActive == true:
		if position.x < 480:
			position.x = 480
		if position.x > 1440:
			position.x = 1440
		if position.y < 270:
			position.y = 270
		if position.y > 810:
			position.y = 810
			

func _on_node_2d_cam_full() -> void:
	pass


func _on_node_2d_cam_mid() -> void:
	CamSmallActive = false
	CamMidActive = true

func _on_node_2d_cam_small() -> void:
	CamMidActive = false
	CamSmallActive = true
