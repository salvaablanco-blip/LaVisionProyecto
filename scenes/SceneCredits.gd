extends Control

const CREDITS_DATA = [
	["Diseño y dirección", "Salva Blanco"],
	["Guión",              "Salva Blanco"],
	["Arte y personajes",  "Por añadir"],
	["Música",             "Por añadir"],
	["Motor",              "Godot Engine 4"],
	["Proyecto",           "Creación Multimedia"],
]

func _ready() -> void:
	# Panel de fondo centrado
	var panel = Panel.new()
	panel.layout_mode = 1
	panel.anchors_preset = 8
	panel.anchor_left   = 0.5
	panel.anchor_top    = 0.5
	panel.anchor_right  = 0.5
	panel.anchor_bottom = 0.5
	panel.offset_left   = -280.0
	panel.offset_top    = -140.0
	panel.offset_right  =  280.0
	panel.offset_bottom =  140.0
	add_child(panel)

	# VBoxContainer dentro del panel
	var vbox = VBoxContainer.new()
	vbox.layout_mode = 1
	vbox.anchors_preset = 15
	vbox.anchor_right  = 1.0
	vbox.anchor_bottom = 1.0
	vbox.offset_left   =  20.0
	vbox.offset_top    =  16.0
	vbox.offset_right  = -20.0
	vbox.offset_bottom = -16.0
	vbox.add_theme_constant_override("separation", 10)
	vbox.alignment = BoxContainer.ALIGNMENT_CENTER
	panel.add_child(vbox)

	# Filas de créditos
	for entry in CREDITS_DATA:
		var row = HBoxContainer.new()
		row.size_flags_horizontal = Control.SIZE_EXPAND_FILL

		var role_lbl = Label.new()
		role_lbl.text = entry[0]
		role_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		role_lbl.add_theme_font_size_override("font_size", 15)
		role_lbl.add_theme_color_override("font_color", Color(0.75, 0.55, 0.9, 1))

		var name_lbl = Label.new()
		name_lbl.text = entry[1]
		name_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		name_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		name_lbl.add_theme_font_size_override("font_size", 15)
		name_lbl.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 1))

		row.add_child(role_lbl)
		row.add_child(name_lbl)
		vbox.add_child(row)
