extends ProgressBar

var tween: Tween

func _ready() -> void:
	# Sincronizamos los valores iniciales con el Global
	max_value = Suspicion.max_suspicion
	value = Suspicion.suspicion
	
	# Conectamos la señal del Global a nuestra función de actualizar
	Suspicion.suspicion_cambiada.connect(_on_suspicion_cambiada)

func _on_suspicion_cambiada(nuevo_valor: float) -> void:
	# Si ya hay una animación en curso, la cancelamos para evitar conflictos
	if tween and tween.is_running():
		tween.kill()
		
	tween = create_tween()
	tween.tween_property(self, "value", nuevo_valor, 0.25)
