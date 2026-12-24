extends Node2D



func _on_main_menu_button_pressed() -> void:
	TransitionScreentscn.change_scene("res://02_scenes/04_screens/mainMenu.tscn")

func _on_reset_day_button_pressed() -> void:
	TransitionScreentscn.change_scene("res://02_scenes/03_levels/WindowLevel.tscn")
