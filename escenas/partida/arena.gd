extends Node2D
## Escena raíz de la partida.

func _ready() -> void:
	Juego.reiniciar()


func _process(delta: float) -> void:
	Juego.tiempo += delta
