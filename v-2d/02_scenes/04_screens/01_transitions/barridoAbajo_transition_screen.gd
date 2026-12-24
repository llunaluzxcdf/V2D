extends CanvasLayer

func change_scene(target: String)-> void:
	$ColorRect.set_visible(true)
	$AnimationPlayer.play("transition_in")
	await($AnimationPlayer.animation_finished)
	get_tree().change_scene_to_file(target)
	$AnimationPlayer.play("transition_out")
	await($AnimationPlayer.animation_finished)
	$ColorRect.set_visible(false)
