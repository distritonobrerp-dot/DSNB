ATUALIZACAO FINAL: TROCA QUADRADA, TAG, LOJAS, FAMILIAS E POLICIA

Arquivo principal alterado: gamemodes/GM.pwn
Arquivo compilado para uso no servidor: gamemodes/GM.amx

TROCA DE ITENS
Use /trocar [ID] para abrir o menu. A interface agora e um painel grande organizado em duas grades quadradas de 4 linhas por 5 colunas. A grade esquerda mostra diretamente os itens negociaveis que o jogador possui; toque no quadrado do item para oferta-lo imediatamente. O quadrado fica marcado como OFERTADO e o item aparece na grade do parceiro. A grade direita mostra somente os itens ofertados pelo outro jogador. O dinheiro fica abaixo das grades e os botoes CONFIRMAR TROCA e CANCELAR ficam no rodape. Os dois jogadores precisam confirmar para finalizar.

A troca continua aceitando comida, kit medico, mascara, celular, armas e skins, com verificacao de saldo e itens antes de salvar as duas contas.

TAG DE FAMILIA
A tag aparece acima do nick no texto 3D. A cor da tag e convertida diretamente da cor escolhida na criacao da familia, usando somente essa cor em [NomeDaFamilia]. O nick, ID e eventual [ADM] ficam brancos.

PICKUPS E LOJAS
O comando /apagarlanchonete procura qualquer lanchonete proxima da posicao do administrador, seja na entrada, na saida ou no pickup de compra, e apaga somente a lanchonete encontrada. O comando /apagarpickup247 continua apagando somente o pickup de compra da loja 24/7, mantendo o interior.

A loja criada por /criarpickuparmas possui a opcao Colete - $300, que equipa 100 de armadura, atualiza ColeteHP e salva a conta.

FAMILIAS E CARGOS
Use /convidarfam [ID] para o lider ou vice-lider convidar um jogador. O convidado recebe uma mini tela com o nome de quem convidou e o nome da familia, com botoes Aceitar e Recusar.

O comando da familia e /cargo [ID]. Somente o Lider pode usar o comando; depois de informar o ID, aparece um menu com Cargo 1 Novato, Cargo 2 Recrutador, Cargo 3 Confidente, Cargo 4 Gerente e Cargo 5 Vice-Lider. O Lider e o cargo 6 interno.

ORGANIZACOES
O comando /convidar [ID] abre uma mini tela no jogador convidado com o nome de quem convidou e o nome da organizacao, com botoes Aceitar e Recusar. /aceitar e /recusar continuam como alternativa para convites pendentes.

POLICIA
Todos os cargos da Policia Federal, inclusive o cargo 1, usam a skin 284. A aplicacao ocorre ao entrar na organizacao, ao definir o cargo, ao entrar em servico e ao relogar.

COMPILACAO
GM.amx foi compilado com sucesso nesta entrega, com 0 erros e 34 avisos nao fatais preexistentes do gamemode. O AMX anterior a esta troca foi preservado como gamemodes/GM_ANTES_TROCA_QUADRADA.amx. O compilador usado foi Pawn Community Compiler 3.10.10 nativo.

Se editar o GM.pwn novamente, compile no Windows/Pawno com:

pawno\\pawncc.exe gamemodes\\GM.pwn -iinclude -ogamemodes\\GM.amx

Faca backup da pasta Contas antes de testar em producao.
