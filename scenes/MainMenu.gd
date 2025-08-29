extends Control

@onready var play_button: Button = $PlayButton
@onready var decks_button: Button = $DecksButton

func _ready():
	# --- Remove text to show only icons ---
	play_button.text = ""
	decks_button.text = ""

	# --- Create a custom Theme ---
	var custom_theme_deck = Theme.new()
	var custom_theme_play = Theme.new()

	# Create StyleBoxTexture for button states
	var style_normal_deck = StyleBoxTexture.new()
	var style_normal_play = StyleBoxTexture.new()
	style_normal_deck.texture = load("res://images/deck.png")
	style_normal_play.texture = load("res://images/play.png")

	var style_hover_deck = StyleBoxTexture.new()
	var style_hover_play = StyleBoxTexture.new()
	style_hover_deck.texture = load("res://images/deck_hover.png")
	style_hover_play.texture = load("res://images/play_hover.png")


	# Assign styles to the theme
	custom_theme_deck.set_stylebox("normal", "Button", style_normal_deck)
	custom_theme_deck.set_stylebox("hover", "Button", style_hover_deck)
	custom_theme_play.set_stylebox("normal", "Button", style_normal_play)
	custom_theme_play.set_stylebox("hover", "Button", style_hover_play)

	# Apply theme to buttons
	play_button.theme = custom_theme_play
	decks_button.theme = custom_theme_deck

	# --- Connect signals ---
	play_button.pressed.connect(_on_play_button_pressed)
	decks_button.pressed.connect(_on_decks_button_pressed)


func _on_play_button_pressed():
	get_tree().change_scene_to_file("res://scenes/SelectionScene.tscn")


func _on_decks_button_pressed():
	get_tree().change_scene_to_file("res://scenes/DecksScene.tscn")
