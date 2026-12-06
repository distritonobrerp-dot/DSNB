# Guia Técnico — Módulo de HUDs Básicos & Chat RP (Distrito Nobre RP)

Este documento descreve a implementação dos **HUDs Básicos e Chat Interativo** baseados nas 5 referências visuais enviadas em `Huds Básicos` (`Tela completa de referência.png`, `Parte do mini mapa e informações básicas.jpg`, `Chat Aberto.jpg`, `Chat fechado.jpg` e `me sendo usado.jpg`).

---

## 1. Estrutura do Módulo (Godot 4.x)

- **`scenes/main_hud.tscn`** + **`scripts/basic_hud_ui.gd` (`BasicHudUI`)**: Interface completa da HUD básica acoplada ao `main_inventory.tscn`.
- **`scripts/hud_data.gd` (`BasicHudData`)**: Estado reativo da HUD sincronizado automaticamente ao `InventoryData`, histórico do chat, parser de comandos RP (`/me`, `/try`, `/do`, `/notify`, `/payday`, `/help`, `/limpar`) e navegação por histórico (`^` / `v`).
- **`scripts/minimap_control.gd` (`CircularMinimap`)**: Minimapa circular vetorial com rota GPS azul, cursor central, áreas de mapa e blips de negócios.
- **`tests/test_hud_suite.gd`**: Suíte automatizada de 24 testes em CLI (`godot --headless`).
- **`Abrir_HUD_Basico.bat`**: Atalho direto no Windows para abrir a cena `scenes/main_hud.tscn` em janela sobreposta.

---

## 2. Elementos Implementados Conforme as 5 Referências

1. **Bloco Superior Esquerdo (`Parte do mini mapa e informações básicas.jpg`)**:
   - Dinheiro (`R$ 1 329`), Troféu + Barra de Nível (`LVL X [EXP Y/Z]`).
   - Três barras com valores centralizados: **Vida** (`100`), **Colete** (`100`) e **Fome** (`82`).
   - Botão de **Punho / Arma** (clique alterna entre Punho, Pistola, SMG e Fuzil).
   - **Minimapa circular** encaixado à direita com rota azul do GPS.
   - Linha inferior com 3 botões: **`Cardápio`** (abre menu rápido com Inventário `main_inventory.tscn` e Porta-Malas), **`Quests`** e **`Celular`**.
2. **Chat Aberto & Chat Fechado (`Chat Aberto.jpg`, `Chat fechado.jpg`, `me sendo usado.jpg`)**:
   - **Modo Fechado**: exibe as últimas 7 linhas com contorno preto nítido (`outline_size = 3`) sem bloquear a visão do jogo, mais botão `v` para expandir (ou tecla `T`).
   - **Modo Aberto**: libera o campo `"Sua mensagem..."`, botão **Caderno** (`/notify`), setas **`^` e `v`** para navegar comandos enviados, e os 3 chips clicáveis **`/me`**, **`/try`** e **`/do`** logo abaixo da barra.
3. **Topo Direito, Rodapé Inferior Esquerdo e Microfone VOIP (`Tela completa de referência.png`)**:
   - Topo Direito: seta de colapso `^`, botão **Câmera** (oculta painéis para captura limpa) e medalha roxa **DNRP coin** com saldo sincronizado a `vip_coins`.
   - Inferior Esquerdo: indicador **`GPS ADQUIRIDO`** (clicável) + rodapé `[Coroa] [BR] #<Servidor> <Nome> (<ID>)   <Data, Hora>`.
   - Inferior Direito: botão circular **Microfone (VOIP)** com alternância silenciado / ativo.

---

## 3. Snippet Pawn Complementar para o Servidor Real (`SOURCE/gm/gamemodes/GM.pwn`)

Na auditoria da GameMode em Pawn (`GM.pwn`), os comandos `/me`, `/try` e `/do` exibidos nos prints ainda não existiam. Abaixo está a base pronta em ZCMD para acoplar no servidor quando a equipe de VPS liberar o deploy:

```pawn
CMD:me(playerid, params[])
{
    if(!LogadoOk(playerid)) return 1;
    if(isnull(params)) return SCM(playerid, -1, "{FF0000}Use: /me [acao]");
    new str[160], Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    format(str, sizeof(str), "{C084FC}%s %s", PlayerName(playerid), params);
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && GetPlayerVirtualWorld(i) == GetPlayerVirtualWorld(playerid) && IsPlayerInRangeOfPoint(i, 20.0, x, y, z))
            SCM(i, -1, str);
    }
    return 1;
}

CMD:try(playerid, params[])
{
    if(!LogadoOk(playerid)) return 1;
    if(isnull(params)) return SCM(playerid, -1, "{FF0000}Use: /try [tentativa]");
    new str[160], Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    format(str, sizeof(str), "{C084FC}%s tentou %s ((%s{C084FC}))", PlayerName(playerid), params, (random(2) == 0) ? ("{4ADE80}Conseguiu") : ("{EF4444}Falhou"));
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && GetPlayerVirtualWorld(i) == GetPlayerVirtualWorld(playerid) && IsPlayerInRangeOfPoint(i, 20.0, x, y, z))
            SCM(i, -1, str);
    }
    return 1;
}

CMD:do(playerid, params[])
{
    if(!LogadoOk(playerid)) return 1;
    if(isnull(params)) return SCM(playerid, -1, "{FF0000}Use: /do [contexto]");
    new str[160], Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    format(str, sizeof(str), "{93C5FD}* %s (( %s ))", params, PlayerName(playerid));
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && GetPlayerVirtualWorld(i) == GetPlayerVirtualWorld(playerid) && IsPlayerInRangeOfPoint(i, 20.0, x, y, z))
            SCM(i, -1, str);
    }
    return 1;
}
```
