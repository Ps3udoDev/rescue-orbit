class_name DatosFragmento
extends Resource
## Parámetros de un tipo de fragmento. Se editan en el Inspector (archivos .tres de datos/fragmentos/).

@export var radio := 12.0
@export var velocidad := 200.0
## Aceleración hacia la cápsula. 0 = línea recta.
@export var gravedad := 0.0
## Segundos antes de desaparecer solo.
@export var vida := 12.0
@export var color := Color.ORANGE

@export_group("División")
## Vacío = se destruye al bloquearlo.
@export var se_divide_en: DatosFragmento
@export var cantidad_division := 2
@export var angulo_division_grados := 35.0
