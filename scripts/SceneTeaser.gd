extends Control

@onready var video_player: VideoStreamPlayer = $VideoPanel/VideoStreamPlayer
@onready var skip_button: Button             = $SkipButton

var _can_check: bool = false

func _ready() -> void:
	skip_button.pressed.connect(_go_to_menu)
	video_player.play()
	# Espera 1 segundo antes de empezar a comprobar si terminó
	await get_tree().create_timer(1.0).timeout
	_can_check = true
	set_process(true)

func _process(_delta: float) -> void:
	if _can_check and not video_player.is_playing():
		_go_to_menu()

func _go_to_menu() -> void:
	set_process(false)
	get_tree().change_scene_to_file("res://scenes/SceneMenu.tscn")
