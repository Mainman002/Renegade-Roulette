extends Node

@export var panel_node:Node

func _ready() -> void:
	if panel_node:
		get_parent().connect("pressed", parent_pressed)


func parent_pressed() -> void:
	if panel_node:
		panel_node.visible = not panel_node.visible
