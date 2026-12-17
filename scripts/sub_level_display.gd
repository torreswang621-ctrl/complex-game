extends Label

# Called every frame. 'delta' is the elapsed time since the previous frame.
func update(score:int, max:int):
	text = "Score: " + str(score) + "/" + str(max)
