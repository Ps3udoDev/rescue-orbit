extends Area2D
## Un fragmento de la tormenta. Su comportamiento sale de `datos` (DatosFragmento).

const RUTA_ESCENA := "res://escenas/partida/fragmento.tscn"

var datos: DatosFragmento
var velocidad := Vector2.ZERO
var objetivo: Node2D  # la cápsula; misma referencia de coordenadas que este fragmento

var _inmune := 0.0  # evita que los trozos recién creados choquen otra vez con el escudo
var _vida := 0.0


func _ready() -> void:
	var forma := CircleShape2D.new()
	forma.radius = datos.radio
	$Colision.shape = forma
	area_entered.connect(_al_tocar)


func _physics_process(delta: float) -> void:
	_inmune -= delta
	_vida += delta
	if datos.gravedad > 0.0 and is_instance_valid(objetivo):
		velocidad += (objetivo.position - position).normalized() * datos.gravedad * delta
	position += velocidad * delta
	if _vida > datos.vida:
		queue_free()


func _draw() -> void:
	draw_circle(Vector2.ZERO, datos.radio, datos.color)


func _al_tocar(area: Area2D) -> void:
	if is_queued_for_deletion():
		return
	if area.is_in_group("capsula"):
		Juego.daniar()
		queue_free()
	elif area.is_in_group("escudo") and _inmune <= 0.0:
		bloquear((global_position - area.global_position).normalized())


## `normal`: dirección desde el centro del escudo hacia el fragmento (normalizada).
func bloquear(normal: Vector2) -> void:
	Juego.energia += 1
	var hijo_datos := datos.se_divide_en
	if hijo_datos:
		var escena: PackedScene = load(RUTA_ESCENA)
		var rebote := velocidad.bounce(normal).normalized()
		var abertura := deg_to_rad(datos.angulo_division_grados)
		for i in datos.cantidad_division:
			var t := float(i) / maxf(datos.cantidad_division - 1, 1)
			var hijo = escena.instantiate()
			hijo.datos = hijo_datos
			hijo.objetivo = objetivo
			hijo.position = position + normal * datos.radio
			hijo.velocidad = rebote.rotated(lerpf(-abertura, abertura, t)) * hijo_datos.velocidad
			hijo._inmune = 0.25
			get_parent().add_child.call_deferred(hijo)
	queue_free()
