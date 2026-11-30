# Prompts Prontos para Agentes de IA (Integração Final no Jogo — Distrito Nobre RP)

Copie e cole os prompts abaixo no agente de IA (Antigravity, Cursor, Windsurf, Claude Code) que estiver aberto no repositório principal do jogo para automatizar a integração.

---

## Prompt 1 — Integração Plug-and-Play do Módulo Completo (Inventário + Porta-Malas + Presets + Trade P2P)

```markdown
Preciso que você integre o módulo completo de Inventário, Acessórios, Porta-Malas, Presets de Roupas (1/2/3) e Troca P2P (Trade) no nosso projeto Godot 4.

### Arquivos do Módulo (validados por 26 testes automatizados em `tests/test_inventory_suite.gd`):
- `scripts/inventory_data.gd` (`class_name InventoryData`: gerencia `bag_slots` [30], `vehicle_slots` [30], `equipped_accessories` [6 slots: `NECK`, `MASK`, `SHOULDER`, `HEAD`, `BAG`, `WAIST`], `outfit_presets` [3 conjuntos], `trade_my_slots` / `trade_partner_slots` [4x4 P2P Trade], `player_info` com `google_uid`, `vip_coins`, `dirty_money`, e persistência `user://inventory_save.json` + `export_sync_payload()` / `import_sync_payload()`).
- `scripts/inventory_slot.gd` (`class_name InventorySlot`: UI de slot com Drag & Drop nativo, seleção, duplo-clique e contadores brancos/amarelos).
- `scripts/character_preview.gd` (`class_name CharacterPreview`: preview visual do personagem com camadas dinâmicas para os 6 slots de acessórios).
- `scripts/inventory_ui.gd` (Controlador da interface completa, abas Mochila/Porta-Malas, botão `➔ PORTA-MALAS`/`➔ MOCHILA`, botões `Roupa 1/2/3`, modal `SPLIT`, modal `INFO` e modal `TROCAR` P2P).
- `scenes/main_inventory.tscn` (Cena raiz `Control`).
- `assets/icons/` (32 ícones SVG dos itens, acessórios, status e personagem).

### Tarefas de Integração:
1. Copie `assets/icons/`, `scripts/` e `scenes/main_inventory.tscn` para o projeto principal mantendo os caminhos `res://`.
2. Instancie `res://scenes/main_inventory.tscn` na nossa `CanvasLayer` / HUD principal e conecte o botão de mochila da HUD (e tecla `TAB`/`I`) para alternar a visibilidade.
3. Quando o jogador interagir com o porta-malas de um veículo próximo, abra o inventário com `inventory_ui.inv_data.current_tab = "VEHICLE"`.
4. Escute `inventory_ui.inv_data.inventory_changed` para sincronizar Vida (`health`), Colete (`armor`), Fome (`hunger`), R$ Banco (`get_bank_balance()`) e Moedas VIP (`vip_coins`) com o controlador do jogador.
```

---

## Prompt 2 — Conexão dos 6 Slots de Acessórios (`acc`) e Presets 1/2/3 ao Boneco 3D/2D

```markdown
Preciso conectar os 6 slots de acessórios (`equipped_accessories`) e os 3 presets (`outfit_presets`) de `scripts/inventory_data.gd` ao modelo do nosso personagem no mundo e no preview do inventário.

### Mapeamento dos 6 Slots (`acc_slot`):
- `"NECK"` -> Pescoço / Cachecol / Camisa
- `"MASK"` -> Rosto / Máscaras (`acc_dali_mask`, `balaclava`, `crown_mask`, `clown_mask`)
- `"SHOULDER"` -> Ombro / Pet (`acc_eagle`)
- `"HEAD"` -> Cabeça / Chapéus (`acc_hair_crown`, `black_hat`)
- `"BAG"` -> Torso / Bolsas (`acc_crossbody_bag`)
- `"WAIST"` -> Cintura / Acessórios (`acc_waist_lantern`)

### Tarefas:
1. Conecte uma função ao sinal `inv_data.inventory_changed`.
2. Para cada chave em `InventoryData.ACC_SLOTS`, verifique `inv_data.equipped_accessories.get(slot_key, null)`.
3. Se houver um `{"item_id": String, "amount": 1}`, instancie/ative o attachment visual correspondente no boneco do jogador (e atualize quando o jogador clicar nos botões `Roupa 1`, `Roupa 2` ou `Roupa 3`). Se for `null`, remova o attachment daquele slot.
```

---

## Prompt 3 — Sincronização Multiplayer / Banco de Dados Web (`google_uid` & `TRADE P2P`)

```markdown
Preciso conectar a persistência e o Sistema de Troca P2P (`scripts/inventory_data.gd`) à nossa camada de rede / API do banco de dados (`distritonobre.online`).

### Pontos de Integração em `InventoryData`:
1. **Login & Load Inicial:** Após autenticar o jogador via Google (`google_uid`), busque o JSON do inventário no servidor e chame `inv_data.import_sync_payload(server_json_dict)`.
2. **Save / Sync Contínuo:** Sempre que `inv_data.inventory_changed` disparar (ou ao fechar o inventário), envie o dicionário retornado por `inv_data.export_sync_payload()` para o backend.
3. **Sessão de Troca P2P (`TRADE`):**
   - Ao iniciar uma troca com um jogador próximo, preencha `inv_data.trade_partner_info` (`id`, `google_uid`, `name`) e sincronize `trade_partner_slots`, `money_offer`, `coins_offer` e `ready` via RPC/WebSocket.
   - Qualquer alteração nos slots ou valores de oferta deve resetar `ready = false` em ambos os lados (trava anti-scam já implementada em `move_bag_item_to_trade`, `return_trade_item_to_bag` e `set_trade_currency_offer`).
   - Quando ambos os lados confirmarem `ready == true`, valide a transação no servidor e chame `inv_data.execute_atomic_trade()`.
```
