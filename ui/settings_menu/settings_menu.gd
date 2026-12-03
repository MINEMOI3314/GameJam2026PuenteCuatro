extends Control
## Ajustes: panel lateral que se abre ENCIMA del menú principal (o de la pausa).
## "Salir" o Esc cierra solo este panel y regresa a donde estaba el jugador.

signal cerrado

@onready var chk_musica: CheckButton = $PanelLateral/Opciones/ChkMusica
@onready var chk_efectos: CheckButton = $PanelLateral/Opciones/ChkEfectos
@onready var btn_salir: Button = $PanelLateral/Opciones/BtnSalir


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	process_mode = Node.PROCESS_MODE_ALWAYS  # sigue funcionando aunque el juego esté en pausa

	# Primero se muestran los valores guardados y después se conectan.
	chk_musica.button_pressed = Ajustes.musica_activada
	chk_efectos.button_pressed = Ajustes.efectos_activados
	chk_musica.toggled.connect(Ajustes.set_musica)
	chk_efectos.toggled.connect(Ajustes.set_efectos)
	btn_salir.pressed.connect(cerrar)

	# Si el jugador venía usando teclado o control, el foco pasa a este panel.
	if get_viewport().gui_get_focus_owner() != null:
		chk_musica.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):  # tecla Esc
		get_viewport().set_input_as_handled()
		cerrar()


func cerrar() -> void:
	Ajustes.guardar()
	cerrado.emit()
	queue_free()
