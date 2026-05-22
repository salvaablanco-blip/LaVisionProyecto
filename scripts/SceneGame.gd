## SceneGame.gd


extends Control

@onready var room_bg:          TextureRect      = $RoomBg
@onready var room_bg_fallback: ColorRect        = $RoomBgFallback
@onready var room_label:       Label            = $RoomLabel
@onready var character:        AnimatedSprite2D = $Character
@onready var hidden_eye:       TextureButton    = $HiddenEye
@onready var code_popup:       Panel            = $CodePopup
@onready var popup_title:      Label            = $CodePopup/PopupTitle
@onready var code_display:     Label            = $CodePopup/CodeDisplay
@onready var next_room_label:  Label            = $CodePopup/NextRoomLabel
@onready var continue_btn:     Button           = $CodePopup/ContinueButton
@onready var nav_btn:          Button           = $NavButton
@onready var nav_panel:        Panel            = $NavPanel
@onready var nav_grid:         GridContainer    = $NavPanel/MarginContainer/VBox/RoomGrid
@onready var nav_close_btn:    Button           = $NavPanel/MarginContainer/VBox/CloseBtn

const WALK_SPEED: float  = 300.0
const PLAYER_MIN_X: float = 50.0
const PLAYER_MAX_X: float = 1200.0
const PLAYER_Y: float     = 480.0

var _player_x: float    = 200.0
var _facing_right: bool = true
var _eye_found: bool    = false
var _was_moving: bool   = false

func _ready() -> void:
	AudioManager.play_music("game")
	code_popup.visible = false
	nav_panel.visible  = false
	continue_btn.pressed.connect(_on_continue)
	hidden_eye.pressed.connect(_on_eye_found)
	hidden_eye.mouse_entered.connect(_on_eye_mouse_entered)
	hidden_eye.mouse_exited.connect(_on_eye_mouse_exited)
	nav_btn.pressed.connect(_toggle_nav)
	nav_close_btn.pressed.connect(_toggle_nav)
	_setup_nav_panel()
	_load_room(GameManager.current_room)

func _load_room(idx: int) -> void:
	GameManager.current_room = idx
	var room = GameManager.ROOMS[idx]
	_eye_found = GameManager.is_room_completed(idx)
	code_popup.visible = false
	room_label.text = room["name"]
	var img_path = room["image_path"]
	if ResourceLoader.exists(img_path):
		room_bg.texture = load(img_path)
		room_bg.visible = true
		room_bg_fallback.visible = false
	else:
		room_bg.visible = false
		room_bg_fallback.visible = true
		room_bg_fallback.color = Color(GameManager.ROOM_COLORS[idx])
	hidden_eye.position = Vector2(room["eye_x_pct"]*1280.0-20.0, room["eye_y_pct"]*720.0-20.0)
	hidden_eye.modulate.a = 0.3 if not _eye_found else 0.0
	hidden_eye.custom_minimum_size = Vector2(40, 40)
	_player_x = 200.0
	character.position = Vector2(_player_x, PLAYER_Y)
	character.play("idle")
	_facing_right = true
	character.flip_h = false
	_was_moving = false
	_refresh_nav_buttons()

func _process(delta: float) -> void:
	if code_popup.visible or nav_panel.visible:
		return
	var moving = false
	if Input.is_action_pressed("ui_left"):
		_player_x -= WALK_SPEED * delta
		if _facing_right: _facing_right = false; character.flip_h = true
		moving = true
	if Input.is_action_pressed("ui_right"):
		_player_x += WALK_SPEED * delta
		if not _facing_right: _facing_right = true; character.flip_h = false
		moving = true
	_player_x = clamp(_player_x, PLAYER_MIN_X, PLAYER_MAX_X)
	character.position.x = _player_x
	if moving and character.animation != "walk":
		character.play("walk"); _was_moving = true
	elif not moving and _was_moving:
		character.play("idle"); _was_moving = false

func _on_eye_found() -> void:
	if _eye_found: return
	_eye_found = true
	hidden_eye.modulate.a = 0.0
	AudioManager.play_sfx("eye_found")
	var idx = GameManager.current_room
	var code_str = GameManager.get_room_code_string(idx)
	while GameManager.codes_found.size() <= idx:
		GameManager.codes_found.append("")
	GameManager.codes_found[idx] = code_str
	code_display.text = code_str
	popup_title.text  = "¡Ojo encontrado!"
	if GameManager.all_rooms_completed():
		next_room_label.text = "¡Tienes todos los códigos!"
	else:
		var next_idx = idx + 1
		if next_idx < GameManager.ROOMS.size():
			next_room_label.text = "Siguiente: " + GameManager.ROOMS[next_idx]["name"]
		else:
			next_room_label.text = "Completa todas las habitaciones"
	AudioManager.play_sfx("popup")
	code_popup.visible = true

func _on_continue() -> void:
	AudioManager.play_sfx("button")
	code_popup.visible = false
	if GameManager.all_rooms_completed():
		get_tree().change_scene_to_file("res://scenes/SceneFinalRoom.tscn")
	else:
		var next_idx = GameManager.current_room + 1
		if next_idx < GameManager.ROOMS.size():
			_load_room(next_idx)

func _on_eye_mouse_entered() -> void:
	if not _eye_found: hidden_eye.modulate.a = 1.0

func _on_eye_mouse_exited() -> void:
	if not _eye_found: hidden_eye.modulate.a = 0.3

func _setup_nav_panel() -> void:
	for i in range(GameManager.ROOMS.size()):
		var btn = Button.new()
		btn.custom_minimum_size = Vector2(130, 70)
		btn.name = "RoomBtn" + str(i)
		btn.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		btn.pressed.connect(_go_to_room.bind(i))
		nav_grid.add_child(btn)
	_refresh_nav_buttons()

func _refresh_nav_buttons() -> void:
	for i in range(GameManager.ROOMS.size()):
		var btn = nav_grid.get_node_or_null("RoomBtn" + str(i))
		if not btn: continue
		var completed  = GameManager.is_room_completed(i)
		var is_current = (i == GameManager.current_room)
		if is_current:
			btn.text = "▶ " + GameManager.ROOMS[i]["name"]
			btn.add_theme_color_override("font_color", Color(1.0, 0.88, 0.2, 1))
		elif completed:
			btn.text = GameManager.ROOMS[i]["name"] + "\n✓ " + GameManager.get_room_code_string(i)
			btn.add_theme_color_override("font_color", Color(0.35, 0.92, 0.5, 1))
		else:
			btn.text = GameManager.ROOMS[i]["name"] + "\n👁️ ?"
			btn.add_theme_color_override("font_color", Color(0.78, 0.58, 0.98, 1))

func _toggle_nav() -> void:
	AudioManager.play_sfx("button")
	nav_panel.visible = not nav_panel.visible
	if nav_panel.visible: _refresh_nav_buttons()

func _go_to_room(idx: int) -> void:
	AudioManager.play_sfx("button")
	nav_panel.visible = false
	_load_room(idx)
