extends Node
## Estado global de la partida. Accesible desde cualquier script como `Juego`.

const INTEGRIDAD_INICIAL := 3

var integridad := INTEGRIDAD_INICIAL
var energia := 0
var tiempo := 0.0


func reiniciar() -> void:
	integridad = INTEGRIDAD_INICIAL
	energia = 0
	tiempo = 0.0


func daniar() -> void:
	integridad -= 1
	if integridad == 0:  # == y no <= para reiniciar una sola vez si llegan dos golpes juntos
		get_tree().reload_current_scene.call_deferred()
