extends Control

@onready var character:   AnimatedSprite2D = $Character
@onready var title_label: Label            = $TitleLabel
@onready var creadoSalva: TextureRect      = $creadoSalva
@onready var fade_rect:   ColorRect        = $FadeRect
@onready var bg:          TextureRect      = $BackgroundTex

const WALK_SPEED: float   = 220.0
const SCREEN_WIDTH: float = 1280.0

var _char_x: float = -120.0
var _walking: bool = false
var _phase: int    = 0

func _ready() -> void:
	var img_path = "res://assets/images/imagen1.png"
	if ResourceLoader.exists(img_path):
		bg.texture = load(img_path)
		bg.visible = true

	var sp = "res://assets/anims/personaje.tres"
	if ResourceLoader.exists(sp):
		character.sprite_frames = load(sp)
		character.scale = Vector2(0.3, 0.3)
		character.play("walk")

	fade_rect.modulate.a = 0.0
	character.position.x = _char_x
	character.position.y = 400.0

	AudioManager.play_sfx("intro")
	await get_tree().create_timer(0.4).timeout
	_walking = true

func _process(delta: float) -> void:
	if not _walking:
		return
	_char_x += WALK_SPEED * delta
	character.position.x = _char_x
	if _char_x > SCREEN_WIDTH + 120.0 and _phase == 0:
		_phase = 1
		_walking = false
		character.visible = false
		_show_titles()

func _show_titles() -> void:
	var tween = create_tween().set_parallel(true)
	tween.tween_property(title_label, "position:y", 160.0, 1.0).set_ease(Tween.EASE_OUT)
	tween.tween_property(creadoSalva, "position:y", 200.0, 1.0).set_delay(0.3).set_ease(Tween.EASE_OUT)
	await get_tree().create_timer(2.5).timeout
	_fade_out()

func _fade_out() -> void:
	_phase = 2
	var tween = create_tween()
	tween.tween_property(fade_rect, "modulate:a", 1.0, 1.0)
	await tween.finished
	get_tree().change_scene_to_file("res://scenes/SceneTeaser.tscn")
