extends Node2D

#ROTACION
func _on_button_pressed() -> void:
	$caesarInt.rotate(TAU/27)

func _on_button_2_pressed() -> void:
	$caesarInt.rotate((TAU/27)*-1)

#HOVERED
func _on_button_mouse_entered() -> void:
	$RightHover.show()
func _on_button_mouse_exited() -> void:
	$RightHover.hide()
func _on_button_2_mouse_entered() -> void:
	$LeftHover.show()
func _on_button_2_mouse_exited() -> void:
	$LeftHover.hide()
