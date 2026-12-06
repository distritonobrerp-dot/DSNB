# Notas de Atualização — Distrito Nobre RP (01/12/2026)

**Versão de Entrega:** `v228-sync-2026-12-01`  
**Servidor Oficial (VPS SAMP):** `191.96.78.19:16349` (Loding Hosting — Brasil)  
**Status da Infraestrutura:** Online e validada via UDP SA-MP (`Distrito Nobre RP` | `0.3.7-R2` | `50 slots`)

---

## 1. Resumo do que foi feito

### A. Servidor SAMP / VPS (`191.96.78.19:16349`)
- **Plugins Linux instalados e validados:** `sscanf.so` (`v2.8.2`) e `streamer.so` (`v2.9.5`) em `/home/container/plugins/`.
- **`server.cfg` de produção criado e corrigido:** configurado na porta `16349`, `gamemode0 GM 1`, `plugins sscanf.so streamer.so`, `language PT - BR`, `query 1` (corrigido o typo `query 1ery 1` e porta antiga `9841` que vinham no pacote anterior).
- **GameMode atualizada em produção (`GM.amx` — `510.354` bytes / `GM.pwn` — `482.884` bytes):**
  - Trava de segurança em `OnPlayerRequestSpawn` impedindo spawn antes de concluir login e escolha de nascimento.
  - Comando `/devscript` atualizado para aplicar e salvar **Admin nível 11** diretamente no arquivo da conta (`DOF2`) e validado em teste real no jogo.
- **Limpeza na VPS:** removidos binários antigos de backup (`GM_20SLOTS.amx`, `GM_ANTES_20SLOTS.amx`).

### B. Cliente Android / APK (`DistritoNobre_v228_191.96.78.19.apk`)
- **Base:** `DistritoNobre_RP_v228_TEST-pular-atualizacao-sem-j` (mantendo a função de pular atualização e a URL de DATA `distritonobrerp-dot/distrito-city-oficial/.../v2.27.4-distrito-city/angra-classico.zip`).
- **Conectividade 100% migrada para `191.96.78.19:16349` (`0x3fdd`):**
  - `assets/data-manifest-v2.json`
  - `assets/v3-configuracao/servers.json`
  - `classes.dex` → `MapProfile.smali` (slots `0` e `1`) e `SAMPServerInfo.smali` (`<init>`)
  - Verificado: **`0` ocorrências** de IPs antigos (`51.83.49.125`, `149.56.41.54`, `206.0.29.168`) em todo o APK.
- **Integridade do APK:** `zipalign` + assinatura `v1 / v2 / v3` verificados (`84.891.065` bytes — SHA-256: `d6dfe30ba604ff2c5a32e0d9a4a5fd92d380fd327aa9b5d6820d289df832b1ca`).

### C. Organização & Limpeza do Projeto
- Estrutura local padronizada em `SOURCE/apk/`, `SOURCE/apk_source/` e `SOURCE/gm/`.
- Removidos ~2,1 GB de arquivos redundantes/obsoletos (`core` 24 MB, caches `build/`, 9 `.amx` antigos, APKs antigos e cópia descompactada duplicada da DATA).

---

## 2. Conteúdo desta Pasta no Google Drive (`DistritoNobre_Sync`)

| Pasta / Arquivo | Descrição |
|---|---|
| `01_APK/DistritoNobre_v228_191.96.78.19.apk` | APK pronto e assinado apontando para `191.96.78.19:16349` |
| `03_GM/GM_DistritoNobre_2026-12-01.zip` | Pacote completo e limpo da GM (`GM.pwn`, `GM.amx`, `include/`, `plugins/`, `scriptfiles/`, `server.cfg` Linux) |
| `05_NOTAS_DE_ATUALIZACAO_2026-12-01.md` | Este documento de notas e guia de teste |
| `SYNC_WORKFLOW_APK_GM.md` | Protocolo oficial de sincronização entre os devs |

---

## 3. Checklist de Teste para a Equipe Dev

1. **Instalação do APK (`DistritoNobre_v228_191.96.78.19.apk`):**
   - Se o Android/emulador indicar conflito de assinatura com uma build antiga, renomeie a pasta da DATA em `Android/data/` antes de desinstalar o APK antigo, instale este APK e volte o nome da pasta (evita baixar 878 MB novamente).
2. **Conexão e Login:**
   - Abrir o jogo e confirmar conexão direta na VPS `191.96.78.19:16349`.
   - Testar registro/login e validar que o spawn só libera após finalizar login.
3. **Permissões Admin (`/devscript`):**
   - Logado no servidor, digitar `/devscript` → deve confirmar *"Admin nivel 11 aplicado e salvo"*.
   - Digitar `/trabalhar` → ativa modo trabalho (libera comandos admin, AutoTP e tag `[ADM]`).
   - Digitar `/aa` → conferir a lista completa de comandos nível 10+ e 11+.

---

## 4. Regra de Sincronização entre Devs (Obrigatória)
- **Sempre** subir novas alterações de APK, Source ou GM nesta pasta do Drive com data/versão (`YYYYMMDD_autor_resumo`), **sem sobrescrever** versões anteriores.
- **Nunca** subir `server.cfg` de Windows (`plugins sscanf streamer` / porta local) para a VPS Linux — manter `port 16349` e `plugins sscanf.so streamer.so`.
- Ao enviar nova build de APK ou GM, avisar no grupo o que foi alterado para aplicarmos diff e mantermos todos os devs na mesma base.
