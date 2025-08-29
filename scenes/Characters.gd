extends Control  # Characters.gd

var character_card: Node = null

func setup(character_data: Dictionary) -> void:
	# Lazy lookup: only find CharacterCard when setup is called
	if character_card == null:
		character_card = get_node("CharacterCard")
		if character_card == null:
			push_error("CharacterCard node not found!")
			return

	if not character_card.has_method("setup"):
		push_error("CharacterCard does not have a 'setup' method!")
		return

	# Forward setup call
	character_card.setup(character_data)
