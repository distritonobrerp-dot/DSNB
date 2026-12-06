class_name BasicHudUI
extends Control

var inv_data: InventoryData
var hud_data: BasicHudData

var root_hud_layer: Control
var minimap: CircularMinimap

# Top-Left widgets
var lbl_cash: Label
var lbl_level_exp: Label
var bar_exp: ProgressBar
var bar_health: ProgressBar
var lbl_health: Label
var bar_armor: ProgressBar
var lbl_armor: Label
var bar_hunger: ProgressBar
var lbl_hunger: Label
var btn_weapon: Button
var weapon_icon: TextureRect
var btn_cardapio: Button
var btn_quests: Button
var btn_phone: Button

# Top-Right widgets
var top_right_collapsible: Control
var btn_collapse_tr: Button
var chevron_tr_icon: TextureRect
var btn_camera: Button
var lbl_coins: Label

# Bottom-Left & Bottom-Right widgets
var gps_box: Control
var btn_gps: Button
var lbl_gps: Label
var footer_box: Control
var lbl_identity: Label
var lbl_datetime: Label
var btn_voip: Button
var voip_style_off: StyleBoxFlat
var voip_style_on: StyleBoxFlat

# Chat widgets
var chat_container: Control
var chat_log: RichTextLabel
var btn_chat_toggle: Button
var chat_toggle_icon: TextureRect
var chat_input_area: Control
var chat_input: LineEdit
var btn_chat_notes: Button
var btn_hist_up: Button
var btn_hist_down: Button
var btn_rp_me: Button
var btn_rp_try: Button
var btn_rp_do: Button

# Modals & Integrated Inventory
var cardapio_modal: PanelContainer
var quests_modal: PanelContainer
var quests_list_box: VBoxContainer
var phone_modal: PanelContainer
var lbl_phone_bank: Label
var inventory_overlay: Control
var inventory_instance: Control
var btn_close_inventory: Button

var _clock_accum: float = 0.0


func _ready() -> void:
	inv_data = InventoryData.new()
	hud_data = BasicHudData.new(inv_data)

	_build_backdrop()
	root_hud_layer = Control.new()
	root_hud_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	root_hud_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root_hud_layer)

	_build_top_left_hud()
	_build_chat_panel()
	_build_top_right_hud()
	_build_bottom_left_hud()
	_build_bottom_right_hud()
	_build_modals()
	_build_inventory_overlay()

	hud_data.hud_changed.connect(_refresh_hud)
	hud_data.chat_updated.connect(_refresh_chat)
	_refresh_hud()
	_refresh_chat()


func _process(delta: float) -> void:
	_clock_accum += delta
	if _clock_accum >= 15.0:
		_clock_accum = 0.0
		_update_datetime_label()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		var key_ev := event as InputEventKey
		if key_ev.keycode == KEY_T and (chat_input == null or not chat_input.has_focus()) and not inventory_overlay.visible:
			_on_chat_toggle_pressed()
			get_viewport().set_input_as_handled()
		elif key_ev.keycode == KEY_TAB or (key_ev.keycode == KEY_I and (chat_input == null or not chat_input.has_focus())):
			_toggle_inventory_overlay(false)
			get_viewport().set_input_as_handled()
		elif key_ev.keycode == KEY_ESCAPE:
			if inventory_overlay.visible:
				inventory_overlay.visible = false
			elif hud_data.chat_open:
				hud_data.toggle_chat()
			_close_small_modals()


func _make_box_style(bg: Color, border: Color = Color(1, 1, 1, 0.14), border_w: int = 1, radius: int = 10) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.border_color = border
	sb.border_width_left = border_w
	sb.border_width_top = border_w
	sb.border_width_right = border_w
	sb.border_width_bottom = border_w
	sb.corner_radius_top_left = radius
	sb.corner_radius_top_right = radius
	sb.corner_radius_bottom_left = radius
	sb.corner_radius_bottom_right = radius
	return sb


func _build_backdrop() -> void:
	# Simulated world ground backdrop (transparent/replaceable when mounted over 3D game world)
	var bg := ColorRect.new()
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.color = Color(0.32, 0.29, 0.23, 1.0)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)

	var sky := ColorRect.new()
	sky.set_anchors_preset(Control.PRESET_TOP_WIDE)
	sky.anchor_bottom = 0.42
	sky.color = Color(0.55, 0.62, 0.68, 0.72)
	sky.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(sky)

	var road := ColorRect.new()
	road.set_anchors_preset(Control.PRESET_FULL_RECT)
	road.anchor_top = 0.40
	road.anchor_bottom = 0.56
	road.color = Color(0.24, 0.24, 0.25, 0.85)
	road.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(road)


func _build_top_left_hud() -> void:
	var wrapper := Control.new()
	wrapper.position = Vector2(18, 14)
	wrapper.size = Vector2(360, 224)
	wrapper.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_hud_layer.add_child(wrapper)

	# Translucent teal-slate backing card matching "Parte do mini mapa e informações básicas.jpg"
	var card := Panel.new()
	card.position = Vector2(0, 0)
	card.size = Vector2(246, 162)
	card.add_theme_stylebox_override("panel", _make_box_style(Color(0.11, 0.26, 0.24, 0.76), Color(0.24, 0.42, 0.39, 0.45), 1, 12))
	wrapper.add_child(card)

	lbl_cash = Label.new()
	lbl_cash.position = Vector2(14, 6)
	lbl_cash.size = Vector2(175, 28)
	lbl_cash.text = "R$ 1 329"
	lbl_cash.add_theme_font_size_override("font_size", 21)
	lbl_cash.add_theme_color_override("font_color", Color(0.96, 0.98, 0.96))
	lbl_cash.add_theme_constant_override("outline_size", 2)
	lbl_cash.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.75))
	card.add_child(lbl_cash)

	# Trophy + LVL/EXP bar
	var trophy := TextureRect.new()
	trophy.position = Vector2(12, 36)
	trophy.size = Vector2(18, 18)
	trophy.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	trophy.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	trophy.texture = load("res://assets/icons/hud_trophy.svg")
	card.add_child(trophy)

	bar_exp = ProgressBar.new()
	bar_exp.position = Vector2(35, 37)
	bar_exp.size = Vector2(148, 16)
	bar_exp.max_value = 100
	bar_exp.value = 83
	bar_exp.show_percentage = false
	bar_exp.add_theme_stylebox_override("background", _make_box_style(Color(0.28, 0.24, 0.08, 0.85), Color(0, 0, 0, 0.4), 1, 8))
	bar_exp.add_theme_stylebox_override("fill", _make_box_style(Color(0.95, 0.82, 0.08, 1.0), Color(0, 0, 0, 0), 0, 8))
	card.add_child(bar_exp)

	lbl_level_exp = Label.new()
	lbl_level_exp.set_anchors_preset(Control.PRESET_FULL_RECT)
	lbl_level_exp.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_level_exp.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lbl_level_exp.text = "LVL 4 [EXP 20/24]"
	lbl_level_exp.add_theme_font_size_override("font_size", 10)
	lbl_level_exp.add_theme_color_override("font_color", Color(0.08, 0.08, 0.08))
	bar_exp.add_child(lbl_level_exp)

	# Three vital bars: Health (red), Armor (gray), Hunger (orange)
	var vitals_specs := [
		{"icon": "res://assets/icons/ui_heart.svg", "y": 60, "fill": Color(0.93, 0.16, 0.23, 1.0), "val": 100},
		{"icon": "res://assets/icons/ui_armor.svg", "y": 79, "fill": Color(0.75, 0.78, 0.81, 1.0), "val": 100},
		{"icon": "res://assets/icons/ui_hunger.svg", "y": 98, "fill": Color(0.96, 0.68, 0.24, 1.0), "val": 82},
	]
	var vital_refs := []
	for spec in vitals_specs:
		var ic := TextureRect.new()
		ic.position = Vector2(12, float(spec["y"]) - 1.0)
		ic.size = Vector2(15, 15)
		ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		ic.texture = load(str(spec["icon"]))
		card.add_child(ic)

		var pb := ProgressBar.new()
		pb.position = Vector2(33, float(spec["y"]))
		pb.size = Vector2(138, 13)
		pb.max_value = 100
		pb.value = float(spec["val"])
		pb.show_percentage = false
		pb.add_theme_stylebox_override("background", _make_box_style(Color(0.10, 0.14, 0.14, 0.88), Color(0, 0, 0, 0.65), 1, 6))
		pb.add_theme_stylebox_override("fill", _make_box_style(spec["fill"], Color(0, 0, 0, 0), 0, 6))
		card.add_child(pb)

		var lbl := Label.new()
		lbl.set_anchors_preset(Control.PRESET_FULL_RECT)
		lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		lbl.text = str(spec["val"])
		lbl.add_theme_font_size_override("font_size", 11)
		lbl.add_theme_color_override("font_color", Color(1, 1, 1))
		lbl.add_theme_constant_override("outline_size", 2)
		lbl.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.7))
		pb.add_child(lbl)
		vital_refs.append([pb, lbl])

	bar_health = vital_refs[0][0]; lbl_health = vital_refs[0][1]
	bar_armor = vital_refs[1][0]; lbl_armor = vital_refs[1][1]
	bar_hunger = vital_refs[2][0]; lbl_hunger = vital_refs[2][1]

	# Weapon / Fist button below vital bars
	btn_weapon = Button.new()
	btn_weapon.position = Vector2(54, 114)
	btn_weapon.size = Vector2(48, 44)
	btn_weapon.flat = true
	btn_weapon.tooltip_text = "Trocar arma / punho"
	btn_weapon.pressed.connect(func(): hud_data.cycle_weapon())
	card.add_child(btn_weapon)

	weapon_icon = TextureRect.new()
	weapon_icon.set_anchors_preset(Control.PRESET_FULL_RECT)
	weapon_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	weapon_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	weapon_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	weapon_icon.texture = load("res://assets/icons/hud_fist.svg")
	btn_weapon.add_child(weapon_icon)

	# Circular Minimap overlapped on right half of the top-left block
	minimap = CircularMinimap.new()
	minimap.position = Vector2(184, 12)
	minimap.size = Vector2(154, 154)
	wrapper.add_child(minimap)

	# Bottom shortcut row: Cardápio | Quests | Celular
	var row := HBoxContainer.new()
	row.position = Vector2(0, 174)
	row.size = Vector2(342, 42)
	row.add_theme_constant_override("separation", 8)
	wrapper.add_child(row)

	btn_cardapio = _create_shortcut_button("Cardápio", "res://assets/icons/hud_cardapio.svg", Color(0.11, 0.25, 0.23, 0.88), 132)
	btn_cardapio.pressed.connect(_on_cardapio_pressed)
	row.add_child(btn_cardapio)

	btn_quests = _create_shortcut_button("Quests", "res://assets/icons/hud_quests.svg", Color(0.24, 0.16, 0.20, 0.88), 132)
	btn_quests.pressed.connect(_on_quests_pressed)
	row.add_child(btn_quests)

	btn_phone = _create_shortcut_button("", "res://assets/icons/hud_phone.svg", Color(0.20, 0.15, 0.14, 0.88), 46)
	btn_phone.tooltip_text = "Celular"
	btn_phone.pressed.connect(_on_phone_pressed)
	row.add_child(btn_phone)


func _create_shortcut_button(label_text: String, icon_path: String, bg_color: Color, min_w: float) -> Button:
	var btn := Button.new()
	btn.custom_minimum_size = Vector2(min_w, 40)
	var sb_n := _make_box_style(bg_color, Color(1, 1, 1, 0.14), 1, 8)
	var sb_h := _make_box_style(bg_color.lightened(0.12), Color(1, 1, 1, 0.35), 1, 8)
	btn.add_theme_stylebox_override("normal", sb_n)
	btn.add_theme_stylebox_override("hover", sb_h)
	btn.add_theme_stylebox_override("pressed", sb_h)

	var hbox := HBoxContainer.new()
	hbox.set_anchors_preset(Control.PRESET_FULL_RECT)
	hbox.alignment = BoxContainer.ALIGNMENT_CENTER
	hbox.add_theme_constant_override("separation", 8)
	hbox.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn.add_child(hbox)

	var ic := TextureRect.new()
	ic.custom_minimum_size = Vector2(20, 20)
	ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ic.texture = load(icon_path)
	ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hbox.add_child(ic)

	if label_text != "":
		var lbl := Label.new()
		lbl.text = label_text
		lbl.add_theme_font_size_override("font_size", 15)
		lbl.add_theme_color_override("font_color", Color(0.96, 0.96, 0.96))
		lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		hbox.add_child(lbl)

	return btn


func _build_chat_panel() -> void:
	chat_container = Control.new()
	chat_container.position = Vector2(390, 12)
	chat_container.size = Vector2(730, 245)
	chat_container.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_hud_layer.add_child(chat_container)

	# Chat history RichTextLabel (transparent background when closed, legible dark outline matching Chat fechado.jpg)
	chat_log = RichTextLabel.new()
	chat_log.position = Vector2(0, 2)
	chat_log.size = Vector2(688, 150)
	chat_log.bbcode_enabled = true
	chat_log.scroll_following = true
	chat_log.fit_content = false
	chat_log.add_theme_font_size_override("normal_font_size", 13)
	chat_log.add_theme_constant_override("outline_size", 3)
	chat_log.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.95))
	chat_container.add_child(chat_log)

	# Circular chevron button at top-right of chat area
	btn_chat_toggle = Button.new()
	btn_chat_toggle.position = Vector2(692, 6)
	btn_chat_toggle.size = Vector2(28, 28)
	btn_chat_toggle.tooltip_text = "Abrir / Fechar Chat (T)"
	btn_chat_toggle.add_theme_stylebox_override("normal", _make_box_style(Color(0.08, 0.09, 0.10, 0.72), Color(1, 1, 1, 0.2), 1, 14))
	btn_chat_toggle.add_theme_stylebox_override("hover", _make_box_style(Color(0.16, 0.18, 0.20, 0.9), Color(1, 1, 1, 0.4), 1, 14))
	btn_chat_toggle.pressed.connect(_on_chat_toggle_pressed)
	chat_container.add_child(btn_chat_toggle)

	chat_toggle_icon = TextureRect.new()
	chat_toggle_icon.set_anchors_preset(Control.PRESET_CENTER)
	chat_toggle_icon.offset_left = -8; chat_toggle_icon.offset_top = -8
	chat_toggle_icon.offset_right = 8; chat_toggle_icon.offset_bottom = 8
	chat_toggle_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	chat_toggle_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	chat_toggle_icon.texture = load("res://assets/icons/hud_chevron_down.svg")
	chat_toggle_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn_chat_toggle.add_child(chat_toggle_icon)

	# Expanded Chat Controls ("Chat Aberto.jpg": input box, notepad button, ^ v history arrows, /me /try /do chips)
	chat_input_area = Control.new()
	chat_input_area.position = Vector2(0, 158)
	chat_input_area.size = Vector2(726, 84)
	chat_container.add_child(chat_input_area)

	var input_row := HBoxContainer.new()
	input_row.position = Vector2(0, 0)
	input_row.size = Vector2(726, 40)
	input_row.add_theme_constant_override("separation", 6)
	chat_input_area.add_child(input_row)

	chat_input = LineEdit.new()
	chat_input.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	chat_input.placeholder_text = "Sua mensagem..."
	chat_input.add_theme_stylebox_override("normal", _make_box_style(Color(0.06, 0.07, 0.08, 0.78), Color(1, 1, 1, 0.18), 1, 6))
	chat_input.add_theme_stylebox_override("focus", _make_box_style(Color(0.08, 0.10, 0.12, 0.90), Color(0.45, 0.75, 0.95, 0.7), 1, 6))
	chat_input.add_theme_color_override("font_color", Color(1, 1, 1))
	chat_input.add_theme_color_override("font_placeholder_color", Color(0.68, 0.70, 0.72))
	chat_input.text_submitted.connect(_on_chat_submitted)
	input_row.add_child(chat_input)

	btn_chat_notes = _create_chat_icon_btn("res://assets/icons/hud_notepad.svg", "Notificações /notify")
	btn_chat_notes.pressed.connect(func(): hud_data.submit_chat_input("/notify"))
	input_row.add_child(btn_chat_notes)

	btn_hist_up = _create_chat_icon_btn("res://assets/icons/hud_chevron_up.svg", "Mensagem anterior no histórico")
	btn_hist_up.pressed.connect(func():
		chat_input.text = hud_data.navigate_sent_history(-1)
		chat_input.caret_column = chat_input.text.length()
	)
	input_row.add_child(btn_hist_up)

	btn_hist_down = _create_chat_icon_btn("res://assets/icons/hud_chevron_down.svg", "Próxima mensagem no histórico")
	btn_hist_down.pressed.connect(func():
		chat_input.text = hud_data.navigate_sent_history(1)
		chat_input.caret_column = chat_input.text.length()
	)
	input_row.add_child(btn_hist_down)

	# /me, /try, /do shortcut pills below input bar
	var chips_row := HBoxContainer.new()
	chips_row.position = Vector2(0, 46)
	chips_row.size = Vector2(240, 30)
	chips_row.add_theme_constant_override("separation", 6)
	chat_input_area.add_child(chips_row)

	btn_rp_me = _create_rp_chip("/me")
	btn_rp_try = _create_rp_chip("/try")
	btn_rp_do = _create_rp_chip("/do")
	chips_row.add_child(btn_rp_me)
	chips_row.add_child(btn_rp_try)
	chips_row.add_child(btn_rp_do)


func _create_chat_icon_btn(icon_path: String, tip: String) -> Button:
	var btn := Button.new()
	btn.custom_minimum_size = Vector2(54, 40)
	btn.tooltip_text = tip
	btn.add_theme_stylebox_override("normal", _make_box_style(Color(0.08, 0.09, 0.10, 0.78), Color(1, 1, 1, 0.16), 1, 6))
	btn.add_theme_stylebox_override("hover", _make_box_style(Color(0.18, 0.20, 0.22, 0.90), Color(1, 1, 1, 0.35), 1, 6))
	var ic := TextureRect.new()
	ic.set_anchors_preset(Control.PRESET_CENTER)
	ic.offset_left = -11; ic.offset_top = -11; ic.offset_right = 11; ic.offset_bottom = 11
	ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ic.texture = load(icon_path)
	ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn.add_child(ic)
	return btn


func _create_rp_chip(prefix: String) -> Button:
	var btn := Button.new()
	btn.text = prefix
	btn.custom_minimum_size = Vector2(56, 28)
	btn.add_theme_font_size_override("font_size", 13)
	btn.add_theme_color_override("font_color", Color(0.95, 0.95, 0.95))
	btn.add_theme_stylebox_override("normal", _make_box_style(Color(0.06, 0.07, 0.08, 0.85), Color(1, 1, 1, 0.18), 1, 6))
	btn.add_theme_stylebox_override("hover", _make_box_style(Color(0.28, 0.18, 0.42, 0.92), Color(0.75, 0.52, 0.98, 0.7), 1, 6))
	btn.pressed.connect(func(): _insert_chat_prefix(prefix + " "))
	return btn


func _build_top_right_hud() -> void:
	var box := Control.new()
	box.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	box.offset_left = -220; box.offset_top = 12
	box.offset_right = -18; box.offset_bottom = 135
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_hud_layer.add_child(box)

	btn_collapse_tr = Button.new()
	btn_collapse_tr.position = Vector2(20, 6)
	btn_collapse_tr.size = Vector2(28, 28)
	btn_collapse_tr.tooltip_text = "Recolher / Expandir topo direito"
	btn_collapse_tr.add_theme_stylebox_override("normal", _make_box_style(Color(0.08, 0.09, 0.10, 0.72), Color(1, 1, 1, 0.18), 1, 14))
	btn_collapse_tr.pressed.connect(func(): hud_data.toggle_top_right_collapse())
	box.add_child(btn_collapse_tr)

	chevron_tr_icon = TextureRect.new()
	chevron_tr_icon.set_anchors_preset(Control.PRESET_CENTER)
	chevron_tr_icon.offset_left = -8; chevron_tr_icon.offset_top = -8; chevron_tr_icon.offset_right = 8; chevron_tr_icon.offset_bottom = 8
	chevron_tr_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	chevron_tr_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	chevron_tr_icon.texture = load("res://assets/icons/hud_chevron_up.svg")
	chevron_tr_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn_collapse_tr.add_child(chevron_tr_icon)

	top_right_collapsible = Control.new()
	top_right_collapsible.position = Vector2(126, 2)
	top_right_collapsible.size = Vector2(76, 120)
	top_right_collapsible.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(top_right_collapsible)

	btn_camera = Button.new()
	btn_camera.position = Vector2(22, 0)
	btn_camera.size = Vector2(32, 28)
	btn_camera.flat = true
	btn_camera.tooltip_text = "Modo Foto / Ocultar HUD"
	btn_camera.pressed.connect(func(): hud_data.toggle_cinema_mode())
	top_right_collapsible.add_child(btn_camera)

	var cam_ic := TextureRect.new()
	cam_ic.set_anchors_preset(Control.PRESET_FULL_RECT)
	cam_ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	cam_ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	cam_ic.texture = load("res://assets/icons/hud_camera.svg")
	cam_ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn_camera.add_child(cam_ic)

	var coin_rect := TextureRect.new()
	coin_rect.position = Vector2(6, 30)
	coin_rect.size = Vector2(64, 64)
	coin_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	coin_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	coin_rect.texture = load("res://assets/icons/hud_coin.svg")
	top_right_collapsible.add_child(coin_rect)

	lbl_coins = Label.new()
	lbl_coins.position = Vector2(0, 96)
	lbl_coins.size = Vector2(76, 22)
	lbl_coins.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_coins.text = "0"
	lbl_coins.add_theme_font_size_override("font_size", 16)
	lbl_coins.add_theme_color_override("font_color", Color(1, 1, 1))
	lbl_coins.add_theme_constant_override("outline_size", 3)
	lbl_coins.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
	top_right_collapsible.add_child(lbl_coins)


func _build_bottom_left_hud() -> void:
	gps_box = Control.new()
	gps_box.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	gps_box.offset_left = 26; gps_box.offset_top = -126
	gps_box.offset_right = 210; gps_box.offset_bottom = -64
	root_hud_layer.add_child(gps_box)

	btn_gps = Button.new()
	btn_gps.set_anchors_preset(Control.PRESET_FULL_RECT)
	btn_gps.flat = true
	btn_gps.tooltip_text = "Alternar GPS"
	btn_gps.pressed.connect(func(): hud_data.toggle_gps())
	gps_box.add_child(btn_gps)

	var gps_row := HBoxContainer.new()
	gps_row.set_anchors_preset(Control.PRESET_FULL_RECT)
	gps_row.add_theme_constant_override("separation", 8)
	gps_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn_gps.add_child(gps_row)

	var pin_bg := PanelContainer.new()
	pin_bg.custom_minimum_size = Vector2(36, 36)
	pin_bg.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	pin_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pin_bg.add_theme_stylebox_override("panel", _make_box_style(Color(0.30, 0.14, 0.15, 0.65), Color(0.86, 0.18, 0.18, 0.45), 1, 18))
	gps_row.add_child(pin_bg)

	var pin := TextureRect.new()
	pin.custom_minimum_size = Vector2(22, 22)
	pin.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pin.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	pin.texture = load("res://assets/icons/hud_gps.svg")
	pin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pin_bg.add_child(pin)

	lbl_gps = Label.new()
	lbl_gps.text = "GPS\nADQUIRIDO"
	lbl_gps.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lbl_gps.add_theme_font_size_override("font_size", 12)
	lbl_gps.add_theme_color_override("font_color", Color(0.95, 0.95, 0.95))
	lbl_gps.add_theme_constant_override("outline_size", 2)
	lbl_gps.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
	lbl_gps.mouse_filter = Control.MOUSE_FILTER_IGNORE
	gps_row.add_child(lbl_gps)

	# Bottom-Left Player & Server Identity bar
	footer_box = HBoxContainer.new()
	footer_box.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	footer_box.offset_left = 44; footer_box.offset_top = -36
	footer_box.offset_right = 560; footer_box.offset_bottom = -10
	footer_box.add_theme_constant_override("separation", 8)
	footer_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_hud_layer.add_child(footer_box)

	var crown := TextureRect.new()
	crown.custom_minimum_size = Vector2(20, 20)
	crown.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	crown.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	crown.texture = load("res://assets/icons/hud_crown.svg")
	footer_box.add_child(crown)

	var flag := TextureRect.new()
	flag.custom_minimum_size = Vector2(22, 16)
	flag.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	flag.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	flag.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	flag.texture = load("res://assets/icons/hud_flag_br.svg")
	footer_box.add_child(flag)

	lbl_identity = Label.new()
	lbl_identity.text = "#3 Junin_Trembala (56)"
	lbl_identity.add_theme_font_size_override("font_size", 13)
	lbl_identity.add_theme_color_override("font_color", Color(0.96, 0.96, 0.96))
	lbl_identity.add_theme_constant_override("outline_size", 2)
	lbl_identity.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	footer_box.add_child(lbl_identity)

	lbl_datetime = Label.new()
	lbl_datetime.add_theme_font_size_override("font_size", 13)
	lbl_datetime.add_theme_color_override("font_color", Color(0.92, 0.92, 0.92))
	lbl_datetime.add_theme_constant_override("outline_size", 2)
	lbl_datetime.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	footer_box.add_child(lbl_datetime)
	_update_datetime_label()


func _build_bottom_right_hud() -> void:
	voip_style_off = _make_box_style(Color(0.11, 0.11, 0.10, 0.72), Color(1, 1, 1, 0.15), 2, 42)
	voip_style_on = _make_box_style(Color(0.08, 0.42, 0.22, 0.90), Color(0.30, 0.92, 0.50, 0.95), 3, 42)

	btn_voip = Button.new()
	btn_voip.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_voip.offset_left = -265; btn_voip.offset_top = -124
	btn_voip.offset_right = -181; btn_voip.offset_bottom = -40
	btn_voip.tooltip_text = "Ativar / Desativar Microfone (VOIP)"
	btn_voip.add_theme_stylebox_override("normal", voip_style_off)
	btn_voip.add_theme_stylebox_override("hover", _make_box_style(Color(0.18, 0.19, 0.18, 0.85), Color(1, 1, 1, 0.35), 2, 42))
	btn_voip.pressed.connect(func(): hud_data.toggle_voip())
	root_hud_layer.add_child(btn_voip)

	var mic := TextureRect.new()
	mic.set_anchors_preset(Control.PRESET_CENTER)
	mic.offset_left = -20; mic.offset_top = -20; mic.offset_right = 20; mic.offset_bottom = 20
	mic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	mic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	mic.texture = load("res://assets/icons/hud_mic.svg")
	mic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	btn_voip.add_child(mic)


func _build_modals() -> void:
	# Cardápio Modal
	cardapio_modal = _create_popup_panel("Cardápio Rápido", Vector2(300, 290))
	var card_vb := cardapio_modal.get_meta("body") as VBoxContainer
	var actions := [
		["Abrir Inventário (Mochila / ACC)", func(): _toggle_inventory_overlay(false)],
		["Abrir Porta-Malas", func(): _toggle_inventory_overlay(true)],
		["Simular PayDay no Chat", func(): hud_data.submit_chat_input("/payday"); _close_small_modals()],
		["Abrir / Fechar Chat (T)", func(): hud_data.toggle_chat(); _close_small_modals()],
		["Fechar", func(): _close_small_modals()]
	]
	for act in actions:
		var b := Button.new()
		b.text = act[0]
		b.custom_minimum_size = Vector2(0, 36)
		b.pressed.connect(act[1])
		card_vb.add_child(b)

	# Quests Modal
	quests_modal = _create_popup_panel("Quests Ativas (Guia DNRP)", Vector2(380, 270))
	quests_list_box = quests_modal.get_meta("body") as VBoxContainer
	_rebuild_quests_list()

	# Phone Modal
	phone_modal = _create_popup_panel("Celular Rápido", Vector2(280, 240))
	var phone_vb := phone_modal.get_meta("body") as VBoxContainer
	lbl_phone_bank = Label.new()
	lbl_phone_bank.text = "Saldo Banco: R$ 83 699"
	phone_vb.add_child(lbl_phone_bank)
	var b_gps := Button.new(); b_gps.text = "Alternar GPS"; b_gps.pressed.connect(func(): hud_data.toggle_gps())
	var b_not := Button.new(); b_not.text = "Ler Notificações (/notify)"; b_not.pressed.connect(func(): hud_data.submit_chat_input("/notify"))
	var b_cls := Button.new(); b_cls.text = "Guardar Celular"; b_cls.pressed.connect(_close_small_modals)
	phone_vb.add_child(b_gps)
	phone_vb.add_child(b_not)
	phone_vb.add_child(b_cls)


func _create_popup_panel(title_text: String, modal_size: Vector2) -> PanelContainer:
	var pc := PanelContainer.new()
	pc.visible = false
	pc.custom_minimum_size = modal_size
	pc.set_anchors_preset(Control.PRESET_CENTER)
	pc.offset_left = -modal_size.x * 0.5; pc.offset_top = -modal_size.y * 0.5
	pc.offset_right = modal_size.x * 0.5; pc.offset_bottom = modal_size.y * 0.5
	pc.add_theme_stylebox_override("panel", _make_box_style(Color(0.08, 0.11, 0.11, 0.95), Color(0.32, 0.62, 0.58, 0.6), 2, 12))
	add_child(pc)

	var margin := MarginContainer.new()
	for side in ["margin_left", "margin_right", "margin_top", "margin_bottom"]:
		margin.add_theme_constant_override(side, 14)
	pc.add_child(margin)

	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 10)
	margin.add_child(vb)

	var ttl := Label.new()
	ttl.text = title_text
	ttl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ttl.add_theme_font_size_override("font_size", 16)
	ttl.add_theme_color_override("font_color", Color(0.95, 0.85, 0.35))
	vb.add_child(ttl)

	var body := VBoxContainer.new()
	body.add_theme_constant_override("separation", 8)
	vb.add_child(body)
	pc.set_meta("body", body)
	return pc


func _rebuild_quests_list() -> void:
	for c in quests_list_box.get_children():
		c.queue_free()
	for q in hud_data.quests:
		var lbl := Label.new()
		var mark := "[OK]" if bool(q.get("done", false)) else "[%s]" % str(q.get("progress", "0/1"))
		lbl.text = "%s %s\n   %s" % [mark, str(q.get("title", "")), str(q.get("desc", ""))]
		lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		lbl.add_theme_font_size_override("font_size", 13)
		lbl.add_theme_color_override("font_color", Color(0.55, 0.95, 0.65) if bool(q.get("done", false)) else Color(0.92, 0.92, 0.92))
		quests_list_box.add_child(lbl)
	var b := Button.new()
	b.text = "Fechar"
	b.pressed.connect(_close_small_modals)
	quests_list_box.add_child(b)


func _build_inventory_overlay() -> void:
	inventory_overlay = Control.new()
	inventory_overlay.visible = false
	inventory_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(inventory_overlay)

	var inv_scene := load("res://scenes/main_inventory.tscn") as PackedScene
	if inv_scene != null:
		inventory_instance = inv_scene.instantiate()
		inventory_overlay.add_child(inventory_instance)
		# Share same InventoryData instance when available
		if "inv_data" in inventory_instance and inventory_instance.inv_data != null:
			inv_data = inventory_instance.inv_data
			hud_data.inv_data = inv_data
			if not inv_data.inventory_changed.is_connected(hud_data.sync_from_inventory):
				inv_data.inventory_changed.connect(hud_data.sync_from_inventory)
			hud_data.sync_from_inventory()

	btn_close_inventory = Button.new()
	btn_close_inventory.text = "Fechar Inventário (TAB)"
	btn_close_inventory.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	btn_close_inventory.offset_left = -210; btn_close_inventory.offset_top = 14
	btn_close_inventory.offset_right = -18; btn_close_inventory.offset_bottom = 48
	btn_close_inventory.add_theme_stylebox_override("normal", _make_box_style(Color(0.55, 0.14, 0.18, 0.92), Color(1, 1, 1, 0.3), 1, 8))
	btn_close_inventory.pressed.connect(func(): inventory_overlay.visible = false)
	inventory_overlay.add_child(btn_close_inventory)


func _toggle_inventory_overlay(open_trunk: bool) -> void:
	_close_small_modals()
	if inventory_instance != null and "inv_data" in inventory_instance and inventory_instance.inv_data != null:
		inventory_instance.inv_data.current_tab = "VEHICLE" if open_trunk else "BAG"
		if inventory_instance.has_method("_refresh_all"):
			inventory_instance._refresh_all()
	inventory_overlay.visible = not inventory_overlay.visible or open_trunk


func _close_small_modals() -> void:
	cardapio_modal.visible = false
	quests_modal.visible = false
	phone_modal.visible = false


func _on_cardapio_pressed() -> void:
	var target := not cardapio_modal.visible
	_close_small_modals()
	cardapio_modal.visible = target


func _on_quests_pressed() -> void:
	var target := not quests_modal.visible
	_close_small_modals()
	_rebuild_quests_list()
	quests_modal.visible = target


func _on_phone_pressed() -> void:
	var target := not phone_modal.visible
	_close_small_modals()
	lbl_phone_bank.text = "Saldo Banco: R$ %s" % BasicHudData.format_spaced_number(hud_data.bank_balance)
	phone_modal.visible = target


func _on_chat_toggle_pressed() -> void:
	hud_data.toggle_chat()
	if hud_data.chat_open and chat_input != null and is_inside_tree():
		chat_input.grab_focus()


func _insert_chat_prefix(prefix: String) -> void:
	if not hud_data.chat_open:
		hud_data.toggle_chat()
	chat_input.text = prefix
	if is_inside_tree():
		chat_input.grab_focus()
	chat_input.caret_column = chat_input.text.length()


func _on_chat_submitted(text: String) -> void:
	hud_data.submit_chat_input(text)
	chat_input.clear()


func _update_datetime_label() -> void:
	if lbl_datetime == null:
		return
	var dt := Time.get_datetime_dict_from_system()
	lbl_datetime.text = "%02d.%02d.%04d, %02d:%02d" % [dt.day, dt.month, dt.year, dt.hour, dt.minute]


func _refresh_hud() -> void:
	lbl_cash.text = "R$ %s" % BasicHudData.format_spaced_number(hud_data.cash_amount)
	lbl_level_exp.text = "LVL %d [EXP %d/%d]" % [hud_data.level, hud_data.exp_current, hud_data.exp_max]
	bar_exp.value = clampf((float(hud_data.exp_current) / float(max(1, hud_data.exp_max))) * 100.0, 0.0, 100.0)

	bar_health.value = hud_data.health
	lbl_health.text = str(hud_data.health)
	bar_armor.value = hud_data.armor
	lbl_armor.text = str(hud_data.armor)
	bar_hunger.value = hud_data.hunger
	lbl_hunger.text = str(hud_data.hunger)

	var w: Dictionary = hud_data.get_current_weapon()
	weapon_icon.texture = load(str(w.get("icon", "res://assets/icons/hud_fist.svg")))
	btn_weapon.tooltip_text = "%s (clique para trocar)" % str(w.get("name", "Punho"))

	minimap.set_gps_active(hud_data.gps_acquired)
	gps_box.modulate = Color(1, 1, 1, 1) if hud_data.gps_acquired else Color(0.55, 0.55, 0.55, 0.65)
	lbl_gps.text = "GPS\nADQUIRIDO" if hud_data.gps_acquired else "GPS\nDESLIGADO"

	lbl_coins.text = BasicHudData.format_spaced_number(hud_data.dnrp_coins)
	lbl_identity.text = "#%d %s (%d)" % [hud_data.server_number, hud_data.player_name, hud_data.player_id]
	btn_voip.add_theme_stylebox_override("normal", voip_style_on if hud_data.voip_active else voip_style_off)

	top_right_collapsible.visible = not hud_data.top_right_collapsed
	chevron_tr_icon.texture = load("res://assets/icons/hud_chevron_down.svg" if hud_data.top_right_collapsed else "res://assets/icons/hud_chevron_up.svg")

	# Cinema mode hides clutter except camera button to restore
	var show_all := not hud_data.cinema_mode
	chat_container.visible = show_all
	gps_box.visible = show_all
	btn_voip.visible = show_all


func _refresh_chat() -> void:
	chat_log.text = hud_data.get_visible_chat_bbcode()
	chat_input_area.visible = hud_data.chat_open
	chat_toggle_icon.texture = load("res://assets/icons/hud_chevron_up.svg" if hud_data.chat_open else "res://assets/icons/hud_chevron_down.svg")
	chat_log.size.y = 152.0 if hud_data.chat_open else 170.0
