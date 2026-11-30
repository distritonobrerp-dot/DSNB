Distrito Nobre — pacote SA-MP

Build atualizada:
- Fonte: gamemodes/GM.pwn
- Binário: gamemodes/GM.amx
- Compilador: Pawn 3.10.10
- Validação desta atualização: 0 erros; 31 avisos não fatais do compilador.

NPCs criados com /criarpickupnpc [skin 0-311] [modelo pickup] são salvos no arquivo NPC_Points.ini e recriados no reinício. O comando usa a posição, interior e mundo virtual atuais do administrador. Cada ponto recebe um slot de 1 a 30. Use /confignpc [slot] para editar o nome e a mensagem exibida ao jogador que pisa no pickup, no formato Nome|Mensagem. Use /apagarpickupnpc [slot] para excluir o ator e o pickup e gravar a remoção.

Punições administrativas (nível 10+, em modo trabalho): /warn [ID] [motivo], /mute [ID] [minutos] [motivo], /kick [ID] [motivo], /jail [ID] [minutos 1-60] [motivo], /unjail [ID], /ban [ID] [motivo], /banip [ID] [motivo], /desban [conta] e /desbanip [IP]. As punições contra jogador online impedem agir contra si mesmo ou contra admin de nível igual ou superior; o sistema de prisão precisa estar configurado com /setpresidio. Avisos são contados no arquivo da conta.

/aa mostra o nível administrativo do usuário e lista comandos por faixa de permissão: nível 10+ para moderação e administração em modo trabalho; nível 11+ para criação/configuração de pontos e manutenção. /comandosadm continua como alias de /aa.

Outros recursos existentes nesta versão incluem: /mm com score real do SA-MP e /setlevel sincronizado; concessionária persistente e removível, com preview e navegação; pickup de comida; /motor, /farol e /trancar; pickups de medicamentos do HP e arsenal da PF; skins de cargo atualizadas; guia persistente para contas novas; celular na loja 24/7; VIP e /v; /menulider; marca Distrito Nobre.

Limitações conhecidas: o catálogo de veículos não reproduz exatamente o layout da imagem de referência; os atores NPCs não têm animação, IA nem lógica de serviço própria, apenas uma conversa/mensagem personalizável acionada pelo pickup; o ator usa mundo virtual, mas a API SA-MP de atores não associa ator a interior, apesar de o pickup respeitar o interior; /menulider ainda é um painel genérico, sem os históricos e estoques específicos de cada organização. A frase literal “Cliente Iniciado Angra City” não foi localizada no pacote.

Para compilar em Windows com pawncc:
pawno\\pawncc.exe gamemodes\\GM.pwn -iinclude -ogamemodes\\GM.amx

Mantenha sscanf e streamer compatíveis com a versão do servidor. Antes de substituir um servidor em produção, faça backup de Contas/, NPC_Points.ini e dos demais arquivos .ini.

Atualizacao de familias:
- /criarpickupfam cria o NPC skin 4 e pickup persistente de criacao de familias.
- /fammenu mostra informacoes, total de tokens, gerenciamento e classificacao em guerras.
- Familias e o ponto de criacao sao persistidos em Familias.ini e Pickup_Familia.ini.
- A tag [NomeDaFamilia] aparece no 3D text acima do nome do jogador.
