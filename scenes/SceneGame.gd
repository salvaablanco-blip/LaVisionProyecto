## SceneGame.gd — Gameplay principal con estilo de color morado/dorado.

extends Control

@onready var room_bg: ColorRect      = $RoomBgRect
@onready var room_placeholder: Label = $RoomPlaceholder
@onready var room_label: Label       = $RoomLabel
@onready var character: Label        = $Character
@onready var hidden_eye: Button      = $HiddenEye
@onready var code_popup: Panel       = $CodePopup
@onready var popup_title: Label      = $CodePopup/PopupTitle
@onready var code_display: Label     = $CodePopup/CodeDisplay
@onready var next_room_label: Label  = $CodePopup/NextRoomLabel
@onready var continue_btn: Button    = $CodePopup/ContinueButton

const WALK_SPEED: float = 240.0
const PLAYER_MIN_X: float = 20.0
const PLAYER_MAX_X: float = 720.0

const ROOM_COLORS: Array = [
	"#1a0e2a",
	"#0e1a1a",
	"#0a1020",
	"#1a0a10",
	"#0a1808",
	"#18100a",
]

var _player_x: float = 100.0
var _eye_found: bool = false

func _ready() -> void:
	_apply_styles()
	code_popup.visible = false
	continue_btn.pressed.connect(_on_continue)
	hidden_eye.pressed.connect(_on_eye_found)
	hidden_eye.mouse_entered.connect(_on_eye_mouse_entered)
	hidden_eye.mouse_exited.connect(_on_eye_mouse_exited)
	_load_room(GameManager.current_room)

func _apply_styles() -> void:
	# Room label — morado brillante
	room_label.add_theme_color_override("font_color", Color(0.78, 0.44, 0.95, 1))
	room_label.add_theme_constant_override("outline_size", 2)
	room_label.add_theme_color_override("font_outline_color", Color(0.3, 0.05, 0.5, 1))

	# Popup
	popup_title.add_theme_color_override("font_color",   Color(0.82, 0.5, 0.98, 1))
	popup_title.add_theme_font_size_override("font_size", 20)
	code_display.add_theme_color_override("font_color",  Color(0.98, 0.80, 0.18, 1))
	code_display.add_theme_font_size_override("font_size", 38)
	next_room_label.add_theme_color_override("font_color", Color(0.6, 0.42, 0.8, 1))
	continue_btn.add_theme_color_override("font_color",    Color(0.88, 0.68, 1.0, 1))
	continue_btn.add_theme_color_override("font_hover_color", Color(1, 1, 1, 1))

func _process(delta: float) -> void:
	if code_popup.visible:
		return
	if Input.is_action_pressed("ui_left"):
		_player_x -= WALK_SPEED * delta
	if Input.is_action_pressed("ui_right"):
		_player_x += WALK_SPEED * delta
	_player_x = clamp(_player_x, PLAYER_MIN_X, PLAYER_MAX_X)
	character.position.x = _player_x

func _load_room(idx: int) -> void:
	var room = GameManager.ROOMS[idx]
	_eye_found = false
	code_popup.visible = false
	room_label.text = room["name"]
	room_bg.color = Color(ROOM_COLORS[idx])
	room_placeholder.text = "📷  " + room["image_placeholder"] + "\nBusca el 👁️ oculto para avanzar."
	room_placeholder.modulate.a = 0.55
	var screen_size = get_viewport().get_visible_rect().size
	hidden_eye.position = Vector2(
		room["eye_x_pct"] * screen_size.x,
		room["eye_y_pct"] * screen_size.y
	)
	hidden_eye.modulate.a = 0.12
	hidden_eye.text = "👁️"
	_player_x = 100.0
	character.position.x = _player_x

func _on_eye_found() -> void:
	if _eye_found:
		return
	_eye_found = true
	hidden_eye.modulate.a = 1.0
	var idx = GameManager.current_room
	var code_str = GameManager.get_room_code_string(idx)
	if idx >= GameManager.codes_found.size():
		GameManager.codes_found.append(code_str)
	code_display.text = code_str
	popup_title.text  = "¡Ojo encontrado!"
	var next_idx = idx + 1
	if next_idx < GameManager.ROOMS.size():
		next_room_label.text = "Siguiente: " + GameManager.ROOMS[next_idx]["name"]
	else:
		next_room_label.text = "¡Habitación final!"
	continue_btn.text  = "Continuar ▶"
	code_popup.visible = true

func _on_continue() -> void:
	code_popup.visible = false
	GameManager.current_room += 1
	if GameManager.current_room >= GameManager.ROOMS.size():
		get_tree().change_scene_to_file("res://scenes/SceneFinalRoom.tscn")
	else:
		_load_room(GameManager.current_room)

func _on_eye_mouse_entered() -> void:
	if not _eye_found:
		hidden_eye.modulate.a = 1.0

func _on_eye_mouse_exited() -> void:
	if not _eye_found:
		hidden_eye.modulate.a = 0.12
