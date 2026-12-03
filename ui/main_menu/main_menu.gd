extends Control
## Menú principal: Jugar, Ajustes, Créditos y Salir.
## Si una escena todavía no existe, el botón solo muestra un aviso y no truena.

@export_file("*.tscn") var escena_juego: String = "res://Escenas/game.tscn"
@export_file("*.tscn") var escena_ajustes: String = "res://ui/settings_menu/settings_menu.tscn"
@export_file("*.tscn") var escena_creditos: String = "res://ui/credits/credits.tscn"

@onready var btn_jugar: Button = $Botones/BtnJugar
@onready var btn_ajustes: Button = $Botones/BtnAjustes
@onready var btn_creditos: Button = $Botones/BtnCreditos
@onready var btn_salir: Button = $Botones/BtnSalir


func _ready() -> void:
	btn_jugar.pressed.connect(_on_jugar)
	#btn_ajustes.pressed.connect(_on_ajustes)
	btn_creditos.pressed.connect(_on_creditos)
	btn_salir.pressed.connect(_on_salir)


func _unhandled_input(event: InputEvent) -> void:
	# Si nadie tiene el foco y el jugador usa flechas, Tab o control, se selecciona "Jugar".
	if get_viewport().gui_get_focus_owner() != null:
		return
	if event.is_action_pressed("ui_up") or event.is_action_pressed("ui_down") or event.is_action_pressed("ui_focus_next"):
		btn_jugar.grab_focus()
		get_viewport().set_input_as_handled()


func _on_jugar() -> void:
	get_tree().change_scene_to_file("res://Escenas/game.tscn")


func _on_ajustes() -> void:
	_abrir_encima(escena_ajustes)


func _on_creditos() -> void:
	_abrir_encima(escena_creditos)


func _on_salir() -> void:
	get_tree().quit()


func _cambiar_a(ruta: String) -> void:
	if not ResourceLoader.exists(ruta):
		push_warning("Menú: todavía no existe '%s'." % ruta)
		return
	get_tree().change_scene_to_file(ruta)


func _abrir_encima(ruta: String) -> void:
	if not ResourceLoader.exists(ruta):
		push_warning("Menú: todavía no existe '%s'." % ruta)
		return
	var escena: PackedScene = load(ruta)
	add_child(escena.instantiate())


func _on_btn_jugar_2_pressed() -> void:
	get_tree().change_scene_to_file("res://ui/Tutorial/tutorial.tscn")
