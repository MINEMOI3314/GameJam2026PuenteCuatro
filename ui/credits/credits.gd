extends Control
## Créditos: imagen a pantalla completa que se abre ENCIMA del menú principal.
## Se cierra con el botón invisible "BtnSalir" o con Esc.

signal cerrado

@export var mostrar_zona_salir := false  # actívalo en el Inspector para VER dónde está el botón invisible

@onready var btn_salir: Button = $BtnSalir


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	process_mode = Node.PROCESS_MODE_ALWAYS
	btn_salir.pressed.connect(cerrar)

	if not mostrar_zona_salir:
		btn_salir.self_modulate.a = 0.0  # invisible, pero se puede seguir presionando

	if get_viewport().gui_get_focus_owner() != null:
		btn_salir.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):  # tecla Esc
		get_viewport().set_input_as_handled()
		cerrar()


func cerrar() -> void:
	cerrado.emit()
	queue_free()
