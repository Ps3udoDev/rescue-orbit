extends Area2D
## Cápsula de rescate: gira alrededor de la estación. Es lo que hay que proteger.

@export var radio_orbita := 140.0
@export var velocidad_orbita := 0.35  # radianes por segundo
@export var color := Color("#7fe0ff")

var angulo := 0.0


func _process(delta: float) -> void:
	angulo += velocidad_orbita * delta
	position = Vector2.from_angle(angulo) * radio_orbita


func _draw() -> void:
	draw_circle(Vector2.ZERO, 22.0, color)
	draw_circle(Vector2.ZERO, 10.0, Color.WHITE)
