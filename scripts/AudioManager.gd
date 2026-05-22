## AudioManager.gd — Autoload singleton
## Gestiona toda la música y efectos de sonido del juego.
## Uso desde cualquier script:
##   AudioManager.play_music("menu")
##   AudioManager.play_sfx("button")

extends Node

# ── Nodos de audio ────────────────────────────────────────────────
var _music_player: AudioStreamPlayer
var _sfx_player:   AudioStreamPlayer

# ── Rutas de los archivos ─────────────────────────────────────────
const MUSIC := {
	"menu":   "res://assets/audio/music_menu.ogg",
	"game":   "res://assets/audio/music_game.ogg",
	"puzzle": "res://assets/audio/music_puzzle.ogg",
}

const SFX := {
	"button":    "res://assets/audio/sfx_button.ogg",
	"eye_found": "res://assets/audio/sfx_eye_found.ogg",
	"popup":     "res://assets/audio/sfx_popup.ogg",
	"correct":   "res://assets/audio/sfx_correct.ogg",
	"wrong":     "res://assets/audio/sfx_wrong.ogg",
	"blink":     "res://assets/audio/sfx_blink.ogg",
	"intro":     "res://assets/audio/sfx_intro.ogg",
}

var _current_music: String = ""

func _ready() -> void:
	_music_player = AudioStreamPlayer.new()
	_music_player.bus = "Master"
	_music_player.volume_db = -6.0
	add_child(_music_player)

	_sfx_player = AudioStreamPlayer.new()
	_sfx_player.bus = "Master"
	_sfx_player.volume_db = 0.0
	add_child(_sfx_player)

func play_music(key: String) -> void:
	if key == _current_music:
		return
	if not MUSIC.has(key):
		push_warning("AudioManager: música desconocida: " + key)
		return
	_current_music = key
	var stream = load(MUSIC[key])
	if stream == null:
		push_warning("AudioManager: no se encontró " + MUSIC[key])
		return
	stream.loop = true
	_music_player.stream = stream
	_music_player.play()

func stop_music() -> void:
	_music_player.stop()
	_current_music = ""

func play_sfx(key: String) -> void:
	if not SFX.has(key):
		push_warning("AudioManager: sfx desconocido: " + key)
		return
	var stream = load(SFX[key])
	if stream == null:
		push_warning("AudioManager: no se encontró " + SFX[key])
		return
	_sfx_player.stream = stream
	_sfx_player.play()

func set_music_volume(db: float) -> void:
	_music_player.volume_db = db

func set_sfx_volume(db: float) -> void:
	_sfx_player.volume_db = db
