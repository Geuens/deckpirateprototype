extends Control

@export var character_scene: PackedScene  # assign Character.tscn (which contains CharacterCard)
@onready var character_list: VBoxContainer = $CharacterList

var current_position: String = ""
var callback_target: Object = null
var callback_method: String = ""

func _ready() -> void:
	# Make popup fully interactable and top-level
	mouse_filter = Control.MOUSE_FILTER_STOP
	set_as_top_level(true)
	visible = false

# Show the popup and populate character cards
func show_for_position(pos_name: String, target: Object = null, method: String = "") -> void:
	current_position = pos_name
	callback_target = target
	callback_method = method
	_populate_characters()
	visible = true

func hide_popup() -> void:
	visible = false
	current_position = ""
	callback_target = null
	callback_method = ""

func _populate_characters() -> void:
	# Clear previous cards
	for child in character_list.get_children():
		child.queue_free()

	# Add new character instances
	for char_data in GameState.deck:
		if character_scene == null:
			push_error("Character scene not assigned!")
			return

		var char_instance = character_scene.instantiate()  # instance Character.tscn
		if not char_instance.has_method("setup"):
			push_error("Character instance does not have a 'setup' method!")
			continue
		char_instance.setup(char_data)  # setup CharacterCard inside Character

		var btn = Button.new()
		btn.add_child(char_instance)
		btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		btn.size_flags_vertical = Control.SIZE_EXPAND_FILL
		btn.focus_mode = Control.FOCUS_NONE  # prevent stealing focus

		# Bind character_data and send selection to the callback
		btn.connect("pressed", Callable(self, "_on_character_selected").bind(char_data))

		character_list.add_child(btn)

func _on_character_selected(character_data: Dictionary) -> void:
	if current_position == "":
		return
	if callback_target != null and callback_method != "":
		# Send back which position was selected and which character
		callback_target.call(callback_method, current_position, character_data)
	hide_popup()
