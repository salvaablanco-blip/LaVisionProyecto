extends Control

@onready var ending_label: Label  = $EndingTextPanel/EndingLabel
@onready var menu_button:  Button = $MenuButton

func _ready() -> void:
	AudioManager.play_music("menu")
	ending_label.text = "El cofre se abre y revela la verdad que la mansión guardaba celosamente.\n\nLa Visión te había guiado hasta aquí desde el principio."
	menu_button.text  = "Volver al menú"
	menu_button.pressed.connect(_go_menu)

func _go_menu() -> void:
	AudioManager.play_sfx("button")
	get_tree().change_scene_to_file("res://scenes/SceneMenu.tscn")
