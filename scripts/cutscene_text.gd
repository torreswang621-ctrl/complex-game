
extends RichTextLabel

var dialogue
var prepared = false
var current_line = 0
var is_typing = false
var typing_speed = 0.04

func next_line():
	if prepared == false:
		return
	if is_typing:
		visible_ratio = 1
		is_typing = false
	else:
		current_line += 1
		show_line()

func show_line():
	if current_line >= dialogue.size():
		end_cutscene()
		return

	text = dialogue[current_line]
	visible_ratio = 0
	is_typing = true

	while visible_ratio < 1:
		visible_ratio += 1.0 / get_total_character_count()
		await get_tree().create_timer(typing_speed).timeout

	is_typing = false


func end_cutscene():
	await get_parent().get_parent().get_node("ColorRect").fade(1,2)
	get_tree().change_scene_to_file("res://scenes/main.tscn")



func prepare():
	if Global.level == 1:
		dialogue = [
		"Welcome to this growing game. (Press space or click to continue)",
		"To start, we have rock paper scissors.",
		"Click declare winner when a person has won the round.",
		"In the event of a tie, click continue match to determine the winner.",
		"If you didn't know, paper beats rock, scissors beats paper, and rock beats scissors.",
		"Good luck!"
		]
	elif Global.level == 2:
		dialogue = [
		"Now that you have learned the basics, it's time to add some complications.",
		"If a person shoots late, they lose the point by default.",
		"Declare the other person the winner.",
		"Note that cheaters will always show a winning hand.",
		"Good luck!"
		]
	elif Global.level == 3:
		dialogue = [
		"Now adding on, if a person changes their choice after shooting, they lose the point as well.",
		"Declare the other person the winner.",
		"Note that cheaters will always shoot a winning hand.",
		"Good luck!"
		]
	elif Global.level == 4:
		dialogue = [
		"Now cheating can occur halfway between SHOOT and stopping.",
		"Declare the other person the winner.",
		"Good luck!"
		]
	elif Global.level == 6:
		dialogue = [
		"Now cheating can occur anytime between SHOOT and stopping.",
		"Declare the other person the winner.",
		"Good luck!"
		]
	elif Global.level == 8:
		dialogue = [
		"New rule: If a player shoots late, that is also considered cheating."
		]
	elif Global.level == 9:
		dialogue = [
		"New rule: If a player shoots early, the round is invalidated.",
		"An invalidated round does not have a result. Just click continue match."
		]
	elif Global.level == 10:
		dialogue = [
		"Every 10 levels, there will be a major rule change.",
		"New rule: Best of three. From now on all games will be best of three. Only declare a winner once a player has won two of the three rounds.",
		"The previously mentioned invalidations are just round invalidations as well.",
		"Unless there is a winner press continue match."
		]
	elif Global.level == 11:
		dialogue = [
		"New Rule: If a player lets go of their chosen object, it will be considered a game forfeit.",
		"No matter the score, immediately declare the other player as the winner."
		]
	elif Global.level == 12:
		dialogue = [
		"New Rule: If a player breaks their arm during a round, it will result in a game invalidation.",
		"The score will be reset to 0 to 0 and the game will continue from the start."
		]
	elif Global.level == 13:
		dialogue = [
		"New Rule: If a player causes injury to the opponent in any way, that is a game penalty for that person.",
		"This will include any form of injury.",
		"You will see an expample shortly."
		]
	elif Global.level == 14:
		dialogue = [
		"New Rule: If a player causes injury to theirselves, it is considered a forfeit."
		]
	else:
		get_tree().change_scene_to_file("res://scenes/main.tscn")
		return
	current_line = 0
	prepared = true
	show_line()
