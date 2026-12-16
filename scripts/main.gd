extends Node2D
@onready var armL = $LeftArmPivot
@onready var armR = $RightArmPivot
@onready var Text = $ShootText
var left = 0
var right = 0
var winner = 0
var points = 0
var maxPoints:int
func _ready() -> void:
	if Global.level < 10:
		maxPoints = 2
	else:
		maxPoints = 3
	$SubLevelDisplay.update(points, maxPoints)
	changeGame(false)
	changeButtons(false)
	$ButtonStart.visible = true
	
func _on_start() -> void:
	$ButtonStart.visible = false
	startGame()

func startGame():
	changeButtons(false)
	armL.change(0)
	armR.change(0)
	await swing(0, 7)
	pickWinner()
	changeGame(true)
	await prep("Rock")
	await prep("Paper")
	await prep("Scissors")
	Text.text = "SHOOT!"
	armL.change(left)
	armR.change(right)
	swing(80, 7)
	await get_tree().create_timer(1.0).timeout
	Text.text = "Who Won?"
	changeButtons(true)
	


func _process(_delta: float) -> void:
	pass

func swing(input:int, speed:int):
	armL.swing_arm(input, speed)
	await armR.swing_arm(-input, speed)

func swingBack(input:int, speed:int):
	armL.swing_arm(input, speed)
	await armR.swing_arm(-input, speed)
	armL.swing_arm(0, speed)
	armR.swing_arm(0, speed)
	
func prep(input:String):
	Text.text = input
	swingBack(20, 3)
	await get_tree().create_timer(1.0).timeout

func changeGame(input:bool):
	Text.visible = input
	armL.visible = input
	armR.visible = input
	
func changeButtons(input:bool):
	$ButtonWin.visible = input
	$ButtonDraw.visible = input
	$ButtonLose.visible = input

func pickWinner():
	var result = true
	if Global.level > 10:
		if randi_range(1,2) == 1:
			result = false
	if result == true:
		left = randi_range(1,3)
		right = randi_range(1,3)
		if left - right == 1 or left - right == -2:
			winner = -1
		elif right - left == 1 or right - left == -2:
			winner = 1
		else:
			winner = 0
	else:
		winner = 0
		
		return
		



func _on_button_win_pressed() -> void:
	if winner == -1:
		win()
	else:
		lose()

func _on_button_draw_pressed() -> void:
	if winner == 0:
		startGame()
	else:
		lose()


func _on_button_lose_pressed() -> void:
	if winner == 1:
		win()
	else:
		lose()
		
func win():
	points += 1
	if points == maxPoints:
		level_up()
	else:
		$SubLevelDisplay.update(points, maxPoints)
		startGame()
func lose():
	points = 0
	$SubLevelDisplay.update(points, maxPoints)
	startGame()
func level_up():
	Global.level += 1
	print(Global.level)
	get_tree().reload_current_scene()
