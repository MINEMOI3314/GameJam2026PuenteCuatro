extends Node2D
var CañaLine
var CañaEnd = Vector2(-260.465, 900.0)
var Out = 925.0
var ground = 4525.0
var IsfishingAttempt = false
var IsGettingDown = false
signal catchingAnimEnd


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CañaLine = $"Caña".points
	GlobalScript.health = 200
	GlobalScript.FishCatched = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_left") and !IsfishingAttempt and position.x > 150.0:
		position.x -= delta * 1000.0
	if Input.is_action_pressed("ui_right") and !IsfishingAttempt and position.x < 1920.0:
		position.x += delta * 1000.0
	if Input.is_action_just_pressed("ui_accept") and !IsfishingAttempt:
		IsfishingAttempt = true
		IsGettingDown = true
	if IsfishingAttempt:
		if CañaLine[1][1] < ground and IsGettingDown:
			fishingAttempsDown(delta)
		elif CañaLine[1][1] > Out:
			fishingAttempsUp(delta)
	if GlobalScript.health > 200:
		GlobalScript.health = 200
		$"../salud".text = str(GlobalScript.health)

func fishingAttempsDown(delt) -> void:
	CañaEnd += Vector2(0, delt * 2500)
	CañaLine.set(1, CañaEnd)
	$"Caña".points = CañaLine
	$"Caña/Hook".position += Vector2(0, delt * 2500)
	if CañaEnd[1] > ground:
		IsGettingDown=false
		
		
func fishingAttempsUp(delt) -> void:
	CañaEnd -= Vector2(0, delt * 2500)
	CañaLine.set(1, CañaEnd)
	$"Caña".points = CañaLine
	$"Caña/Hook".position -= Vector2(0, delt * 2500)
	if CañaEnd[1] < Out:
		catchingAnimEnd.emit()
		IsfishingAttempt=false
		$"Caña/Hook/HookSprite".visible = true
		$"Caña/Hook/FishCatch".visible=false
		$"Caña/Hook/trashSprite".visible=false
		$"Caña/Hook/babyCatch".visible=false
		$"Caña/Hook/turtleCatch".visible=false
		$"Caña/Hook/CollisionShape2D".set_deferred("disabled", false)

func _on_game_fish_catch() -> void:
	GlobalScript.FishCatched += 1
	GlobalScript.money = GlobalScript.FishCatched * 5
	GlobalScript.health -= 5
	$"Caña/Hook/HookSprite".visible =false
	$"Caña/Hook/FishCatch".visible = true
	$"Caña/Hook/CollisionShape2D".set_deferred("disabled", true)
	$"../dinero".text = "Dinero: "+(str(GlobalScript.money))+"/200"
	$"../salud".text = str(GlobalScript.health)
	$"../FishCatchSound".play()
	IsGettingDown = false


func _on_game_trash_catch() -> void:
	GlobalScript.trashCatched += 1
	GlobalScript.health += 10
	$"Caña/Hook/HookSprite".visible =false
	$"Caña/Hook/trashSprite".visible = true
	$"Caña/Hook/CollisionShape2D".set_deferred("disabled", true)
	$"../salud".text = str(GlobalScript.health)
	$"../TrashCatchSound".play()
	IsGettingDown = false


func _on_game_baby_catch() -> void:
	GlobalScript.babyCatch += 1
	GlobalScript.health -= 30
	$"Caña/Hook/HookSprite".visible =false
	$"Caña/Hook/babyCatch".visible = true
	$"Caña/Hook/CollisionShape2D".set_deferred("disabled", true)
	$"../salud".text = str(GlobalScript.health)
	$"../BadCatchSound".play()
	IsGettingDown = false


func _on_game_turtle_catch() -> void:
	GlobalScript.turtleCatch += 1
	GlobalScript.health -= 20
	$"Caña/Hook/HookSprite".visible =false
	$"Caña/Hook/turtleCatch".visible = true
	$"Caña/Hook/CollisionShape2D".set_deferred("disabled", true)
	$"../salud".text = str(GlobalScript.health)
	$"../BadCatchSound".play()
	IsGettingDown = false
