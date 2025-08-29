extends Node

var positions: Dictionary = {}

func _ready():
	# Cargar todas las posiciones (hijos del Board)
	for child in get_children():
		if child.has_method("is_occupied"):
			positions[child.position_name] = child
	print("Board listo, posiciones:", positions.keys())

# Obtener posición por nombre
func get_position(name: String) -> Node:
	return positions.get(name, null)

# Mover personaje entre zonas
func move_entity(entity, from_name: String, to_name: String) -> bool:
	var from_pos = get_position(from_name)
	var to_pos = get_position(to_name)

	if not from_pos or not to_pos:
		push_error("Posición inválida")
		return false

	# Comprobar que el personaje está en la zona origen
	if from_pos.occupant != entity:
		push_warning("El personaje no está en la posición origen")
		return false

	# Comprobar si destino está ocupado
	if to_pos.is_occupied():
		push_warning("Destino ocupado")
		return false

	# Permitir mover si:
	# - Es un movimiento normal
	# - O es subzona dentro de su padre (Cubierta → Babor o Estribor)
	if to_pos.get_parent_position() == from_pos or from_pos.get_parent_position() == to_pos or from_pos == to_pos:
		from_pos.leave()
		to_pos.enter(entity)
		return true

	push_warning("Movimiento no permitido")
	return false
