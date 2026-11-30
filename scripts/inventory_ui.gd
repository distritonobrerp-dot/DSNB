extends Control

var inv_data: InventoryData

var selected_slot_type: String = "" # "GRID" or "ACC"
var selected_slot_key: Variant = -1

var grid_slot_nodes: Array[InventorySlot] = []
var acc_slot_nodes: Dictionary = {}

var tab_bag_btn: Button
var tab_vehicle_btn: Button
var tab_bag_indicator: ColorRect
var tab_vehicle_indicator: ColorRect
var btn_transfer_tab: Button
var btn_open_trade: Button

var btn_use: Button
var btn_split: Button
var btn_info: Button
var btn_trash: Button

var preset_buttons: Array[Button] = []
var btn_save_preset: Button

var lbl_player_stats: Label
var lbl_health_val: Label
var lbl_armor_val: Label
var lbl_hunger_val: Label
var lbl_toast: Label

var character_preview: CharacterPreview

# Modals
var split_modal: PanelContainer
var split_slider: HSlider
var split_amount_lbl: Label

var info_modal: PanelContainer
var info_title_lbl: Label
var info_cat_lbl: Label
var info_desc_lbl: Label

# Trade P2P Modal
var trade_modal: PanelContainer
var trade_my_slot_nodes: Array[InventorySlot] = []
var trade_partner_slot_nodes: Array[InventorySlot] = []
var trade_money_spin: SpinBox
var trade_coins_spin: SpinBox
var lbl_trade_my_status: Label
var lbl_trade_partner_offer: Label
var lbl_trade_partner_status: Label
var btn_trade_add_selected: Button
var btn_trade_ready: Button
var btn_trade_commit: Button


func _ready() -> void:
	if DisplayServer.get_name() != "headless":
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_move_to_foreground()
	inv_data = InventoryData.new()
	_build_ui()
	inv_data.inventory_changed.connect(_refresh_all)
	inv_data.status_message.connect(_show_toast)
	_refresh_all()


func _build_ui() -> void:
	# Ambient dark-greenish atmospheric background similar to RP overlay
	var bg := ColorRect.new()
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.color = Color(0.06, 0.08, 0.07, 0.96)
	add_child(bg)

	# Subtle vignette/gradient top bar
	var top_bar := HBoxContainer.new()
	top_bar.set_anchors_preset(Control.PRESET_TOP_WIDE)
	top_bar.offset_left = 36
	top_bar.offset_top = 12
	top_bar.offset_right = -36
	top_bar.offset_bottom = 42
	top_bar.add_theme_constant_override("separation", 12)
	add_child(top_bar)

	lbl_toast = Label.new()
	lbl_toast.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lbl_toast.add_theme_font_size_override("font_size", 13)
	lbl_toast.add_theme_color_override("font_color", Color(0.72, 0.88, 0.76, 0.92))
	lbl_toast.text = "Dica: Arraste acessórios (acc), alterne Conjuntos 1-3, transfira p/ Porta-Malas ou abra Troca P2P."
	top_bar.add_child(lbl_toast)

	var btn_reset := _create_small_utility_button("Restaurar Padrão da Referência")
	btn_reset.pressed.connect(func() -> void:
		_clear_selection()
		inv_data.reset_to_reference_defaults()
	)
	top_bar.add_child(btn_reset)

	# Main centered layout matching 16:9 mobile RP screen
	var center_wrap := CenterContainer.new()
	center_wrap.set_anchors_preset(Control.PRESET_FULL_RECT)
	center_wrap.offset_top = 34
	add_child(center_wrap)

	var main_hbox := HBoxContainer.new()
	main_hbox.add_theme_constant_override("separation", 52)
	center_wrap.add_child(main_hbox)

	# =========================================================================
	# LEFT BLOCK: TABS + TRANSFER/TRADE + 6x5 INVENTORY GRID + ACTION BUTTONS
	# =========================================================================
	var left_vbox := VBoxContainer.new()
	left_vbox.add_theme_constant_override("separation", 10)
	main_hbox.add_child(left_vbox)

	# Tabs Row (Bag & Vehicle Trunk + Quick Trunk Transfer + P2P Trade button)
	var tabs_hbox := HBoxContainer.new()
	tabs_hbox.add_theme_constant_override("separation", 16)
	tabs_hbox.alignment = BoxContainer.ALIGNMENT_BEGIN
	left_vbox.add_child(tabs_hbox)

	var bag_tab_box := _create_tab_button("res://assets/icons/ui_bag.svg", true)
	tab_bag_btn = bag_tab_box["button"]
	tab_bag_indicator = bag_tab_box["indicator"]
	tab_bag_btn.tooltip_text = "Mochila Pessoal (30 slots)"
	tab_bag_btn.pressed.connect(func() -> void:
		if inv_data.current_tab != "BAG":
			inv_data.current_tab = "BAG"
			_clear_selection()
			_refresh_all()
			_show_toast("Aba: Mochila Pessoal")
	)
	tabs_hbox.add_child(bag_tab_box["container"])

	var car_tab_box := _create_tab_button("res://assets/icons/ui_car.svg", false)
	tab_vehicle_btn = car_tab_box["button"]
	tab_vehicle_indicator = car_tab_box["indicator"]
	tab_vehicle_btn.tooltip_text = "Porta-Malas do Veículo (30 slots)"
	tab_vehicle_btn.pressed.connect(func() -> void:
		if inv_data.current_tab != "VEHICLE":
			inv_data.current_tab = "VEHICLE"
			_clear_selection()
			_refresh_all()
			_show_toast("Aba: Porta-Malas do Veículo")
	)
	tabs_hbox.add_child(car_tab_box["container"])

	var tab_spacer := Control.new()
	tab_spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tabs_hbox.add_child(tab_spacer)

	btn_transfer_tab = _create_action_button("➔ PORTA-MALAS", Vector2(156, 36))
	btn_transfer_tab.add_theme_font_size_override("font_size", 13)
	btn_transfer_tab.tooltip_text = "Transfere o item selecionado entre a Mochila e o Porta-Malas do Veículo"
	btn_transfer_tab.pressed.connect(_on_transfer_tab_pressed)
	tabs_hbox.add_child(btn_transfer_tab)

	btn_open_trade = _create_action_button("🤝 TROCAR (P2P)", Vector2(150, 36))
	btn_open_trade.add_theme_font_size_override("font_size", 13)
	btn_open_trade.tooltip_text = "Abre a bancada de troca segura com jogador próximo (Anti-Dupe)"
	btn_open_trade.pressed.connect(func() -> void:
		trade_modal.visible = true
		_refresh_trade_modal()
	)
	tabs_hbox.add_child(btn_open_trade)

	# Outer rounded border frame around the 6x5 grid (matches reference border)
	var grid_frame := PanelContainer.new()
	var frame_style := StyleBoxFlat.new()
	frame_style.bg_color = Color(0.08, 0.09, 0.09, 0.55)
	frame_style.border_width_left = 1
	frame_style.border_width_top = 1
	frame_style.border_width_right = 1
	frame_style.border_width_bottom = 1
	frame_style.border_color = Color(0.32, 0.34, 0.33, 0.85)
	frame_style.corner_radius_top_left = 8
	frame_style.corner_radius_top_right = 8
	frame_style.corner_radius_bottom_left = 8
	frame_style.corner_radius_bottom_right = 8
	frame_style.content_margin_left = 12
	frame_style.content_margin_top = 12
	frame_style.content_margin_right = 12
	frame_style.content_margin_bottom = 12
	grid_frame.add_theme_stylebox_override("panel", frame_style)
	left_vbox.add_child(grid_frame)

	var grid := GridContainer.new()
	grid.columns = 6
	grid.add_theme_constant_override("h_separation", 10)
	grid.add_theme_constant_override("v_separation", 10)
	grid_frame.add_child(grid)

	grid_slot_nodes.clear()
	for i in range(InventoryData.GRID_SIZE):
		var slot := InventorySlot.new("GRID", i, Vector2(88, 88))
		slot.slot_clicked.connect(_on_slot_clicked)
		slot.slot_double_clicked.connect(_on_slot_double_clicked)
		slot.slot_dropped.connect(_on_slot_dropped)
		grid.add_child(slot)
		grid_slot_nodes.append(slot)

	# Bottom Action Row: USE | SPLIT | INFO | TRASH
	var actions_hbox := HBoxContainer.new()
	actions_hbox.add_theme_constant_override("separation", 14)
	left_vbox.add_child(actions_hbox)

	btn_use = _create_action_button("USE", Vector2(154, 44))
	btn_use.pressed.connect(_on_use_pressed)
	actions_hbox.add_child(btn_use)

	btn_split = _create_action_button("SPLIT", Vector2(154, 44))
	btn_split.pressed.connect(_on_split_pressed)
	actions_hbox.add_child(btn_split)

	btn_info = _create_action_button("INFO", Vector2(154, 44))
	btn_info.pressed.connect(_on_info_pressed)
	actions_hbox.add_child(btn_info)

	btn_trash = _create_trash_button(Vector2(88, 44))
	btn_trash.pressed.connect(_on_trash_pressed)
	actions_hbox.add_child(btn_trash)

	# =========================================================================
	# RIGHT BLOCK: PLAYER HEADER + OUTFIT PRESETS + 6 ACC SLOTS & AVATAR + STATUS
	# =========================================================================
	var right_vbox := VBoxContainer.new()
	right_vbox.add_theme_constant_override("separation", 8)
	main_hbox.add_child(right_vbox)

	# Player Info Header (ID/UID, Name, Level, EXP, VIP Coins & Dirty Money)
	lbl_player_stats = Label.new()
	lbl_player_stats.add_theme_font_size_override("font_size", 16)
	lbl_player_stats.add_theme_color_override("font_color", Color(0.95, 0.97, 0.96, 1.0))
	lbl_player_stats.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
	lbl_player_stats.add_theme_constant_override("outline_size", 4)
	lbl_player_stats.add_theme_constant_override("line_spacing", -2)
	right_vbox.add_child(lbl_player_stats)

	# 3 Saved Outfit Presets Row (Roupa 1, 2 e 3 - Bengod PDF Spec)
	var presets_hbox := HBoxContainer.new()
	presets_hbox.add_theme_constant_override("separation", 8)
	presets_hbox.alignment = BoxContainer.ALIGNMENT_CENTER
	right_vbox.add_child(presets_hbox)

	preset_buttons.clear()
	for p_idx in range(InventoryData.OUTFIT_PRESETS_COUNT):
		var p_btn := _create_action_button("Roupa %d" % (p_idx + 1), Vector2(84, 30))
		p_btn.add_theme_font_size_override("font_size", 12)
		var captured_idx := p_idx
		p_btn.pressed.connect(func() -> void:
			inv_data.apply_outfit_preset(captured_idx)
		)
		presets_hbox.add_child(p_btn)
		preset_buttons.append(p_btn)

	btn_save_preset = _create_action_button("💾 Salvar Atual", Vector2(104, 30))
	btn_save_preset.add_theme_font_size_override("font_size", 12)
	btn_save_preset.tooltip_text = "Salva os acessórios atualmente equipados no slot de Roupa ativo"
	btn_save_preset.pressed.connect(func() -> void:
		inv_data.save_current_to_outfit_preset(inv_data.active_outfit_preset)
	)
	presets_hbox.add_child(btn_save_preset)

	# Middle Area: Left 3 Acc Slots | Character Avatar | Right 3 Acc Slots
	var char_area_hbox := HBoxContainer.new()
	char_area_hbox.add_theme_constant_override("separation", 22)
	char_area_hbox.alignment = BoxContainer.ALIGNMENT_CENTER
	right_vbox.add_child(char_area_hbox)

	# Left Accessory Column: NECK, MASK, SHOULDER
	var left_acc_col := VBoxContainer.new()
	left_acc_col.add_theme_constant_override("separation", 22)
	left_acc_col.alignment = BoxContainer.ALIGNMENT_CENTER
	char_area_hbox.add_child(left_acc_col)

	for key in ["NECK", "MASK", "SHOULDER"]:
		var acc_slot := InventorySlot.new("ACC", key, Vector2(88, 88))
		acc_slot.set_watermark(InventoryData.ACC_SLOT_LABELS.get(key, key))
		acc_slot.slot_clicked.connect(_on_slot_clicked)
		acc_slot.slot_double_clicked.connect(_on_slot_double_clicked)
		acc_slot.slot_dropped.connect(_on_slot_dropped)
		left_acc_col.add_child(acc_slot)
		acc_slot_nodes[key] = acc_slot

	# Center Character Preview with live equipped accessories
	character_preview = CharacterPreview.new()
	char_area_hbox.add_child(character_preview)

	# Right Accessory Column: HEAD, BAG, WAIST
	var right_acc_col := VBoxContainer.new()
	right_acc_col.add_theme_constant_override("separation", 22)
	right_acc_col.alignment = BoxContainer.ALIGNMENT_CENTER
	char_area_hbox.add_child(right_acc_col)

	for key in ["HEAD", "BAG", "WAIST"]:
		var acc_slot := InventorySlot.new("ACC", key, Vector2(88, 88))
		acc_slot.set_watermark(InventoryData.ACC_SLOT_LABELS.get(key, key))
		acc_slot.slot_clicked.connect(_on_slot_clicked)
		acc_slot.slot_double_clicked.connect(_on_slot_double_clicked)
		acc_slot.slot_dropped.connect(_on_slot_dropped)
		right_acc_col.add_child(acc_slot)
		acc_slot_nodes[key] = acc_slot

	# Bottom Status Bar: Heart 95% | Armor 85% | Hunger 82%
	var status_hbox := HBoxContainer.new()
	status_hbox.alignment = BoxContainer.ALIGNMENT_CENTER
	status_hbox.add_theme_constant_override("separation", 56)
	right_vbox.add_child(status_hbox)

	var health_box := _create_status_indicator("res://assets/icons/ui_heart.svg", "95%")
	lbl_health_val = health_box["label"]
	status_hbox.add_child(health_box["container"])

	var armor_box := _create_status_indicator("res://assets/icons/ui_armor.svg", "85%")
	lbl_armor_val = armor_box["label"]
	status_hbox.add_child(armor_box["container"])

	var hunger_box := _create_status_indicator("res://assets/icons/ui_hunger.svg", "82%")
	lbl_hunger_val = hunger_box["label"]
	status_hbox.add_child(hunger_box["container"])

	_build_modals()


func _create_tab_button(icon_path: String, active: bool) -> Dictionary:
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 4)

	var btn := Button.new()
	btn.custom_minimum_size = Vector2(54, 42)
	btn.flat = true
	btn.focus_mode = Control.FOCUS_NONE
	btn.icon = load(icon_path)
	btn.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	btn.expand_icon = true
	vbox.add_child(btn)

	var indicator := ColorRect.new()
	indicator.custom_minimum_size = Vector2(54, 3)
	indicator.color = Color(1, 1, 1, 1) if active else Color(1, 1, 1, 0)
	vbox.add_child(indicator)

	return {"container": vbox, "button": btn, "indicator": indicator}


func _create_action_button(text: String, min_size: Vector2) -> Button:
	var btn := Button.new()
	btn.text = text
	btn.custom_minimum_size = min_size
	btn.focus_mode = Control.FOCUS_NONE
	btn.add_theme_font_size_override("font_size", 16)
	btn.add_theme_color_override("font_color", Color(0.84, 0.86, 0.85, 1.0))
	btn.add_theme_color_override("font_hover_color", Color(1.0, 1.0, 1.0, 1.0))
	btn.add_theme_color_override("font_disabled_color", Color(0.45, 0.47, 0.46, 0.6))

	var style_norm := StyleBoxFlat.new()
	style_norm.bg_color = Color(0.28, 0.30, 0.29, 0.85)
	style_norm.corner_radius_top_left = 5
	style_norm.corner_radius_top_right = 5
	style_norm.corner_radius_bottom_left = 5
	style_norm.corner_radius_bottom_right = 5

	var style_hov := style_norm.duplicate()
	style_hov.bg_color = Color(0.36, 0.39, 0.38, 0.95)

	var style_press := style_norm.duplicate()
	style_press.bg_color = Color(0.22, 0.24, 0.23, 1.0)

	var style_dis := style_norm.duplicate()
	style_dis.bg_color = Color(0.18, 0.20, 0.19, 0.55)

	btn.add_theme_stylebox_override("normal", style_norm)
	btn.add_theme_stylebox_override("hover", style_hov)
	btn.add_theme_stylebox_override("pressed", style_press)
	btn.add_theme_stylebox_override("disabled", style_dis)
	return btn


func _create_trash_button(min_size: Vector2) -> Button:
	var btn := _create_action_button("", min_size)
	btn.icon = load("res://assets/icons/ui_trash.svg")
	btn.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	btn.expand_icon = true
	btn.tooltip_text = "Descartar item selecionado"
	return btn


func _create_small_utility_button(text: String) -> Button:
	var btn := _create_action_button(text, Vector2(210, 28))
	btn.add_theme_font_size_override("font_size", 12)
	return btn


func _create_status_indicator(icon_path: String, initial_text: String) -> Dictionary:
	var vbox := VBoxContainer.new()
	vbox.alignment = BoxContainer.ALIGNMENT_CENTER
	vbox.add_theme_constant_override("separation", 4)

	var tex := TextureRect.new()
	tex.custom_minimum_size = Vector2(42, 42)
	tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tex.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	tex.texture = load(icon_path)
	vbox.add_child(tex)

	var lbl := Label.new()
	lbl.text = initial_text
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl.add_theme_font_size_override("font_size", 19)
	lbl.add_theme_color_override("font_color", Color(0.96, 0.97, 0.96, 1.0))
	lbl.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	lbl.add_theme_constant_override("outline_size", 4)
	vbox.add_child(lbl)

	return {"container": vbox, "label": lbl}


func _build_modals() -> void:
	var modal_style := StyleBoxFlat.new()
	modal_style.bg_color = Color(0.10, 0.12, 0.11, 0.98)
	modal_style.border_width_left = 2
	modal_style.border_width_top = 2
	modal_style.border_width_right = 2
	modal_style.border_width_bottom = 2
	modal_style.border_color = Color(0.85, 0.72, 0.26, 1.0)
	modal_style.corner_radius_top_left = 8
	modal_style.corner_radius_top_right = 8
	modal_style.corner_radius_bottom_left = 8
	modal_style.corner_radius_bottom_right = 8
	modal_style.content_margin_left = 18
	modal_style.content_margin_top = 16
	modal_style.content_margin_right = 18
	modal_style.content_margin_bottom = 16

	# SPLIT MODAL
	split_modal = PanelContainer.new()
	split_modal.visible = false
	split_modal.custom_minimum_size = Vector2(320, 170)
	split_modal.set_anchors_preset(Control.PRESET_CENTER)
	split_modal.offset_left = -160
	split_modal.offset_top = -85
	split_modal.offset_right = 160
	split_modal.offset_bottom = 85
	split_modal.add_theme_stylebox_override("panel", modal_style)
	add_child(split_modal)

	var split_vbox := VBoxContainer.new()
	split_vbox.add_theme_constant_override("separation", 12)
	split_modal.add_child(split_vbox)

	var split_title := Label.new()
	split_title.text = "DIVIDIR PILHA (SPLIT)"
	split_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	split_title.add_theme_font_size_override("font_size", 16)
	split_vbox.add_child(split_title)

	split_amount_lbl = Label.new()
	split_amount_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	split_amount_lbl.add_theme_font_size_override("font_size", 15)
	split_vbox.add_child(split_amount_lbl)

	split_slider = HSlider.new()
	split_slider.min_value = 1
	split_slider.step = 1
	split_slider.value_changed.connect(func(val: float) -> void:
		split_amount_lbl.text = "Quantidade para novo slot: %d" % int(val)
	)
	split_vbox.add_child(split_slider)

	var split_btns := HBoxContainer.new()
	split_btns.alignment = BoxContainer.ALIGNMENT_CENTER
	split_btns.add_theme_constant_override("separation", 16)
	split_vbox.add_child(split_btns)

	var btn_confirm_split := _create_action_button("CONFIRMAR", Vector2(125, 36))
	btn_confirm_split.pressed.connect(func() -> void:
		if selected_slot_type == "GRID":
			inv_data.split_item_at_grid(int(selected_slot_key), int(split_slider.value))
		split_modal.visible = false
	)
	split_btns.add_child(btn_confirm_split)

	var btn_cancel_split := _create_action_button("CANCELAR", Vector2(125, 36))
	btn_cancel_split.pressed.connect(func() -> void:
		split_modal.visible = false
	)
	split_btns.add_child(btn_cancel_split)

	# INFO MODAL
	info_modal = PanelContainer.new()
	info_modal.visible = false
	info_modal.custom_minimum_size = Vector2(380, 200)
	info_modal.set_anchors_preset(Control.PRESET_CENTER)
	info_modal.offset_left = -190
	info_modal.offset_top = -100
	info_modal.offset_right = 190
	info_modal.offset_bottom = 100
	info_modal.add_theme_stylebox_override("panel", modal_style)
	add_child(info_modal)

	var info_vbox := VBoxContainer.new()
	info_vbox.add_theme_constant_override("separation", 8)
	info_modal.add_child(info_vbox)

	info_title_lbl = Label.new()
	info_title_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	info_title_lbl.add_theme_font_size_override("font_size", 18)
	info_title_lbl.add_theme_color_override("font_color", Color(0.95, 0.82, 0.32, 1.0))
	info_vbox.add_child(info_title_lbl)

	info_cat_lbl = Label.new()
	info_cat_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	info_cat_lbl.add_theme_font_size_override("font_size", 13)
	info_cat_lbl.add_theme_color_override("font_color", Color(0.68, 0.74, 0.72, 1.0))
	info_vbox.add_child(info_cat_lbl)

	info_desc_lbl = Label.new()
	info_desc_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	info_desc_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	info_desc_lbl.size_flags_vertical = Control.SIZE_EXPAND_FILL
	info_desc_lbl.add_theme_font_size_override("font_size", 14)
	info_vbox.add_child(info_desc_lbl)

	var btn_close_info := _create_action_button("FECHAR", Vector2(120, 34))
	btn_close_info.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	btn_close_info.pressed.connect(func() -> void:
		info_modal.visible = false
	)
	info_vbox.add_child(btn_close_info)

	_build_trade_modal(modal_style)


func _build_trade_modal(modal_style: StyleBoxFlat) -> void:
	trade_modal = PanelContainer.new()
	trade_modal.visible = false
	trade_modal.custom_minimum_size = Vector2(680, 390)
	trade_modal.set_anchors_preset(Control.PRESET_CENTER)
	trade_modal.offset_left = -340
	trade_modal.offset_top = -195
	trade_modal.offset_right = 340
	trade_modal.offset_bottom = 195
	trade_modal.add_theme_stylebox_override("panel", modal_style)
	add_child(trade_modal)

	var root_vbox := VBoxContainer.new()
	root_vbox.add_theme_constant_override("separation", 12)
	trade_modal.add_child(root_vbox)

	var title_lbl := Label.new()
	title_lbl.text = "🤝 BANCADA DE TROCA SEGURA (PLAYER-TO-PLAYER — ANTI-DUPE)"
	title_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title_lbl.add_theme_font_size_override("font_size", 16)
	title_lbl.add_theme_color_override("font_color", Color(0.95, 0.82, 0.32, 1.0))
	root_vbox.add_child(title_lbl)

	var columns_hbox := HBoxContainer.new()
	columns_hbox.add_theme_constant_override("separation", 28)
	columns_hbox.alignment = BoxContainer.ALIGNMENT_CENTER
	root_vbox.add_child(columns_hbox)

	# LEFT SIDE: MY OFFER
	var my_vbox := VBoxContainer.new()
	my_vbox.add_theme_constant_override("separation", 8)
	columns_hbox.add_child(my_vbox)

	var my_hdr := Label.new()
	my_hdr.text = "SUA OFERTA (Sr Smoker — ID 106)"
	my_hdr.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	my_hdr.add_theme_font_size_override("font_size", 14)
	my_vbox.add_child(my_hdr)

	var my_grid := HBoxContainer.new()
	my_grid.add_theme_constant_override("separation", 8)
	my_grid.alignment = BoxContainer.ALIGNMENT_CENTER
	my_vbox.add_child(my_grid)

	trade_my_slot_nodes.clear()
	for i in range(InventoryData.TRADE_SLOTS_COUNT):
		var t_slot := InventorySlot.new("TRADE_MY", i, Vector2(68, 68))
		t_slot.set_watermark("Oferta %d" % (i + 1))
		var captured_i := i
		t_slot.slot_clicked.connect(func(_t: String, _k: Variant) -> void:
			inv_data.return_trade_item_to_bag(captured_i)
			_refresh_trade_modal()
		)
		my_grid.add_child(t_slot)
		trade_my_slot_nodes.append(t_slot)

	btn_trade_add_selected = _create_action_button("+ Incluir Item Selecionado da Mochila", Vector2(280, 32))
	btn_trade_add_selected.add_theme_font_size_override("font_size", 12)
	btn_trade_add_selected.pressed.connect(func() -> void:
		if selected_slot_type == "GRID" and inv_data.current_tab == "BAG":
			inv_data.move_bag_item_to_trade(int(selected_slot_key))
			_refresh_trade_modal()
		else:
			_show_toast("Selecione primeiro um item na sua Mochila Pessoal para incluir na troca.")
	)
	my_vbox.add_child(btn_trade_add_selected)

	var cur_hbox := HBoxContainer.new()
	cur_hbox.add_theme_constant_override("separation", 8)
	my_vbox.add_child(cur_hbox)

	var lbl_m := Label.new()
	lbl_m.text = "R$ Banco:"
	lbl_m.add_theme_font_size_override("font_size", 12)
	cur_hbox.add_child(lbl_m)

	trade_money_spin = SpinBox.new()
	trade_money_spin.min_value = 0
	trade_money_spin.max_value = 9999999
	trade_money_spin.step = 500
	trade_money_spin.custom_minimum_size = Vector2(100, 28)
	trade_money_spin.value_changed.connect(func(val: float) -> void:
		inv_data.set_trade_currency_offer(int(val), int(trade_coins_spin.value))
		_refresh_trade_modal()
	)
	cur_hbox.add_child(trade_money_spin)

	var lbl_c := Label.new()
	lbl_c.text = "Moedas VIP:"
	lbl_c.add_theme_font_size_override("font_size", 12)
	cur_hbox.add_child(lbl_c)

	trade_coins_spin = SpinBox.new()
	trade_coins_spin.min_value = 0
	trade_coins_spin.max_value = 99999
	trade_coins_spin.step = 5
	trade_coins_spin.custom_minimum_size = Vector2(82, 28)
	trade_coins_spin.value_changed.connect(func(val: float) -> void:
		inv_data.set_trade_currency_offer(int(trade_money_spin.value), int(val))
		_refresh_trade_modal()
	)
	cur_hbox.add_child(trade_coins_spin)

	lbl_trade_my_status = Label.new()
	lbl_trade_my_status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_trade_my_status.add_theme_font_size_override("font_size", 13)
	my_vbox.add_child(lbl_trade_my_status)

	# RIGHT SIDE: PARTNER OFFER
	var part_vbox := VBoxContainer.new()
	part_vbox.add_theme_constant_override("separation", 8)
	columns_hbox.add_child(part_vbox)

	var part_hdr := Label.new()
	part_hdr.text = "OFERTA DE Kauan_DNRP (ID 204)"
	part_hdr.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	part_hdr.add_theme_font_size_override("font_size", 14)
	part_vbox.add_child(part_hdr)

	var part_grid := HBoxContainer.new()
	part_grid.add_theme_constant_override("separation", 8)
	part_grid.alignment = BoxContainer.ALIGNMENT_CENTER
	part_vbox.add_child(part_grid)

	trade_partner_slot_nodes.clear()
	for i in range(InventoryData.TRADE_SLOTS_COUNT):
		var p_slot := InventorySlot.new("TRADE_PARTNER", i, Vector2(68, 68))
		p_slot.set_watermark("Parceiro %d" % (i + 1))
		part_grid.add_child(p_slot)
		trade_partner_slot_nodes.append(p_slot)

	lbl_trade_partner_offer = Label.new()
	lbl_trade_partner_offer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_trade_partner_offer.add_theme_font_size_override("font_size", 13)
	lbl_trade_partner_offer.add_theme_color_override("font_color", Color(0.85, 0.90, 0.88, 1.0))
	part_vbox.add_child(lbl_trade_partner_offer)

	lbl_trade_partner_status = Label.new()
	lbl_trade_partner_status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_trade_partner_status.add_theme_font_size_override("font_size", 13)
	part_vbox.add_child(lbl_trade_partner_status)

	var rule_note := Label.new()
	rule_note.text = "🔒 Regra Anti-Golpe: Qualquer alteração nos itens ou valores desmarca o PRONTO automaticamente. Clique num slot da sua oferta para devolver à mochila."
	rule_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	rule_note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	rule_note.add_theme_font_size_override("font_size", 11)
	rule_note.add_theme_color_override("font_color", Color(0.68, 0.75, 0.72, 0.9))
	root_vbox.add_child(rule_note)

	var footer_btns := HBoxContainer.new()
	footer_btns.alignment = BoxContainer.ALIGNMENT_CENTER
	footer_btns.add_theme_constant_override("separation", 16)
	root_vbox.add_child(footer_btns)

	btn_trade_ready = _create_action_button("MARCAR PRONTO", Vector2(165, 38))
	btn_trade_ready.add_theme_font_size_override("font_size", 13)
	btn_trade_ready.pressed.connect(func() -> void:
		inv_data.trade_my_ready = not inv_data.trade_my_ready
		_refresh_trade_modal()
	)
	footer_btns.add_child(btn_trade_ready)

	btn_trade_commit = _create_action_button("CONCLUIR TROCA", Vector2(175, 38))
	btn_trade_commit.add_theme_font_size_override("font_size", 13)
	btn_trade_commit.pressed.connect(func() -> void:
		if inv_data.execute_atomic_trade():
			_refresh_trade_modal()
			trade_modal.visible = false
	)
	footer_btns.add_child(btn_trade_commit)

	var btn_trade_cancel := _create_action_button("FECHAR / CANCELAR", Vector2(165, 38))
	btn_trade_cancel.add_theme_font_size_override("font_size", 13)
	btn_trade_cancel.pressed.connect(func() -> void:
		inv_data.cancel_trade_and_restore()
		trade_modal.visible = false
	)
	footer_btns.add_child(btn_trade_cancel)


func _refresh_trade_modal() -> void:
	if not trade_modal or not trade_modal.visible:
		return

	for i in range(InventoryData.TRADE_SLOTS_COUNT):
		var m_node := trade_my_slot_nodes[i]
		var m_entry = inv_data.trade_my_slots[i]
		if m_entry == null:
			m_node.set_slot_data(null, {}, "", false)
		else:
			var def := inv_data.get_item_def(m_entry["item_id"])
			var fmt := inv_data.format_amount(m_entry["item_id"], int(m_entry["amount"]))
			m_node.set_slot_data(m_entry, def, fmt, inv_data.is_ammo_colored(m_entry["item_id"]))

		var p_node := trade_partner_slot_nodes[i]
		var p_entry = inv_data.trade_partner_slots[i]
		if p_entry == null:
			p_node.set_slot_data(null, {}, "", false)
		else:
			var p_def := inv_data.get_item_def(p_entry["item_id"])
			var p_fmt := inv_data.format_amount(p_entry["item_id"], int(p_entry["amount"]))
			p_node.set_slot_data(p_entry, p_def, p_fmt, inv_data.is_ammo_colored(p_entry["item_id"]))

	lbl_trade_partner_offer.text = "Oferta Financeira:\n+ R$ %s (Banco) | + %d Moedas VIP" % [
		inv_data.format_thousands(int(inv_data.trade_partner_info.get("money_offer", 0))),
		int(inv_data.trade_partner_info.get("coins_offer", 0))
	]

	if inv_data.trade_my_ready:
		lbl_trade_my_status.text = "Status: ✅ PRONTO (Oferta Travada)"
		lbl_trade_my_status.add_theme_color_override("font_color", Color(0.42, 0.92, 0.54, 1.0))
		btn_trade_ready.text = "DESTRAVAR OFERTA"
	else:
		lbl_trade_my_status.text = "Status: ⏳ Editando Oferta..."
		lbl_trade_my_status.add_theme_color_override("font_color", Color(0.95, 0.78, 0.32, 1.0))
		btn_trade_ready.text = "MARCAR PRONTO"

	var p_ready := bool(inv_data.trade_partner_info.get("ready", true))
	lbl_trade_partner_status.text = "Status: ✅ PRONTO" if p_ready else "Status: ⏳ Aguardando..."
	lbl_trade_partner_status.add_theme_color_override("font_color", Color(0.42, 0.92, 0.54, 1.0) if p_ready else Color(0.95, 0.78, 0.32, 1.0))

	btn_trade_commit.disabled = not (inv_data.trade_my_ready and p_ready)


func _refresh_all() -> void:
	# Update tab visuals
	var is_bag := inv_data.current_tab == "BAG"
	tab_bag_btn.modulate = Color(1, 1, 1, 1) if is_bag else Color(0.55, 0.58, 0.57, 0.75)
	tab_vehicle_btn.modulate = Color(1, 1, 1, 1) if not is_bag else Color(0.55, 0.58, 0.57, 0.75)
	tab_bag_indicator.color = Color(1, 1, 1, 1) if is_bag else Color(1, 1, 1, 0)
	tab_vehicle_indicator.color = Color(1, 1, 1, 1) if not is_bag else Color(1, 1, 1, 0)

	btn_transfer_tab.text = "➔ PORTA-MALAS" if is_bag else "➔ MOCHILA"

	# Refresh 30 grid slots
	var active_slots := inv_data.get_active_slots()
	for i in range(InventoryData.GRID_SIZE):
		var slot_node := grid_slot_nodes[i]
		var entry = active_slots[i]
		if entry == null:
			slot_node.set_slot_data(null, {}, "", false)
		else:
			var item_id: String = entry["item_id"]
			var amount: int = int(entry["amount"])
			var def := inv_data.get_item_def(item_id)
			var fmt := inv_data.format_amount(item_id, amount)
			var ammo_col := inv_data.is_ammo_colored(item_id)
			slot_node.set_slot_data(entry, def, fmt, ammo_col)
		slot_node.set_selected(selected_slot_type == "GRID" and int(selected_slot_key) == i)

	# Refresh 6 accessory slots
	for key in InventoryData.ACC_SLOTS:
		var acc_node: InventorySlot = acc_slot_nodes[key]
		var entry = inv_data.equipped_accessories.get(key, null)
		if entry == null:
			acc_node.set_slot_data(null, {}, "", false)
		else:
			var item_id: String = entry["item_id"]
			var def := inv_data.get_item_def(item_id)
			acc_node.set_slot_data(entry, def, "", false)
		acc_node.set_selected(selected_slot_type == "ACC" and String(selected_slot_key) == key)

	# Highlight active outfit preset button
	for i in range(preset_buttons.size()):
		var p_btn := preset_buttons[i]
		if i == inv_data.active_outfit_preset:
			p_btn.modulate = Color(1.0, 0.92, 0.55, 1.0)
		else:
			p_btn.modulate = Color(0.82, 0.85, 0.84, 0.85)

	# Update character visual layers
	character_preview.update_equipped_visuals(inv_data.equipped_accessories, InventoryData.ITEMS)

	# Update player info & status bars (with Google UID, VIP Coins and Dirty Money)
	var p := inv_data.player_info
	lbl_player_stats.text = "ID: %d  |  UID: %s\nName: %s  |  Level: %d (EXP: %d/%d)\nMoedas VIP: %d  |  Dinheiro Sujo: R$ %s" % [
		int(p.get("id", 106)),
		String(p.get("google_uid", "G-106-DNRP")),
		String(p.get("name", "Sr Smoker")),
		int(p.get("level", 18)),
		int(p.get("exp_current", 52)),
		int(p.get("exp_max", 108)),
		int(p.get("vip_coins", 250)),
		inv_data.format_thousands(int(p.get("dirty_money", 45000)))
	]
	lbl_health_val.text = "%d%%" % int(p.get("health", 95))
	lbl_armor_val.text = "%d%%" % int(p.get("armor", 85))
	lbl_hunger_val.text = "%d%%" % int(p.get("hunger", 82))

	_update_action_buttons_state()
	_refresh_trade_modal()


func _get_selected_entry() -> Variant:
	if selected_slot_type == "GRID":
		var slots := inv_data.get_active_slots()
		var idx := int(selected_slot_key)
		if idx >= 0 and idx < slots.size():
			return slots[idx]
	elif selected_slot_type == "ACC":
		return inv_data.equipped_accessories.get(String(selected_slot_key), null)
	return null


func _update_action_buttons_state() -> void:
	var entry = _get_selected_entry()
	if entry == null:
		btn_use.text = "USE"
		btn_use.disabled = true
		btn_split.disabled = true
		btn_info.disabled = true
		btn_trash.disabled = true
		btn_transfer_tab.disabled = true
		return

	var def := inv_data.get_item_def(entry["item_id"])
	btn_info.disabled = false
	btn_trash.disabled = false

	if selected_slot_type == "ACC":
		btn_use.text = "UNEQUIP"
		btn_use.disabled = false
		btn_split.disabled = true
		btn_transfer_tab.disabled = true
	else:
		btn_transfer_tab.disabled = false
		var cat: String = def.get("category", "MISC")
		if cat == "ACCESSORY":
			btn_use.text = "EQUIP"
		else:
			btn_use.text = "USE"
		btn_use.disabled = false
		btn_split.disabled = not (def.get("stackable", false) and int(entry["amount"]) > 1)


func _clear_selection() -> void:
	selected_slot_type = ""
	selected_slot_key = -1


func _on_slot_clicked(slot_type: String, slot_key: Variant) -> void:
	selected_slot_type = slot_type
	selected_slot_key = slot_key
	_refresh_all()


func _on_slot_double_clicked(slot_type: String, slot_key: Variant) -> void:
	selected_slot_type = slot_type
	selected_slot_key = slot_key
	if slot_type == "GRID":
		inv_data.use_item_at_grid(int(slot_key))
	elif slot_type == "ACC":
		inv_data.unequip_accessory_to_grid(String(slot_key))


func _on_slot_dropped(source_type: String, source_key: Variant, target_type: String, target_key: Variant) -> void:
	if inv_data.handle_drop(source_type, source_key, target_type, target_key):
		selected_slot_type = target_type
		selected_slot_key = target_key
		_refresh_all()


func _on_transfer_tab_pressed() -> void:
	if selected_slot_type != "GRID":
		return
	if inv_data.transfer_item_between_bag_and_vehicle(int(selected_slot_key)):
		_clear_selection()
		_refresh_all()


func _on_use_pressed() -> void:
	var entry = _get_selected_entry()
	if entry == null:
		return
	if selected_slot_type == "GRID":
		inv_data.use_item_at_grid(int(selected_slot_key))
	elif selected_slot_type == "ACC":
		inv_data.unequip_accessory_to_grid(String(selected_slot_key))


func _on_split_pressed() -> void:
	if selected_slot_type != "GRID":
		return
	var entry = _get_selected_entry()
	if entry == null:
		return
	var total := int(entry["amount"])
	if total <= 1:
		return
	split_slider.min_value = 1
	split_slider.max_value = total - 1
	split_slider.value = maxi(1, int(total / 2))
	split_amount_lbl.text = "Quantidade para novo slot: %d" % int(split_slider.value)
	split_modal.visible = true


func _on_info_pressed() -> void:
	var entry = _get_selected_entry()
	if entry == null:
		return
	var def := inv_data.get_item_def(entry["item_id"])
	info_title_lbl.text = "%s (x%d)" % [def.get("name", "Item"), int(entry["amount"])]
	var acc_slot: String = def.get("acc_slot", "")
	var rarity: String = def.get("rarity", "COMMON")
	var tradeable_str := "Comercializável (P2P)" if def.get("tradeable", true) else "Uso Pessoal (Não Comercializável)"
	if acc_slot != "":
		info_cat_lbl.text = "Acessório (%s) | Raridade: %s | %s" % [
			InventoryData.ACC_SLOT_LABELS.get(acc_slot, acc_slot),
			rarity,
			tradeable_str
		]
	else:
		info_cat_lbl.text = "Categoria: %s | Raridade: %s | %s" % [
			def.get("category", "MISC"),
			rarity,
			tradeable_str
		]
	info_desc_lbl.text = def.get("description", "")
	info_modal.visible = true


func _on_trash_pressed() -> void:
	if selected_slot_type == "":
		return
	inv_data.delete_item(selected_slot_type, selected_slot_key)
	_clear_selection()
	_refresh_all()


func _show_toast(msg: String) -> void:
	if lbl_toast:
		lbl_toast.text = msg
