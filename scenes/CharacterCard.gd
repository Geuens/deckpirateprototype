extends Control

# Character data to display
var character_data: Dictionary = {}

# Stats
var hp: int
var atk: int
var def: int
var mov: int
var aspd: float
var rng: int
var name_pirate: String

# Nodes (will be set in _ready)
var name_label: Label
var hp_label: Label
var atk_label: Label
var def_label: Label
var mov_label: Label
var aspd_label: Label
var rng_label: Label
var sprite: TextureRect

func _ready() -> void:
	# Dynamically find nodes
	var vbox = $VBoxContainer
	if vbox == null:
		push_error("VBoxContainer not found!")
		return

	name_label = vbox.get_node("NameLabel")
	hp_label = vbox.get_node("HPLabel")
	atk_label = vbox.get_node("ATKLabel")
	def_label = vbox.get_node("DEFLabel")
	mov_label = vbox.get_node("MOVLabel")
	aspd_label = vbox.get_node("ASPDLabel")
	rng_label = vbox.get_node("RNGLabel")
	sprite = get_node("Sprite")

func setup(data: Dictionary) -> void:
	if data.size() == 0:
		push_error("CharacterCard setup received empty data!")
		return

	character_data = data
	
	# Assign stats
	name_pirate = character_data.get("name_pirate", character_data.get("name", "Unknown"))
	var stats = character_data.get("stats", {})
	hp = stats.get("HP", 0)
	atk = stats.get("ATK", 0)
	def = stats.get("DEF", 0)
	mov = stats.get("MOV", 0)
	aspd = stats.get("ASPD", 0.0)
	rng = stats.get("RNG", 0)

	# Update labels
	if name_label: name_label.text = name_pirate
	if hp_label: hp_label.text = "HP: %d" % hp
	if atk_label: atk_label.text = "ATK: %d" % atk
	if def_label: def_label.text = "DEF: %d" % def
	if mov_label: mov_label.text = "MOV: %d" % mov
	if aspd_label: aspd_label.text = "ASPD: %.1f" % aspd
	if rng_label: rng_label.text = "RNG: %d" % rng

	# Load sprite
	var tex_path = character_data.get("sprite", "res://images/characters/guy.png")
	#if ResourceLoader.exists(tex_path):
		#sprite.texture = load(tex_path)
	#else:
		#push_warning("Sprite not found at path: %s" % tex_path)
