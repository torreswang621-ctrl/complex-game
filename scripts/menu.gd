extends Node2D
@onready var fadeScreen = $ColorRect
const RULES_SCENE = preload("res://scenes/rules.tscn")
func _ready() -> void:
	await fadeScreen.fade(0,1)

func _process(_delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	Global.level = 1
	await fadeScreen.fade(1,2)
	get_tree().change_scene_to_file("res://scenes/cutscene.tscn")


func _on_levels_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level.tscn")


func _on_rules_pressed() -> void:
	var rules = RULES_SCENE.instantiate()
	add_child(rules)
	rules.setupRules(Global.maxLevel)
