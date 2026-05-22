extends CanvasLayer

@onready var panel:        Panel   = $Panel
@onready var toggle_btn:   Button  = $ToggleButton
@onready var music_slider: HSlider = $Panel/VBox/MusicSlider
@onready var sfx_slider:   HSlider = $Panel/VBox/SfxSlider
@onready var mute_btn:     Button  = $Panel/VBox/MuteButton

var _muted:         bool  = false
var _prev_music_db: float = -6.0
var _prev_sfx_db:   float =  0.0

func _ready() -> void:
	toggle_btn.pressed.connect(_toggle_panel)
	music_slider.value_changed.connect(_on_music_changed)
	sfx_slider.value_changed.connect(_on_sfx_changed)
	mute_btn.pressed.connect(_toggle_mute)
	music_slider.value = AudioManager._music_player.volume_db
	sfx_slider.value   = AudioManager._sfx_player.volume_db

func _toggle_panel() -> void:
	panel.visible = not panel.visible

func _on_music_changed(value: float) -> void:
	_muted = false
	mute_btn.text = "🔇 Silenciar todo"
	AudioManager.set_music_volume(value)

func _on_sfx_changed(value: float) -> void:
	_muted = false
	mute_btn.text = "🔇 Silenciar todo"
	AudioManager.set_sfx_volume(value)

func _toggle_mute() -> void:
	_muted = not _muted
	if _muted:
		_prev_music_db  = music_slider.value
		_prev_sfx_db    = sfx_slider.value
		AudioManager.set_music_volume(-80.0)
		AudioManager.set_sfx_volume(-80.0)
		mute_btn.text   = "🔊 Activar sonido"
		toggle_btn.text = "🔇"
	else:
		AudioManager.set_music_volume(_prev_music_db)
		AudioManager.set_sfx_volume(_prev_sfx_db)
		mute_btn.text   = "🔇 Silenciar todo"
		toggle_btn.text = "🔊"
