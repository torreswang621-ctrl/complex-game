extends Button
var levelNum = 0

func _ready() -> void:
	pass 

func setup(input:int):
	levelNum = input
	text = str(levelNum)
	if input > Global.maxLevel:
		#disabled = true
		pass

func _pressed() -> void:
	Global.level = levelNum
	print("Button pressed!")
	print(get_parent().get_parent().get_parent())
	get_parent().get_parent().get_parent().start()
