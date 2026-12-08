# Source reconstruída — Distrito City

Esta source Android foi recuperada de um APK/decompilação disponível, usando manifest, recursos, assets, bibliotecas nativas e Smali. Não é o projeto Gradle/Android Studio original; os fontes Java/Kotlin originais e a chave original de assinatura não estavam disponíveis.

## Alterações implementadas

### 1. Parede `distrito001` (v2.27.3)

Na DATA v2.27 foi removido o letreiro antigo (coroa e palavras) de uma única parede do interior customizado da prefeitura. O DFF `rio_int_pravo_08.dff`, material alvo 18, referencia a textura exclusiva `distrito001`, agora formada apenas por tábuas de madeira sem texto. A textura compartilhada `r_pr_logo11` permaneceu inalterada. Nenhum banco, outro prédio ou outro interior foi alterado.

O objeto tem ID 5085 e foi encontrado em uma única colocação do `interiors.IPL`. A posição e os dados do modelo não foram alterados.

### 2. Substituição “Angra” → “DISTRITO” nas texturas (05–06/12/2026)

Foram regravadas 23 texturas do `texdb/txd/txd.etc.dat` que ainda exibiam a marca antiga.

**Lote 1 — 12 texturas (05/12/2026):**

| Textura | Texto novo | Tamanho |
|---|---|---|
| `RRbank_01` | DISTRITO BANK | 256×256 |
| `RRTrans_01` / `RRTrans_01_NL` | DISTRITO TRANSIT | 256×64 |
| `TS_billboard_011` | DISTRITO CITY / ESTILO URBANO | 256×256 |
| `TS_billboard_022` | DISTRITO CITY / EM MOVIMENTO | 256×256 |
| `TS_billboard_033` | DISTRITO CITY | 256×256 |
| `TS_billboard_044` | DISTRITO CITY | 256×256 |
| `TS_billboard_07` | DISTRITO DRIVE | 256×256 |
| `TS_Signs_01` | DISTRITO CITY SERVIÇOS | 128×128 |
| `mural_hsp_01` | HOSPITAL DISTRITO CITY | 256×256 |
| `rise_drive_cargo` | DISTRITO DRIVE CARGO | 256×256 |
| `grafiti_car2` | DISTRITO AUTO CENTER / OPEN | 256×256 |

**Lote 2 — 11 texturas (06/12/2026):**

| Textura | Texto novo | Tamanho |
|---|---|---|
| `N_blbrd_04` | DISTRITO / BANK | 256×128 |
| `N_blbrd_01` | DISTRITO CITY | 256×128 |
| `N_blbrd_03` | DISTRITO CITY | 256×128 |
| `N_blbrd_06` | DISTRITO | 256×128 |
| `RBankomat_01` | DISTRITO BANK (faixa e tela) | 128×128 |
| `RiseDrive_logo_2` | DISTRITO DRIVE (vertical) | 128×256 |
| `Rise_Drive_logo_2_NL` | DISTRITO DRIVE (vertical) | 128×256 |
| `Rise_drive_elite` | DISTRITO DRIVE | 256×128 |
| `RiseDrive_moderado` | DISTRITO DRIVE / MODERADO / MOTO | 256×256 |
| `asch_logo2` | AUTO ESCOLA DISTRITO | 256×256 |
| `fon_logo_4` | DIS / TRITO (wordmark 3D) | 256×256 |

**Método:** os novos registros foram gravados em **RGBA8888 sem mipmaps** (`format=0x1401`, `heightMask=0x8000`, `rle=0`) e **anexados** ao `txd.etc.dat` em dois lotes; os offsets do `txd.etc.toc` foram repontados. Os registros antigos permanecem no arquivo como espaço não referenciado. O `txd.etc.tmb` foi reconstruído com thumbnails 8×8 RGBA8888. O `txd.txt` não mudou. Estado final: DAT `496.704.230` bytes, TOC `35.888` bytes (8.971 offsets), TMB `8.281.490` bytes.

**Validação:** as 23 texturas foram reextraídas do DAT patchado e comparadas pixel a pixel com os PNGs de origem — todas `OK`. O TOC completo foi varrido (8.971/8.971 offsets válidos).

**Arquivos de trabalho:**
- PNGs finais: `C:\Users\yamii\AppData\Local\Temp\opencode\dnrp_tex_work\distrito_patches\`
- Gerador: `...\dnrp_tex_work\make_distrito_textures.py`
- Patch do banco: `...\dnrp_tex_work\patch_texture_db.py`
- DATA patchada: `...\dnrp_data\angra-classico\texdb\txd\`
- Backup dos originais: `...\dnrp_data\txd_backup_before_distrito\`

### 3. Textos do APK

O APK de entrega foi **patchado diretamente** a partir do `DistritoNobre_v228_191.96.78.19.apk` (v228 / 3.34), sem reconstruir os recursos com Apktool. Isso preserva a configuração mais nova do APK, que é diferente da source apktool (v226 / 3.32).

- `classes.dex`: 11 ocorrências de `DESTRITO` → `DISTRITO` e 1 ocorrência do SHA-256 antigo da DATA (`06ec87…`) → novo (`12effbac…`); checksum Adler-32 e assinatura SHA-1 do cabeçalho DEX recalculados. Sem essa troca do hash, o verificador interno (`GameIntegrity`) rejeitaria a DATA nova.
- `resources.arsc`: `DESTRITO NOBRE` → `DISTRITO NOBRE` (label do app); o label literal do manifest v228 `Distrito Nobre Roleplay` → `DISTRITO Nobre Roleplay`.
- `res/layout/fragment_home.xml` e `res/layout/hud.xml`: textos `DESTRITO NOBRE` → `DISTRITO NOBRE`.
- `assets/v3-configuracao/launcher.json`: “Discord do Angra” → “Discord do DISTRITO”; `"jogo"` → `DISTRITO Nobre Roleplay`.
- `assets/v3-configuracao/provedor.json` e `assets/data-manifest-v2.json`: novo tamanho, SHA-256 e tamanho extraído da DATA; URLs e nomes de asset oficiais preservados.
- `assets/data-integrity-angra-classico.tsv`: primeira linha e as 3 linhas de `texdb/txd` atualizadas.

## Release e integridade

### DATA

- **Arquivo local:** `angra-classico-v2.27.4-distrito-city.zip`
- **Entradas:** 2.099
- **Tamanho:** `884.819.023` bytes
- **Tamanho extraído:** `2.040.672.149` bytes
- **SHA-256:** `12effbacf84065095309ad95b632c1e26af5343f35ec35b7d61b0e61182a815e`
- **Teste CRC:** passou.
- **Asset oficial:** `angra-classico.zip` na release `v2.27.4-distrito-city` do repositório `distritonobrerp-dot/distrito-nobre-oficial` (renomeado de `distrito-city-oficial`); a URL antiga usada pelo APK redireciona (301) para a nova.
- **Upload:** **concluído em 06/12/2026** com a conta `distritonobrerp-dot` (ADMIN). O GitHub informa o digest `sha256:12effbacf84065095309ad95b632c1e26af5343f35ec35b7d61b0e61182a815e` e o download responde `200` com `Content-Length: 884819023`.
- **Cópia local usada no upload:** `angra-classico.zip` (hardlink para o ZIP versionado, mesmo SHA-256).
- **Comando utilizado:**
  ```bash
  gh release upload v2.27.4-distrito-city angra-classico.zip --clobber --repo distritonobrerp-dot/distrito-nobre-oficial
  ```

> **Configuração remota:** auditoria de 06/12/2026 confirmou que o repositório oficial não publica `v3-configuracao/provedor.json`, `launcher.json` nem `data-manifest-v2.json` no branch `main` (todos retornam **HTTP 404**), e o domínio legado `rp.goldcityrolrplay.space` não resolve. O app cai no fallback bundled, que já aponta para `12effbac…`. Se alguém publicar esses arquivos no futuro, eles precisarão do mesmo hash.

### APK

- **Arquivo:** `DistritoNobre_v228_DISTRITO.apk`
- **Tamanho:** `85.693.881` bytes
- **SHA-256:** `00d090e2ba350b0e280ad89d2cd2d6bc58a6135298085d348a611716e5865151`
- **Assinatura:** debug key (`CN=Android Debug`), esquemas v1, v2 e v3 verificados. O certificado SHA-256 é `1e08a903aef9c3a721510b64ec764d01d3d094eb954161b62544ea8f187b5953`, a **mesma identidade de assinatura do APK original v228** (v1/v2/v3 conferidos).
- **Verificação final:** nenhuma ocorrência de `DESTRITO` e nenhuma ocorrência dos hashes antigos da DATA (`06ec87…`/`c22b9f…`) em qualquer entrada do APK; o hash novo `12effbac…` aparece em `classes.dex`, `provedor.json`, `data-manifest-v2.json` e no TSV de integridade; `aapt2 dump badging` confirma `versionCode 228` e label `DISTRITO Nobre Roleplay`.
- **`.idsig`:** não foi gerado nesta rodada (opcional, usado apenas em instalação incremental); o `.idsig` antigo está em `previous_build_12tex/`.
- **Caminho:** `C:\Users\yamii\OneDrive\Documentos\GODOT\RELEASE_AND_CONTEXT\distrito_build\`

## Recompilação e limitações

A source continua sendo uma reconstrução via Apktool. Para recompilar os recursos:

```bash
apktool b --use-aapt2 -a /usr/bin/aapt2 . -o /tmp/distrito-city-unsigned.apk
```

Assine separadamente com uma chave de teste. O APK de entrega acima não foi recompilado por esse caminho; ele foi patchado diretamente para preservar a versão v228/3.34 e as URLs oficiais mais novas.

**Limitações:**
- Não houve teste dinâmico em MuMu/ADB nesta máquina: `adb` e o emulador MuMu não foram encontrados.
- Se o APK instalado estiver assinado por outro certificado, o Android pode exigir desinstalar a versão anterior.
- O `ANGRA MOTORS` continua pendente: não foi encontrado nas texturas/scripts do cliente; provavelmente é material text aplicado em runtime pela GM/DB do servidor ou está nos modelos customizados criptografados de `SAMP/tokyo`.
- Permanecem ocorrências visíveis de “Angra” fora das texturas: a mensagem nativa de conexão `Client iniciado ANGRA CITY` (em `libsamp.so`) e algumas mensagens de erro/fallback no `classes.dex` (ex.: “Entrando em Angra”, “Baixando arquivos do Angra”). Não foram alteradas nesta rodada para não invalidar o hash nativo de `libsamp.so`; no DEX, trocar `Angra` (5) por `DISTRITO` (8) exigiria reescrever/reordenar a tabela `string_ids`, com risco de quebrar o runtime. As interfaces seladas em `SAMP/tokyo/p/**/*.bin` também não foram auditadas individualmente.
