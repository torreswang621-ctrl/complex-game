extends Label

# Called every frame. 'delta' is the elapsed time since the previous frame.
func update(score:int, maximum:int):
	text = "Score: " + str(score) + "/" + str(maximum)
