# Distrito City — source recuperada e DATA v2.27

Este repositório contém uma source Android recuperada por Apktool e a reprodução das correções visuais do GTA San Andreas Android. Além da parede `distrito001` da release v2.27.3, foi concluída em 05–06/12/2026 a substituição da marca antiga **Angra** por **DISTRITO** em 23 texturas do mapa e nos textos do APK.

## Entregas

### DATA publicada

- **Arquivo:** `angra-classico-v2.27.4-distrito-city.zip`
- **Tamanho:** `884.819.023` bytes
- **Tamanho extraído:** `2.040.672.149` bytes
- **SHA-256:** `12effbacf84065095309ad95b632c1e26af5343f35ec35b7d61b0e61182a815e`
- **Entradas:** 2.099
- **Teste CRC:** passou.
- **Asset publicado:** `angra-classico.zip` na release [`v2.27.4-distrito-city`](https://github.com/distritonobrerp-dot/distrito-nobre-oficial/releases/tag/v2.27.4-distrito-city), substituído em 06/12/2026; o digest informado pelo GitHub é `sha256:12effbac…` e o download responde `200` com `Content-Length: 884819023`. O repositório foi renomeado de `distrito-city-oficial`; a URL antiga usada pelo APK redireciona (301).

O APK aponta para esse asset. Se houver `provedor.json` remoto, ele também precisa apontar para o novo hash; as cópias bundled no APK já estão atualizadas.

### APK local

- **Arquivo:** `DistritoNobre_v228_DISTRITO.apk`
- **Tamanho:** `85.693.881` bytes
- **SHA-256:** `00d090e2ba350b0e280ad89d2cd2d6bc58a6135298085d348a611716e5865151`
- **Assinatura:** debug key, v1/v2/v3 verificados; certificado SHA-256 `1e08a903…`, a mesma identidade do APK original v228.
- **Label do app:** `DISTRITO Nobre Roleplay` (manifest v228), confirmado por `aapt2 dump badging`.
- **Caminho:** `RELEASE_AND_CONTEXT/distrito_build/`

## Escopo das alterações

### Texturas (`texdb/txd/txd.etc.dat`)

Foram regravadas 23 texturas em RGBA8888 sem mipmaps. Lote 1: `RRbank_01`, `RRTrans_01`, `RRTrans_01_NL`, `TS_billboard_011`, `TS_billboard_022`, `TS_billboard_033`, `TS_billboard_044`, `TS_billboard_07`, `TS_Signs_01`, `mural_hsp_01`, `rise_drive_cargo` e `grafiti_car2`. Lote 2: `N_blbrd_04`, `N_blbrd_01`, `N_blbrd_03`, `N_blbrd_06`, `RBankomat_01`, `RiseDrive_logo_2`, `Rise_Drive_logo_2_NL`, `Rise_drive_elite`, `RiseDrive_moderado`, `asch_logo2` e `fon_logo_4`. Os registros novos foram anexados ao DAT e os offsets do TOC repontados; o TMB foi reconstruído. As 23 texturas foram reextraídas e comparadas pixel a pixel com os PNGs finais.

### APK

- `classes.dex`: 11 strings `DESTRITO` → `DISTRITO` e o SHA-256 antigo da DATA (`06ec87…`) → novo (`12effbac…`), com checksum e assinatura do cabeçalho DEX recalculados.
- `resources.arsc` e layouts: `DESTRITO NOBRE` → `DISTRITO NOBRE`; label literal do manifest `Distrito Nobre Roleplay` → `DISTRITO Nobre Roleplay`.
- `launcher.json`: mensagem do Discord corrigida.
- `provedor.json` / `data-manifest-v2.json`: novo hash/tamanho da DATA, URLs oficiais preservadas.
- `data-integrity-angra-classico.tsv`: primeira linha e 3 linhas de `texdb/txd` atualizadas.

## Recompilar a source

A source foi reconstruída a partir de um APK decompilado; não é o projeto Android Studio/Gradle original. Com Apktool, AAPT2, Java, `apksigner` e `keytool` instalados:

```bash
apktool b --use-aapt2 -a /usr/bin/aapt2 . -o /tmp/distrito-city-unsigned.apk
```

Assine com uma chave de teste local. O APK entregue nesta rodada foi patchado diretamente do APK v228/3.34, não recompilado, para preservar a configuração mais nova.

## Limites de validação

O ZIP passou no teste CRC e o APK foi verificado com v1/v2/v3. Não houve teste dinâmico em MuMu/ADB nesta máquina. O `ANGRA MOTORS` não foi localizado no cliente; provavelmente depende da GM/DB do servidor ou dos modelos criptografados de `SAMP/tokyo`. Também permanecem a mensagem nativa `Client iniciado ANGRA CITY` em `libsamp.so` e algumas mensagens de erro/fallback no DEX; a primeira não foi alterada para preservar o hash nativo, e as do DEX exigiriam reescrever/reordenar a tabela `string_ids` (troca de 5 para 8 caracteres).
