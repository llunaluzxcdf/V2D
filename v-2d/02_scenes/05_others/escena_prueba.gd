extends Node2D

@onready var TransitionCamera: Camera2D = $TransitionCamera
@onready var slected_camera: Camera2D = $CamFull

var TransitionTween: Tween
var TransitionZoomTween: Tween
var TransitionOffsetTween: Tween
var TransformSlected_camera

func _ready() -> void:
	TransitionCamera.make_current()
	_change_camera($CamFull)


func _physics_process(delta: float) -> void:
	
	if slected_camera == $CamFull:
		if $TransitionCamera.position.x <=640.0:
			$TransitionCamera.position.x = 640.0
	
	if Input.is_action_just_released("RatonArriba"):
		TransformSlected_camera = $TransitionCamera.get_transform()
		if slected_camera == $CamFull:
			$CamMid.set_transform(TransformSlected_camera)
			_change_camera($CamMid)
			
		else:
			$CamSmall.set_transform(TransformSlected_camera)
			_change_camera($CamSmall)
			
			
	if Input.is_action_just_released("RatonAbajo"):
		TransformSlected_camera = $TransitionCamera.get_transform()
		if slected_camera == $CamSmall:
			$CamMid.set_transform(TransformSlected_camera)
			_change_camera($CamMid)
		else:
			_change_camera($CamFull)

func _change_camera (desired_camera: Camera2D) -> void:
	if TransitionTween:
		TransitionTween.kill()
	TransitionTween = create_tween()
	var target_transform: Transform2D = desired_camera.global_transform
	TransitionTween.tween_property(TransitionCamera, "global_transform", target_transform, 0.5).set_trans(Tween.TRANS_SINE)
	
	if TransitionZoomTween:
		TransitionZoomTween.kill()
	TransitionZoomTween = create_tween()
	var target_zoom: Vector2 = desired_camera.zoom
	TransitionZoomTween.tween_property(TransitionCamera, "zoom", target_zoom, 0.5).set_trans(Tween.TRANS_SINE)
	
	if TransitionOffsetTween:
		TransitionOffsetTween.kill()
	TransitionOffsetTween = create_tween()
	var target_offset: Vector2 = desired_camera.offset
	TransitionOffsetTween.tween_property(TransitionCamera, "offset", target_offset, 0.5).set_trans(Tween.TRANS_SINE)
	
	slected_camera = desired_camera
