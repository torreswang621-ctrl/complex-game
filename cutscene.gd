
extends Control

@onready var dialogue = $Box/Information
@onready var fadeScreen = $ColorRect
@onready var bg = $TextureRect
func _ready():
	await dialogue.prepare()
	setup_bg()
	await fadeScreen.fade(0,2)


func _input(event):
	if event.is_action_pressed("proceed"):
		dialogue.next_line()


func setup_bg():
	bg.visible = true
	bg.texture = load("res://assets/Cutscenes/Cutscene" + str(Global.level) + ".png")
	
