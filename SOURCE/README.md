# SOURCE — Estrutura Oficial (Distrito Nobre RP)

Estrutura padronizada conforme [SYNC_WORKFLOW_APK_GM.md](../docs/SYNC_WORKFLOW_APK_GM.md):

- `apk/` — Builds APK finais assinadas e validadas para o servidor oficial (`191.96.78.19:16349`).
- `apk_source/` — Source Android decompilada/sincronizada (sem cache `build/`).
- `gm/` — GameMode operacional (`gamemodes/GM.pwn`, `GM.amx`, `include/`, `plugins/`, `scriptfiles/`). O `server.cfg` e a pasta `scriptfiles/Contas/` são **locais** e não versionados (segredos).

## Repositório oficial

- `https://github.com/distritonobrerp-dot/DSNB` — privado, branch `main`.
- Commit inicial da migração: `01a5615` (06/12/2026), 12.076 arquivos.
- Ficam fora do Git: `RELEASE_AND_CONTEXT/` (ZIPs/APKs de build), `.godot/`, APKs, `server.cfg`, `scriptfiles/Contas/`, logs e core dumps.
