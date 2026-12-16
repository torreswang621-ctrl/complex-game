extends Node
var level = 1
var maxLevel = 1

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if maxLevel < level:
		maxLevel = level
