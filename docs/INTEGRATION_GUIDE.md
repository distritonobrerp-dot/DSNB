# Guia Completo de Integração para Desenvolvedores — Módulo de Inventário, Acessórios & Trocas DNRP (Godot 4.x)

Este documento é o manual oficial de entrega técnica para o desenvolvedor responsável por integrar o módulo de **Inventário, Acessórios (`acc`), Porta-Malas, Presets de Roupas (1/2/3) e Troca P2P (`TRADE`)** ao jogo principal do **Distrito Nobre RP (DNRP)** e sincronizá-lo com o banco de dados web (`distritonobre.online`).

---

## 1. Visão Geral da Arquitetura do Módulo

O módulo foi construído de forma **100% autocontida e desacoplada**, sem dependências externas, utilizando GDScript 2.0 puro e validado com **26 testes automatizados (`docs/TEST_REPORT.md`)**.

```text
res://
├── assets/
│   └── icons/                     # 32 ícones SVG vetoriais (itens, acessórios, UI e camadas do personagem)
├── scripts/
│   ├── inventory_data.gd          # Core de dados (InventoryData): Mochila, Porta-Malas, 6 ACC, Presets 1-3, Trade P2P e Save/Sync JSON v2
│   ├── inventory_slot.gd          # Componente UI (InventorySlot): Drag & Drop nativo, seleção, duplo-clique, contadores brancos/amarelos
│   ├── character_preview.gd       # Renderizador em camadas do personagem central (CharacterPreview)
│   └── inventory_ui.gd            # Controlador da interface completa, abas, barra de ações e modais (SPLIT, INFO, TRADE P2P)
├── scenes/
│   └── main_inventory.tscn        # Cena raiz (Control) pronta para instanciar em qualquer CanvasLayer / HUD
├── tests/
│   └── test_inventory_suite.gd    # Suíte de 26 testes automatizados CLI (--headless -s)
└── docs/
    ├── INTEGRATION_GUIDE.md       # Este manual completo de integração
    ├── AGENT_PROMPTS.md           # Prompts prontos para agentes de IA integrarem no jogo principal
    └── TEST_REPORT.md             # Relatório de testes e conformidade de escopo
```

---

## 2. Passo a Passo para Integrar na HUD do Jogo Principal (Godot 4.x)

### Passo 2.1 — Copiar os Arquivos
Copie as pastas `assets/icons/`, `scripts/` e `scenes/main_inventory.tscn` para a raiz do projeto principal do jogo (ou para uma subpasta dedicada como `res://modules/inventory/`, ajustando o prefixo `res://` caso deseje isolar).

### Passo 2.2 — Instanciar na HUD do Jogador
No controlador da HUD ou `CanvasLayer` principal do jogo:

```gdscript
extends CanvasLayer

var inventory_ui: Control

func _ready() -> void:
	var inv_scene := preload("res://scenes/main_inventory.tscn")
	inventory_ui = inv_scene.instantiate()
	inventory_ui.visible = false
	add_child(inventory_ui)

	# Escutar mudanças de inventário/acessórios/status em tempo real
	inventory_ui.inv_data.inventory_changed.connect(_on_player_inventory_changed)
	inventory_ui.inv_data.status_message.connect(_on_inventory_toast)

func toggle_inventory(open_trunk: bool = false) -> void:
	if open_trunk:
		inventory_ui.inv_data.current_tab = "VEHICLE"
	else:
		inventory_ui.inv_data.current_tab = "BAG"
	inventory_ui.visible = not inventory_ui.visible
	if inventory_ui.visible:
		inventory_ui._refresh_all()

func _on_player_inventory_changed() -> void:
	var p_info: Dictionary = inventory_ui.inv_data.player_info
	var equipped: Dictionary = inventory_ui.inv_data.equipped_accessories
	# Sincronize vida, colete, fome e acessórios visuais com o nó do jogador no mundo
```

---

## 3. Referência Completa da API (`InventoryData` em `scripts/inventory_data.gd`)

### 3.1 Estrutura de Dados do Jogador (`inv_data.player_info`)
```gdscript
var player_info := {
	"id": 106,                   # ID numérico no servidor
	"google_uid": "G-106-DNRP",  # UID único gerado no Login com Google (integração APK <-> Site Lock)
	"name": "Sr Smoker",         # Nome do personagem
	"role": "CEO / DEV",         # Cargo / Permissão
	"level": 18,                 # Nível atual
	"exp_current": 52,           # EXP atual
	"exp_max": 108,              # EXP necessário para o próximo nível
	"health": 95,                # Vida (0 a 100%)
	"armor": 85,                 # Colete (0 a 100%)
	"hunger": 82,                # Fome (0 a 100%)
	"vip_coins": 250,            # Moedas VIP (compradas na loja distritonobre.online)
	"dirty_money": 45000         # Dinheiro Sujo (gerado no desmanche / atividades ilegais)
}
```
> **Nota:** O saldo de **Dinheiro Limpo / Banco (`R$`)** é lido e atualizado dinamicamente através do item `"bank_card"` na mochila usando `inv_data.get_bank_balance() -> int` e `inv_data.set_bank_balance(new_amount: int)`.

### 3.2 Os 6 Slots de Acessórios (`inv_data.equipped_accessories`)
O dicionário `equipped_accessories` mapeia cada uma das 6 chaves abaixo para `{"item_id": String, "amount": 1}` ou `null`:

| Chave (`acc_slot`) | Posição na UI | Exemplos de Itens no Catálogo | Ponto de Acoplamento 3D Sugerido |
| :--- | :--- | :--- | :--- |
| `"NECK"` | Coluna Esq. (Topo) | `acc_scarf` (Cachecol), `black_shirt` (Camisa Preta) | `NeckAttachment` / Material Override do Torso |
| `"MASK"` | Coluna Esq. (Meio) | `acc_dali_mask`, `balaclava`, `crown_mask`, `clown_mask` | `HeadAttachment` (Offset Frontal / Face) |
| `"SHOULDER"` | Coluna Esq. (Base) | `acc_eagle` (Águia de Ombro Pet VIP) | `LeftShoulderAttachment` / `Clavicle_L` |
| `"HEAD"` | Coluna Dir. (Topo) | `acc_hair_crown`, `black_hat` (Chapéu Fedora) | `HeadAttachment` (Offset Topo / Cranial) |
| `"BAG"` | Coluna Dir. (Meio) | `acc_crossbody_bag` (Shoulder Bag Neon) | `Spine2Attachment` / `Chest` |
| `"WAIST"` | Coluna Dir. (Base) | `acc_waist_lantern` (Lanterna Jade) | `PelvisAttachment` / `Hip_R` |

### 3.3 Presets Rápidos de Conjuntos (`Roupa 1`, `Roupa 2`, `Roupa 3`)
* `inv_data.save_current_to_outfit_preset(preset_index: int) -> bool` (`0`, `1` ou `2`): Salva a combinação atual dos 6 slots `ACC` no preset escolhido.
* `inv_data.apply_outfit_preset(preset_index: int) -> bool` (`0`, `1` ou `2`): Desequipa os acessórios atuais de volta para a mochila e equipa os acessórios do preset selecionado.

### 3.4 Transferência Mochila ⇄ Porta-Malas (`BAG` ⇄ `VEHICLE`)
* `inv_data.transfer_item_between_bag_and_vehicle(slot_index: int) -> bool`: Transfere o item do slot selecionado na aba ativa (`BAG` ou `VEHICLE`) para a outra grade, empilhando automaticamente se já houver pilha parcial do mesmo item.
* Também é possível **arrastar e soltar (Drag & Drop)** qualquer slot diretamente sobre o ícone da aba da Mochila ou do Carro no topo esquerdo.

### 3.5 Sistema de Troca Segura entre Jogadores (`TRADE P2P`)
* `inv_data.move_bag_item_to_trade(bag_slot_index: int) -> bool`: Move um item da mochila para um dos 4 slots da bancada de oferta do jogador (bloqueia automaticamente itens com `"tradeable": false`, como `phone` e `bank_card`).
* `inv_data.return_trade_item_to_bag(trade_slot_index: int) -> bool`: Devolve o item da bancada de oferta para a mochila.
* `inv_data.set_trade_currency_offer(money_amount: int, coins_amount: int) -> bool`: Define a oferta de R$ Banco e Moedas VIP limitada ao saldo real do jogador.
* **Trava Anti-Scam:** Qualquer adição/remoção de item ou alteração de valores em R$/Moedas reseta imediatamente `trade_my_ready = false`, exigindo nova confirmação antes da troca.
* `inv_data.execute_atomic_trade() -> bool`: Valida se ambos os jogadores marcaram `PRONTO`, verifica saldo e espaço livre na mochila, e executa a transferência atômica de itens + R$ + Moedas VIP sem risco de duplicação (`anti-dupe`).
* `inv_data.cancel_trade_and_restore()`: Cancela a sessão de troca e devolve todos os itens da bancada para a mochila do jogador.

---

## 4. Contrato JSON de Persistência e Sincronização com Servidor / Banco Web (`Schema v2`)

Para sincronizar o inventário com o backend do jogo ou com a API web (`distritonobre.online` do **Lock**), utilize:
* **Exportar estado atual para enviar ao servidor:** `var payload: Dictionary = inv_data.export_sync_payload()`
* **Importar estado recebido do servidor:** `inv_data.import_sync_payload(payload_dict)`

### Exemplo do JSON Gerado (`export_sync_payload()`):
```json
{
	"version": 2,
	"google_uid": "G-106-DNRP",
	"player_info": {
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
	},
	"bag_slots": [
		{ "item_id": "phone", "amount": 1 },
		{ "item_id": "bank_card", "amount": 746895 }
	],
	"vehicle_slots": [
		{ "item_id": "jerrycan", "amount": 50 }
	],
	"equipped_accessories": {
		"NECK": { "item_id": "acc_scarf", "amount": 1 },
		"MASK": { "item_id": "acc_dali_mask", "amount": 1 },
		"SHOULDER": { "item_id": "acc_eagle", "amount": 1 },
		"HEAD": { "item_id": "acc_hair_crown", "amount": 1 },
		"BAG": { "item_id": "acc_crossbody_bag", "amount": 1 },
		"WAIST": { "item_id": "acc_waist_lantern", "amount": 1 }
	},
	"outfit_presets": [ ... ],
	"active_outfit_preset": 0
}
```

### Persistência Local Multi-Plataforma
* **No Android (`APK` compilado) e Builds Finais:** Salva e carrega automaticamente em `user://inventory_save.json`.
* **No Editor (PC):** Mantém uma cópia espelhada legível em `res://save_data/inventory_save.json` para facilitar inspeção e debug.

---

## 5. Como Rodar a Suíte de Testes Automatizados

Sempre que adicionar novos itens ou alterar regras de negócio, execute o comando abaixo no terminal para validar as 26 asserções automatizadas:

```powershell
godot --headless --path . -s "res://tests/test_inventory_suite.gd"
```
