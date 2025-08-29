extends Control  # SelectionScene.gd

@onready var character_popup = $CharacterPopup
@onready var vbox: Control = $VBoxContainer
@onready var continue_button: Button = $ContinueButton

# Selected positions store the full character dictionary
var selected_positions = {
	"TorreVigia": null,
	"CanonBabor": null,
	"CubiertaCentral": null,
	"CanonEstribor": null,
	"Timon": null
}

var button_map: Dictionary = {}

func _ready() -> void:
	# Map buttons by name
	button_map = {
		"TorreVigia": vbox.get_node("TorreVigiaButton"),
		"CanonBabor": vbox.get_node("CanonBaborButton"),
		"CubiertaCentral": vbox.get_node("CubiertaCentralButton"),
		"CanonEstribor": vbox.get_node("CanonEstriborButton"),
		"Timon": vbox.get_node("TimonButton")
	}

	# Connect buttons
	for pos_name in button_map.keys():
		var btn = button_map[pos_name]
		btn.connect("pressed", Callable(self, "_on_position_button_pressed").bind(pos_name))

	continue_button.disabled = true

func _on_position_button_pressed(pos_name: String) -> void:
	# Show the character popup for selection
	if character_popup != null:
		character_popup.show_for_position(pos_name, self, "_on_character_selected")
	else:
		push_error("CharacterPopup node not found!")

func _on_character_selected(pos_name: String, character_data: Dictionary) -> void:
	# Assign the selected character dictionary to the position
	selected_positions[pos_name] = character_data
	_update_buttons()
	_check_continue_ready()

func _update_buttons() -> void:
	for pos_name in button_map.keys():
		var btn: Button = button_map[pos_name]
		var char_data = selected_positions[pos_name]
		if char_data != null:
			btn.text = "%s: %s" % [pos_name, char_data.get("name_pirate", "Unknown")]
		else:
			btn.text = pos_name

func _check_continue_ready() -> void:
	var filled = true
	for pos in selected_positions.values():
		if pos == null:
			filled = false
			break
	continue_button.disabled = not filled

func _on_continue_pressed() -> void:
	GameState.crew_setup = selected_positions
	get_tree().change_scene_to_file("res://GameScene.tscn")
