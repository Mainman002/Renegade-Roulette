extends HSlider

@export var value_label:Node
@export var preview_texture:Node


func _ready() -> void:
	if value_label:
		value_label.text = str("Shuffle: ", value)

	if preview_texture:
		preview_texture.shuffle_weight = value


func _value_changed(new_value: float) -> void:
	if value_label:
		value_label.text = str("Shuffle: ", new_value)

	if preview_texture:
		preview_texture.shuffle_weight = new_value
