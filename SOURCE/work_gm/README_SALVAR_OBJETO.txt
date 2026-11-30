SALVAMENTO MANUAL DA POSICAO DOS OBJETOS

A GM.amx deste pacote ja foi recompilada a partir da GM.pwn corrigida.
Substitua a GM.amx antiga pela gamemodes/GM.amx deste pacote.

Fluxo recomendado:
1. Use /mapcriar [modelo] ou /map criar [modelo].
2. Mova o objeto no editor e confirme/salve a edicao.
3. Use /mapsalvar [ID] para gravar explicitamente a posicao atual.
4. Para salvar o objeto mais proximo, use /salvarpos sem ID.
5. Para salvar um objeto por ID, use /salvarpos [ID].
6. Para salvar todos os objetos ativos, use /mapsalvartodos.
7. Use /maplistar para ver o ID de cada objeto.

A posicao e rotacao sao gravadas em scriptfiles/MapaObjetos.ini.
Depois de usar /mapsalvar, a GM informa as coordenadas gravadas no arquivo.
