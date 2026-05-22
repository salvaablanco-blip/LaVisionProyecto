## SceneCharacter.gd

extends Control

@onready var anim_sprite: AnimatedSprite2D = $CharSprite

const FRAMES_RES = "res://assets/anims/personaje360.tres"

func _ready() -> void:
	if ResourceLoader.exists(FRAMES_RES):
		anim_sprite.sprite_frames = load(FRAMES_RES)
		anim_sprite.play("360")
	else:
		push_warning("SceneCharacter: no se encontró " + FRAMES_RES)
