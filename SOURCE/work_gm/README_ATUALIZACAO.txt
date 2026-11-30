PACOTE COMPLETO XCV / RIO RISE

O pacote reúne gamemodes, includes, mapas, Pawno, plugins, scriptfiles, executáveis e configuração do servidor.

GM ATUALIZADA
O fonte atualizado está em gamemodes/GM.pwn. Compile-o no Pawno para gerar gamemodes/GM.amx antes de iniciar o servidor. O binário antigo foi preservado como GM_ANTIGA_NAO_USAR.amx; não o renomeie nem o execute. A compilação atualizada não foi feita neste ambiente.

EDITOR DE MAPA
Com o administrador em modo trabalho, use /mapcriar [ID do objeto] para criar um objeto perto de você e abrir o editor do SA-MP para mover e girar. Ao confirmar, posição e rotação ficam salvas em MapaObjetos.ini, junto do interior e mundo virtual em que o objeto foi criado. Use /mapeditar [ID], /mapapagar [ID] e /maplistar. O limite é 200 objetos. Serve para placas, objetos de cenário e interiores; os arquivos de mapa existentes ficam na pasta mapa/.

ESTOQUE DE FABRICAÇÃO DO EB (SEPARADO)
O comando administrativo /criarmaterial configura a fábrica do EB: cria o pickup modelo 1274 na posição atual, posiciona ali a fábrica/armazenamento e inicializa Org_EB.ini com 200.000 materiais. O limite é 400.000. Membros autorizados do EB usam /fabricar nesse ponto; o material consumido é descontado de Org_EB.ini. /criararmazenamento também pode reposicionar a fábrica sem redefinir o saldo. Materiais entregues pelo fluxo de carregamento ao armazenamento EB são creditados em Org_EB.ini, respeitando o teto de 400.000.

CARREGAMENTO MANUAL DO EB
Configure os pontos no mundo externo: /criarcarregamento na base; /criarcarregamento2 no porto; /criarterminarcarregamento no destino final; e /criarmaterial ou /criararmazenamento no ponto de fábrica EB. Os pickups dos pontos do carregamento (base, porto e destino) e da fábrica do EB usam o modelo 1274 para evitar travamentos/erros de carregamento. O caminhão da operação é o modelo 601. Não é necessário ter saldo ou estoque logístico para iniciar ou montar a carga; as caixas são geradas no porto conforme os membros as pegam.

Somente o líder do EB (cargo 6), no pickup da base, pode iniciar. Ao pisar no ponto ou usar /iniciarcarregamento, aparece uma confirmação Sim/Não. Se confirmar, o caminhão 601 sai com o líder ao volante e recebe checkpoint para o porto. No porto, o caminhão precisa estar estacionado próximo ao pickup. Membros do EB, a pé, coletam automaticamente uma caixa de 1.000 materiais ao se aproximarem; levam a caixa até o checkpoint traseiro do caminhão, onde a entrega também é automática. A caixa aparece individualmente na carroceria. Repete-se o processo por 20 caixas, totalizando 20.000 materiais, sem exigir saldo prévio.

Antes de completar 20.000, a carga não é anunciada para roubo e Verde/Roxo não recebem a localização. Quando a vigésima caixa é descarregada, o caminhão fica completo, recebe a rota para o destino final e então Verde/Roxo recebem alerta e ícone vermelho com a localização atual; podem tomar o caminhão simplesmente entrando nele. Depois de roubado, a rota passa ao cofre da facção. Configure os cofres com /criarcofre 1 (Verde) ou /criarcofre 2 (Roxo). Ao chegar ao cofre, o checkpoint marca a traseira do caminhão; aproximar-se a pé coleta automaticamente uma caixa de 1.000 e marca o cofre. Ao entregá-la automaticamente, o checkpoint volta ao caminhão para pegar a próxima. O ciclo repete até as 20 caixas serem entregues; não é necessário digitar comando nem apertar Y.

Ao chegar ao destino do EB, a carga fica no chão e o processo existente de coleta/entrega ao armazenamento continua. A entrega do EB vai para Org_EB.ini (limite de 400.000); a carga roubada é transferida ao cofre uma caixa de 1.000 por vez, por checkpoints e sem comandos. Só pode existir uma operação ativa por vez. /cancelarcarregamento cancela e descarta o progresso da operação, sem alterar o estoque de fabricação do EB. /carregarcarga, /entregarcarga e /roubarcarga permanecem como comandos auxiliares/compatibilidade.

FABRICAÇÃO
A lista do /fabricar inclui Cacetete, Colt 45, Silenciada, Desert Eagle, Shotgun, Uzi, MP5, AK-47 e M4, com custos de materiais configurados no fonte.

SISTEMAS ANTERIORES
O fonte também contém os sistemas anteriores de veículos pessoais e organizacionais, concessionárias, interiores e guerra de territórios. Teste tudo com os includes e plugins incluídos antes de usar em produção.

ADMINISTRAÇÃO DE INTERIORES
Os comandos administrativos de criação/configuração de pontos e objetos exigem level 11 ou superior e modo trabalho. Para apagar o pickup de interior mais próximo (entrada, saída ou atendimento), fique a até 3 metros dele, no mesmo interior/mundo, e use /apagarpickupint (alias: /apagarpickupinterior). A remoção é salva em Interiores.ini e não apaga o interior inteiro.

MANUTENÇÃO E PORTAS
O comando /manutencao alterna a manutenção (level 11+ e modo trabalho). Ao ativar, quem já estiver conectado sem level 11+ recebe "Servidor em manutenção." e é desconectado; novas conexões também são recusadas até a manutenção ser desligada. A equipe level 11+ pode entrar para administrar. O estado fica gravado em Manutencao.ini e permanece após reiniciar a GM.

Para mapear uma porta móvel, use /portacriar [ID do objeto GTA] (level 11+ e modo trabalho). O objeto aparece à frente e abre o editor para ajustar no batente; ao confirmar, a posição é salva com interior e mundo. A porta desliza para a esquerda em relação à orientação do batente ao usar /porta a até 4 metros, no mesmo interior/mundo; para apagar a porta mais próxima, use /portaapagar a até 7 metros; o comando alterna entre abrir e fechar. Portas e estado ficam em MapaObjetos.ini. Objetos comuns seguem em /mapcriar, /mapeditar, /mapapagar e /maplistar; as operações de criação/configuração do editor agora também exigem level 11+ e modo trabalho.

EMPREGOS DE CONSTRUCAO E MINA
Integrados diretamente na GM, sem filterscript. O pickup com NPC skin 192 abre a confirmação Sim/Não. /terminarturno encerra o serviço, cancela qualquer animação temporizada e remove apenas o objeto anexado pelo emprego. Construção: no ponto de coleta o jogador recebe visualmente um saco (modelo 2060) e a animação CARRY/crry_prtial; no ponto de entrega toca CARRY/putdwn, o saco é removido e paga R$180. Mina (interior 9, VW 1004): o jogador cava por 4 segundos em cada ponto de coleta e então recebe o checkpoint de entrega; o fluxo alterna coleta 1 → entrega → coleta 2 → entrega e reinicia, pagando R$350 por cada entrega. A ferramenta visual usa o modelo 337 (pá do jogo base, como substituto visual de picareta), com a animação CHAINSAW/CSAW_G durante a escavação. As coordenadas originais, NPCs, labels, pickups e checkpoints foram mantidos. Construção e mina são mutuamente exclusivas; timers, animações e objetos são limpos ao encerrar o turno ou desconectar.
