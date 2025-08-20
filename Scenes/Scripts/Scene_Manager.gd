extends Control

const scene_list := {
	"Blank": preload("res://Scenes/Blank.tscn"),
	"Disclaimer": preload("res://Scenes/Disclaimer.tscn"),
	"ME": preload("res://Scenes/Mass_Effect.tscn"),
}

var next_scene: String = ""

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var scenes: Control = $Scenes


func _ready() -> void:
	animation_player.animation_finished.connect(_on_animation_finished)
	_change_scene("Blank")


func _change_scene(scene: String) -> void:
	if scene == "Quit":
		next_scene = "Quit"
		animation_player.play("Fade_Out")
	else:
		if next_scene != scene:
			next_scene = scene
			animation_player.play("Fade_Out")


func _on_animation_finished(anim_name: String) -> void:
	if anim_name == "Fade_Out":
		_remove_scene()
		if next_scene == "Quit":
			get_tree().quit()
		else:
			_add_scene()
			animation_player.play("Fade_In")


func _add_scene() -> void:
	if next_scene in scene_list:
		var new_scene = scene_list[next_scene].instantiate()
		scenes.add_child(new_scene)


func _remove_scene() -> void:
	for child in scenes.get_children():
		child.queue_free()
