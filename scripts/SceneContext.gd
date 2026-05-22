## SceneContext.gd
## Escena: res://scenes/SceneContext.tscn

extends Control

@onready var content_label: Label = $ContentPanel/ContentLabel

func _ready() -> void:
	content_label.text = "Una noche, el protagonista tiene una visión perturbadora: una mansión abandonada a las afueras de la ciudad, llena de habitaciones selladas y secretos enterrados.\n\nGuiado por esa visión, decide investigar la mansión. En cada habitación encontrará un ojo oculto que le revelará un fragmento de código.\n\nSolo reuniendo todos los fragmentos podrá abrir el cofre final y descubrir la verdad que la mansión lleva décadas escondiendo."
	
