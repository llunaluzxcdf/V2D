extends Node

signal suspicion_cambiada(nuevo_valor: float)

var max_suspicion: float = 100.0

# Usamos un setter para que al modificar 'suspicion', se actualice sola
var suspicion: float = 0.0:
	set(valor):
		# Clamp evita que el número baje de 0 o supere el máximo
		suspicion = clamp(valor, 0.0, max_suspicion)
		suspicion_cambiada.emit(suspicion)
