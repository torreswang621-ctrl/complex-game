extends Sprite2D


func _ready() -> void:
	visible = false

func stab(input:int) -> void:
	if input == -1:
		position = Vector2(1920, 0)
		flip_h = false
		visible = true
		var tween = create_tween()
		tween.tween_property(self, "position", Vector2(100, 750), 0.25)
		await tween.finished
	else:
		position = Vector2(0, 0)
		flip_h = true
		visible = true
		var tween = create_tween()
		tween.tween_property(self, "position", Vector2(1820, 750), 0.25)
		await tween.finished
	visible = false
