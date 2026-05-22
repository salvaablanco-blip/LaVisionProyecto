extends Control

@onready var blink_rect:        ColorRect     = $BlinkRect
@onready var rabbit_container:  VBoxContainer = $RabbitContainer
@onready var bubble_label:      Label         = $RabbitContainer/BubblePanel/BubbleLabel
@onready var complete_btn:      Button        = $CompleteCodeBtn
@onready var bg:                TextureRect   = $BackgroundTex

func _ready() -> void:
	AudioManager.play_music("game")
	var img = "res://assets/images/habitacion_final.png"
	if ResourceLoader.exists(img):
		bg.texture = load(img)
		bg.visible = true
	blink_rect.visible       = false
	rabbit_container.visible = true
	complete_btn.visible     = true
	bubble_label.text = "Para salir de la casa debes completar el código.\n\nRecuerda los números que encontraste en cada habitación..."
	complete_btn.text = "Completar código"
	complete_btn.pressed.connect(_go_puzzle)

func _go_puzzle() -> void:
	AudioManager.play_sfx("button")
	get_tree().change_scene_to_file("res://scenes/ScenePuzzle.tscn")
