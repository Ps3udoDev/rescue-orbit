extends Node2D
## Prueba automática: un fragmento pesado bloqueado debe partirse en 2 ligeros que salen rebotados.
## Ejecutar: Godot_v4.7.2-stable_win64_console.exe --headless --path . res://pruebas/prueba_division.tscn

func _ready() -> void:
	Juego.reiniciar()
	var f = preload("res://escenas/partida/fragmento.tscn").instantiate()
	f.datos = preload("res://datos/fragmentos/pesado.tres")
	f.velocidad = Vector2(0, 100)  # cae hacia abajo
	add_child(f)
	f.bloquear(Vector2.UP)          # choca con un escudo que mira hacia arriba
	await get_tree().process_frame
	await get_tree().process_frame

	var hijos := get_children()
	var ok := hijos.size() == 2 and Juego.energia == 1
	for h in hijos:
		ok = ok and h.datos.resource_path.ends_with("ligero.tres") and h.velocidad.y < 0.0
	print("PRUEBA DIVISION: ", "OK" if ok else "FALLO (hijos=%d, energia=%d)" % [hijos.size(), Juego.energia])
	get_tree().quit(0 if ok else 1)
