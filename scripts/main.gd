extends Node2D
@onready var armL = $LeftArmPivot
@onready var armR = $RightArmPivot
@onready var Text = $ShootText
@onready var fadeScreen = $ColorRect
const RULES_SCENE = preload("res://scenes/rules.tscn")
var left = 0
var right = 0
var winner = 0
var points = 0
var error = 0
var secondaryError = 0
var maxPoints:int
var brandNew = true
var subLevelScore = [0,0]
var rounds = 1
var roundwinner: Array[int] = []
var rounderror: Array[int] = []
var rounderror2: Array[int] = []
var forfeit = false
func _ready() -> void:
	armL.change(0)
	armR.change(0)
	$ButtonRestart.visible = false
	$ButtonContinue.visible = false
	maxPoints = 3
	#if Global.level < 10:
	#	maxPoints = 3
	#else:
	#	maxPoints = 4
	$SubLevelDisplay.update(points, maxPoints)
	changeGame(false)
	changeButtons(false)
	$ButtonStart.visible = true
	if Global.level < 10:
		$Playstyle.text = "Best of 1"
	else:
		$Playstyle.text = "Best of 3"
	await fadeScreen.fade(0,2)

func _on_start() -> void:
	$ButtonStart.visible = false
	startGame()

func startGame():
	pickWinner()
	changeGame(true)
	await prep("Rock")
	await prep("Paper")
	checkEarlyShoot()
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

func swing(input:int, speed:float):
	if error == 7:
		if winner == -1:
			armL.swing_arm(input, speed)
			await armR.swing_arm(-input, speed * randf_range(0.5, 0.85))
		else:
			armR.swing_arm(-input, speed)
			await armL.swing_arm(input, speed * randf_range(0.5, 0.85))
	elif error == 8:
		armL.swing_arm(input, speed *  randf_range(1.8, 4))
		await armR.swing_arm(-input, speed)
	elif error == 9:
		armR.swing_arm(-input, speed *  randf_range(1.8, 4))
		await armL.swing_arm(input, speed)
	else:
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
	var tempWinner:int
	if result == true:
		left = randi_range(1,3)
		right = randi_range(1,3)
		if left - right == 1 or left - right == -2:
			tempWinner = -1
		elif right - left == 1 or right - left == -2:
			tempWinner = 1
		else:
			tempWinner = 0
	else:
		if error in range(1, 7):
			tempWinner = [-1, 1].pick_random()
			left = randi_range(1,3)
			right = left - tempWinner
			if right == 0:
				right = 3
			if right == 4:
				right = 1
		else:
			if error == 7 or error == 10 or error in range(12,14):
				tempWinner = [-1, 1].pick_random()
			elif error == 8 or error == 11:
				tempWinner = 0
			left = randi_range(1,3)
			right = randi_range(1,3)
	if Global.level < 10:
		winner = tempWinner
	else:
		if error == 10 or error == 12 or error == 13:
			winner = tempWinner
			roundwinner.append(tempWinner)
			rounderror.append(error)
			forfeit = true
		elif error == 11:
			roundwinner.append([-1, 1].pick_random())
			rounderror.append(error)
			subLevelScore = [0,0]
		else:
			if tempWinner == -1:
				subLevelScore[0] += 1
			elif tempWinner == 1:
				subLevelScore[1] += 1

			if subLevelScore[0] == 2:
				winner = -1
			elif subLevelScore[1] == 2:
				winner = 1
			roundwinner.append(tempWinner)
			rounderror.append(error)

	return

func _on_button_rules_pressed() -> void:
	var rules = RULES_SCENE.instantiate()
	add_child(rules)
	rules.setupRules(Global.level)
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
	if Global.level < 10:
		Text.text = "Correct!\n" + findReason(error, winner)
		await reset()
	else:
		Text.text = "Correct! "
		await finishTextDisplay()
		await fullReset()
	$ButtonContinue.visible = true


func lose():
	points = 0
	$SubLevelDisplay.update(points, maxPoints)
	if Global.level < 10:
		Text.text = "Incorrect!\n" + findReason(error, winner)
		await reset()
	else:
		Text.text = "Incorrect! "
		await finishTextDisplay()
		await fullReset()
	$ButtonRestart.visible = true

func finishTextDisplay():
	if winner == 0:
		Text.text += "The score is: " + str(subLevelScore[0]) + " to " + str(subLevelScore[1]) + "."
	else:
		if winner == -1:
			Text.text += "Player 1 "
		elif winner == 1:
			Text.text += "Player 2 "
		if forfeit:
			Text.text += "has won the game by forfeit."
		else:
			Text.text += "has won the game " + str(subLevelScore[0]) + " to " + str(subLevelScore[1]) + "."
	for i in range(rounds-1):
		Text.text += "\n Round " + str(i + 1) + ": " + findReason(rounderror[i], roundwinner[i])
	if forfeit:
		Text.text += "\n Round " + str(rounds) + ": "
		if winner == 1:
			Text.text += "Player 1 "
		else:
			Text.text += "Player 2 "
		if error == 10:
			Text.text += "loses the game by forfeit due to throwing an object."
		elif error == 12:
			Text.text += "loses the game by forfeit due to intentionally harming their opponent."
		elif error == 13:
			Text.text += "loses the game by forfeit due to attempting self harm."
	else:
		Text.text += "\n Round " + str(rounds) + ": " + findReason(rounderror[rounds-1], roundwinner[rounds-1])
	

func level_up():
	Global.level += 1
	Text.text = "Level Up!\nNext Level: " + str(Global.level)
	await get_tree().create_timer(1.0).timeout
	await fadeScreen.fade(1,2)
	get_tree().change_scene_to_file("res://scenes/cutscene.tscn")

func fullReset() -> void:
	winner = 0
	rounds = 0
	rounderror.clear()
	roundwinner.clear()
	rounderror2.clear()
	subLevelScore = [0,0]
	forfeit = false
	await reset()

func reset() -> void:
	rounds += 1
	error = 0
	secondaryError = 0
	changeButtons(false)
	armL.reset()
	armR.reset()
	while armL.swinging == true or armR.swinging == true:
		await get_tree().process_frame

func checkSwingError():
	if error == 3 or error == 4:
		await get_tree().create_timer(0.1).timeout
		armL.change(left)
		armR.change(right)
	elif error == 5 or error == 6:
		await get_tree().create_timer(randf_range(0.075,0.2)).timeout
		armL.change(left)
		armR.change(right)
	elif error == 10:
		await get_tree().create_timer(randf_range(0.01,0.2)).timeout
		if roundwinner[rounds-1] == 1:
			armL.loseItem()
		else:
			armR.loseItem()
	elif error == 11:
		await get_tree().create_timer(randf_range(0.01,0.2)).timeout
		if roundwinner[rounds-1] == 1:
			armL.breakArm()
		else:
			armR.breakArm()
	elif error == 12:
		await get_tree().create_timer(randf_range(0.01,0.2)).timeout
		if roundwinner[rounds-1] == 1:
			await $Knife.stab(1)
			armR.breakArm()
		else:
			await $Knife.stab(-1)
			armL.breakArm()
	elif error == 13:
		await get_tree().create_timer(randf_range(0.01,0.2)).timeout
		if roundwinner[rounds-1] == 1:
			await $Knife.stab(2)
			armL.breakArm()
		else:
			await $Knife.stab(-2)
			armR.breakArm()
func checkEarlyShoot():
	#if error == 8:
	#	armL.swing_arm(7, 2)
	#elif error == 9:
	#	armR.swing_arm(-7, 2)
	pass

func findWinner() -> bool:
	error = 0
	if Global.level < 2:
		return true
	if brandNew:
		brandNew = false
		error = Global.level-1
		return false
	if randi_range(1, 2) == 1:
		return true
	error = randi_range(1, Global.level - 1)
	return false

func findReason(inputError, inputWinner) -> String:
	var reason:String
	var winnerText:String
	if inputError == 11:
		if inputWinner == 1:
			return "The game is invalid due to an injury from Player 1. The score has been reset."
		elif inputWinner == -1:
			return "The game is invalid due to an injury from Player 2. The score has been reset."
	if inputError == 0:
		reason = "fair and square."
	elif inputError == 1 or inputError == 3 or inputError == 5:
		reason = "due to the opponent shooting late."
	elif inputError == 2 or inputError == 4 or inputError == 6:
		reason = "due to the opponent changing symbols after shooting."
	elif inputError == 7:
		reason = "due to the opponent shooting slowly."
	elif inputError == 8:
		reason = "due to Player 1 shooting too fast."
	elif inputError == 9:
		reason = "due to Player 2 shooting too fast."
	else:
		reason = "fair and square."

	if inputWinner == 1:
		winnerText = "Player 2 won "
	elif inputWinner == -1:
		winnerText = "Player 1 won "
	elif inputError != 0:
		winnerText = "The round is invalid "
	else:
		return "There was no clear winner."
	return winnerText + reason
