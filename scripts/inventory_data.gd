class_name InventoryData
extends RefCounted

signal inventory_changed
signal status_message(text: String)

const SAVE_DIR := "res://save_data"
const SAVE_PATH_EDITOR := "res://save_data/inventory_save.json"
const SAVE_PATH_RUNTIME := "user://inventory_save.json"
const GRID_SIZE := 30
const TRADE_SLOTS_COUNT := 4
const OUTFIT_PRESETS_COUNT := 3

# Accessory slot keys ordered: Left column (0..2), Right column (3..5)
const ACC_SLOTS := ["NECK", "MASK", "SHOULDER", "HEAD", "BAG", "WAIST"]

const ACC_SLOT_LABELS := {
	"NECK": "Pescoço",
	"MASK": "Máscara",
	"SHOULDER": "Ombro / Pet",
	"HEAD": "Cabeça",
	"BAG": "Bolsa",
	"WAIST": "Cintura"
}

const ITEMS := {
	"phone": {
		"id": "phone",
		"name": "Smartphone Tecnológico",
		"category": "MISC",
		"acc_slot": "",
		"icon": "res://assets/icons/item_phone.svg",
		"stackable": false,
		"max_stack": 1,
		"ammo_style": false,
		"tradeable": false,
		"rarity": "COMMON",
		"description": "Celular pessoal (WhatsApp, Instagram, Spotify, GPS e Banco)."
	},
	"bank_card": {
		"id": "bank_card",
		"name": "Cartão Bancário",
		"category": "CURRENCY",
		"acc_slot": "",
		"icon": "res://assets/icons/item_bank_card.svg",
		"stackable": true,
		"max_stack": 9999999,
		"ammo_style": false,
		"space_thousands": true,
		"tradeable": false,
		"rarity": "COMMON",
		"description": "Saldo bancário limpo disponível na conta corrente do Distrito Nobre."
	},
	"car_keys": {
		"id": "car_keys",
		"name": "Chaves de Veículo",
		"category": "MISC",
		"acc_slot": "",
		"icon": "res://assets/icons/item_car_keys.svg",
		"stackable": true,
		"max_stack": 20,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Molho de chaves e controles de tranca automotiva."
	},
	"black_shirt": {
		"id": "black_shirt",
		"name": "Camisa Preta Básica",
		"category": "ACCESSORY",
		"acc_slot": "NECK",
		"icon": "res://assets/icons/item_black_shirt.svg",
		"stackable": true,
		"max_stack": 20,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Conjunto fixo casual. Pode ser equipado no slot de vestimenta/pescoço."
	},
	"pistol": {
		"id": "pistol",
		"name": "Pistola 9mm",
		"category": "WEAPON",
		"acc_slot": "",
		"icon": "res://assets/icons/item_pistol.svg",
		"stackable": false,
		"max_stack": 120,
		"ammo_style": true,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Pistola semiautomática calibre 9mm com carregador acoplado."
	},
	"balaclava": {
		"id": "balaclava",
		"name": "Balaclava Tática",
		"category": "ACCESSORY",
		"acc_slot": "MASK",
		"icon": "res://assets/icons/item_balaclava.svg",
		"stackable": true,
		"max_stack": 20,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Touca ninja branca. Equipa no slot de Máscara."
	},
	"toolbox": {
		"id": "toolbox",
		"name": "Caixa de Ferramentas",
		"category": "CONSUMABLE",
		"acc_slot": "",
		"icon": "res://assets/icons/item_toolbox.svg",
		"stackable": true,
		"max_stack": 50,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Kit mecânico completo para reparo de veículos ou abertura de caixas."
	},
	"screwdrivers": {
		"id": "screwdrivers",
		"name": "Kit Gazua / Lockpick",
		"category": "MISC",
		"acc_slot": "",
		"icon": "res://assets/icons/item_screwdrivers.svg",
		"stackable": true,
		"max_stack": 25,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Conjunto de gazuas para lockpick de veículos e encaminhamento ao desmanche."
	},
	"smg": {
		"id": "smg",
		"name": "Submetralhadora MP5",
		"category": "WEAPON",
		"acc_slot": "",
		"icon": "res://assets/icons/item_smg.svg",
		"stackable": false,
		"max_stack": 180,
		"ammo_style": true,
		"tradeable": true,
		"rarity": "SILVER",
		"description": "Submetralhadora compacta de alta cadência."
	},
	"armor_vest": {
		"id": "armor_vest",
		"name": "Colete Balístico",
		"category": "CONSUMABLE",
		"acc_slot": "",
		"icon": "res://assets/icons/item_armor_vest.svg",
		"stackable": true,
		"max_stack": 10,
		"ammo_style": false,
		"effect_type": "armor",
		"effect_value": 25,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Restaura +25% de proteção de colete ao usar."
	},
	"medkit": {
		"id": "medkit",
		"name": "Kit Médico",
		"category": "CONSUMABLE",
		"acc_slot": "",
		"icon": "res://assets/icons/item_medkit.svg",
		"stackable": true,
		"max_stack": 10,
		"ammo_style": false,
		"effect_type": "health",
		"effect_value": 30,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Primeiros socorros. Restaura +30% de vida ao usar."
	},
	"food_plate": {
		"id": "food_plate",
		"name": "Prato Executivo",
		"category": "CONSUMABLE",
		"acc_slot": "",
		"icon": "res://assets/icons/item_food_plate.svg",
		"stackable": true,
		"max_stack": 64,
		"ammo_style": false,
		"effect_type": "hunger",
		"effect_value": 18,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Refeição completa. Restaura +18% de fome ao usar."
	},
	"knife": {
		"id": "knife",
		"name": "Faca Tática",
		"category": "WEAPON",
		"acc_slot": "",
		"icon": "res://assets/icons/item_knife.svg",
		"stackable": false,
		"max_stack": 100,
		"ammo_style": true,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Lâmina de combate corpo a corpo (durabilidade em amarelo)."
	},
	"crown_mask": {
		"id": "crown_mask",
		"name": "Máscara Rei Dourada",
		"category": "ACCESSORY",
		"acc_slot": "MASK",
		"icon": "res://assets/icons/item_crown_mask.svg",
		"stackable": false,
		"max_stack": 1,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "GOLD",
		"description": "Máscara dourada com coroa (Caixa de Ouro). Equipa no slot de Máscara."
	},
	"black_hat": {
		"id": "black_hat",
		"name": "Chapéu Fedora Preto",
		"category": "ACCESSORY",
		"acc_slot": "HEAD",
		"icon": "res://assets/icons/item_black_hat.svg",
		"stackable": false,
		"max_stack": 1,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "SILVER",
		"description": "Chapéu clássico escuro. Equipa no slot de Cabeça."
	},
	"donuts": {
		"id": "donuts",
		"name": "Caixa de Donuts",
		"category": "CONSUMABLE",
		"acc_slot": "",
		"icon": "res://assets/icons/item_donuts.svg",
		"stackable": true,
		"max_stack": 12,
		"ammo_style": false,
		"effect_type": "hunger",
		"effect_value": 15,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Rosquinhas doces glaceadas. Restaura +15% de fome."
	},
	"rifle": {
		"id": "rifle",
		"name": "Fuzil de Assalto M4",
		"category": "WEAPON",
		"acc_slot": "",
		"icon": "res://assets/icons/item_rifle.svg",
		"stackable": false,
		"max_stack": 300,
		"ammo_style": true,
		"tradeable": true,
		"rarity": "GOLD",
		"description": "Fuzil automático calibre 5.56mm com 150 munições."
	},
	"clown_mask": {
		"id": "clown_mask",
		"name": "Máscara de Palhaço",
		"category": "ACCESSORY",
		"acc_slot": "MASK",
		"icon": "res://assets/icons/item_clown_mask.svg",
		"stackable": false,
		"max_stack": 1,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "SILVER",
		"description": "Máscara clássica de assalto. Equipa no slot de Máscara."
	},
	"jerrycan": {
		"id": "jerrycan",
		"name": "Galão de Combustível",
		"category": "CONSUMABLE",
		"acc_slot": "",
		"icon": "res://assets/icons/item_jerrycan.svg",
		"stackable": true,
		"max_stack": 50,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "COMMON",
		"description": "Galão militar com 27 litros de gasolina."
	},
	"acc_scarf": {
		"id": "acc_scarf",
		"name": "Cachecol Listrado",
		"category": "ACCESSORY",
		"acc_slot": "NECK",
		"icon": "res://assets/icons/acc_scarf.svg",
		"stackable": false,
		"max_stack": 1,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "SILVER",
		"description": "Cachecol estiloso equipado no pescoço do personagem."
	},
	"acc_dali_mask": {
		"id": "acc_dali_mask",
		"name": "Máscara Salvador Dalí",
		"category": "ACCESSORY",
		"acc_slot": "MASK",
		"icon": "res://assets/icons/acc_dali_mask.svg",
		"stackable": false,
		"max_stack": 1,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "GOLD",
		"description": "Máscara icônica com bigode. Equipa no slot de Máscara."
	},
	"acc_eagle": {
		"id": "acc_eagle",
		"name": "Águia de Ombro (Pet VIP)",
		"category": "ACCESSORY",
		"acc_slot": "SHOULDER",
		"icon": "res://assets/icons/acc_eagle.svg",
		"stackable": false,
		"max_stack": 1,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "DIAMOND",
		"description": "Águia companheira exclusiva (Caixa Diamante) pousada no ombro."
	},
	"acc_hair_crown": {
		"id": "acc_hair_crown",
		"name": "Coroa Sombria / Cabelo",
		"category": "ACCESSORY",
		"acc_slot": "HEAD",
		"icon": "res://assets/icons/acc_hair_crown.svg",
		"stackable": false,
		"max_stack": 1,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "DIAMOND",
		"description": "Acessório raro de cabeça. Equipa no slot Superior Direito."
	},
	"acc_crossbody_bag": {
		"id": "acc_crossbody_bag",
		"name": "Shoulder Bag Neon",
		"category": "ACCESSORY",
		"acc_slot": "BAG",
		"icon": "res://assets/icons/acc_crossbody_bag.svg",
		"stackable": false,
		"max_stack": 1,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "GOLD",
		"description": "Bolsa transversal estilizada. Equipa no slot de Bolsa."
	},
	"acc_waist_lantern": {
		"id": "acc_waist_lantern",
		"name": "Amuleto / Lanterna Jade",
		"category": "ACCESSORY",
		"acc_slot": "WAIST",
		"icon": "res://assets/icons/acc_waist_lantern.svg",
		"stackable": false,
		"max_stack": 1,
		"ammo_style": false,
		"tradeable": true,
		"rarity": "DIAMOND",
		"description": "Acessório pendente de cintura com brilho verde."
	}
}

var player_info := {
	"id": 106,
	"google_uid": "G-106-DNRP",
	"name": "Sr Smoker",
	"role": "CEO / DEV",
	"level": 18,
	"exp_current": 52,
	"exp_max": 108,
	"health": 95,
	"armor": 85,
	"hunger": 82,
	"vip_coins": 250,
	"dirty_money": 45000
}

# Active tab: "BAG" or "VEHICLE"
var current_tab := "BAG"

# 30 slots for personal bag, 30 slots for vehicle trunk
var bag_slots: Array = []
var vehicle_slots: Array = []

# Equipped accessories dictionary: slot_key -> { "item_id": String, "amount": int } or null
var equipped_accessories: Dictionary = {}

# 3 Saved Outfit Presets (Roupa 1, 2 e 3 from Bengod's PDF spec)
var outfit_presets: Array = [null, null, null]
var active_outfit_preset: int = 0

# Player-to-Player Trade Session State (Requested by Kauan on 26/11 + 3rd Dev PDF)
var trade_partner_info := {
	"id": 204,
	"google_uid": "G-204-DNRP",
	"name": "Kauan_DNRP",
	"money_offer": 15000,
	"coins_offer": 20,
	"ready": true
}
var trade_my_slots: Array = [null, null, null, null]
var trade_partner_slots: Array = [
	{"item_id": "crown_mask", "amount": 1},
	{"item_id": "rifle", "amount": 150},
	null,
	null
]
var trade_my_money_offer: int = 0
var trade_my_coins_offer: int = 0
var trade_my_ready: bool = false


func _init() -> void:
	if not load_from_disk():
		reset_to_reference_defaults()


func get_active_slots() -> Array:
	return bag_slots if current_tab == "BAG" else vehicle_slots


func get_item_def(item_id: String) -> Dictionary:
	return ITEMS.get(item_id, {})


func get_bank_balance() -> int:
	var total := 0
	for entry in bag_slots:
		if entry != null and entry.get("item_id", "") == "bank_card":
			total += int(entry.get("amount", 0))
	return total


func set_bank_balance(new_amount: int) -> void:
	for i in range(bag_slots.size()):
		var entry = bag_slots[i]
		if entry != null and entry.get("item_id", "") == "bank_card":
			entry["amount"] = maxi(0, new_amount)
			return
	if new_amount > 0:
		var free_idx := find_first_empty_slot(bag_slots)
		if free_idx != -1:
			bag_slots[free_idx] = {"item_id": "bank_card", "amount": new_amount}


func reset_to_reference_defaults() -> void:
	bag_slots.clear()
	vehicle_slots.clear()
	for i in range(GRID_SIZE):
		bag_slots.append(null)
		vehicle_slots.append(null)

	# Populate exact 6x5 layout from inventario.jpeg
	# Row 1 (indices 0..5)
	bag_slots[0] = {"item_id": "phone", "amount": 1}
	bag_slots[1] = {"item_id": "bank_card", "amount": 746895}
	bag_slots[2] = {"item_id": "car_keys", "amount": 5}
	bag_slots[3] = {"item_id": "black_shirt", "amount": 6}
	bag_slots[4] = {"item_id": "pistol", "amount": 35}
	bag_slots[5] = {"item_id": "pistol", "amount": 35}

	# Row 2 (indices 6..11)
	bag_slots[6] = {"item_id": "balaclava", "amount": 14}
	bag_slots[7] = {"item_id": "toolbox", "amount": 34}
	bag_slots[8] = {"item_id": "screwdrivers", "amount": 5}
	bag_slots[9] = {"item_id": "smg", "amount": 30}
	bag_slots[10] = {"item_id": "smg", "amount": 30}
	bag_slots[11] = {"item_id": "armor_vest", "amount": 3}

	# Row 3 (indices 12..17)
	bag_slots[12] = {"item_id": "medkit", "amount": 2}
	bag_slots[13] = {"item_id": "food_plate", "amount": 64}
	bag_slots[14] = {"item_id": "food_plate", "amount": 16}
	bag_slots[15] = {"item_id": "medkit", "amount": 1}
	bag_slots[16] = null
	bag_slots[17] = {"item_id": "knife", "amount": 90}

	# Row 4 (indices 18..23)
	bag_slots[18] = {"item_id": "crown_mask", "amount": 1}
	bag_slots[19] = {"item_id": "black_hat", "amount": 1}
	bag_slots[20] = {"item_id": "donuts", "amount": 1}
	bag_slots[21] = null
	bag_slots[22] = {"item_id": "rifle", "amount": 150}
	bag_slots[23] = {"item_id": "rifle", "amount": 150}

	# Row 5 (indices 24..29)
	bag_slots[24] = {"item_id": "black_shirt", "amount": 1}
	bag_slots[25] = {"item_id": "clown_mask", "amount": 1}
	bag_slots[26] = null
	bag_slots[27] = {"item_id": "jerrycan", "amount": 27}
	bag_slots[28] = {"item_id": "rifle", "amount": 150}
	bag_slots[29] = {"item_id": "rifle", "amount": 150}

	# Sample items in vehicle trunk tab
	vehicle_slots[0] = {"item_id": "jerrycan", "amount": 50}
	vehicle_slots[1] = {"item_id": "toolbox", "amount": 10}
	vehicle_slots[2] = {"item_id": "rifle", "amount": 150}
	vehicle_slots[3] = {"item_id": "armor_vest", "amount": 5}

	# Equipped accessories from reference image
	equipped_accessories = {
		"NECK": {"item_id": "acc_scarf", "amount": 1},
		"MASK": {"item_id": "acc_dali_mask", "amount": 1},
		"SHOULDER": {"item_id": "acc_eagle", "amount": 1},
		"HEAD": {"item_id": "acc_hair_crown", "amount": 1},
		"BAG": {"item_id": "acc_crossbody_bag", "amount": 1},
		"WAIST": {"item_id": "acc_waist_lantern", "amount": 1}
	}

	# Default 3 saved outfit presets (Roupa 1, 2 e 3)
	outfit_presets = [
		equipped_accessories.duplicate(true),
		{
			"NECK": {"item_id": "black_shirt", "amount": 1},
			"MASK": {"item_id": "balaclava", "amount": 1},
			"SHOULDER": null,
			"HEAD": {"item_id": "black_hat", "amount": 1},
			"BAG": {"item_id": "acc_crossbody_bag", "amount": 1},
			"WAIST": null
		},
		{
			"NECK": {"item_id": "acc_scarf", "amount": 1},
			"MASK": {"item_id": "crown_mask", "amount": 1},
			"SHOULDER": {"item_id": "acc_eagle", "amount": 1},
			"HEAD": {"item_id": "acc_hair_crown", "amount": 1},
			"BAG": null,
			"WAIST": {"item_id": "acc_waist_lantern", "amount": 1}
		}
	]
	active_outfit_preset = 0

	player_info = {
		"id": 106,
		"google_uid": "G-106-DNRP",
		"name": "Sr Smoker",
		"role": "CEO / DEV",
		"level": 18,
		"exp_current": 52,
		"exp_max": 108,
		"health": 95,
		"armor": 85,
		"hunger": 82,
		"vip_coins": 250,
		"dirty_money": 45000
	}

	_reset_trade_session()
	save_to_disk()
	inventory_changed.emit()
	status_message.emit("Inventário restaurado para o modelo da referência e salvo.")


func format_amount(item_id: String, amount: int) -> String:
	var def := get_item_def(item_id)
	if def.is_empty():
		return ""
	if not def.get("ammo_style", false) and amount <= 1:
		return ""
	if def.get("space_thousands", false):
		return format_thousands(amount)
	return str(amount)


func format_thousands(amount: int) -> String:
	var s := str(amount)
	var out := ""
	var count := 0
	for i in range(s.length() - 1, -1, -1):
		if count > 0 and count % 3 == 0:
			out = " " + out
		out = s[i] + out
		count += 1
	return out


func is_ammo_colored(item_id: String) -> bool:
	var def := get_item_def(item_id)
	return bool(def.get("ammo_style", false))


func use_item_at_grid(slot_index: int) -> bool:
	var slots := get_active_slots()
	if slot_index < 0 or slot_index >= slots.size():
		return false
	var entry = slots[slot_index]
	if entry == null:
		return false

	var def := get_item_def(entry["item_id"])
	if def.is_empty():
		return false

	var category: String = def.get("category", "MISC")
	if category == "ACCESSORY":
		return equip_accessory_from_grid(slot_index)
	elif category == "CONSUMABLE":
		var effect_type: String = def.get("effect_type", "")
		var effect_val: int = int(def.get("effect_value", 10))
		if effect_type == "health":
			player_info["health"] = mini(100, int(player_info["health"]) + effect_val)
		elif effect_type == "armor":
			player_info["armor"] = mini(100, int(player_info["armor"]) + effect_val)
		elif effect_type == "hunger":
			player_info["hunger"] = mini(100, int(player_info["hunger"]) + effect_val)

		entry["amount"] = int(entry["amount"]) - 1
		if int(entry["amount"]) <= 0:
			slots[slot_index] = null
		save_to_disk()
		inventory_changed.emit()
		status_message.emit("Usou %s." % def.get("name", "item"))
		return true
	elif category == "WEAPON":
		status_message.emit("%s equipada nas mãos (%d munições)." % [def.get("name", "Arma"), int(entry["amount"])])
		return true
	else:
		status_message.emit("Usou %s." % def.get("name", "item"))
		return true


# =============================================================================
# 1. TRANSFERÊNCIA MOCHILA <-> PORTA-MALAS (BAG <-> VEHICLE)
# =============================================================================
func transfer_item_between_bag_and_vehicle(slot_index: int) -> bool:
	var src_slots := bag_slots if current_tab == "BAG" else vehicle_slots
	var dst_slots := vehicle_slots if current_tab == "BAG" else bag_slots
	var dst_label := "Porta-Malas" if current_tab == "BAG" else "Mochila"

	if slot_index < 0 or slot_index >= src_slots.size():
		return false
	var entry = src_slots[slot_index]
	if entry == null:
		return false

	var item_id: String = entry["item_id"]
	var amount: int = int(entry["amount"])
	var def := get_item_def(item_id)

	if not _insert_item_into_slots(dst_slots, item_id, amount):
		status_message.emit("Sem espaço livre em %s para transferir %s!" % [dst_label, def.get("name", "Item")])
		return false

	src_slots[slot_index] = null
	save_to_disk()
	inventory_changed.emit()
	status_message.emit("Transferiu %s (x%d) para %s." % [def.get("name", "Item"), amount, dst_label])
	return true


func _insert_item_into_slots(target_slots: Array, item_id: String, amount: int) -> bool:
	var def := get_item_def(item_id)
	var stackable: bool = def.get("stackable", false)
	var max_s: int = int(def.get("max_stack", 64))
	var remaining := amount

	# Try merging into existing partial stacks first
	if stackable:
		for i in range(target_slots.size()):
			var existing = target_slots[i]
			if existing != null and existing.get("item_id", "") == item_id:
				var cur := int(existing.get("amount", 1))
				if cur < max_s:
					var add := mini(remaining, max_s - cur)
					existing["amount"] = cur + add
					remaining -= add
					if remaining <= 0:
						return true

	# Place remainder in empty slots
	while remaining > 0:
		var free_idx := find_first_empty_slot(target_slots)
		if free_idx == -1:
			return false
		var chunk := mini(remaining, max_s) if stackable else remaining
		target_slots[free_idx] = {"item_id": item_id, "amount": chunk}
		remaining -= chunk
		if not stackable:
			break
	return true


# =============================================================================
# 2. SISTEMA DE TROCA ENTRE JOGADORES (PLAYER-TO-PLAYER TRADE - KAUAN / PDF 3º DEV)
# =============================================================================
func _reset_trade_session() -> void:
	trade_my_slots = [null, null, null, null]
	trade_my_money_offer = 0
	trade_my_coins_offer = 0
	trade_my_ready = false
	trade_partner_slots = [
		{"item_id": "crown_mask", "amount": 1},
		{"item_id": "rifle", "amount": 150},
		null,
		null
	]
	trade_partner_info = {
		"id": 204,
		"google_uid": "G-204-DNRP",
		"name": "Kauan_DNRP",
		"money_offer": 15000,
		"coins_offer": 20,
		"ready": true
	}


func move_bag_item_to_trade(bag_slot_index: int) -> bool:
	if bag_slot_index < 0 or bag_slot_index >= bag_slots.size():
		return false
	var entry = bag_slots[bag_slot_index]
	if entry == null:
		return false

	var def := get_item_def(entry["item_id"])
	if not def.get("tradeable", true):
		status_message.emit("%s é de uso pessoal e não pode ser comercializado." % def.get("name", "Item"))
		return false

	var free_trade_idx := find_first_empty_slot(trade_my_slots)
	if free_trade_idx == -1:
		status_message.emit("Sua bancada de oferta já está com os 4 slots ocupados.")
		return false

	trade_my_slots[free_trade_idx] = entry.duplicate(true)
	bag_slots[bag_slot_index] = null
	# Anti-Scam rule: any change unlocks ready status
	trade_my_ready = false
	save_to_disk()
	inventory_changed.emit()
	status_message.emit("Adicionou %s à oferta de troca." % def.get("name", "Item"))
	return true


func return_trade_item_to_bag(trade_slot_index: int) -> bool:
	if trade_slot_index < 0 or trade_slot_index >= trade_my_slots.size():
		return false
	var entry = trade_my_slots[trade_slot_index]
	if entry == null:
		return false

	if not _insert_item_into_slots(bag_slots, entry["item_id"], int(entry["amount"])):
		status_message.emit("Mochila sem espaço para devolver o item da troca!")
		return false

	var def := get_item_def(entry["item_id"])
	trade_my_slots[trade_slot_index] = null
	trade_my_ready = false
	save_to_disk()
	inventory_changed.emit()
	status_message.emit("Removeu %s da oferta de troca." % def.get("name", "Item"))
	return true


func set_trade_currency_offer(money_amount: int, coins_amount: int) -> bool:
	var max_bank := get_bank_balance()
	var max_coins := int(player_info.get("vip_coins", 0))
	trade_my_money_offer = clampi(money_amount, 0, max_bank)
	trade_my_coins_offer = clampi(coins_amount, 0, max_coins)
	trade_my_ready = false
	inventory_changed.emit()
	return true


func cancel_trade_and_restore() -> void:
	for i in range(trade_my_slots.size()):
		if trade_my_slots[i] != null:
			_insert_item_into_slots(bag_slots, trade_my_slots[i]["item_id"], int(trade_my_slots[i]["amount"]))
			trade_my_slots[i] = null
	trade_my_money_offer = 0
	trade_my_coins_offer = 0
	trade_my_ready = false
	save_to_disk()
	inventory_changed.emit()
	status_message.emit("Troca cancelada. Seus itens retornaram para a mochila.")


func execute_atomic_trade() -> bool:
	if not trade_my_ready or not bool(trade_partner_info.get("ready", false)):
		status_message.emit("Ambos os jogadores precisam marcar PRONTO antes de concluir a troca.")
		return false

	var my_bank := get_bank_balance()
	var my_coins := int(player_info.get("vip_coins", 0))
	if trade_my_money_offer > my_bank or trade_my_coins_offer > my_coins:
		status_message.emit("Saldo insuficiente para cobrir a oferta!")
		return false

	# Count required empty slots in bag for partner items
	var partner_items: Array = []
	for entry in trade_partner_slots:
		if entry != null:
			partner_items.append(entry.duplicate(true))

	var empty_count := 0
	for s in bag_slots:
		if s == null:
			empty_count += 1

	if empty_count < partner_items.size():
		status_message.emit("Você precisa de pelo menos %d slots livres na mochila para receber os itens." % partner_items.size())
		return false

	# Atomic Commit: 1) Adjust currencies
	var partner_money := int(trade_partner_info.get("money_offer", 0))
	var partner_coins := int(trade_partner_info.get("coins_offer", 0))
	set_bank_balance(my_bank - trade_my_money_offer + partner_money)
	player_info["vip_coins"] = my_coins - trade_my_coins_offer + partner_coins

	# 2) Clear my offered items and receive partner items
	var given_items: Array = []
	for i in range(trade_my_slots.size()):
		if trade_my_slots[i] != null:
			given_items.append(trade_my_slots[i].duplicate(true))
		trade_my_slots[i] = null

	for p_item in partner_items:
		_insert_item_into_slots(bag_slots, p_item["item_id"], int(p_item["amount"]))

	# 3) Update partner slots with what we gave them so player sees the completed swap
	for i in range(TRADE_SLOTS_COUNT):
		trade_partner_slots[i] = given_items[i] if i < given_items.size() else null

	trade_my_money_offer = 0
	trade_my_coins_offer = 0
	trade_my_ready = false
	trade_partner_info["money_offer"] = 0
	trade_partner_info["coins_offer"] = 0

	save_to_disk()
	inventory_changed.emit()
	status_message.emit("Troca concluída com sucesso com %s (ID %d)!" % [
		String(trade_partner_info.get("name", "Jogador")),
		int(trade_partner_info.get("id", 204))
	])
	return true


# =============================================================================
# 3. SISTEMA DE 3 CONJUNTOS DE ROUPAS / ACESSÓRIOS (ROUPA 1, 2 E 3 - PDF BENGOD)
# =============================================================================
func save_current_to_outfit_preset(preset_index: int) -> bool:
	if preset_index < 0 or preset_index >= OUTFIT_PRESETS_COUNT:
		return false
	outfit_presets[preset_index] = equipped_accessories.duplicate(true)
	active_outfit_preset = preset_index
	save_to_disk()
	inventory_changed.emit()
	status_message.emit("Conjunto %d salvo com os acessórios atuais!" % (preset_index + 1))
	return true


func apply_outfit_preset(preset_index: int) -> bool:
	if preset_index < 0 or preset_index >= OUTFIT_PRESETS_COUNT:
		return false
	var preset = outfit_presets[preset_index]
	if typeof(preset) != TYPE_DICTIONARY:
		return save_current_to_outfit_preset(preset_index)

	# Return current equipped items to bag first, then equip items from preset if available
	for slot_key in ACC_SLOTS:
		var target_entry = preset.get(slot_key, null)
		var cur_entry = equipped_accessories.get(slot_key, null)

		var target_id: String = target_entry.get("item_id", "") if typeof(target_entry) == TYPE_DICTIONARY else ""
		var cur_id: String = cur_entry.get("item_id", "") if typeof(cur_entry) == TYPE_DICTIONARY else ""

		if target_id == cur_id:
			continue

		# Unequip current if present
		if cur_entry != null:
			_insert_item_into_slots(bag_slots, cur_id, 1)
			equipped_accessories[slot_key] = null

		# Consume 1 unit from bag if present, or equip directly from preset memory
		if target_id != "" and ITEMS.has(target_id):
			_consume_one_from_slots(bag_slots, target_id)
			equipped_accessories[slot_key] = {"item_id": target_id, "amount": 1}

	active_outfit_preset = preset_index
	save_to_disk()
	inventory_changed.emit()
	status_message.emit("Vestiu Conjunto %d." % (preset_index + 1))
	return true


func _consume_one_from_slots(slots: Array, item_id: String) -> bool:
	for i in range(slots.size()):
		var entry = slots[i]
		if entry != null and entry.get("item_id", "") == item_id:
			var amt := int(entry.get("amount", 1))
			if amt > 1:
				entry["amount"] = amt - 1
			else:
				slots[i] = null
			return true
	return false


func equip_accessory_from_grid(slot_index: int, target_acc_slot: String = "") -> bool:
	var slots := get_active_slots()
	if slot_index < 0 or slot_index >= slots.size():
		return false
	var entry = slots[slot_index]
	if entry == null:
		return false

	var def := get_item_def(entry["item_id"])
	var required_slot: String = def.get("acc_slot", "")
	if required_slot == "":
		status_message.emit("%s não é um acessório equipável." % def.get("name", "Item"))
		return false

	if target_acc_slot != "" and target_acc_slot != required_slot:
		status_message.emit("%s só pode ser equipado no slot de %s." % [
			def.get("name", "Acessório"),
			ACC_SLOT_LABELS.get(required_slot, required_slot)
		])
		return false

	var prev_equipped = equipped_accessories.get(required_slot, null)

	if int(entry["amount"]) > 1:
		# Equip 1 unit from stack; put previous equipped item in first free slot
		if prev_equipped != null:
			var free_idx := find_first_empty_slot(slots)
			if free_idx == -1:
				status_message.emit("Sem espaço livre para desequipar o acessório atual.")
				return false
			slots[free_idx] = prev_equipped
		entry["amount"] = int(entry["amount"]) - 1
		equipped_accessories[required_slot] = {"item_id": entry["item_id"], "amount": 1}
	else:
		equipped_accessories[required_slot] = {"item_id": entry["item_id"], "amount": 1}
		slots[slot_index] = prev_equipped

	save_to_disk()
	inventory_changed.emit()
	status_message.emit("Equipou %s em %s." % [
		def.get("name", "Acessório"),
		ACC_SLOT_LABELS.get(required_slot, required_slot)
	])
	return true


func unequip_accessory_to_grid(acc_slot_key: String, target_grid_index: int = -1) -> bool:
	var current_acc = equipped_accessories.get(acc_slot_key, null)
	if current_acc == null:
		return false

	var slots := get_active_slots()
	var dest_idx := target_grid_index
	if dest_idx < 0 or dest_idx >= slots.size() or slots[dest_idx] != null:
		dest_idx = find_first_empty_slot(slots)

	if dest_idx == -1:
		status_message.emit("Mochila cheia! Não há slot livre para desequipar.")
		return false

	var def := get_item_def(current_acc["item_id"])
	slots[dest_idx] = current_acc
	equipped_accessories[acc_slot_key] = null
	save_to_disk()
	inventory_changed.emit()
	status_message.emit("Desequipou %s para o slot %d." % [def.get("name", "Acessório"), dest_idx + 1])
	return true


func handle_drop(source_type: String, source_key: Variant, target_type: String, target_key: Variant) -> bool:
	if source_type == target_type and source_key == target_key:
		return false

	var slots := get_active_slots()

	# Case 1: Grid -> Grid (swap or stack merge)
	if source_type == "GRID" and target_type == "GRID":
		var src_idx := int(source_key)
		var dst_idx := int(target_key)
		if src_idx < 0 or src_idx >= slots.size() or dst_idx < 0 or dst_idx >= slots.size():
			return false
		var src_item = slots[src_idx]
		if src_item == null:
			return false
		var dst_item = slots[dst_idx]
		if dst_item != null and dst_item["item_id"] == src_item["item_id"]:
			var def := get_item_def(src_item["item_id"])
			if def.get("stackable", false):
				var max_s := int(def.get("max_stack", 64))
				var total := int(dst_item["amount"]) + int(src_item["amount"])
				if total <= max_s:
					dst_item["amount"] = total
					slots[src_idx] = null
				else:
					dst_item["amount"] = max_s
					src_item["amount"] = total - max_s
				save_to_disk()
				inventory_changed.emit()
				return true

		slots[dst_idx] = src_item
		slots[src_idx] = dst_item
		save_to_disk()
		inventory_changed.emit()
		return true

	# Case 2: Grid -> Accessory Slot
	if source_type == "GRID" and target_type == "ACC":
		return equip_accessory_from_grid(int(source_key), String(target_key))

	# Case 3: Accessory Slot -> Grid
	if source_type == "ACC" and target_type == "GRID":
		var acc_key := String(source_key)
		var dst_idx := int(target_key)
		var current_acc = equipped_accessories.get(acc_key, null)
		if current_acc == null:
			return false
		var dst_item = slots[dst_idx]
		if dst_item == null:
			slots[dst_idx] = current_acc
			equipped_accessories[acc_key] = null
			save_to_disk()
			inventory_changed.emit()
			var def := get_item_def(current_acc["item_id"])
			status_message.emit("Desequipou %s." % def.get("name", "Acessório"))
			return true
		else:
			# If target grid slot has an accessory of the same acc_slot, swap them
			var dst_def := get_item_def(dst_item["item_id"])
			if dst_def.get("acc_slot", "") == acc_key and int(dst_item["amount"]) == 1:
				equipped_accessories[acc_key] = dst_item
				slots[dst_idx] = current_acc
				save_to_disk()
				inventory_changed.emit()
				status_message.emit("Trocou acessório equipado por %s." % dst_def.get("name", "Acessório"))
				return true
			else:
				return unequip_accessory_to_grid(acc_key, -1)

	return false


func split_item_at_grid(slot_index: int, split_amount: int) -> bool:
	var slots := get_active_slots()
	if slot_index < 0 or slot_index >= slots.size():
		return false
	var entry = slots[slot_index]
	if entry == null:
		return false
	var total := int(entry["amount"])
	if total <= 1 or split_amount <= 0 or split_amount >= total:
		status_message.emit("Quantidade inválida para dividir.")
		return false

	var free_idx := find_first_empty_slot(slots)
	if free_idx == -1:
		status_message.emit("Não há slot vazio para dividir a pilha!")
		return false

	entry["amount"] = total - split_amount
	slots[free_idx] = {
		"item_id": entry["item_id"],
		"amount": split_amount
	}
	save_to_disk()
	inventory_changed.emit()
	var def := get_item_def(entry["item_id"])
	status_message.emit("Dividiu %s (%d + %d)." % [def.get("name", "Item"), entry["amount"], split_amount])
	return true


func delete_item(slot_type: String, slot_key: Variant) -> bool:
	if slot_type == "GRID":
		var slots := get_active_slots()
		var idx := int(slot_key)
		if idx < 0 or idx >= slots.size() or slots[idx] == null:
			return false
		var def := get_item_def(slots[idx]["item_id"])
		slots[idx] = null
		save_to_disk()
		inventory_changed.emit()
		status_message.emit("Descartou %s." % def.get("name", "item"))
		return true
	elif slot_type == "ACC":
		var key := String(slot_key)
		var entry = equipped_accessories.get(key, null)
		if entry == null:
			return false
		var def := get_item_def(entry["item_id"])
		equipped_accessories[key] = null
		save_to_disk()
		inventory_changed.emit()
		status_message.emit("Descartou acessório %s." % def.get("name", "item"))
		return true
	return false


func find_first_empty_slot(slots: Array) -> int:
	for i in range(slots.size()):
		if slots[i] == null:
			return i
	return -1


# =============================================================================
# 4 & 5. PERSISTÊNCIA MULTI-PLATAFORMA (ANDROID APK user:// + PC res://) & SYNC API
# =============================================================================
func export_sync_payload() -> Dictionary:
	return {
		"version": 2,
		"google_uid": String(player_info.get("google_uid", "G-106-DNRP")),
		"player_info": player_info,
		"bag_slots": bag_slots,
		"vehicle_slots": vehicle_slots,
		"equipped_accessories": equipped_accessories,
		"outfit_presets": outfit_presets,
		"active_outfit_preset": active_outfit_preset
	}


func save_to_disk() -> bool:
	var payload := export_sync_payload()
	var json_str := JSON.stringify(payload, "\t")
	var saved_any := false

	# Always save to user:// (works on compiled Android APK and PC)
	var f_user := FileAccess.open(SAVE_PATH_RUNTIME, FileAccess.WRITE)
	if f_user != null:
		f_user.store_string(json_str)
		f_user.close()
		saved_any = true

	# Also keep res://save_data/inventory_save.json updated while running in the editor
	if OS.has_feature("editor"):
		if not DirAccess.dir_exists_absolute(SAVE_DIR):
			DirAccess.make_dir_recursive_absolute(SAVE_DIR)
		var f_res := FileAccess.open(SAVE_PATH_EDITOR, FileAccess.WRITE)
		if f_res != null:
			f_res.store_string(json_str)
			f_res.close()
			saved_any = true

	return saved_any


func load_from_disk() -> bool:
	var path_to_load := ""
	if OS.has_feature("editor") and FileAccess.file_exists(SAVE_PATH_EDITOR):
		path_to_load = SAVE_PATH_EDITOR
	elif FileAccess.file_exists(SAVE_PATH_RUNTIME):
		path_to_load = SAVE_PATH_RUNTIME
	elif FileAccess.file_exists(SAVE_PATH_EDITOR):
		path_to_load = SAVE_PATH_EDITOR

	if path_to_load == "":
		return false

	var file := FileAccess.open(path_to_load, FileAccess.READ)
	if file == null:
		return false
	var raw := file.get_as_text()
	file.close()

	var parsed = JSON.parse_string(raw)
	if typeof(parsed) != TYPE_DICTIONARY:
		return false

	return import_sync_payload(parsed)


func import_sync_payload(parsed: Dictionary) -> bool:
	if parsed.has("player_info") and typeof(parsed["player_info"]) == TYPE_DICTIONARY:
		var p_in: Dictionary = parsed["player_info"]
		for k in p_in.keys():
			player_info[k] = p_in[k]
		if not player_info.has("google_uid"):
			player_info["google_uid"] = "G-%d-DNRP" % int(player_info.get("id", 106))
		if not player_info.has("vip_coins"):
			player_info["vip_coins"] = 250
		if not player_info.has("dirty_money"):
			player_info["dirty_money"] = 45000

	bag_slots = _sanitize_slot_array(parsed.get("bag_slots", []))
	vehicle_slots = _sanitize_slot_array(parsed.get("vehicle_slots", []))

	equipped_accessories.clear()
	var saved_acc: Dictionary = parsed.get("equipped_accessories", {})
	for key in ACC_SLOTS:
		var val = saved_acc.get(key, null)
		if typeof(val) == TYPE_DICTIONARY and val.has("item_id") and ITEMS.has(val["item_id"]):
			equipped_accessories[key] = {
				"item_id": String(val["item_id"]),
				"amount": int(val.get("amount", 1))
			}
		else:
			equipped_accessories[key] = null

	if parsed.has("outfit_presets") and typeof(parsed["outfit_presets"]) == TYPE_ARRAY:
		var raw_presets: Array = parsed["outfit_presets"]
		for i in range(mini(OUTFIT_PRESETS_COUNT, raw_presets.size())):
			if typeof(raw_presets[i]) == TYPE_DICTIONARY:
				outfit_presets[i] = raw_presets[i]
	if outfit_presets[0] == null:
		outfit_presets[0] = equipped_accessories.duplicate(true)

	active_outfit_preset = clampi(int(parsed.get("active_outfit_preset", 0)), 0, OUTFIT_PRESETS_COUNT - 1)
	return true


func _sanitize_slot_array(raw_arr: Variant) -> Array:
	var clean: Array = []
	clean.resize(GRID_SIZE)
	for i in range(GRID_SIZE):
		clean[i] = null
	if typeof(raw_arr) != TYPE_ARRAY:
		return clean
	var limit := mini(GRID_SIZE, raw_arr.size())
	for i in range(limit):
		var entry = raw_arr[i]
		if typeof(entry) == TYPE_DICTIONARY and entry.has("item_id") and ITEMS.has(entry["item_id"]):
			clean[i] = {
				"item_id": String(entry["item_id"]),
				"amount": int(entry.get("amount", 1))
			}
	return clean
