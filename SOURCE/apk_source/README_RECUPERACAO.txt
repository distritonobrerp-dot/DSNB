SOURCE RECUPERADA E ATUALIZADA — DISTRITO CITY
Esta source foi reconstruída a partir de um APK decompilado. Não é o projeto Android Studio/Gradle original; os fontes Java/Kotlin originais e a chave privada original de assinatura não estavam disponíveis.

ALTERAÇÕES
- Parede distrito001: removidos a coroa e o texto da logo antiga em uma única parede do interior customizado da prefeitura. O material 18 de rio_int_pravo_08.dff usa a textura exclusiva distrito001, agora somente com tábuas de madeira.
- Texturas Angra → DISTRITO (05–06/12/2026): 23 registros do texdb/txd/txd.etc.dat foram regravados em RGBA8888 sem mipmaps. Lote 1: RRbank_01, RRTrans_01, RRTrans_01_NL, TS_billboard_011, TS_billboard_022, TS_billboard_033, TS_billboard_044, TS_billboard_07, TS_Signs_01, mural_hsp_01, rise_drive_cargo e grafiti_car2. Lote 2: N_blbrd_04, N_blbrd_01, N_blbrd_03, N_blbrd_06, RBankomat_01, RiseDrive_logo_2, Rise_Drive_logo_2_NL, Rise_drive_elite, RiseDrive_moderado, asch_logo2 e fon_logo_4. Os registros novos foram anexados ao DAT e os offsets do TOC repontados; o TMB foi reconstruído.
- APK: 11 strings DESTRITO → DISTRITO e o SHA-256 antigo da DATA (06ec87…) → novo (12effbac…) em classes.dex (cabeçalho DEX corrigido), resources.arsc, AndroidManifest.xml (label DISTRITO Nobre Roleplay) e layouts; mensagem do Discord corrigida; provedor/data-manifest com o novo hash da DATA; TSV de integridade atualizado.
- O objeto alvo (ID 5085) mantém DFF, posição e demais materiais. A textura compartilhada r_pr_logo11 foi preservada.

DATA
- Arquivo local: angra-classico-v2.27.4-distrito-city.zip
- Entradas: 2099
- Tamanho compactado: 884819023 bytes
- Tamanho descompactado: 2040672149 bytes
- SHA-256: 12effbacf84065095309ad95b632c1e26af5343f35ec35b7d61b0e61182a815e
- Teste CRC: passou.
- Asset esperado pelo APK: angra-classico.zip na release v2.27.4-distrito-city de distritonobrerp-dot/distrito-city-oficial.
- Upload concluído em 06/12/2026: asset angra-classico.zip substituído; digest GitHub sha256:12effbacf84065095309ad95b632c1e26af5343f35ec35b7d61b0e61182a815e; download HTTP 200 com 884819023 bytes.

APK
- Arquivo: DistritoNobre_v228_DISTRITO.apk
- Tamanho: 85693881 bytes
- SHA-256: 00d090e2ba350b0e280ad89d2cd2d6bc58a6135298085d348a611716e5865151
- Assinatura: debug key (CN=Android Debug), v1/v2/v3 verificados; certificado SHA-256 1e08a903aef9c3a721510b64ec764d01d3d094eb954161b62544ea8f187b5953, a mesma identidade do APK original v228.
- Caminho: RELEASE_AND_CONTEXT/distrito_build/

RECOMPILAÇÃO
Com Java, Apktool, AAPT2, apksigner e keytool instalados, compile a partir da raiz do clone:
  apktool b --use-aapt2 -a /usr/bin/aapt2 . -o /tmp/distrito-city-unsigned.apk
Assine o APK com uma chave de teste local e valide com `apksigner verify --verbose --print-certs`. O APK desta rodada foi patchado diretamente do v228/3.34, não recompilado. Se a assinatura instalada for diferente, pode ser necessário desinstalar a versão existente.

LIMITES DE VALIDAÇÃO
O ZIP e a assinatura do APK foram validados tecnicamente. Não houve teste dinâmico em MuMu/ADB nesta máquina (adb e emulador não encontrados). O ANGRA MOTORS não foi localizado no cliente; provavelmente depende da GM/DB do servidor ou dos modelos criptografados de SAMP/tokyo.
