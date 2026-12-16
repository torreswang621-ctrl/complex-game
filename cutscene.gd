extends Control

@onready var dialogue_text = $Box/Information

var dialogue = [
	"Where am I?",
	"What happened here?",
    "I need to get out of here."
]

var current_line = 0
var is_typing = false
var typing_speed = 0.04

func _ready():
	show_line()

func show_line():
	if current_line >= dialogue.size():
		end_cutscene()
		return

	dialogue_text.text = dialogue[current_line]
	dialogue_text.visible_ratio = 0
	is_typing = true

	while dialogue_text.visible_ratio < 1:
		dialogue_text.visible_ratio += 1.0 / dialogue_text.get_total_character_count()
		await get_tree().create_timer(typing_speed).timeout

	is_typing = false

func _input(event):
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if is_typing:
				dialogue_text.visible_ratio = 1
				is_typing = false
			else:
				current_line += 1
				show_line()

func end_cutscene():
	print("Cutscene finished!")
