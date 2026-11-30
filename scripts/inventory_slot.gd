class_name InventorySlot
extends PanelContainer

signal slot_clicked(slot_type: String, slot_key: Variant)
signal slot_double_clicked(slot_type: String, slot_key: Variant)
signal slot_dropped(source_type: String, source_key: Variant, target_type: String, target_key: Variant)

var slot_type: String = "GRID" # "GRID" or "ACC"
var slot_key: Variant = 0      # int index for GRID, String key for ACC
var item_entry: Variant = null # Dictionary {"item_id": String, "amount": int} or null
var item_def: Dictionary = {}
var is_selected: bool = false
var is_hovered: bool = false
var watermark_text: String = ""

var icon_rect: TextureRect
var amount_label: Label
var watermark_label: Label

var style_normal: StyleBoxFlat
var style_hover: StyleBoxFlat
var style_selected: StyleBoxFlat


func _init(p_type: String = "GRID", p_key: Variant = 0, p_size: Vector2 = Vector2(84, 84)) -> void:
	slot_type = p_type
	slot_key = p_key
	custom_minimum_size = p_size
	mouse_filter = Control.MOUSE_FILTER_STOP
	_build_styles()
	_build_children()
	_update_visual_style()


func _build_styles() -> void:
	style_normal = StyleBoxFlat.new()
	style_normal.bg_color = Color(0.11, 0.13, 0.12, 0.88)
	style_normal.border_width_left = 1
	style_normal.border_width_top = 1
	style_normal.border_width_right = 1
	style_normal.border_width_bottom = 1
	style_normal.border_color = Color(0.33, 0.35, 0.34, 0.92)
	style_normal.corner_radius_top_left = 5
	style_normal.corner_radius_top_right = 5
	style_normal.corner_radius_bottom_left = 5
	style_normal.corner_radius_bottom_right = 5

	style_hover = style_normal.duplicate()
	style_hover.bg_color = Color(0.16, 0.19, 0.18, 0.94)
	style_hover.border_color = Color(0.62, 0.66, 0.64, 1.0)

	style_selected = style_normal.duplicate()
	style_selected.bg_color = Color(0.20, 0.23, 0.21, 0.96)
	style_selected.border_width_left = 2
	style_selected.border_width_top = 2
	style_selected.border_width_right = 2
	style_selected.border_width_bottom = 2
	style_selected.border_color = Color(0.92, 0.78, 0.28, 1.0)


func _build_children() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 6)
	margin.add_theme_constant_override("margin_top", 6)
	margin.add_theme_constant_override("margin_right", 6)
	margin.add_theme_constant_override("margin_bottom", 6)
	margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(margin)

	var overlay := Control.new()
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	margin.add_child(overlay)

	watermark_label = Label.new()
	watermark_label.set_anchors_preset(Control.PRESET_FULL_RECT)
	watermark_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	watermark_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	watermark_label.add_theme_font_size_override("font_size", 10)
	watermark_label.add_theme_color_override("font_color", Color(0.55, 0.58, 0.57, 0.35))
	watermark_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	overlay.add_child(watermark_label)

	icon_rect = TextureRect.new()
	icon_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	icon_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	overlay.add_child(icon_rect)

	amount_label = Label.new()
	amount_label.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	amount_label.offset_top = -22
	amount_label.offset_right = -1
	amount_label.offset_bottom = 2
	amount_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	amount_label.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	amount_label.add_theme_font_size_override("font_size", 13)
	amount_label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.95))
	amount_label.add_theme_constant_override("outline_size", 4)
	amount_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	overlay.add_child(amount_label)

	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)


func set_watermark(text: String) -> void:
	watermark_text = text
	if watermark_label:
		watermark_label.text = watermark_text


func set_slot_data(entry: Variant, def: Dictionary, formatted_amount: String, ammo_colored: bool) -> void:
	item_entry = entry
	item_def = def

	if entry == null or def.is_empty():
		icon_rect.texture = null
		amount_label.text = ""
		watermark_label.visible = watermark_text != ""
		tooltip_text = watermark_text
		return

	watermark_label.visible = false
	var icon_path: String = def.get("icon", "")
	if icon_path != "" and ResourceLoader.exists(icon_path):
		icon_rect.texture = load(icon_path)
	else:
		icon_rect.texture = null

	amount_label.text = formatted_amount
	if ammo_colored:
		amount_label.add_theme_color_override("font_color", Color(0.87, 0.77, 0.25, 1.0))
	else:
		amount_label.add_theme_color_override("font_color", Color(0.96, 0.97, 0.96, 1.0))

	tooltip_text = "%s\n%s" % [def.get("name", ""), def.get("description", "")]


func set_selected(selected: bool) -> void:
	is_selected = selected
	_update_visual_style()


func _on_mouse_entered() -> void:
	is_hovered = true
	_update_visual_style()


func _on_mouse_exited() -> void:
	is_hovered = false
	_update_visual_style()


func _update_visual_style() -> void:
	if is_selected:
		add_theme_stylebox_override("panel", style_selected)
	elif is_hovered:
		add_theme_stylebox_override("panel", style_hover)
	else:
		add_theme_stylebox_override("panel", style_normal)


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if event.double_click:
			slot_double_clicked.emit(slot_type, slot_key)
		else:
			slot_clicked.emit(slot_type, slot_key)


func _get_drag_data(_at_position: Vector2) -> Variant:
	if item_entry == null or item_def.is_empty():
		return null

	var preview := PanelContainer.new()
	preview.custom_minimum_size = Vector2(68, 68)
	preview.add_theme_stylebox_override("panel", style_selected)

	var tex := TextureRect.new()
	tex.custom_minimum_size = Vector2(56, 56)
	tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	tex.texture = icon_rect.texture
	preview.add_child(tex)

	set_drag_preview(preview)

	return {
		"source_type": slot_type,
		"source_key": slot_key,
		"item_id": item_entry["item_id"],
		"acc_slot": item_def.get("acc_slot", "")
	}


func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if typeof(data) != TYPE_DICTIONARY or not data.has("source_type"):
		return false
	if slot_type == "ACC":
		# Only allow accessories matching this slot key
		return String(data.get("acc_slot", "")) == String(slot_key)
	return true


func _drop_data(_at_position: Vector2, data: Variant) -> void:
	if typeof(data) != TYPE_DICTIONARY:
		return
	slot_dropped.emit(
		String(data.get("source_type", "")),
		data.get("source_key"),
		slot_type,
		slot_key
	)
