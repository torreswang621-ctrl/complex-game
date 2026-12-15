extends Node
var level = 0
var maxLevel = 0

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if maxLevel < level:
		maxLevel = level
