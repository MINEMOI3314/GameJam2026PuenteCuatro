extends Node2D
var fine = 0
var hel = GlobalScript.health
var totalM = GlobalScript.money

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fine = 0
	if hel < 151 and hel > 60:
		fine = 10
	elif hel < 61 and hel > 30:
		fine = 70
	elif hel < 31 and hel > 0:
		fine = 100
	totalM -= fine
	
	if fine == 0:
		$Multa.text =str(fine)
	else:
		$Multa.text = "-" + str(fine)
	$peces.text = str(GlobalScript.FishCatched)
	$tortugas.text = str(GlobalScript.turtleCatch)
	$crias.text = str(GlobalScript.babyCatch)
	$total.text = str(totalM)
	
	if totalM >= 250:
		$winOrLose.text = "WIN"
	else:
		$winOrLose.text = "LOSE"

func _process(delta: float) -> void:
	if Input.is_anything_pressed():
		get_tree().change_scene_to_file("res://Escenas/game.tscn")
