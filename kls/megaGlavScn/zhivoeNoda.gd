extends Node2D
class_name ZhivoeNoda


@onready var glavScn = $".."


func _ready() -> void:
	for c:Zhivoe in get_children():
		c.glavScn = glavScn


func spawn():
	pass
