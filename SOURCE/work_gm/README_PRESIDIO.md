# Projeto completo - Presídio e sistemas Rio Rise

## Comandos policiais

A Polícia Federal precisa estar em serviço com `/servico`:

- `/algemar ID` — algema e imobiliza o jogador próximo.
- `/desalgemar ID` — remove a algema e libera o jogador.
- `/aprender ID` — apreende/desarma e algema o jogador. `/apreender ID` também funciona como alias.
- `/guiar ID` — faz o jogador algemado acompanhar o policial.
- `/desguiar ID` — encerra a condução.
- `/colocar ID` — coloca o jogador algemado no banco de passageiro da viatura; o policial deve estar dirigindo.
- `/tirar ID` — retira o jogador da mesma viatura.
- `/prender ID minutos` — mantém o sistema de prisão existente.

## Interiores nomeados do mapa Rio Rise

Todos os comandos abaixo exigem administrador em modo trabalho. O administrador deve estar no local externo onde deseja criar o pickup:

1. `/criarlojaderoupa` cria a entrada e leva ao interior 13. Dentro, fique no ponto exato de saída e use `/saidalojaderoupa`.
2. `/criarlanchonete` cria a entrada e leva ao interior 20. Dentro, use `/saidalanchonete`.
3. `/criarhospital` cria a entrada e leva ao interior 1. Dentro, use `/saidahospital`.
4. `/criardelegacia` cria a entrada e leva ao interior 16. Dentro, use `/saidadelegacia`.
5. `/criar247` cria a entrada e leva ao interior 1. Dentro, use `/saida247`.
6. `/criarbanco` cria a entrada e leva ao interior 7. Dentro, use `/saidabanco`.

As posições ficam persistentes em `Interiores.ini`. O sistema genérico antigo (`/criarint`, `/intdestino`, `/listarint`) continua disponível.

### Coordenadas de referência do mapa

- Loja de roupas: interior 13 — `285.000, 745.000, 1011.000`.
- Lanchonete: interior 20 — `1593.64258, -897.70996, 2066.13721`.
- Hospital: interior 1 — `23.000, 892.000, 1011.000`.
- Delegacia: interior 16 — `1368.05725, -1120.30176, 1394.03882`.
- 24/7: interior 1 — `892.000, 23.000, 1011.000`.
- Banco: interior 7 — `12.000, 2001.000, 1011.000`.

## Presídio

- `/criarpresidio` salva a entrada na posição atual.
- O pickup leva ao interior 9.
- Dentro, use `/setpresidio` para salvar a saída.
- A saída retorna ao local externo salvo no `/criarpresidio`.
- `/setsoltura` continua reservado ao ponto de soltura após o cumprimento da pena.

O `GM.pwn` editável está em `gamemode/gamemodes/GM.pwn`. O `GM.amx` original foi preservado; compile o PWN no Pawno para gerar o AMX atualizado. A validação estrutural foi realizada, mas não substituí o AMX original.

## Observacao sobre colisao dos interiores personalizados

Os arquivos enviados do mapa contêm os posicionamentos `.IDE/.IPL`, mas a pasta possui apenas um arquivo `.COL` (`generic/angra_spawn.col`), sem COLs correspondentes aos interiores Rio Rise. O GM agora nasce 1,5 unidade acima do ponto de origem do IPL para evitar o personagem começar dentro do piso. Para colisao completa de paredes, carros e pisos, os arquivos `.COL` originais desses interiores também precisam ser instalados no cliente junto com os DFF/TXD.

## Sistemas adicionados nesta atualização

- `/inventario` ou `/inv`: inventário persistente por conta, com comida, kit médico, máscara, skins compradas e armas/munição adquiridas.
- Dentro de um interior criado com `/criar247` ou `/criarlanchonete`, use `/comprar` para comida, kit médico e máscara.
- Dentro de um interior criado com `/criarlojaderoupa`, use `/comprar` para adquirir skins, incluindo 11, 12 e 13; depois use `/inventario` para vestir uma skin já comprada.
- `/criarlojadearmas` cria a loja de armas no interior 17, na origem do mapa `-1543.76184, -362.63379, 1834.89648`; use `/saidalojadearmas` no ponto de saída e `/comprar` dentro da loja.
- `/banco` abre o menu de saldo, depósito, saque e transferência dentro do interior configurado pelo `/criarbanco` ou perto de um ATM/caixa já criado.
- O texto do modo de jogo foi atualizado para `Distrito Roleplay`. Texturas e nomes embutidos em arquivos binários de cliente/mapa não são alterados pelo GM.pwn.

### Interiores usados pelas lojas

- Loja de roupas: interior 13, `285.000, 745.000, 1011.000`.
- 24/7: interior 1, `892.000, 23.000, 1011.000`.
- Lanchonete: interior 20, `1593.64258, -897.70996, 2066.13721`.
- Loja de armas: interior 17, `-1543.76184, -362.63379, 1834.89648`.

## Serviço da Polícia Federal

O comando `/servico` (e o `/trabalhar` para membro da Polícia Federal) não troca mais a skin. Ao entrar em serviço, o policial permanece com a skin que já estava usando; ao sair, a mesma skin é restaurada.

## IDs residenciais do mapa Rio Rise

Os valores abaixo são os IDs de interior usados no terceiro campo do arquivo `mapa/generic/interiors.IPL`, não são IDs dos objetos/modelos.

| Tipo | Interior | Coordenada de referência do IPL | Modelos principais |
|---|---:|---|---|
| Mansão / casa elite 1 | 11 | `90.000, 1068.000, 1011.000` | `int_eldom1_01` até `int_eldom1_08` |
| Casa média | 30 | `-1114.71313, 872.95654, 2007.98962` | `srkl_dom_1` até `srkl_dom_4` |
| Casa baixa | 31 | `1198.49023, 1974.55176, 2048.18555` | `rio_nizkv_1` até `rio_nizkv_3` |
| Casa baixa classe 1 / alternativa | 18 | `1395.64758, -1340.87817, 1487.09399` | `int_nk1_1` até `int_nk1_5` |
| Casa baixa/favela | 29 | `-1505.00684, -26.86865, 1646.64307` | `int_favela_1` até `int_favela_4` |

Também existem interiores de porão separados: baixo `25`, médio `26` e alto `27`; eles não são a sala principal da casa.

## Comandos residenciais e administrativos

- `/criarcasamedia` e `/saidacasamedia`: casa média, interior 30, origem `-1114.71313, 872.95654, 2007.98962`.
- `/criarmansao` e `/saidamansao`: mansão/casa elite, interior 11, origem `90.000, 1068.000, 1011.000`.
- `/criarprefeitura` e `/saidaprefeitura`: prefeitura do mapa Rio Rise, interior 5, origem `469.000, 829.000, 1011.000`, modelos `rio_int_pravo_01` até `rio_int_pravo_011`.
- `/criarleilao` e `/saidaleilao`: leilão de casas, interior 14, origem `-1169.000, -1097.000, 1006.000`.

Todos os comandos de criação devem ser executados por administrador na posição externa desejada; após entrar, o administrador usa o comando de saída no ponto interno exato. Os pontos são salvos em `Interiores.ini`.
