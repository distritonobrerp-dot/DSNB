# Relatório de Testes Automatizados & Conformidade de Escopo — Inventário DNRP (Godot 4.7)

* **Script da Suíte de Testes:** `res://tests/test_inventory_suite.gd`
* **Comando de Execução:** `godot --headless --path . -s "res://tests/test_inventory_suite.gd"`
* **Resultado da Execução:** **26 APROVADOS | 0 FALHAS (100% de Conformidade)**

---

## 1. Matriz de Conformidade com o Escopo (Cliente, Grupo WhatsApp e PDFs da Beta)

| Origem do Requisito | Funcionalidade Exigida | Status | Testes Vinculados |
| :--- | :--- | :---: | :--- |
| **`pedido.jpeg` (Yume / Cliente)** | Inventário funcional idêntico ao modelo, equipar acessórios (`acc`) pelo inventário e salvar estado. | ✅ Aprovado | `T01`, `T02.1–T02.4`, `T03.1–T03.3`, `T11.1–T11.2` |
| **`inventario.jpeg` (Referência Visual)** | Grade 6×5 (30 slots), abas Mochila/Carro, 6 slots `ACC` ao redor do boneco, contadores brancos/amarelos (`746 895`, `35`, `30`, `90`, `150`), status Vida/Colete/Fome e barra `USE`/`SPLIT`/`INFO`/`TRASH`. | ✅ Aprovado | `T02.1–T02.4`, `T04.1–T04.2`, `T05`, `T06`, `T07`, `T12.1` |
| **Grupo `Ceo Dnrp` (Kauan — 26/11 00:40) & PDF 3º Dev (Seção 03)** | Sistema de Troca entre Jogadores (`TRADE P2P`) com transferência segura de itens, R$ Banco e Moedas VIP, bloqueio de itens pessoais, trava anti-scam e commit atômico anti-dupe. | ✅ Aprovado | `T10.1–T10.5`, `T12.2` |
| **PDF 1 — Divisão de Desenvolvedores (Seção 02-E / Bengod)** | Sistema de salvar e alternar rapidamente entre **3 conjuntos de roupas/acessórios (`Roupa 1`, `Roupa 2`, `Roupa 3`)**. | ✅ Aprovado | `T09.1–T09.2`, `T12.2` |
| **PDF 1 — Armamento & Veículos** | Transferência bidirecional de itens, armas, munições e galões entre **Mochila Pessoal (`BAG`)** e **Porta-Malas do Veículo (`VEHICLE`)**. | ✅ Aprovado | `T08.1–T08.2` |
| **Arquitetura Lock (`distritonobre.online`) & Kauan (Login Google `UID`)** | Suporte a `google_uid`, `vip_coins`, `dirty_money`, `rarity` (Caixas Madeira/Prata/Ouro/Diamante), persistência Android (`user://`) e payload de sincronização (`export_sync_payload` / `import_sync_payload`). | ✅ Aprovado | `T11.1–T11.2` |

---

## 2. Log Detalhado das 26 Asserções Executadas no Godot 4.7.2

```text
==================================================================
 INICIANDO SUÍTE DE TESTES AUTOMATIZADOS — INVENTÁRIO DNRP (GODOT)
==================================================================
[PASS] T01   — Catálogo com 25 itens e 100% dos ícones SVG importados e válidos
[PASS] T02.1 — Grades de Mochila (30 slots) e Porta-Malas (30 slots) inicializadas
[PASS] T02.2 — Saldo bancário inicial (746 895) formatado conforme referência
[PASS] T02.3 — Coloração amarela ativa para armas/munições e branca para itens comuns
[PASS] T02.4 — 6 slots de acessórios (NECK, MASK, SHOULDER, HEAD, BAG, WAIST) populados conforme referência
[PASS] T03.1 — Equipar acessório empilhado (Balaclava x14 -> equipa 1 em MASK, restam 13, guarda Dalí)
[PASS] T03.2 — Bloqueio de segurança contra equipar acessório em slot incompatível (HEAD em MASK)
[PASS] T03.3 — Desequipar acessório (Águia de Ombro) de volta para slot livre da mochila
[PASS] T04.1 — Drag & Drop entre slots iguais soma a pilha automaticamente (Kit Médico 2 + 1 = 3)
[PASS] T04.2 — Drag & Drop de acessório da mochila para slot ACC faz swap com o acessório equipado
[PASS] T05   — Uso de consumíveis (Kit Médico, Colete, Prato Executivo) restaura Vida, Colete e Fome e consome 1 unidade
[PASS] T06   — Divisão de pilha (SPLIT) divide 34 Caixas de Ferramentas em 20 + 14 no primeiro slot livre
[PASS] T07   — Descarte de item na lixeira remove o item selecionado do slot
[PASS] T08.1 — Transferência de item da Mochila para o Porta-Malas do veículo
[PASS] T08.2 — Transferência de item do Porta-Malas de volta para a Mochila
[PASS] T09.1 — Alternância rápida para Conjunto 2 (Roupa 2) equipa Chapéu Preto, Balaclava e Camisa Preta
[PASS] T09.2 — Alternância rápida para Conjunto 3 (Roupa 3) equipa Máscara Rei Dourada
[PASS] T10.1 — Bloqueio de itens pessoais não-comercializáveis (Smartphone / Cartão) na bancada de troca
[PASS] T10.2 — Adição de item comercializável (Pistola 9mm) para a bancada 4x4 de oferta
[PASS] T10.3 — Trava Anti-Scam: alterar valor em R$ ou Moedas VIP desmarca automaticamente o status PRONTO
[PASS] T10.4 — Bloqueio de execução de troca caso ambos os jogadores não estejam marcados como PRONTO
[PASS] T10.5 — Commit atômico de troca P2P transfere itens, R$ Banco (+10.000 líquido) e Moedas VIP (+10 líquido) sem duplicação
[PASS] T11.1 — Payload JSON de sincronização exporta google_uid (G-106-DNRP), inventário, porta-malas e presets
[PASS] T11.2 — Persistência em disco (user:// e res://save_data/) recarrega estado exato pós-troca
[PASS] T12.1 — Cena MainInventory instancia os 30 slots de grade, 6 slots ACC e CharacterPreview sem erros
[PASS] T12.2 — Modal de Troca P2P (4x4 slots), Modal SPLIT, Modal INFO e 3 Botões de Presets de Roupa inicializados na UI
------------------------------------------------------------------
 RESULTADO FINAL: 26 APROVADOS | 0 FALHAS
------------------------------------------------------------------
```
