extends Button

func _ready() -> void:
	text = "◀ Menú"
	pressed.connect(_go_back)
	anchors_preset = 4
	anchor_left   = 0.0
	anchor_top    = 1.0
	anchor_right  = 0.0
	anchor_bottom = 1.0
	offset_left   = 16.0
	offset_top    = -46.0
	offset_right  = 150.0
	offset_bottom = -14.0

func _go_back() -> void:
	AudioManager.play_sfx("button")
	get_tree().change_scene_to_file("res://scenes/SceneMenu.tscn")
