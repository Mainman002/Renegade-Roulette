extends Node

@export var next_scene:String = "Blank"
@export var delay_time:float = 2.0

var skipping:bool = false

func _ready() -> void:
	await get_tree().create_timer( delay_time ).timeout
	if not skipping:
		get_tree().root.get_node("Scene_Manager")._change_scene(next_scene)


func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch || event is InputEventKey:
		if not skipping && event.pressed:
			skipping = true
			get_tree().root.get_node("Scene_Manager")._change_scene(next_scene)
