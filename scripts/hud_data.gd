class_name BasicHudData
extends RefCounted

signal hud_changed
signal chat_updated
signal action_requested(action_id: String)

const MAX_CHAT_HISTORY := 80
const VISIBLE_CLOSED_LINES := 7

var inv_data: InventoryData

var server_number: int = 3
var dnrp_coins: int = 0
var cash_amount: int = 1329
var bank_balance: int = 83699
var level: int = 4
var exp_current: int = 20
var exp_max: int = 24
var health: int = 100
var armor: int = 100
var hunger: int = 82

var player_id: int = 56
var player_name: String = "Junin_Trembala"

var gps_acquired: bool = true
var voip_active: bool = false
var chat_open: bool = false
var top_right_collapsed: bool = false
var cinema_mode: bool = false
var unread_notifications: int = 25

var weapon_index: int = 0
const WEAPONS := [
	{"id": "fist", "name": "Punho", "icon": "res://assets/icons/hud_fist.svg", "ammo": 0},
	{"id": "pistol", "name": "Pistola 9mm", "icon": "res://assets/icons/item_pistol.svg", "ammo": 17},
	{"id": "smg", "name": "SMG Tática", "icon": "res://assets/icons/item_smg.svg", "ammo": 90},
	{"id": "rifle", "name": "Fuzil 5.56", "icon": "res://assets/icons/item_rifle.svg", "ammo": 120},
]

var quests: Array[Dictionary] = [
	{"id": "q1", "title": "Boas-vindas ao Distrito Nobre", "desc": "Compre um celular na Loja 24/7.", "progress": "1/1", "done": true},
	{"id": "q2", "title": "Primeiro Corre na Cidade", "desc": "Trabalhe 10 minutos na Mina ou Construção.", "progress": "1/2", "done": false},
	{"id": "q3", "title": "Estilo Próprio", "desc": "Equipe pelo menos 1 acessório no inventário.", "progress": "0/1", "done": false},
]

# Array of { "bbcode": String, "raw": String, "kind": String }
var chat_messages: Array[Dictionary] = []
var sent_history: Array[String] = []
var history_cursor: int = -1


func _init(p_inv_data: InventoryData = null) -> void:
	inv_data = p_inv_data
	if inv_data != null:
		sync_from_inventory()
		inv_data.inventory_changed.connect(sync_from_inventory)
	_seed_default_chat()


func sync_from_inventory() -> void:
	if inv_data == null:
		return
	var p: Dictionary = inv_data.player_info
	player_id = int(p.get("id", player_id))
	var inv_name: String = str(p.get("name", ""))
	if inv_name != "":
		player_name = inv_name
	level = int(p.get("level", level))
	exp_current = int(p.get("exp_current", exp_current))
	exp_max = max(1, int(p.get("exp_max", exp_max)))
	health = clampi(int(p.get("health", health)), 0, 100)
	armor = clampi(int(p.get("armor", armor)), 0, 100)
	hunger = clampi(int(p.get("hunger", hunger)), 0, 100)
	dnrp_coins = int(p.get("vip_coins", dnrp_coins))
	bank_balance = inv_data.get_bank_balance()
	hud_changed.emit()


func _seed_default_chat() -> void:
	chat_messages.clear()
	add_chat_line("[color=#4ade80]Lista de comandos disponíveis: /help[/color]", "Lista de comandos disponíveis: /help", "system")
	add_chat_line("[color=#facc15][Informação][/color] [color=#ffffff]Você tem [/color][color=#ef4444]%d[/color][color=#ffffff] novas notificações. Para ver, digite o comando [/color][color=#4ade80]/notify[/color]" % unread_notifications, "Notificações pendentes", "notify")
	add_chat_line("[color=#60a5fa][Atenção a todas as unidades][/color] [color=#e5e7eb]Patrulha ativa próxima ao negócio 'Loja 24/7' (ID: 8).[/color]", "Alerta policial", "alert")
	emit_payday_block(474, 49, 237, bank_balance, false)
	add_chat_line("[color=#c084fc]%s Pegando documento[/color]" % player_name, "%s Pegando documento" % player_name, "me")


func add_chat_line(bbcode: String, raw: String, kind: String = "chat") -> void:
	chat_messages.append({"bbcode": bbcode, "raw": raw, "kind": kind})
	while chat_messages.size() > MAX_CHAT_HISTORY:
		chat_messages.remove_at(0)
	chat_updated.emit()


func emit_payday_block(salary: int, minutes: int, vip_bonus: int, bank_total: int, played_min_time: bool = false) -> void:
	add_chat_line("[color=#60a5fa]--------------------------- [ PayDay ] ---------------------------[/color]", "[ PayDay ]", "payday")
	add_chat_line("[color=#fb923c]Salário creditado: [/color][color=#4ade80]R$ %s[/color][color=#fb923c] por [/color][color=#f472b6]%d[/color][color=#fb923c] minutos de trabalho na organização[/color]" % [format_spaced_number(salary), minutes], "Salário PayDay", "payday")
	add_chat_line("[color=#fb923c]Com uma conta VIP, você teria ganhado adicionalmente: [/color][color=#4ade80]R$ %s[/color]" % format_spaced_number(vip_bonus), "VIP bônus", "payday")
	add_chat_line("[color=#facc15]No saldo bancário: [/color][color=#4ade80]R$ %s[/color]" % format_spaced_number(bank_total), "Saldo bancário", "payday")
	if not played_min_time:
		add_chat_line("[color=#fb923c]Você não recebeu experiência no jogo porque jogou por menos de 10 minutos[/color]", "EXP mínimo", "payday")


func submit_chat_input(raw_text: String, rng_seed: int = -1) -> String:
	var text := raw_text.strip_edges()
	if text == "":
		return ""

	sent_history.append(text)
	if sent_history.size() > 30:
		sent_history.remove_at(0)
	history_cursor = sent_history.size()

	var lower := text.to_lower()
	if lower.begins_with("/me "):
		var action := text.substr(4).strip_edges()
		if action == "":
			add_chat_line("[color=#f87171]Use: /me [ação][/color]", "Uso inválido de /me", "error")
			return "usage"
		add_chat_line("[color=#c084fc]%s %s[/color]" % [player_name, _escape_bbcode(action)], "%s %s" % [player_name, action], "me")
		return "me"

	if lower == "/me":
		add_chat_line("[color=#f87171]Use: /me [ação][/color]", "Uso inválido de /me", "error")
		return "usage"

	if lower.begins_with("/try "):
		var attempt := text.substr(5).strip_edges()
		if attempt == "":
			add_chat_line("[color=#f87171]Use: /try [ação][/color]", "Uso inválido de /try", "error")
			return "usage"
		var success: bool
		if rng_seed >= 0:
			success = (rng_seed % 2) == 0
		else:
			success = (randi() % 2) == 0
		var result_tag := "[color=#4ade80]Conseguiu[/color]" if success else "[color=#ef4444]Falhou[/color]"
		add_chat_line("[color=#c084fc]%s tentou %s[/color] [color=#d1d5db]((%s))[/color]" % [player_name, _escape_bbcode(attempt), result_tag], "/try " + attempt, "try")
		return "try_ok" if success else "try_fail"

	if lower == "/try":
		add_chat_line("[color=#f87171]Use: /try [ação][/color]", "Uso inválido de /try", "error")
		return "usage"

	if lower.begins_with("/do "):
		var desc := text.substr(4).strip_edges()
		if desc == "":
			add_chat_line("[color=#f87171]Use: /do [situação][/color]", "Uso inválido de /do", "error")
			return "usage"
		add_chat_line("[color=#93c5fd]* %s (( %s ))[/color]" % [_escape_bbcode(desc), player_name], "/do " + desc, "do")
		return "do"

	if lower == "/do":
		add_chat_line("[color=#f87171]Use: /do [situação][/color]", "Uso inválido de /do", "error")
		return "usage"

	if lower == "/notify":
		unread_notifications = 0
		add_chat_line("[color=#facc15][Notificações][/color] [color=#ffffff]Todas as notificações foram lidas. Próxima atualização da loja às 20:00.[/color]", "Notificações lidas", "notify")
		hud_changed.emit()
		return "notify"

	if lower == "/help":
		add_chat_line("[color=#4ade80][Ajuda Chat][/color] [color=#ffffff]/me [ação] | /try [tentativa] | /do [ambiente] | /notify | /payday | /limpar[/color]", "Ajuda", "system")
		return "help"

	if lower == "/payday":
		cash_amount += 474
		emit_payday_block(474, 49, 237, bank_balance, false)
		hud_changed.emit()
		return "payday"

	if lower == "/limpar" or lower == "/clear":
		chat_messages.clear()
		chat_updated.emit()
		return "clear"

	if text.begins_with("/"):
		add_chat_line("[color=#fbbf24][Comando][/color] [color=#ffffff]%s[/color]" % _escape_bbcode(text), text, "command")
		return "command"

	add_chat_line("[color=#60a5fa]%s(%d):[/color] [color=#ffffff]%s[/color]" % [player_name, player_id, _escape_bbcode(text)], text, "say")
	return "say"


func navigate_sent_history(direction: int) -> String:
	# direction: -1 = older (^), +1 = newer (v)
	if sent_history.is_empty():
		return ""
	if history_cursor < 0:
		history_cursor = sent_history.size()
	history_cursor = clampi(history_cursor + direction, 0, sent_history.size())
	if history_cursor >= sent_history.size():
		return ""
	return sent_history[history_cursor]


func toggle_chat() -> bool:
	chat_open = not chat_open
	hud_changed.emit()
	chat_updated.emit()
	return chat_open


func toggle_voip() -> bool:
	voip_active = not voip_active
	add_chat_line("[color=#4ade80][VOIP][/color] [color=#ffffff]Microfone %s.[/color]" % ("ativado" if voip_active else "silenciado"), "VOIP toggle", "system")
	hud_changed.emit()
	return voip_active


func toggle_gps() -> bool:
	gps_acquired = not gps_acquired
	hud_changed.emit()
	return gps_acquired


func toggle_top_right_collapse() -> bool:
	top_right_collapsed = not top_right_collapsed
	hud_changed.emit()
	return top_right_collapsed


func toggle_cinema_mode() -> bool:
	cinema_mode = not cinema_mode
	hud_changed.emit()
	return cinema_mode


func cycle_weapon() -> Dictionary:
	weapon_index = (weapon_index + 1) % WEAPONS.size()
	hud_changed.emit()
	return WEAPONS[weapon_index]


func get_current_weapon() -> Dictionary:
	return WEAPONS[clampi(weapon_index, 0, WEAPONS.size() - 1)]


func get_visible_chat_bbcode() -> String:
	var lines: Array[Dictionary] = chat_messages
	if not chat_open and chat_messages.size() > VISIBLE_CLOSED_LINES:
		lines = chat_messages.slice(chat_messages.size() - VISIBLE_CLOSED_LINES)
	var out: PackedStringArray = []
	for item in lines:
		out.append(str(item.get("bbcode", "")))
	return "\n".join(out)


static func format_spaced_number(value: int) -> String:
	var negative := value < 0
	var s := str(abs(value))
	var res := ""
	var count := 0
	for i in range(s.length() - 1, -1, -1):
		res = s[i] + res
		count += 1
		if count % 3 == 0 and i != 0:
			res = " " + res
	return ("-" + res) if negative else res


static func _escape_bbcode(txt: String) -> String:
	return txt.replace("[", "[lb]").replace("]", "[rb]")
