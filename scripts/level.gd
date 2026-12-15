extends Node2D
@export var total_levels: int = 500
var button_scene = preload("res://scenes/button.tscn")
@onready var grid = $ScrollContainer/GridContainer

func _ready() -> void:
	for i in range(1, total_levels + 1):
		var button = button_scene.instantiate()
		grid.add_child(button)
		button.setup(i)
