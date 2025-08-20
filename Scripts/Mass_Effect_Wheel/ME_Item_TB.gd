extends TextureButton

@export var preview_node:Node
@export var item:String = "1"


func _toggled(toggled_on: bool) -> void:
	if preview_node:
		if toggled_on: preview_node.append_filter( item )
		else: preview_node.remove_filter( item )
