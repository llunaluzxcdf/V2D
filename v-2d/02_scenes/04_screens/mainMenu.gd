extends Node2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_button_start_pressed() -> void:
	FadeOutTransitionScreen.change_scene("res://02_scenes/03_levels/WindowLevel.tscn")

func _on_button_exit_pressed() -> void:
	get_tree().quit()
