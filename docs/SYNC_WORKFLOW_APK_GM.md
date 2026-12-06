# Protocolo de Controle e Sincronização Multi-Dev (APK, Source e GM)

**Projeto:** Distrito Nobre RP  
**Última atualização:** 2026-12-01  
**VPS Oficial:** `191.96.78.19:16349` (Loding Hosting — SFTP `191.96.78.19:2023`, usuário `BS_LockFury.002ee91a`)  
**Google Drive Conectado:** `yamiizinmake@gmail.com` (via CLI `gdrive`)

---

## 1. Problema Controlado
Dois desenvolvedores trabalham em paralelo sobre o mesmo APK, Source e GM. Alterações feitas por um lado sem controle central geram:
- Divergência de IP/porta, manifests e patches entre builds;
- Sobrescrita acidental de código ou recursos do outro dev;
- Retrabalho manual toda vez que chega uma nova build do APK ou `GM.pwn`;
- Quebra de assinatura Android (forçando desinstalação a cada teste no MuMu/celular).

---

## 2. Estrutura Padrão no Google Drive (Fonte Única de Troca)
Toda atualização entregue por qualquer dev deve entrar em pastas separadas com versionamento explícito (`YYYYMMDD_HHMM_<dev>_<resumo>`), **nunca sobrescrevendo a versão anterior sem registro**:

```text
DistritoNobre_Sync/
├── 01_APK/              # APKs assinados prontos para teste/distribuição
├── 02_SOURCE_APK/       # Source decompilada/modificada do APK (zip/pasta versionada)
├── 03_GM/               # Pacote work_gm / GM.pwn + GM.amx + includes + scriptfiles
├── 04_DATA_RELEASE/     # Pacotes DATA (ex.: angra-classico-v2.27.3-distrito-city.zip)
└── 05_SYNC_LOG.md       # Histórico de quem subiu, o que mudou e SHA-256
```

---

## 3. Fluxo Obrigatório a Cada Atualização Recebida

### Etapa 1 — Ingestão e Snapshot (Zero Perda)
1. Baixar o pacote novo (APK, Source e/ou GM) para um diretório isolado de staging, preservando a baseline anterior.
2. Registrar SHA-256 e timestamp dos arquivos recebidos antes de qualquer edição.

### Etapa 2 — Diff Antes de Mesclar
1. **APK / Source:** Comparar `assets/`, `res/` e `smali/com/xyron/` contra a última baseline sincronizada para listar exatamente o que o outro dev alterou.
2. **GM:** Comparar `gamemodes/GM.pwn`, `include/` e `scriptfiles/` contra a baseline anterior antes de compilar ou subir na VPS.
3. Resolver conflitos preservando as entregas de ambos os devs (nunca sobrescrever às cegas).

### Etapa 3 — Camada de Adaptação Fixa (Reaplicação Automatizada)
Sempre que entrar APK/Source/GM nova, reaplicar e validar os invariantes da infraestrutura oficial:

#### A. APK (IP/Porta + Integridade)
Garantir que **0** ocorrências de IPs/portas antigos permaneçam no DEX ou nos JSONs:
- `assets/data-manifest-v2.json` → `"host": "191.96.78.19"`, `"porta": 16349`
- `assets/v3-configuracao/servers.json` → `"host": "191.96.78.19"`, `"porta": 16349`
- `smali/com/xyron/game/launcher/util/MapProfile.smali` (slots `0` e `1`) → `"191.96.78.19"`, `0x3fdd`
- `smali/com/xyron/game/launcher/util/SAMPServerInfo.smali` (`<init>`) → `"191.96.78.19"`, `0x3fdd`
- *(Quando migrar a DATA para `distritonobrerp-dot`)*: sincronizar `assets/data-manifest-v2.json`, `assets/v3-configuracao/provedor.json`, `AngraDataManifest.smali` e `DataInstallState.smali`.

#### B. GM / VPS Linux (`191.96.78.19:16349`)
- Nunca subir `server.cfg` de Windows para a VPS Linux.
- Manter na VPS: `port 16349`, `gamemode0 GM 1`, `plugins sscanf.so streamer.so`.
- Conferir `plugins/sscanf.so` e `plugins/streamer.so` antes de reiniciar.
- Fazer backup de `scriptfiles/Contas/` e `.ini` antes de qualquer alteração de dados em produção.

### Etapa 4 — Build, Assinatura Única e Validação
1. Recompilar e assinar o APK sempre com a **mesma keystore fixa** (evita conflito de assinatura no Android/MuMu ao atualizar por cima).
2. Validar `zipalign`, assinatura `v1/v2/v3` e ausência total de IPs antigos em `classes.dex` e `assets/`.
3. Na VPS, validar `server_log.txt` (0 erros de runtime/plugins) + consulta UDP SA-MP respondendo em `191.96.78.19:16349`.

### Etapa 5 — Publicação de Volta no Drive
Subir o pacote sincronizado e testado de volta na pasta do Drive com entrada no `05_SYNC_LOG.md`, fechando o ciclo para o outro dev partir sempre da mesma base.

---

## 4. Histórico de Baselines

| Data | Componente | Referência / Arquivo | Observações |
|---|---|---|---|
| 2026-12-01 | VPS SAMP (v2) | `191.96.78.19:16349` (`GM.amx` 510.354 B, `27b01d85...`) | GM operacional atualizada (`OnPlayerRequestSpawn` com trava de login + `/devscript` salvando Admin 11 em DOF2); `sscanf.so` v2.8.2 + `streamer.so` v2.9.5 carregados; backups antigos removidos da VPS; UDP respondendo `Distrito Nobre RP`. |
| 2026-12-01 | APK (v228) | `SOURCE/apk/DistritoNobre_v228_191.96.78.19.apk` (`d6dfe30b...`) | Base `v228_TEST-pular-atualizacao`; todos os IPs/portas (`51.83.49.125`, `149.56.41.54`, `206.0.29.168`) substituídos por `191.96.78.19:16349` (`0x3fdd`) em `data-manifest-v2.json`, `servers.json`, `MapProfile.smali` (slots 0/1) e `SAMPServerInfo.smali`; `zipalign` + assinatura `v1/v2/v3` verificados; URL DATA preservada em `distritonobrerp-dot/.../v2.27.4-distrito-city/angra-classico.zip`. |
| 2026-12-01 | Organização | `SOURCE/apk`, `SOURCE/apk_source`, `SOURCE/gm` | Limpeza de ~2,1 GB de arquivos redundantes/obsoletos (`angra-classico` extraído, `core`, `build/`, 9 `.amx` antigos, APKs antigos); `.gitignore` e `SOURCE/README.md` atualizados. |
