extends Node2D

@export var position_name: String
@export var effect: String = ""
@export var is_subposition: bool = false
@export var parent_position: NodePath  # Solo si es subzona

var occupant = null  # Personaje actual en esta posición

# Retorna true si se puede ocupar
func is_occupied() -> bool:
	return occupant != null

func enter(entity) -> bool:
	if occupant == null:
		occupant = entity
		_update_label()
		return true
	return false

func leave():
	occupant = null
	_update_label()

# Devuelve la posición padre si existe
func get_parent_position() -> Node2D:
	if parent_position != null and not parent_position.is_empty():
		return get_node_or_null(parent_position)
	return null

# Opcional: actualiza Label para mostrar estado
var label: Label

func _ready():
	label = $Label if has_node("Label") else null
	_update_label()

func _update_label():
	if label:
		label.text = position_name + ": " + (str(occupant.name) if occupant else "Vacío")
