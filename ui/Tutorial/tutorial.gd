extends Control
var image = 0

func _ready() -> void:
	image = 0
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		image += 1
	
	if image == 0:
		$Diapositiva1.visible=true
	if image == 1:
		$Diapositiva2.visible=true
	if image == 2:
		$Diapositiva3.visible=true
	if image == 3:
		$Diapositiva4.visible=true
	if image == 4:
		$Diapositiva5.visible=true
	if image == 5:
		$Diapositiva6.visible=true
	if image == 6:
		$Diapositiva7.visible=true
	if image == 7:
		$Diapositiva8.visible=true
	if image == 8:
		get_tree().change_scene_to_file("res://ui/main_menu/main_menu.tscn")
