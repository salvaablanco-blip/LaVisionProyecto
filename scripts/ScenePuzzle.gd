extends Control

@onready var chest_label:  Label         = $ChestLabel
@onready var hint_label:   Label         = $HintLabel
@onready var inputs_hbox:  HBoxContainer = $CodeInputsHBox
@onready var error_label:  Label         = $ErrorLabel
@onready var open_button:  Button        = $OpenButton
@onready var solve_button: Button        = $SolveButton
@onready var bg:           TextureRect   = $BackgroundTex

var _input_fields: Array = []

func _ready() -> void:
	AudioManager.play_music("puzzle")
	var img = "res://assets/images/habitacion_final.png"
	if ResourceLoader.exists(img):
		bg.texture = load(img); bg.visible = true
	get_viewport().size_changed.connect(_on_viewport_changed)
	_on_viewport_changed()
	chest_label.text = "📦"
	hint_label.text  = "Introduce el código de 6 cifras:\n3º Salón  ·  4º Cocina  ·  2º Baño  ·  1º Dormitorio  ·  4º Jardín  ·  2º Oficina"
	error_label.visible  = false
	solve_button.visible = false
	open_button.text     = "Abrir cofre 🔓"
	solve_button.text    = "Resolver el enigma ✨"
	open_button.pressed.connect(_check_code)
	solve_button.pressed.connect(_go_ending)
	for i in range(6):
		var field = LineEdit.new()
		field.max_length = 1
		field.custom_minimum_size = Vector2(52, 64)
		field.alignment = HORIZONTAL_ALIGNMENT_CENTER
		field.text_changed.connect(_on_field_changed.bind(i))
		inputs_hbox.add_child(field)
		_input_fields.append(field)
	_show_found_codes()

func _on_viewport_changed() -> void:
	var vp = get_viewport().get_visible_rect().size
	hint_label.add_theme_font_size_override("font_size", max(10, int(vp.y*0.02)))
	chest_label.add_theme_font_size_override("font_size", max(48, int(vp.y*0.12)))

func _show_found_codes() -> void:
	var lines = []
	for i in range(GameManager.ROOMS.size()):
		if GameManager.is_room_completed(i):
			lines.append(GameManager.ROOMS[i]["name"] + ": " + GameManager.get_room_code_string(i))
	if lines.size() > 0:
		hint_label.text += "\n\n📋 Códigos encontrados:\n" + "\n".join(lines)

func _go_ending() -> void:
	AudioManager.play_sfx("button")
	get_tree().change_scene_to_file("res://scenes/SceneEnding.tscn")

func _on_field_changed(new_text: String, idx: int) -> void:
	var filtered = ""
	for c in new_text:
		if c.is_valid_int(): filtered += c
	_input_fields[idx].text = filtered
	if filtered != "" and idx < 5:
		_input_fields[idx+1].grab_focus()

func _check_code() -> void:
	var entered: Array = []
	for field in _input_fields:
		var t = field.text.strip_edges()
		if t == "" or not t.is_valid_int():
			error_label.text    = "✗ Rellena todos los campos con números."
			error_label.visible = true
			return
		entered.append(int(t))
	if GameManager.check_final_code(entered):
		AudioManager.play_sfx("correct")
		error_label.visible = false
		hint_label.text     = "✨ ¡Código correcto! El cofre se abre..."
		open_button.visible = false
		var tween = create_tween()
		tween.tween_property(chest_label, "scale", Vector2(1.3,1.3), 0.4)
		tween.tween_callback(func(): chest_label.text = "📭")
		tween.tween_interval(0.8)
		tween.tween_callback(func(): solve_button.visible = true)
	else:
		AudioManager.play_sfx("wrong")
		error_label.text    = "✗ Código incorrecto. Revisa los números."
		error_label.visible = true
		for field in _input_fields:
			var tw = create_tween()
			tw.tween_property(field, "modulate", Color(1.0,0.3,0.3), 0.1)
			tw.tween_property(field, "modulate", Color.WHITE, 0.6)
