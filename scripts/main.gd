extends Node2D
@onready var armL = $LeftArmPivot
@onready var armR = $RightArmPivot
@onready var Text = $ShootText
@onready var fadeScreen = $ColorRect
var left = 0
var right = 0
var winner = 0
var points = 0
var error = 0
var maxPoints:int
func _ready() -> void:
	armL.change(0)
	armR.change(0)
	$ButtonRestart.visible = false
	$ButtonContinue.visible = false
	if Global.level < 10:
		maxPoints = 3
	else:
		maxPoints = 4
	$SubLevelDisplay.update(points, maxPoints)
	changeGame(false)
	changeButtons(false)
	$ButtonStart.visible = true
	await fadeScreen.fade(0,2)

func _on_start() -> void:
	$ButtonStart.visible = false
	startGame()

func startGame():
	pickWinner()
	changeGame(true)
	await prep("Rock")
	await prep("Paper")
	await prep("Scissors")
	Text.text = "SHOOT!"
	if error == 1 or error == 3 or error == 5:
		if winner == 1:
			armR.change(right)
		else:
			armL.change(left)
	elif error == 2 or error == 4 or error == 6:
		if winner == 1:
			var newLeft = left + 1
			if newLeft == 4:
				newLeft = 1
			armL.change(newLeft)
			armR.change(right)
		else:
			var newRight = right + 1
			if newRight == 4:
				newRight = 1
			armL.change(left)
			armR.change(newRight)
	else:
		armL.change(left)
		armR.change(right)
	checkSwingError()
	await swing(80, 7)
	armL.change(left)
	armR.change(right)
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
	$Player1Name.visible = input
	$Player2Name.visible = input
func changeButtons(input:bool):
	$ButtonWin.visible = input
	$ButtonDraw.visible = input
	$ButtonLose.visible = input

func pickWinner():
	var result = findWinner()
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
		print(str(error))
		if error in range(1, 7):
			winner = [-1, 1].pick_random()
			left = randi_range(1,3)
			right = left - winner
			if right == 0:
				right = 3
			if right == 4:
				right = 1
		return
	return

func _on_button_menu_pressed() -> void:
	await fadeScreen.fade(1,2)
	get_tree().change_scene_to_file("res://scenes/menu.tscn")
func _on_button_continue_pressed() -> void:
	$ButtonContinue.visible = false
	if points == maxPoints:
		level_up()
	else:
		startGame()
func _on_button_restart_pressed() -> void:
	await fadeScreen.fade(1, 2)
	get_tree().reload_current_scene()
func _on_button_win_pressed() -> void:
	if winner == -1:
		win()
	else:
		lose()
func _on_button_draw_pressed() -> void:
	if winner == 0:
		Text.text = "Continuing..."
		await reset()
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
	$SubLevelDisplay.update(points, maxPoints)
	Text.text = "Correct!\n" + findReason()
	await reset()
	$ButtonContinue.visible = true
func lose():
	points = 0
	$SubLevelDisplay.update(points, maxPoints)
	Text.text = "Incorrect!\n" + findReason()
	await reset()
	$ButtonRestart.visible = true

func level_up():
	Global.level += 1
	Text.text = "Level Up!\nNext Level: " + str(Global.level)
	await get_tree().create_timer(1.0).timeout
	await fadeScreen.fade(1,2)
	get_tree().change_scene_to_file("res://scenes/cutscene.tscn")

func reset() -> void:
	changeButtons(false)
	armL.change(0)
	armR.change(0)
	await swing(0, 3)

func checkSwingError():
	if error == 3 or error == 4:
		await get_tree().create_timer(0.1).timeout
		armL.change(left)
		armR.change(right)
	elif error == 5 or error == 6:
		await get_tree().create_timer(randf_range(0.05,0.2)).timeout
		armL.change(left)
		armR.change(right)

func findWinner() -> bool:
	if points == 0:
		error = Global.level-1
		return false
	error = 0
	if Global.level < 2:
		return true
	if randi_range(1, 2) == 1:
		return true
	error = randi_range(1, Global.level - 1)
	return false

func findReason() -> String:
	var reason:String
	var winnerText:String
	if error == 0:
		reason = "fair and square."
	elif error == 1 or error == 3 or error == 5:
		reason = "due to the opponent shooting late."
	elif error == 2 or error == 4 or error == 6:
		reason = "due to the opponent changing symbols after shooting."
	else:
		reason = "fair and square."

	if winner == 1:
		winnerText = "Player 2 won "
	elif winner == -1:
		winnerText = "Player 1 won "
	else:
		return "There was no clear winner."
	return winnerText + reason
