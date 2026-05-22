## GameManager.gd — Autoload singleton

extends Node

const ROOMS: Array = [
	{
		"name": "Salón",
		"image_path": "res://assets/images/salon.png",
		"eye_x_pct": 0.72, "eye_y_pct": 0.45
	},
	{
		"name": "Cocina",
		"image_path": "res://assets/images/cocina.png",
		"eye_x_pct": 0.58, "eye_y_pct": 0.55
	},
	{
		"name": "Baño",
		"image_path": "res://assets/images/bano.png",
		"eye_x_pct": 0.80, "eye_y_pct": 0.40
	},
	{
		"name": "Dormitorio",
		"image_path": "res://assets/images/dormitorio.png",
		"eye_x_pct": 0.35, "eye_y_pct": 0.50
	},
	{
		"name": "Jardín",
		"image_path": "res://assets/images/jardin.png",
		"eye_x_pct": 0.65, "eye_y_pct": 0.60
	},
	{
		"name": "Oficina",
		"image_path": "res://assets/images/oficina.png",
		"eye_x_pct": 0.48, "eye_y_pct": 0.45
	},
]

const ROOM_COLORS: Array = [
	"#1a0e2a", "#0e1a1a", "#0a1020",
	"#1a0a10", "#0a1808", "#18100a",
]

const CHAR_SPRITE_PATH: String = "res://assets/anims/personaje.tres"

const ROOM_CODES: Array = [
	[7, 3, 5, 9],
	[2, 8, 4, 6],
	[1, 9, 3, 7],
	[4, 2, 8, 5],
	[6, 1, 7, 3],
	[9, 5, 2, 8],
]

var FINAL_CODE: Array = []
var current_room: int = 0
var codes_found: Array = []

func _ready() -> void:
	_compute_final_code()

func _compute_final_code() -> void:
	FINAL_CODE = [
		ROOM_CODES[0][2],
		ROOM_CODES[1][3],
		ROOM_CODES[2][1],
		ROOM_CODES[3][0],
		ROOM_CODES[4][3],
		ROOM_CODES[5][1],
	]
	print("La Visión — Código final: ", FINAL_CODE)

func reset_game() -> void:
	current_room = 0
	codes_found.clear()

func get_room_code_string(room_idx: int) -> String:
	var code = ROOM_CODES[room_idx]
	return "%d%d%d%d" % [code[0], code[1], code[2], code[3]]

func is_room_completed(room_idx: int) -> bool:
	return room_idx < codes_found.size() and codes_found[room_idx] != ""

func all_rooms_completed() -> bool:
	return codes_found.size() == ROOMS.size() and codes_found.all(func(x): return x != "")

func check_final_code(entered: Array) -> bool:
	if entered.size() != 6:
		return false
	for i in range(6):
		if entered[i] != FINAL_CODE[i]:
			return false
	return true
