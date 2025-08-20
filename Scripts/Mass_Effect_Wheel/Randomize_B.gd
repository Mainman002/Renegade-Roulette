extends Button

@export var texture_preview:Node = null

var choosing:bool = false


func _ready() -> void:
	randomize()
	connect("pressed", _choose_random)
	#connect("button_up", _button_up)


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if not choosing and not event.pressed:
			_choose_random()

	#if event is InputEventScreenTouch:
		#if not event.pressed:
			#release_focus()


func _choose_random() -> void:
	if texture_preview:
		choosing = true
		texture_preview.pick_random_item()
		disabled = true
		await get_tree().create_timer( 0.5 ).timeout
		disabled = false
		choosing = false


#func _button_up() -> void:
	#print( "Release" )
	#release_focus()
