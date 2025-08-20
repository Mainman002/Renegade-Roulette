extends TextureRect

@export var preview_textures:Array = []

var filter_list:Array = []
var filtered_texture_list:Array = []

var deck:Array = []
var selection_counts := {}

var _t_texture:Texture
var shuffle_weight:float = 1.0

func _ready() -> void:
	randomize()
	for tex in preview_textures:
		selection_counts[tex] = 0


func append_filter(_item:String) -> void:
	if not filter_list.has(_item):
		filter_list.append(_item)
		filtered_texture_list.append(preview_textures[int(_item)])
		build_deck()


func remove_filter(_item:String) -> void:
	if filter_list.has(_item):
		filter_list.erase(_item)
		filtered_texture_list.erase(preview_textures[int(_item)])
		build_deck()


func build_deck() -> void:
	deck.clear()
	if filtered_texture_list.is_empty():
		return

	# Weighted shuffle based on selection history
	var weighted = []
	for tex in filtered_texture_list:
		var weight = shuffle_weight / (1 + selection_counts[tex]) # less used = more weight
		weighted.append({ "tex": tex, "weight": weight })

	# Shuffle but bias by weight
	while not weighted.is_empty():
		weighted.shuffle()
		var pick = weighted.pop_back()
		deck.append(pick["tex"])


func pick_random_item() -> void:
	texture = preview_textures[0]

	if filtered_texture_list.is_empty():
		return

	if deck.is_empty():
		build_deck()

	_t_texture = deck.pop_back()
	selection_counts[_t_texture] += 1

	# Animate selection (like you had before)
	modulate.a = 0.5
	await get_tree().create_timer(0.4).timeout
	modulate.a = 1
	texture = _t_texture
