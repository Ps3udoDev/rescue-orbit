extends Node2D
## Arco protector alrededor de la cápsula. Apunta al dedo/ratón o gira con A/D y las flechas.

@export var radio := 66.0
@export var grosor := 12.0
@export var apertura_grados := 50.0  # mitad del arco
@export var velocidad_giro := 12.0   # suavizado hacia el ángulo objetivo
@export var giro_teclado := 4.0      # radianes por segundo
@export var color := Color("#ffd166")

var angulo_objetivo := 0.0


func _ready() -> void:
	# La colisión se genera con la misma forma que se dibuja.
	const PASOS := 12
	var a := deg_to_rad(apertura_grados)
	var puntos := PackedVector2Array()
	for i in PASOS + 1:
		puntos.append(Vector2.from_angle(lerpf(-a, a, float(i) / PASOS)) * (radio + grosor / 2))
	for i in range(PASOS, -1, -1):
		puntos.append(Vector2.from_angle(lerpf(-a, a, float(i) / PASOS)) * (radio - grosor / 2))
	$Arco/Colision.polygon = puntos


func _process(delta: float) -> void:
	var eje := Input.get_axis("girar_izq", "girar_der")
	if eje != 0.0:
		angulo_objetivo += eje * giro_teclado * delta
	elif Input.is_action_pressed("apuntar"):  # el toque llega como ratón (emulación activada por defecto)
		angulo_objetivo = (get_global_mouse_position() - global_position).angle()
	rotation = lerp_angle(rotation, angulo_objetivo, 1.0 - exp(-velocidad_giro * delta))


func _draw() -> void:
	var a := deg_to_rad(apertura_grados)
	draw_arc(Vector2.ZERO, radio, -a, a, 24, color, grosor, true)
