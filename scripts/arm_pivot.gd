extends Node2D

@export var swing_speed = 5.0
@export var swing_angle = 0

var swinging = false

func _process(delta):
	if swinging:
		rotation = move_toward(
			rotation,
			deg_to_rad(swing_angle),
			swing_speed * delta
		)
		if is_equal_approx(rotation, deg_to_rad(swing_angle)):
			swinging = false

func swing_arm(angle:int, speed:float):
	if swinging:
		pass
	swing_speed = speed
	swing_angle = angle
	swinging = true
	while swinging == true:
		await get_tree().process_frame

func change(input:int):
	if input == 0:
		$Sprite2D2.visible = false
	else:
		$Sprite2D2.visible = true
		if input == 1:
			$Sprite2D2.texture = load("res://assets/Rock.png")
		elif input == 2:
			$Sprite2D2.texture = load("res://assets/Paper.png")
		elif input == 3:
			$Sprite2D2.texture = load("res://assets/Scissors.png")
