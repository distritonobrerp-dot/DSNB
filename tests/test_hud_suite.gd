extends SceneTree

var passed_count: int = 0
var failed_count: int = 0
var has_run: bool = false


func _process(_delta: float) -> bool:
	if has_run:
		return true
	has_run = true
	print("==================================================================")
	print(" INICIANDO SUÍTE DE TESTES AUTOMATIZADOS — HUDS BÁSICOS & CHAT DNRP")
	print("==================================================================")

	_run_all_tests()

	print("------------------------------------------------------------------")
	print(" RESULTADO FINAL HUD: %d APROVADOS | %d FALHAS" % [passed_count, failed_count])
	print("------------------------------------------------------------------")

	var clean_inv := InventoryData.new()
	clean_inv.reset_to_reference_defaults()
	quit(0 if failed_count == 0 else 1)
	return true


func _assert(condition: bool, test_id: String, description: String) -> void:
	if condition:
		passed_count += 1
		print("[PASS] %s — %s" % [test_id, description])
	else:
		failed_count += 1
		printerr("[FAIL] %s — %s" % [test_id, description])


func _run_all_tests() -> void:
	var inv := InventoryData.new()
	inv.reset_to_reference_defaults()
	var hud := BasicHudData.new(inv)

	# 1. Sincronização InventoryData -> BasicHudData
	_assert(hud.player_id == int(inv.player_info["id"]), "T01", "ID do jogador sincronizado com InventoryData")
	_assert(hud.dnrp_coins == int(inv.player_info["vip_coins"]), "T02", "Moedas VIP sincronizadas para DNRP Coin")
	_assert(hud.health == int(inv.player_info["health"]) and hud.armor == int(inv.player_info["armor"]), "T03", "Vida e Colete sincronizados com InventoryData")
	_assert(hud.bank_balance == inv.get_bank_balance(), "T04", "Saldo bancário sincronizado via bank_card")

	# 2. Formatação numérica estilo Rio Rise (espaço de milhares)
	_assert(BasicHudData.format_spaced_number(1329) == "1 329", "T05", "Formatação de 1329 -> '1 329'")
	_assert(BasicHudData.format_spaced_number(83699) == "83 699", "T06", "Formatação de 83699 -> '83 699'")

	# 3. Chat /me, /try, /do e fala local
	var res_me := hud.submit_chat_input("/me Pegando documento")
	_assert(res_me == "me" and hud.chat_messages.back()["kind"] == "me", "T07", "Comando /me formatado com estilo roxo/RP")
	_assert(hud.chat_messages.back()["raw"].find("Pegando documento") != -1, "T08", "Conteúdo do /me preservado na mensagem")

	var res_try_ok := hud.submit_chat_input("/try destrancar a viatura", 2)
	_assert(res_try_ok == "try_ok" and hud.chat_messages.back()["bbcode"].find("Conseguiu") != -1, "T09", "Comando /try com resultado 'Conseguiu'")

	var res_try_fail := hud.submit_chat_input("/try pular o muro", 1)
	_assert(res_try_fail == "try_fail" and hud.chat_messages.back()["bbcode"].find("Falhou") != -1, "T10", "Comando /try com resultado 'Falhou'")

	var res_do := hud.submit_chat_input("/do Porta entreaberta com marcas de pé")
	_assert(res_do == "do" and hud.chat_messages.back()["kind"] == "do", "T11", "Comando /do formatado corretamente")

	var res_say := hud.submit_chat_input("pstv chefe")
	_assert(res_say == "say" and hud.chat_messages.back()["bbcode"].find(hud.player_name) != -1, "T12", "Fala comum formatada com Nome(ID): mensagem")

	# 4. Navegação do Histórico de Mensagens (^ e v)
	var prev_1 := hud.navigate_sent_history(-1)
	var prev_2 := hud.navigate_sent_history(-1)
	var next_1 := hud.navigate_sent_history(1)
	_assert(prev_1 == "pstv chefe" and prev_2 == "/do Porta entreaberta com marcas de pé", "T13", "Navegação para cima (^) recupera comandos anteriores")
	_assert(next_1 == "pstv chefe", "T14", "Navegação para baixo (v) avança no histórico")

	# 5. Notificações (/notify) e PayDay (/payday)
	var res_notify := hud.submit_chat_input("/notify")
	_assert(res_notify == "notify" and hud.unread_notifications == 0, "T15", "Comando /notify zera contador de notificações")

	var cash_before := hud.cash_amount
	var res_payday := hud.submit_chat_input("/payday")
	_assert(res_payday == "payday" and hud.cash_amount == cash_before + 474, "T16", "Comando /payday credita salário e emite bloco PayDay")

	# 6. Chat Aberto vs Fechado (limite visual de linhas fechadas)
	hud.chat_open = false
	var closed_lines := hud.get_visible_chat_bbcode().split("\n")
	_assert(closed_lines.size() == BasicHudData.VISIBLE_CLOSED_LINES, "T17", "Chat fechado exibe no máximo 7 linhas recentes")
	hud.toggle_chat()
	var open_lines := hud.get_visible_chat_bbcode().split("\n")
	_assert(hud.chat_open and open_lines.size() > BasicHudData.VISIBLE_CLOSED_LINES, "T18", "Chat aberto exibe todo o histórico rolável")

	# 7. Controles básicos da HUD (VOIP, GPS, Câmera, Topo Direito, Punho/Arma)
	_assert(hud.toggle_voip() == true and hud.toggle_voip() == false, "T19", "Toggle de microfone VOIP alterna ativo/silenciado")
	_assert(hud.toggle_gps() == false and hud.toggle_gps() == true, "T20", "Toggle de GPS alterna estado adquirido/desligado")
	_assert(hud.toggle_cinema_mode() == true and hud.toggle_top_right_collapse() == true, "T21", "Câmera (Cinema Mode) e Colapso Topo Direito funcionam")
	var w0: String = str(hud.get_current_weapon()["id"])
	var w1: String = str(hud.cycle_weapon()["id"])
	_assert(w0 == "fist" and w1 != w0, "T22", "Botão Punho/Arma alterna o equipamento exibido")

	# 8. Limpar chat (/limpar)
	var res_clr := hud.submit_chat_input("/limpar")
	_assert(res_clr == "clear" and hud.chat_messages.is_empty(), "T23", "Comando /limpar esvazia mensagens do chat")

	# 9. Instanciação da cena real main_hud.tscn com main_inventory.tscn acoplada
	var scene := load("res://scenes/main_hud.tscn") as PackedScene
	var inst := scene.instantiate() if scene != null else null
	if inst != null:
		root.add_child(inst)
	_assert(inst != null and inst.get("hud_data") != null and inst.get("minimap") != null, "T24", "Cena main_hud.tscn carrega minimapa, HUD e inventário sem erros")
	if inst != null:
		inst.queue_free()
