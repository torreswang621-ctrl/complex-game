extends Node2D

@export var swing_speed = 5.0
@export var swing_angle = 0
@onready var item = $Sprite2D2
var canSwing = true
var swinging = false
var throw = false
func _ready():
	if self.name == "LeftArmPivot":
		$Sprite2D.flip_h = false
	else:
		$Sprite2D.flip_h = true
func _process(delta):
	if swinging and canSwing:
		rotation = move_toward(
			rotation,
			deg_to_rad(swing_angle),
			swing_speed * delta
		)
		if is_equal_approx(rotation, deg_to_rad(swing_angle)):
			swinging = false
	elif throw:
		if self.name == "LeftArmPivot":
			item.position.x += 40
		else:
			item.position.x -= 40
		if item.position.x > 3000 or item.position.x < -3000:
			throw = false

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

func loseItem():
	canSwing = false
	throw = true
	swinging = false

func breakArm():
	canSwing = false
	swinging = false
	throw = true
	$Sprite2D.texture = load("res://assets/ArmBroken.png")

func reset():
	$Sprite2D.texture = load("res://icon.svg")
	change(0)
	canSwing = true
	swinging = false
	throw = false
	item.position.x = 0
	await swing_arm(0,3)
