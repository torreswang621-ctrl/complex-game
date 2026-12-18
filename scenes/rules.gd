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
	if input >= 10:
		text.text += "\n3. Any cheating by a player will result in a penalty, ranging from a round forfeit to a game forfeit."
	else:
		text.text += "\n3. Any cheating by a player will result in a penalty."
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
	
	if input > 10:
		text.text += "\n\nGame Penalties will occur if..."
	
	if input >=9:
		text.text += "\n\nInvalidations will occur if..."
		text.text += "\n1. a player shoots early."
	
	
