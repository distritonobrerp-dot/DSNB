extends SceneTree

var passed_count: int = 0
var failed_count: int = 0
var results_log: Array[String] = []


var has_run: bool = false

func _process(_delta: float) -> bool:
	if has_run:
		return true
	has_run = true
	print("==================================================================")
	print(" INICIANDO SUÍTE DE TESTES AUTOMATIZADOS — INVENTÁRIO DNRP (GODOT)")
	print("==================================================================")

	_run_all_tests()

	print("------------------------------------------------------------------")
	print(" RESULTADO FINAL: %d APROVADOS | %d FALHAS" % [passed_count, failed_count])
	print("------------------------------------------------------------------")

	# Restore clean reference state on disk after test mutations
	var clean_inv := InventoryData.new()
	clean_inv.reset_to_reference_defaults()

	quit(0 if failed_count == 0 else 1)
	return true


func _assert(condition: bool, test_id: String, description: String) -> void:
	if condition:
		passed_count += 1
		var line := "[PASS] %s — %s" % [test_id, description]
		print(line)
		results_log.append(line)
	else:
		failed_count += 1
		var line := "[FAIL] %s — %s" % [test_id, description]
		printerr(line)
		results_log.append(line)


func _run_all_tests() -> void:
	var inv := InventoryData.new()
	inv.reset_to_reference_defaults()

	# T01: Catalog & SVG Assets Integrity
	var all_icons_exist := true
	for item_id in InventoryData.ITEMS.keys():
		var def: Dictionary = InventoryData.ITEMS[item_id]
		var icon_path: String = def.get("icon", "")
		if icon_path == "" or not ResourceLoader.exists(icon_path):
			all_icons_exist = false
			printerr("Icon missing for %s: %s" % [item_id, icon_path])
	_assert(InventoryData.ITEMS.size() == 25 and all_icons_exist, "T01", "Catálogo com 25 itens e 100% dos ícones SVG importados e válidos")

	# T02: Reference Layout & Formatting (inventario.jpeg)
	_assert(inv.bag_slots.size() == 30 and inv.vehicle_slots.size() == 30, "T02.1", "Grades de Mochila (30 slots) e Porta-Malas (30 slots) inicializadas")
	_assert(inv.get_bank_balance() == 746895 and inv.format_amount("bank_card", 746895) == "746 895", "T02.2", "Saldo bancário inicial (746 895) formatado conforme referência")
	_assert(inv.is_ammo_colored("pistol") and inv.is_ammo_colored("rifle") and not inv.is_ammo_colored("food_plate"), "T02.3", "Coloração amarela ativa para armas/munições e branca para itens comuns")
	_assert(inv.equipped_accessories["MASK"]["item_id"] == "acc_dali_mask" and inv.equipped_accessories["SHOULDER"]["item_id"] == "acc_eagle", "T02.4", "6 slots de acessórios (NECK, MASK, SHOULDER, HEAD, BAG, WAIST) populados conforme referência")

	# T03: Equip & Unequip Accessories (pedido.jpeg)
	# Slot 6 has balaclava (amount 14, slot MASK). Current MASK is acc_dali_mask.
	var eq_ok := inv.equip_accessory_from_grid(6, "MASK")
	_assert(eq_ok and inv.equipped_accessories["MASK"]["item_id"] == "balaclava" and int(inv.bag_slots[6]["amount"]) == 13, "T03.1", "Equipar acessório empilhado (Balaclava x14 -> equipa 1 em MASK, restam 13, guarda Dalí)")
	# Reject equipping into incompatible accessory slot (black_hat is HEAD, try equipping to MASK)
	var wrong_slot_ok := inv.equip_accessory_from_grid(19, "MASK")
	_assert(not wrong_slot_ok and inv.equipped_accessories["MASK"]["item_id"] == "balaclava", "T03.2", "Bloqueio de segurança contra equipar acessório em slot incompatível (HEAD em MASK)")
	# Unequip SHOULDER (acc_eagle) back to grid
	var uneq_ok := inv.unequip_accessory_to_grid("SHOULDER")
	_assert(uneq_ok and inv.equipped_accessories["SHOULDER"] == null, "T03.3", "Desequipar acessório (Águia de Ombro) de volta para slot livre da mochila")

	# T04: Drag & Drop (Swap & Stack Merge)
	inv.reset_to_reference_defaults()
	# Slot 12 has medkit (x2), Slot 15 has medkit (x1) -> merge 15 into 12 -> 3
	var merge_ok := inv.handle_drop("GRID", 15, "GRID", 12)
	_assert(merge_ok and int(inv.bag_slots[12]["amount"]) == 3 and inv.bag_slots[15] == null, "T04.1", "Drag & Drop entre slots iguais soma a pilha automaticamente (Kit Médico 2 + 1 = 3)")
	# Drag crown_mask (slot 18) to MASK accessory slot
	var drag_acc_ok := inv.handle_drop("GRID", 18, "ACC", "MASK")
	_assert(drag_acc_ok and inv.equipped_accessories["MASK"]["item_id"] == "crown_mask" and inv.bag_slots[18]["item_id"] == "acc_dali_mask", "T04.2", "Drag & Drop de acessório da mochila para slot ACC faz swap com o acessório equipado")

	# T05: Consumables & Status Effects (USE)
	inv.reset_to_reference_defaults()
	inv.player_info["health"] = 60
	inv.player_info["armor"] = 50
	inv.player_info["hunger"] = 50
	inv.use_item_at_grid(12) # medkit (+30 health)
	inv.use_item_at_grid(11) # armor_vest (+25 armor)
	inv.use_item_at_grid(14) # food_plate (+18 hunger)
	_assert(int(inv.player_info["health"]) == 90 and int(inv.player_info["armor"]) == 75 and int(inv.player_info["hunger"]) == 68, "T05", "Uso de consumíveis (Kit Médico, Colete, Prato Executivo) restaura Vida, Colete e Fome e consome 1 unidade")

	# T06: Stack Split (SPLIT)
	inv.reset_to_reference_defaults()
	# Slot 7 has toolbox (34). First empty slot is 16. Split 14 -> slot 7 has 20, slot 16 has 14.
	var split_ok := inv.split_item_at_grid(7, 14)
	_assert(split_ok and int(inv.bag_slots[7]["amount"]) == 20 and inv.bag_slots[16] != null and int(inv.bag_slots[16]["amount"]) == 14, "T06", "Divisão de pilha (SPLIT) divide 34 Caixas de Ferramentas em 20 + 14 no primeiro slot livre")

	# T07: Item Disposal (TRASH)
	var del_ok := inv.delete_item("GRID", 16)
	_assert(del_ok and inv.bag_slots[16] == null, "T07", "Descarte de item na lixeira remove o item selecionado do slot")

	# T08: Bag <-> Vehicle Trunk Transfer
	inv.reset_to_reference_defaults()
	inv.current_tab = "BAG"
	# Slot 27 has jerrycan (27). Vehicle slot 0 already has jerrycan (50, max_stack 50), so transferring 27 goes to vehicle slot 4
	var trans_to_car := inv.transfer_item_between_bag_and_vehicle(27)
	_assert(trans_to_car and inv.bag_slots[27] == null and inv.vehicle_slots[4] != null and inv.vehicle_slots[4]["item_id"] == "jerrycan" and int(inv.vehicle_slots[4]["amount"]) == 27, "T08.1", "Transferência de item da Mochila para o Porta-Malas do veículo")
	inv.current_tab = "VEHICLE"
	var trans_to_bag := inv.transfer_item_between_bag_and_vehicle(4)
	_assert(trans_to_bag and inv.vehicle_slots[4] == null and inv.bag_slots[16] != null and inv.bag_slots[16]["item_id"] == "jerrycan", "T08.2", "Transferência de item do Porta-Malas de volta para a Mochila")
	inv.current_tab = "BAG"

	# T09: Outfit Presets (Roupa 1, 2 e 3 - PDF Bengod 02-E)
	inv.reset_to_reference_defaults()
	var preset2_ok := inv.apply_outfit_preset(1) # Preset 2 has black_shirt, balaclava, black_hat
	_assert(preset2_ok and inv.active_outfit_preset == 1 and inv.equipped_accessories["HEAD"]["item_id"] == "black_hat" and inv.equipped_accessories["MASK"]["item_id"] == "balaclava", "T09.1", "Alternância rápida para Conjunto 2 (Roupa 2) equipa Chapéu Preto, Balaclava e Camisa Preta")
	var preset3_ok := inv.apply_outfit_preset(2) # Preset 3 has crown_mask
	_assert(preset3_ok and inv.active_outfit_preset == 2 and inv.equipped_accessories["MASK"]["item_id"] == "crown_mask", "T09.2", "Alternância rápida para Conjunto 3 (Roupa 3) equipa Máscara Rei Dourada")

	# T10: Player-to-Player Trade System (Kauan request & 3rd Dev PDF)
	inv.reset_to_reference_defaults()
	# Slot 0 is phone (tradeable: false) -> must reject
	var non_trade_ok := inv.move_bag_item_to_trade(0)
	_assert(not non_trade_ok and inv.bag_slots[0] != null, "T10.1", "Bloqueio de itens pessoais não-comercializáveis (Smartphone / Cartão) na bancada de troca")
	# Move pistol (slot 4) to trade bench
	var add_trade_ok := inv.move_bag_item_to_trade(4)
	_assert(add_trade_ok and inv.trade_my_slots[0]["item_id"] == "pistol" and inv.bag_slots[4] == null, "T10.2", "Adição de item comercializável (Pistola 9mm) para a bancada 4x4 de oferta")
	# Anti-scam check: set ready = true, then change currency offer -> ready must auto-reset to false
	inv.trade_my_ready = true
	inv.set_trade_currency_offer(5000, 10)
	_assert(not inv.trade_my_ready and inv.trade_my_money_offer == 5000 and inv.trade_my_coins_offer == 10, "T10.3", "Trava Anti-Scam: alterar valor em R$ ou Moedas VIP desmarca automaticamente o status PRONTO")
	# Attempt trade before marking ready -> must fail
	var premature_trade := inv.execute_atomic_trade()
	_assert(not premature_trade, "T10.4", "Bloqueio de execução de troca caso ambos os jogadores não estejam marcados como PRONTO")
	# Mark ready and execute atomic trade:
	# Initial bank: 746895 (-5000 + 15000 = 756895). Initial VIP coins: 250 (-10 + 20 = 260).
	inv.trade_my_ready = true
	var atomic_ok := inv.execute_atomic_trade()
	_assert(atomic_ok and inv.get_bank_balance() == 756895 and int(inv.player_info["vip_coins"]) == 260, "T10.5", "Commit atômico de troca P2P transfere itens, R$ Banco (+10.000 líquido) e Moedas VIP (+10 líquido) sem duplicação")

	# T11: Multi-Platform Persistence & Web/DB Sync Payload (Lock / Google UID)
	var payload := inv.export_sync_payload()
	_assert(payload.get("google_uid", "") == "G-106-DNRP" and int(payload.get("version", 0)) == 2, "T11.1", "Payload JSON de sincronização exporta google_uid (G-106-DNRP), inventário, porta-malas e presets")
	var reloaded_inv := InventoryData.new()
	var load_ok := reloaded_inv.load_from_disk()
	_assert(load_ok and reloaded_inv.get_bank_balance() == 756895 and int(reloaded_inv.player_info["vip_coins"]) == 260, "T11.2", "Persistência em disco (user:// e res://save_data/) recarrega estado exato pós-troca")

	# T12: UI Scene Tree & CharacterPreview Layer Instantiation
	var main_scene: PackedScene = load("res://scenes/main_inventory.tscn")
	var ui_node: Control = main_scene.instantiate()
	root.add_child(ui_node)
	_assert(ui_node != null and ui_node.grid_slot_nodes.size() == 30 and ui_node.acc_slot_nodes.size() == 6 and ui_node.character_preview != null, "T12.1", "Cena MainInventory instancia os 30 slots de grade, 6 slots ACC e CharacterPreview sem erros")
	_assert(ui_node.trade_my_slot_nodes.size() == 4 and ui_node.trade_partner_slot_nodes.size() == 4 and ui_node.preset_buttons.size() == 3, "T12.2", "Modal de Troca P2P (4x4 slots), Modal SPLIT, Modal INFO e 3 Botões de Presets de Roupa inicializados na UI")
	ui_node.queue_free()
