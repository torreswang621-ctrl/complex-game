extends Button
var levelNum = 0

func _ready() -> void:
	pass 

func setup(input:int):
	levelNum = input
	text = str(levelNum)
	if input > Global.maxLevel:
		disabled = true

func _pressed() -> void:
	Global.level = levelNum
	get_tree().change_scene_to_file("res://scenes/main.tscn")
