extends Label

func _ready() -> void:
	text = "Level: " + str(Global.level)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func update():
	text = "Level: " + str(Global.level)
