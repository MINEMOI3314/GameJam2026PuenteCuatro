extends Control
## Intro de logos: muestra cada logo con fade in / fade out y luego carga el menú principal.
## Orden: el índice 0 de "logos" sale primero, luego el 1, el 2, etc.
## "sonidos" usa el mismo índice que "logos"; deja vacío el slot del logo que no lleva sonido.

@export var logos: Array[Texture2D] = []
@export var sonidos: Array[AudioStream] = []
@export_file("*.tscn") var escena_siguiente: String = "res://ui/main_menu/main_menu.tscn"

@export_group("Tiempos")
@export var duracion_fade: float = 0.6
@export var duracion_visible: float = 1.8
@export var pausa_entre_logos: float = 0.3

@export_group("Apariencia")
@export var color_fondo: Color = Color.WHITE
@export_range(0.1, 1.0) var tamano_logo: float = 0.6  # fracción de la pantalla

@export_group("Otros")
@export var permitir_saltar: bool = true
@export var bus_audio: StringName = &"Master"

var _logo: TextureRect
var _audio: AudioStreamPlayer
var _tween: Tween
var _cambiando := false


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var fondo := ColorRect.new()
	fondo.color = color_fondo
	fondo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(fondo)

	_logo = TextureRect.new()
	var margen := (1.0 - tamano_logo) / 2.0
	_logo.anchor_left = margen
	_logo.anchor_top = margen
	_logo.anchor_right = 1.0 - margen
	_logo.anchor_bottom = 1.0 - margen
	_logo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_logo.modulate.a = 0.0
	add_child(_logo)

	_audio = AudioStreamPlayer.new()
	_audio.bus = bus_audio
	add_child(_audio)

	_armar_secuencia()


func _armar_secuencia() -> void:
	_tween = create_tween()
	for i in logos.size():
		var textura: Texture2D = logos[i]
		var sonido: AudioStream = sonidos[i] if i < sonidos.size() else null
		_tween.tween_callback(_mostrar_logo.bind(textura, sonido))
		_tween.tween_property(_logo, "modulate:a", 1.0, duracion_fade)
		_tween.tween_interval(_tiempo_visible(sonido))
		_tween.tween_property(_logo, "modulate:a", 0.0, duracion_fade)
		_tween.tween_interval(pausa_entre_logos)
	_tween.tween_callback(_ir_a_siguiente)


func _mostrar_logo(textura: Texture2D, sonido: AudioStream) -> void:
	_logo.texture = textura
	_audio.stop()
	if sonido != null:
		_audio.stream = sonido
		_audio.play()


func _tiempo_visible(sonido: AudioStream) -> float:
	if sonido == null:
		return duracion_visible
	return maxf(duracion_visible, sonido.get_length() - duracion_fade)


func _unhandled_input(event: InputEvent) -> void:
	if not permitir_saltar or _cambiando:
		return
	var es_boton := event is InputEventKey or event is InputEventMouseButton or event is InputEventJoypadButton
	if es_boton and event.is_pressed() and not event.is_echo():
		get_viewport().set_input_as_handled()
		_ir_a_siguiente()


func _ir_a_siguiente() -> void:
	if _cambiando:
		return
	_cambiando = true
	if _tween:
		_tween.kill()
	_audio.stop()
	if escena_siguiente.is_empty() or not ResourceLoader.exists(escena_siguiente):
		push_warning("Intro: no existe la escena siguiente '%s'." % escena_siguiente)
		return
	get_tree().change_scene_to_file.call_deferred(escena_siguiente)
