extends Node

var deck: Array = []       # cargado desde deck.json
var crew_setup: Dictionary = {} # selección del jugador

func _ready():
	var path = "res://data/deck.json"
	if FileAccess.file_exists(path):
		print("✅ El archivo existe: ", path)
	load_deck()

func load_deck():
	var path = "res://data/deck.txt"  # change the extension
	var file = FileAccess.open(path, FileAccess.READ)
	if not file:
		push_error("No se pudo abrir " + path)
		return
	
	var content = file.get_as_text()
	file.close()
	
	var result = JSON.parse_string(content)
	if result == null:
		push_error("Error parsing JSON content from txt: %s" % content)
		return
	
	if result.has("characters"):
		deck = result["characters"]
		print("✅ Deck loaded:", deck)
	else:
		push_error("No 'characters' key found in txt")
