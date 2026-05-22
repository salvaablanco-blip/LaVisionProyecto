extends Control

@onready var btn_credits:   TextureButton = $BtnCredits
@onready var btn_character: TextureButton = $BtnCharacter
@onready var btn_context:   TextureButton = $BtnContext
@onready var btn_play:      TextureButton = $BtnPlay
@onready var title_label:   Label         = $TitleLabel

var _glow_time: float = 0.0

func _ready() -> void:
	AudioManager.play_music("menu")
	btn_credits.pressed.connect(func():   _go("res://scenes/SceneCredits.tscn"))
	btn_character.pressed.connect(func(): _go("res://scenes/SceneCharacter.tscn"))
	btn_context.pressed.connect(func():   _go("res://scenes/SceneContext.tscn"))
	btn_play.pressed.connect(func():      _go("res://scenes/SceneMansion.tscn"))

func _process(delta: float) -> void:
	_glow_time += delta
	var t = (sin(_glow_time * 1.8) + 1.0) * 0.5
	title_label.add_theme_color_override("font_color", Color(lerp(0.72,0.95,t), lerp(0.35,0.55,t), lerp(0.92,1.0,t), 1.0))

func _go(scene_path: String) -> void:
	AudioManager.play_sfx("button")
	get_tree().change_scene_to_file(scene_path)
