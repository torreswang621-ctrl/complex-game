extends Node2D
@export var total_levels: int = 500
var button_scene = preload("res://scenes/button.tscn")
@onready var grid = $ScrollContainer/GridContainer
@onready var fadeScreen = $ColorRect

func _ready() -> void:
	fadeScreen.color.a = 0.0
	for i in range(1, total_levels + 1):
		var button = button_scene.instantiate()
		grid.add_child(button)
		button.setup(i)


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")


func start() -> void:
	await fadeScreen.fade(1,2)
	get_tree().change_scene_to_file("res://scenes/cutscene.tscn")
