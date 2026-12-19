extends CanvasLayer
@onready var text = $ColorRect/PanelContainer/ScrollContainer/VBoxContainer/Rules
func _ready():
	setupRules(50)

func _on_back_pressed() -> void:
	queue_free()

func setupRules(input:int):
	text.text = ""
	text.text += "Basic Rules:\n"
	text.text += "\n1. Paper beats rock; Scissors beats paper; Rock beats scissors."
	if input >= 10:
		text.text += "\n2. Declare a winner once a player wins a majority of the rounds."
	else:
		text.text += "\n2. Declare a winner once a player's choice beats the other player's."
	if input == 1:
		return
	if input > 10:
		text.text += "\n3. Any cheating by a player will result in a penalty, forfeiting a round or the game."
	elif input == 10:
		text.text += "\n3. Any cheating by a player will result in a penalty, forfeiting a round."
	else:
		text.text += "\n3. Any cheating by a player will result in a penalty."
	if input >= 12:
		text.text += "\n4. Some rounds or games will be invalidated. If a round is invalidated, the score of the round does not count. If a game is invalidated, the game resets to 0 to 0 and the game continues from scratch."
	elif input >= 9:
		text.text += "\n4. Some rounds will be invalidated, in that case just continue without counting the score of the round."

	if input >= 10:
		text.text += "\n\nRound Penalties will occur if..."
	else:
		text.text += "\n\nPenalties will occur if..."
	text.text += "\n1. a player shows their choice late."
	if input >= 3:
		text.text += "\n2. a player changed their choice."
	if input >= 8:
		text.text += "\n3. a player shoots late."
	
	if input >= 11:
		text.text += "\n\nGame Penalties will occur if..."
		text.text += "\n1. a player lets go of their chosen object."
	if input == 13:
		text.text += "\n2. a player intentionally injures the opposing player with a knife."
	elif input >= 14:
		text.text += "\n2. a player intentionally injures the opposing player for any reason."
	if input >= 10:
		text.text += "\n\nRound Invalidations will occur if..."
	elif input >=9:
		text.text += "\n\nInvalidations will occur if..."
	else:
		return
	text.text += "\n1. a player shoots early."
	
	if input >= 12:
		text.text += "\n\nGame Invalidations will occur if..."
		text.text += "\n1. a player's arm snaps and is unable to move."
	
	
