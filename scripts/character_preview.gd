class_name CharacterPreview
extends Control

var base_avatar: TextureRect
var overlay_nodes: Dictionary = {}

# Relative rectangles on the 200x420 character canvas for each accessory slot
const OVERLAY_RECTS := {
	"HEAD": Rect2(67, 0, 66, 48),
	"MASK": Rect2(73, 27, 54, 54),
	"NECK": Rect2(66, 74, 68, 58),
	"SHOULDER": Rect2(34, 52, 52, 54),
	"BAG": Rect2(66, 108, 72, 100),
	"WAIST": Rect2(114, 200, 46, 52)
}


func _init() -> void:
	custom_minimum_size = Vector2(200, 390)
	size = Vector2(200, 390)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_build_layers()


func _build_layers() -> void:
	base_avatar = TextureRect.new()
	base_avatar.set_anchors_preset(Control.PRESET_FULL_RECT)
	base_avatar.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	base_avatar.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	base_avatar.texture = load("res://assets/icons/char_base.svg")
	base_avatar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(base_avatar)

	# Create visual layers in draw order
	var draw_order := ["BAG", "NECK", "WAIST", "MASK", "HEAD", "SHOULDER"]
	for slot_key in draw_order:
		var layer := TextureRect.new()
		layer.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		layer.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var r: Rect2 = OVERLAY_RECTS.get(slot_key, Rect2(70, 50, 60, 60))
		layer.position = r.position
		layer.size = r.size
		add_child(layer)
		overlay_nodes[slot_key] = layer


func update_equipped_visuals(equipped_accessories: Dictionary, item_defs: Dictionary) -> void:
	# If black_shirt is equipped in NECK slot, tint sweater dark, otherwise default red
	var neck_entry = equipped_accessories.get("NECK", null)
	if typeof(neck_entry) == TYPE_DICTIONARY and neck_entry.get("item_id", "") == "black_shirt":
		base_avatar.self_modulate = Color(0.75, 0.78, 0.82, 1.0)
	else:
		base_avatar.self_modulate = Color(1, 1, 1, 1)

	for slot_key in overlay_nodes.keys():
		var node: TextureRect = overlay_nodes[slot_key]
		var entry = equipped_accessories.get(slot_key, null)
		if entry == null or typeof(entry) != TYPE_DICTIONARY:
			node.texture = null
			node.visible = false
			continue

		var item_id: String = entry.get("item_id", "")
		var def: Dictionary = item_defs.get(item_id, {})
		var icon_path: String = def.get("icon", "")
		if icon_path != "" and ResourceLoader.exists(icon_path):
			node.texture = load(icon_path)
			node.visible = true
		else:
			node.texture = null
			node.visible = false
