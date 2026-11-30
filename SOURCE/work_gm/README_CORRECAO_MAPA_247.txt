CORRECAO DO EDITOR DE MAPA E LOJA 24/7

Arquivo principal: gamemodes/GM.pwn

Correções aplicadas:
- /map criar [modelo] (novo comando agrupado; /mapcriar continua funcionando).
- /map editar [ID], /map apagar [ID] e /map listar.
- A posição e rotação são gravadas no UPDATE e no FINAL do editor dinâmico.
- Se o administrador desconectar durante a edição, a última posição aplicada é salva.
- Ao encerrar/reiniciar a GameMode, todos os objetos ativos são gravados antes do DOF2_Exit.
- A edição cancelada restaura a última posição salva.
- Mantidos /criar247, /saida247 e /criarpickup247.
- Adicionados /criarloja247 e /saidaloja247 como aliases.

Configuração da 24/7:
1. No ponto externo da porta, use /criarloja247.
2. Dentro do interior, no ponto de saída, use /saidaloja247.
3. Ainda dentro do interior, no balcão, use /criarpickup247.
4. Players entram pelo pickup externo e compram com /comprar ou pisando no pickup interno.

Compilação:
- Compile gamemodes/GM.pwn com os includes da pasta include e gere gamemodes/GM.amx.
- O arquivo scriptfiles/MapaObjetos.ini continua sendo a base persistente dos objetos.
