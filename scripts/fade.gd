extends ColorRect


func fade(input: int, time: int):
	var tween = create_tween()

	var target_alpha = 1.0 if input == 1 else 0.0

	tween.tween_property(
		self,
		"color:a",
		target_alpha,
		time
	)
	await tween.finished
	
