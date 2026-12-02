extends Label

func _process(_delta: float) -> void:
	text = "Integridad: %d    Energía: %d\nTiempo: %d s" % [Juego.integridad, Juego.energia, int(Juego.tiempo)]
