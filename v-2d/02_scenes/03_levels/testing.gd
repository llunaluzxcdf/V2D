extends Node2D

var escena_objeto = preload("res://02_scenes/02_objects/01_cartas/carta_prueba_shuo.tscn")
func _ready() -> void:
	spawnear_nuevo_objeto()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Suspicion.text = str(Suspicion.suspicion)
	
func spawnear_nuevo_objeto() -> void:
	var nuevo_objeto = escena_objeto.instantiate()
	
	nuevo_objeto.adios.connect(_on_objeto_destruido)
	
	add_child(nuevo_objeto)
	nuevo_objeto.global_position = $receiver.global_position

func _on_objeto_destruido() -> void:
	spawnear_nuevo_objeto()
	
	
