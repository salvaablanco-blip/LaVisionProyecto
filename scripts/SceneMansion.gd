extends Control

@onready var eye_button: Button = $EyeButton
@onready var bg:         TextureRect = $BackgroundTex
@onready var placeholder: Label = $PlaceholderLabel

var _eye_time: float  = 0.0
var _eye_base_y: float = 0.0

func _ready() -> void:
	AudioManager.play_music("menu")
	var img_path = "res://assets/images/mansion.png"
	if ResourceLoader.exists(img_path):
		bg.texture = load(img_path)
		bg.visible = true
		placeholder.visible = false
	else:
		placeholder.text = "🏚️\n[IMAGEN 4 — La Mansión Rosa]"
	eye_button.text = "👁️‍🗨️"
	eye_button.pressed.connect(_start_game)
	_eye_base_y = eye_button.position.y

func _process(delta: float) -> void:
	_eye_time += delta
	eye_button.position.y = _eye_base_y + sin(_eye_time * 2.0) * 8.0

func _start_game() -> void:
	AudioManager.play_sfx("button")
	GameManager.reset_game()
	get_tree().change_scene_to_file("res://scenes/SceneGame.tscn")
