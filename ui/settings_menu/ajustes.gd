extends Node
## Autoload "Ajustes": guarda, carga y aplica las opciones de audio en todo momento.

const RUTA_ARCHIVO := "user://ajustes.cfg"
const BUS_MUSICA := "Musica"
const BUS_EFECTOS := "SFX"

var musica_activada := true
var efectos_activados := true


func _ready() -> void:
	cargar()
	aplicar_todo()


func set_musica(activar: bool) -> void:
	musica_activada = activar
	_aplicar_bus(BUS_MUSICA, musica_activada)


func set_efectos(activar: bool) -> void:
	efectos_activados = activar
	_aplicar_bus(BUS_EFECTOS, efectos_activados)


func aplicar_todo() -> void:
	_aplicar_bus(BUS_MUSICA, musica_activada)
	_aplicar_bus(BUS_EFECTOS, efectos_activados)


func guardar() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("audio", "musica_activada", musica_activada)
	cfg.set_value("audio", "efectos_activados", efectos_activados)
	cfg.save(RUTA_ARCHIVO)


func cargar() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(RUTA_ARCHIVO) != OK:
		return  # primera vez que se abre el juego: todo encendido
	musica_activada = bool(cfg.get_value("audio", "musica_activada", musica_activada))
	efectos_activados = bool(cfg.get_value("audio", "efectos_activados", efectos_activados))


func _aplicar_bus(nombre_bus: String, activo: bool) -> void:
	var indice := AudioServer.get_bus_index(nombre_bus)
	if indice == -1:
		push_warning("Ajustes: no existe el bus de audio '%s'. Créalo en la pestaña Audio." % nombre_bus)
		return
	AudioServer.set_bus_mute(indice, not activo)
