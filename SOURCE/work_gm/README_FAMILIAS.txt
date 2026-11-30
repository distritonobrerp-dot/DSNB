Distrito Nobre — Sistema de Familias

Manutencao:
- scriptfiles/Manutencao.ini foi entregue com Ativa = 0.
- O gamemode tambem inicia com a manutencao desativada neste pacote.
- /manutencao continua disponivel para administradores level 11+ em modo trabalho.

Criacao:
- Um administrador level 11+ em modo trabalho usa /criarpickupfam no local desejado.
- O comando cria um NPC com skin 4, pickup e texto 3D persistentes no interior/mundo virtual atuais.
- O jogador pisa no pickup ou usa /criarfamilia no ponto, informa o nome, escolhe uma cor e paga $50.000.
- O criador vira automaticamente lider da familia e recebe uma tela orientando o uso de /fammenu.
- /apagarpickupfam remove o NPC, pickup e texto 3D e salva Ativo = 0, permitindo corrigir uma posicao errada.

Comandos do jogador:
- /fammenu — informacoes, lista de membros, classificacao em guerras, gerenciamento e sair da familia.
- /cargo [ID] [1 ou 2] — usado pelo lider da familia para promover um membro para Membro (1) ou Vice-Lider (2). O comando /cargo continua funcionando para lideres de organizacao quando o jogador nao estiver usando o fluxo de lideranca da familia.
- /expulsar [ID] — usado pelo lider da familia para expulsar um membro ou vice-lider da propria familia. O comando continua funcionando normalmente para expulsao em organizacoes.

Cargos e saida:
- Cargos de familia: Membro, Vice-Lider e Lider.
- Somente o lider pode usar /cargo para alterar cargos da propria familia.
- Um membro pode sair pelo item Sair da familia no /fammenu.
- Se o lider sair, a familia e dissolvida, todos os membros online sao removidos, as tags antigas sao atualizadas e a familia deixa de aparecer no ranking.
- A lista exibe os membros online com ID e cargo, alem do total offline persistido.

Persistencia:
- Familias ficam salvas em scriptfiles/Familias.ini.
- O ponto do NPC/pickup fica salvo em scriptfiles/Pickup_Familia.ini.
- A conta do jogador salva FamiliaID e FamiliaCargo.
- Jogadores de familia recebem [NomeDaFamilia] acima do nome, na cor escolhida.
- Cada kill valida dentro de uma guerra concede 1 token e 1 ponto de guerra para a familia do jogador.
- A classificacao ordena por pontos de guerra e desempata por tokens.
- A tela de registro/login e ocultada integralmente depois da autenticacao para nao ficar como fundo ao abrir menus.

Identificacao:
- O server.cfg deste pacote usa hostname Distrito Nobre.
- A frase literal “Cliente Iniciado Angra City” nao existe no fonte Pawn/arquivos de texto desta GM; por isso nao havia uma ocorrencia editavel no servidor para substituir. A identificacao configuravel encontrada ja esta como Distrito Nobre.

Compilacao validada:
- Fonte: gamemodes/GM.pwn
- Binario: gamemodes/GM.amx
- Resultado: 0 erros; 31 avisos nao fatais existentes na base.
