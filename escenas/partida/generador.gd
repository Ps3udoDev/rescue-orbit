extends Node
## Hace aparecer fragmentos en un círculo fuera de pantalla, apuntando a la cápsula.

const ESCENA_FRAGMENTO := preload("res://escenas/partida/fragmento.tscn")
# shortcut: lista fija y ritmo constante; en la semana 2 se lee de datos/oleadas/*.tres
const TIPOS := [
	preload("res://datos/fragmentos/ligero.tres"),
	preload("res://datos/fragmentos/pesado.tres"),
]

@export var intervalo := 1.4
@export var radio_aparicion := 760.0

var _espera := 1.0


func _process(delta: float) -> void:
	_espera -= delta
	if _espera > 0.0:
		return
	_espera = intervalo
	var capsula: Node2D = %Capsula
	var f = ESCENA_FRAGMENTO.instantiate()
	f.datos = TIPOS.pick_random()
	f.objetivo = capsula
	f.position = Vector2.from_angle(randf() * TAU) * radio_aparicion
	f.velocidad = (capsula.position - f.position).normalized() * f.datos.velocidad
	%Fragmentos.add_child(f)
