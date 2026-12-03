extends Control
func paused():
	print("paues")
	get_tree().paused = true
	$"..".visible=true
func resume():
	get_tree().paused = false
	$"..".visible = false


func testEsc():
	if Input.is_action_just_pressed("ui_cancel") and get_tree().paused == false:
		paused()
	elif Input.is_action_just_pressed("ui_cancel") and get_tree().paused == true:
		resume()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	testEsc()


func _on_reanudar_pressed() -> void:
	resume()


func _on_salir_pressed() -> void:
	resume()
	get_tree().change_scene_to_file("res://ui/main_menu/main_menu.tscn")
