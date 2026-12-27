extends Camera2D

var CamMidActive
var CamSmallActive

func _process(_delta: float):
	if Input.is_action_pressed("der"):
		position.x = position.x - 2.5
	if Input.is_action_pressed("izq"):
		position.x = position.x + 2.5
	if Input.is_action_pressed("arriba"):
		position.y = position.y - 2.5
	if Input.is_action_pressed("abajo"):
		position.y = position.y + 2.5
		
	if CamMidActive == true:
		if position.x < 427.0:
			position.x = 427.0
		if position.x > 853.0:
			position.x = 853.0
		if position.y < 241.0:
			position.y = 241.0
		if position.y > 480.0:
			position.y = 480.0
			
	if CamSmallActive == true:
		if position.x < 320.0:
			position.x = 320.0
		if position.x > 960.0:
			position.x = 960.0
		if position.y < 180:
			position.y = 180
		if position.y > 540.0:
			position.y = 540.0
			

func _on_node_2d_cam_full() -> void:
	pass


func _on_node_2d_cam_mid() -> void:
	CamSmallActive = false
	CamMidActive = true

func _on_node_2d_cam_small() -> void:
	CamMidActive = false
	CamSmallActive = true
