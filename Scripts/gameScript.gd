extends Node2D
var RNG = RandomNumberGenerator.new()
var whatcatch = 0
var leftLimitSpawn = 80.0
var rightLimitSpawn = 1800.0
var upperLimitSpawn = 470.0
var buttonLimitSpawn = 800.0
signal fishCatch
signal trashCatch
signal BabyCatch
signal turtleCatch
var fastest = 550
var slowest = 200
var vel1 = RNG.randi_range(slowest, fastest)
var vel2 = RNG.randi_range(slowest, fastest)
var vel3 = RNG.randi_range(slowest, fastest)
var vel4 = RNG.randi_range(slowest, fastest)
var vel5 = RNG.randi_range(slowest, fastest)

func _ready() -> void:
	GlobalScript.babyCatch = 0
	GlobalScript.FishCatched = 0
	GlobalScript.health = 0
	GlobalScript.money = 0
	GlobalScript.trashCatched = 0
	GlobalScript.health = 200
	$Trash1.position = Vector2(RNG.randf_range(leftLimitSpawn, rightLimitSpawn), RNG.randf_range(505, buttonLimitSpawn))
	$Trash2.position = Vector2(RNG.randf_range(leftLimitSpawn, rightLimitSpawn), RNG.randf_range(505, buttonLimitSpawn))
	$Baby.position = Vector2(RNG.randf_range(310, 1600), 1014.0)
	
func _process(delta: float) -> void:
	
			
	$fish1.position[0] -= delta * vel1
	if $fish1.position[0] < -200:
		$fish1.position[0] = 2070
		$fish1.position = Vector2(2028, RNG.randf_range(516, buttonLimitSpawn))
		vel1 = RNG.randi_range(slowest, fastest)
	$fish2.position[0] += delta * vel2
	if $fish2.position[0] > 2080:
		$fish2.position[0] = -165
		$fish2.position = Vector2(-130, RNG.randf_range(516, buttonLimitSpawn))
		vel2 = RNG.randi_range(slowest, fastest)
	$fish3.position[0] -= delta * vel3
	if $fish3.position[0] < -200:
		$fish3.position[0] = 2070
		$fish3.position = Vector2(2028, RNG.randf_range(516, buttonLimitSpawn))
		vel3 = RNG.randi_range(slowest, fastest)
	$fish4.position[0] += delta * vel4
	if $fish4.position[0] > 2080:
		$fish4.position[0] = -165
		$fish4.position = Vector2(-130, RNG.randf_range(516, buttonLimitSpawn))
		vel4 = RNG.randi_range(slowest, fastest)
	$turtule.position[0] += delta * vel5
	if $turtule.position[0] > 2080:
		$turtule.position[0] = -165
		$turtule.position[1] = RNG.randf_range(953, 500)
		vel5 = RNG.randi_range(slowest, fastest)
	if GlobalScript.health <= 0:
		get_tree().change_scene_to_file("res://Escenas/game_over.tscn")
	$tiempo.text =str(int($Timer.time_left))
	
	
func _on_fish_1_body_entered(_body: Node2D) -> void:
	fishCatch.emit()
	whatcatch = 1
	$fish1.visible = false
func _on_fish_2_body_entered(_body: Node2D) -> void:
	fishCatch.emit()
	whatcatch = 2
	$fish2.visible = false
func _on_fish_3_body_entered(_body: Node2D) -> void:
	fishCatch.emit()
	whatcatch = 3
	$fish3.visible = false
func _on_fish_4_body_entered(_body: Node2D) -> void:
	fishCatch.emit()
	whatcatch = 4
	$fish4.visible = false
	
func _on_trash_1_body_entered(_body: Node2D) -> void:
	trashCatch.emit()
	whatcatch = 5
	$Trash1.visible = false
func _on_trash_2_body_entered(_body: Node2D) -> void:
	trashCatch.emit()
	whatcatch = 6
	$Trash2.visible = false

func _on_baby_body_entered(_body: Node2D) -> void:
	BabyCatch.emit()
	$Baby.visible = false
	whatcatch = 7
func _on_turtule_body_entered(_body: Node2D) -> void:
	turtleCatch.emit()
	$turtule.visible = false
	whatcatch = 8

func _on_barco_catching_anim_end() -> void:
	$fish1.visible = true
	$fish2.visible = true
	$fish3.visible = true
	$fish4.visible = true
	$Trash1.visible = true
	$Trash2.visible = true
	$Baby.visible = true
	$turtule.visible = true
	if whatcatch == 1:
		$fish1.position = Vector2(2028, RNG.randf_range(516, buttonLimitSpawn))
		vel1 = RNG.randi_range(slowest, fastest)
		whatcatch = 0
	elif whatcatch == 2:
		$fish2.position = Vector2(-130, RNG.randf_range(516, buttonLimitSpawn))
		vel2 = RNG.randi_range(slowest, fastest)
		whatcatch = 0
	elif whatcatch == 3:
		$fish3.position = Vector2(2028, RNG.randf_range(516, buttonLimitSpawn))
		vel3 = RNG.randi_range(slowest, fastest)
		whatcatch = 0
	elif whatcatch == 4:
		$fish4.position = Vector2(-130, RNG.randf_range(516, buttonLimitSpawn))
		vel4 = RNG.randi_range(slowest, fastest)
		whatcatch = 0
	elif whatcatch == 5:
		$Trash1.position = Vector2(RNG.randf_range(leftLimitSpawn, rightLimitSpawn), RNG.randf_range(505, buttonLimitSpawn))
		$Trash1.visible = true
		whatcatch = 0
	elif whatcatch == 6:
		$Trash2.position = Vector2(RNG.randf_range(leftLimitSpawn, rightLimitSpawn), RNG.randf_range(505, buttonLimitSpawn))
		$Trash2.visible = true
		whatcatch = 0
	elif whatcatch == 7:
		$Baby.position = Vector2(RNG.randf_range(leftLimitSpawn, rightLimitSpawn), 1014.0)
		$Baby.visible = true
		whatcatch = 0
	elif whatcatch == 8:
		$turtule.position[0] = -130
		$turtule.position[1] = RNG.randf_range(953, 500)
		$turtule.visible = true
		vel5 = RNG.randi_range(slowest, fastest)
		whatcatch = 0


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Escenas/finish_screen.tscn")
