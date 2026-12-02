extends Node2D
## Estación central: solo dibuja el núcleo y la órbita de la cápsula.

func _draw() -> void:
	draw_arc(Vector2.ZERO, $Capsula.radio_orbita, 0.0, TAU, 64, Color(1, 1, 1, 0.12), 2.0, true)
	draw_circle(Vector2.ZERO, 40.0, Color("#3a4566"))
