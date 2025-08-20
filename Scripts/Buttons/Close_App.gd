extends Button


func _pressed() -> void:
	get_tree().root.get_node("Scene_Manager")._change_scene("Quit")
