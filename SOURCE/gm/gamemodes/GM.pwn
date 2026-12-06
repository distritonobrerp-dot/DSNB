//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
//
//                             CREDITOS AO
//                              DEVSCRIPT
//
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~



//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#define MAX_PLAYERS 100
#pragma dynamic 32768
#include <a_samp>
#include <DOF2>
#include <zcmd>
#include <Dini>
#include <sscanf2>
#include <streamer>
#include <float>
#pragma disablerecursion
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~



//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#define PASTA_CONTAS                                                            "Contas/%s.ini"
#define SCM                                                                     SendClientMessage
#define ISP                                                                     IsPlayerInRangeOfPoint
#define IPC                                                                     IsPlayerConnected
#define D_SENHA                                                                 0
#define D_GENERO                                                                1
#define D_ADMINISTRADOR                                                         2
#define COR_ORG_VERDE                                                           0x00FF00AA
#define COR_ORG_ROXO                                                            0x9B30FFAA
#define SKIN_ORG_VERDE                                                          86
#define SKIN_ORG_ROXO                                                           121
#define COR_ORG_PF                                                              0x1E90FFAA
#define SKIN_ORG_PF                                                             288
#define D_SPAWN                                                                 14
#define ARQ_PRESIDIO                                                            "Presidio.ini"
#define MAX_PRENDER_MIN                                                         60
#define PRESIDIO_INTERIOR                                                       9
#define PRESIDIO_REF_X                                                         1730.45813
#define PRESIDIO_REF_Y                                                         1135.21387
#define PRESIDIO_REF_Z                                                         2158.92017
#define ORG_HP                                                                  4
#define ORG_EB                                                                  5
#define ORG_MAFIA_MINA                                                          6
#define ORG_MAFIA_LITORAL                                                       7
#define MAX_ORG_ID                                                              7
#define MAX_VEICULOS_ORG                                                        30
#define ARQ_VEICULOS_ORG                                                        "Veiculos_Org.ini"
#define ARQ_PORTAIS_ORG                                                         "Portais_Org.ini"
#define MAX_PORTAIS_ORG                                                         3
#define SKIN_HP                                                                 273
#define MORTE_TEMPO_SEG                                                         300
#define HP_X                                                                     38.3259
#define HP_Y                                                                     915.1863
#define HP_Z                                                                     1012.0000
#define HP_R                                                                     252.0052
#define HP_INTERIOR                                                              1
#define DUELO_INTERIOR                                                           36
#define DUELO_X                                                                  894.66064
#define DUELO_Y                                                                 -2390.46387
#define DUELO_Z                                                                  2070.89404
#define DUELO_SPAWN_Z                                                            2071.89404
#define DUELO_VW                                                                  3600
#define ARQ_DUELO                                                                 "Duelo.ini"
#define D_DUELO_MENU                                                              21
#define D_DUELO_VALOR                                                             22
#define D_DUELO_LISTA                                                             23
#define D_DUELO_CONF                                                              24
#define D_DUELO_RANK                                                              25
#define D_DUELO_ARMA                                                              26
#define D_PAINEL                                                                3
#define D_COORDS                                                                4
#define D_COFRE                                                                 5
#define D_COFRE_DINHEIRO                                                        6
#define D_COFRE_MATERIAL                                                        7
#define D_COFRE_SACAR                                                           8
#define D_COFRE_ARMA                                                            9
#define ARQ_COFRE                                                               "Cofres.ini"
#define ARQ_MAPOBJ                                                              "MapaObjetos.ini"
#define ARQ_MANUTENCAO                                                         "Manutencao.ini"
#define MAX_MAPOBJ                                                              200
#define ARQ_CARGA                                                               "Carregamento.ini"
#define CARGA_LIMITE                                                            400000
#define CARGA_CAPACIDADE                                                        20000
#define CARGA_MAPICON                                                           45
#define MODELO_PICKUP_COFRE                                                     1550
#define CARGO_LIDER_COFRE                                                       6
#define CARGO_MIN_FABRICAR                                                      1
#define MAX_ARMAS                                                               9
#define NICK_OFFSET_Z                                                           0.35
#define NICK_DISTANCIA                                                          25.0
#define D_BANCO                                                                 10
#define D_BANCO_DEP                                                             11
#define D_BANCO_SAQ                                                             12
#define D_BANCO_TRF                                                             13
#define D_INVENTARIO                                                            15
#define D_LOJA_247                                                              16
#define D_LOJA_ROUPA                                                            17
#define D_LOJA_ARMAS                                                            18
#define D_CASAS_LEILAO                                                          19
#define D_MORTE                                                                 20
#define MAX_SKINS_LOJA                                                          10
#define ARQ_INT                                                                 "Interiores.ini"
#define ARQ_ATM                                                                 "Caixas.ini"
#define ARQ_CASAS                                                               "Casas.ini"
#define MAX_INT                                                                 30
#define MAX_GARAGENS                                                           30
#define ARQ_GARAGENS                                                           "Garagens.ini"
#define TIPO_LANCHONETE                                                        16
#define D_GARAGEM_PESSOAL                                                      199
#define MAX_ATM                                                                 30
#define MAX_CASAS                                                               30
#define MAX_PRESET                                                              6
#define VW_INT(%0)                                                              (1000 + %0)
#define SPAWN_X                                                                 -1002.3035
#define SPAWN_Y                                                                 -2687.7001
#define SPAWN_Z                                                                 32.8127
#define SPAWN_R                                                                 327.2912
#define MAX_TERR                                                                20
#define MAX_PTS                                                                 21
#define MAX_ALUGUEL                                                             10
#define PRECO_ALUGUEL                                                           0
#define MODELO_ALUGUEL                                                          462
#define COR_TR_VERDE                                                            0x00FF0080
#define COR_TR_ROXO                                                             0x9B30FF80
#define ARQ_TR                                                                  "Territorios_Guerra.ini"
#define ARQ_GUERRA                                                              "Guerra.ini"
#define ARQ_ALUGUEL                                                             "Aluguel.ini"
#define GUERRA_DURACAO                                                         (10 * 60)
#define GUERRA_RECOMPENSA_MATERIAL                                             20000
#define D_NPC_INTERACT                                                          31
#define D_NPC_CONFIG                                                            32
#define D_FAMILIA_MENU                                                          7000
#define D_FAMILIA_NOME                                                          7001
#define D_FAMILIA_COR                                                           7002
#define D_FAMILIA_INFO                                                          7003
#define D_FAMILIA_SAIR                                                          7004
#define D_FAMILIA_ENTRADA                                                      7005
#define D_FAMILIA_CARGO                                                        7006
#define D_FAMILIA_CONVITE                                                      7007
#define D_ORG_CONVITE                                                          7008
#define MAX_FAMILIAS                                                             50
#define PRECO_FAMILIA                                                            50000
#define ARQ_FAMILIAS                                                             "Familias.ini"
#define ARQ_PICKUP_FAMILIA                                                      "Pickup_Familia.ini"
#define SKIN_NPC_FAMILIA                                                        4
#define MAX_NPC_POINTS                                                          30
#define ARQ_NPC_POINTS                                                          "NPC_Points.ini"
#define D_TROCA_CONVITE                                                         7100
#define D_TROCA_ITENS                                                           7101
#define D_TROCA_DINHEIRO                                                        7102
#define D_TROCA_CONFIRMACAO                                                     7103
#define MAX_TROCA_SLOTS                                                         20

#define varGet(%0)      getproperty(0,%0)
#define varSet(%0,%1)   setproperty(0, %0, %1)
#define new_strcmp(%0,%1) \
                (varSet(%0, 1), varGet(%1) == varSet(%0, 0))
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~



//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
enum pInfo
{
    Senha[20],
    Dinheiro,
    Level,
    Skin,
    Genero,
    Admin,
    Org,
    Cargo,
    Material,
    Banco,

    Interior,
	VirtualW,

	Float:VidaHP,
	Float:ColeteHP,

	Float:PosX,
	Float:PosY,
	Float:PosZ,
	Float:PosR

};
new info[MAX_PLAYERS][pInfo];
//
new arquivo[128];
new VSenha[MAX_PLAYERS][20];
new VGenero[MAX_PLAYERS];
new TentativasSenha[MAX_PLAYERS];
//
new Trabalhando[MAX_PLAYERS];
new PolTrab[MAX_PLAYERS];
new SkinPolAntes[MAX_PLAYERS];
new PresoTempo[MAX_PLAYERS];
new bool:PolAlgemado[MAX_PLAYERS];
new bool:Morto[MAX_PLAYERS];
new MorteTick[MAX_PLAYERS];
new Float:MorteX[MAX_PLAYERS], Float:MorteY[MAX_PLAYERS], Float:MorteZ[MAX_PLAYERS], Float:MorteR[MAX_PLAYERS];
new MorteInt[MAX_PLAYERS], MorteVW[MAX_PLAYERS];
new bool:MedTrab[MAX_PLAYERS];
new SkinMedAntes[MAX_PLAYERS];
new bool:EBTrab[MAX_PLAYERS];
new SkinEBAntes[MAX_PLAYERS];
new bool:AmbulanciaPedida[MAX_PLAYERS];
new bool:HospitalPedido[MAX_PLAYERS];
new HospitalTick[MAX_PLAYERS];
new bool:GPSAmbulancia[MAX_PLAYERS];
new DueloConviteDe[MAX_PLAYERS];
new DueloConviteValor[MAX_PLAYERS];
new bool:DueloAtivo;
new bool:DueloCriado;
new DueloA, DueloB, DueloValor;
new DueloArma;
new Float:DueloOrigX[MAX_PLAYERS], Float:DueloOrigY[MAX_PLAYERS], Float:DueloOrigZ[MAX_PLAYERS], Float:DueloOrigR[MAX_PLAYERS];
new DueloOrigInt[MAX_PLAYERS], DueloOrigVW[MAX_PLAYERS];
new bool:DueloRetornando[MAX_PLAYERS];
new DueloPickup = -1;
new DueloActor = -1;
new Text3D:DueloLabel;
new bool:DueloPontoAtivo;
new Float:DueloPontoX, Float:DueloPontoY, Float:DueloPontoZ, Float:DueloPontoR;
new DueloPontoInt, DueloPontoVW;
new DueloPontos[MAX_PLAYERS];
new DueloUIValor[MAX_PLAYERS];
new DueloUIArma[MAX_PLAYERS];
new DueloUIAlvo[MAX_PLAYERS];
new DueloListaID[MAX_PLAYERS][MAX_PLAYERS];
new DueloListaQtd[MAX_PLAYERS];
new DueloConviteArma[MAX_PLAYERS];
new GuiadoPor[MAX_PLAYERS];
new bool:PresAtivo;
new Float:PresX, Float:PresY, Float:PresZ, Float:PresR;
new PresInt, PresVW;
new bool:PresEntradaAtiva;
new PresEntradaPickup = -1, PresSaidaPickup = -1;
// Veiculos organizacionais persistentes (EB, PF e HP).
new bool:VOrgAtivo[5][MAX_VEICULOS_ORG];
new VOrgModelo[5][MAX_VEICULOS_ORG], VOrgCor1[5][MAX_VEICULOS_ORG], VOrgCor2[5][MAX_VEICULOS_ORG];
new Float:VOrgX[5][MAX_VEICULOS_ORG], Float:VOrgY[5][MAX_VEICULOS_ORG], Float:VOrgZ[5][MAX_VEICULOS_ORG], Float:VOrgR[5][MAX_VEICULOS_ORG];
new VOrgDono[MAX_VEHICLES], VOrgSlot[MAX_VEHICLES], VOrgRetiradoPor[MAX_VEHICLES];
new bool:VOrgSaiuDaGaragem[MAX_VEHICLES];
new STREAMER_TAG_PICKUP:VOrgPickup[5][MAX_VEICULOS_ORG];
new STREAMER_TAG_3D_TEXT_LABEL:VOrgLabel[5][MAX_VEICULOS_ORG];
new VOrgVeiculo[5][MAX_VEICULOS_ORG];
// Portais persistentes do EB e das duas mafias, usando o streamer do sistema de interiores.
new bool:PortalAtivo[MAX_PORTAIS_ORG], bool:PortalSaidaAtiva[MAX_PORTAIS_ORG];
new STREAMER_TAG_PICKUP:PortalEntradaPickup[MAX_PORTAIS_ORG], STREAMER_TAG_PICKUP:PortalSaidaPickup[MAX_PORTAIS_ORG];
new Float:PortalEX[MAX_PORTAIS_ORG], Float:PortalEY[MAX_PORTAIS_ORG], Float:PortalEZ[MAX_PORTAIS_ORG], Float:PortalER[MAX_PORTAIS_ORG];
new PortalEInt[MAX_PORTAIS_ORG], PortalEVW[MAX_PORTAIS_ORG];
new Float:PortalSX[MAX_PORTAIS_ORG], Float:PortalSY[MAX_PORTAIS_ORG], Float:PortalSZ[MAX_PORTAIS_ORG], Float:PortalSR[MAX_PORTAIS_ORG];
new PortalSInt[MAX_PORTAIS_ORG], PortalSVW[MAX_PORTAIS_ORG];
new PortalDestinoInt[MAX_PORTAIS_ORG] = {3, 12, 10};
new Float:PortalDestinoX[MAX_PORTAIS_ORG] = {93.0, -1167.0, -1277.0};
new Float:PortalDestinoY[MAX_PORTAIS_ORG] = {1028.0, 883.0, -165.0};
new Float:PortalDestinoZ[MAX_PORTAIS_ORG] = {1012.0, 1007.0, 1007.0}; // Ajuste vertical +1,0 m para evitar afundamento.
new PortalDestinoVW[MAX_PORTAIS_ORG] = {0, 0, 0};
new Float:PortalDestinoR[MAX_PORTAIS_ORG];
new bool:PortalDestinoCustom[MAX_PORTAIS_ORG];
new const PortalNome[MAX_PORTAIS_ORG][24] = {"Exercito", "Mafia da Mina", "Mafia do Litoral"};

new Float:PresEntradaX, Float:PresEntradaY, Float:PresEntradaZ, Float:PresEntradaR;
new PresEntradaInt, PresEntradaVW;
new Float:SolX = SPAWN_X, Float:SolY = SPAWN_Y, Float:SolZ = SPAWN_Z, Float:SolR = SPAWN_R;
new SolInt, SolVW;
new bool:EscolhendoSpawn[MAX_PLAYERS];
new Gasolina[MAX_PLAYERS];
new skinadm[MAX_PLAYERS];
new EstaTv[MAX_PLAYERS];
new AutoTP[MAX_PLAYERS];
//
new ConviteOrg[MAX_PLAYERS];
new ConviteDe[MAX_PLAYERS];
//
new CriandoTR[MAX_PLAYERS];
new Float:TmpX[MAX_PLAYERS][MAX_PTS];
new Float:TmpY[MAX_PLAYERS][MAX_PTS];
new bool:TmpSet[MAX_PLAYERS][MAX_PTS];
new PlayerTerr[MAX_PLAYERS];
//
new bool:TerrAtivo[MAX_TERR];
new TerrOrg[MAX_TERR];
new TerrQtd[MAX_TERR];
new TerrZone[MAX_TERR];
new Float:TerrX[MAX_TERR][MAX_PTS];
new Float:TerrY[MAX_TERR][MAX_PTS];
// Guerra de territorios: placar e spawns administrativos persistentes.
forward VerificarGuerra();
forward AlternarCorGuerra();
new bool:GuerraAtiva;
new bool:GuerraCorAtual;
new bool:GuerraResultado;
new GuerraResultadoTR, GuerraResultadoFim;
new GuerraTerritorio = -1;
new GuerraFim;
new GuerraKillsOrg[3], GuerraMortesOrg[3];
new GuerraKillsJogador[MAX_PLAYERS], GuerraMortesJogador[MAX_PLAYERS];
new GuerraOrgJogador[MAX_PLAYERS];
new GuerraNick[MAX_PLAYERS][MAX_PLAYER_NAME + 1];
new Text:GuerraHUDTitulo;
new Text:GuerraHUDVerde;
new Text:GuerraHUDRoxo;
new Text:GuerraHUDLider;
new Text:GuerraHUDLabelRank;
new Text:GuerraHUDTempo;
new Text:GuerraHUDTempoFinal;
new Text:GuerraHUDRankPrefix[10];
new Text:GuerraHUDRankNome[10];
new Text:GuerraHUDRankStats[10];
new GuerraHUDRankVisiveis;
new bool:GuerraRespawn[MAX_PLAYERS];
new bool:GuerraSpawnAtivo[3];
new Float:GuerraSpawnX[3], Float:GuerraSpawnY[3], Float:GuerraSpawnZ[3], Float:GuerraSpawnR[3];
new GuerraSpawnInt[3], GuerraSpawnVW[3];
//
new bool:AlAtivo[MAX_ALUGUEL];
new AlPickup[MAX_ALUGUEL];
new Text3D:AlLabel[MAX_ALUGUEL];
new Float:AlX[MAX_ALUGUEL];
new Float:AlY[MAX_ALUGUEL];
new Float:AlZ[MAX_ALUGUEL];
new Float:AlR[MAX_ALUGUEL];
new AluguelVeh[MAX_PLAYERS];
new AlTick[MAX_PLAYERS];
//
new bool:VerificarLogin[MAX_PLAYERS];
new bool:PlayerVIP[MAX_PLAYERS];
new bool:InvCelular[MAX_PLAYERS];
new GuiaEtapa[MAX_PLAYERS];
new MuteAte[MAX_PLAYERS];
new bool:NpcAtivo[MAX_NPC_POINTS];
new NpcSkin[MAX_NPC_POINTS], NpcPickupModelo[MAX_NPC_POINTS], NpcInterior[MAX_NPC_POINTS], NpcMundo[MAX_NPC_POINTS];
new Float:NpcX[MAX_NPC_POINTS], Float:NpcY[MAX_NPC_POINTS], Float:NpcZ[MAX_NPC_POINTS], Float:NpcAngulo[MAX_NPC_POINTS];
new NpcAtor[MAX_NPC_POINTS];
new STREAMER_TAG_PICKUP:NpcPickup[MAX_NPC_POINTS];
new NpcNome[MAX_NPC_POINTS][32];
new NpcDialogo[MAX_NPC_POINTS][128];
new NpcInteracao[MAX_PLAYERS];
// Sistema de familias: criacao pelo pickup, tag no nick e ranking de guerras.
new bool:FamiliaAtiva[MAX_FAMILIAS];
new FamiliaNome[MAX_FAMILIAS][32];
new FamiliaLider[MAX_FAMILIAS][MAX_PLAYER_NAME + 1];
new FamiliaCor[MAX_FAMILIAS];
new FamiliaTokens[MAX_FAMILIAS];
new FamiliaGuerras[MAX_FAMILIAS];
new FamiliaMembros[MAX_FAMILIAS];
new FamiliaID[MAX_PLAYERS];
new FamiliaCargo[MAX_PLAYERS]; // 1=Novato, 2=Recrutador, 3=Confidente, 4=Gerente, 5=Vice-Lider, 6=Lider
new FamiliaConviteDe[MAX_PLAYERS];
new FamiliaCargoAlvo[MAX_PLAYERS];
new FamiliaNomePendente[MAX_PLAYERS][32];
new STREAMER_TAG_PICKUP:FamiliaPickup = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
new FamiliaAtor = -1;
new bool:FamiliaPickupAtivo;
new Float:FamiliaPickupX, Float:FamiliaPickupY, Float:FamiliaPickupZ;
new FamiliaPickupInt, FamiliaPickupVW;
new STREAMER_TAG_3D_TEXT_LABEL:FamiliaPickupLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
new bool:HPArsenalAtivo, PFArsenalAtivo;
new Float:HPArsenalX, Float:HPArsenalY, Float:HPArsenalZ, Float:PFArsenalX, Float:PFArsenalY, Float:PFArsenalZ;
new HPArsenalInt, HPArsenalVW, PFArsenalInt, PFArsenalVW;
new STREAMER_TAG_PICKUP:HPArsenalPickup = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
new STREAMER_TAG_PICKUP:PFArsenalPickup = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
new HPMedicamentos = 300;
//
new bool:CofAtivo[4];
new bool:CofAberto[4];
new CofPickup[4];
new Text3D:CofLabel[4];
new Float:CofX[4];
new Float:CofY[4];
new Float:CofZ[4];
new CofTick[MAX_PLAYERS];
// Editor persistente de objetos para mapeamento (inclui interiores/mundos).
new bool:MapObjAtivo[MAX_MAPOBJ], bool:MapObjPorta[MAX_MAPOBJ], bool:MapObjPortaAberta[MAX_MAPOBJ];
new MapObjModelo[MAX_MAPOBJ], MapObjInterior[MAX_MAPOBJ], MapObjMundo[MAX_MAPOBJ];
new Float:MapObjX[MAX_MAPOBJ], Float:MapObjY[MAX_MAPOBJ], Float:MapObjZ[MAX_MAPOBJ];
new Float:MapObjRX[MAX_MAPOBJ], Float:MapObjRY[MAX_MAPOBJ], Float:MapObjRZ[MAX_MAPOBJ];
new STREAMER_TAG_OBJECT:MapObjHandle[MAX_MAPOBJ];
new MapObjEditando[MAX_PLAYERS];
// ---- Empregos: construcao e mina ----
#define DIALOG_EMPREGO_TRABALHO 6100
#define EMPREGO_NENHUM 0
#define EMPREGO_CONSTRUCAO 1
#define EMPREGO_MINA 2
#define EMPREGO_ETAPA_NENHUMA 0
#define EMPREGO_CONSTR_COLETAR 1
#define EMPREGO_CONSTR_CARREGANDO 2
#define EMPREGO_CONSTR_ENTREGAR 3
#define EMPREGO_CONSTR_DESCARREGANDO 4
#define EMPREGO_MINA_COLETAR1 5
#define EMPREGO_MINA_CAVANDO1 6
#define EMPREGO_MINA_ENTREGAR1 7
#define EMPREGO_MINA_COLETAR2 8
#define EMPREGO_MINA_CAVANDO2 9
#define EMPREGO_MINA_ENTREGAR2 10
#define EMPREGO_MODELO_SACO 2060
#define EMPREGO_MODELO_FERRAMENTA 337
#define EMPREGO_DURACAO_CAVAR 4000
#define EMPREGO_DURACAO_DESCARGA 1400

// Indices: emprego 0=Construcao, 1=Mina; local 0=NPC/emprego.
// Construcao: local 1=coleta, local 2=entrega.
// Mina: local 1=coleta 1, local 2=coleta 2, local 3=entrega.
new Float:gEmpregoPos[2][4][3] =
{
    {
        {-366.5359, -2170.7248, 32.8521},
        {-304.6560, -2265.9934, 33.3061},
        {-304.7541, -2261.0483, 38.8296},
        {0.0, 0.0, 0.0}
    },
    {
        {-90.7457, -1583.5332, 63.4404},
        {859.0927, 19.6819, 1012.0648},
        {831.5063, 43.8675, 1014.8029},
        {834.0443, 20.2004, 1012.0625}
    }
};
new gEmpregoInterior[2] = {0, 9};
new gEmpregoVW[2] = {0, 1004};
new gEmpregoPagamento[2] = {180, 350};

new gEmpregoPickup[2];
new gEmpregoActor[2];
new STREAMER_TAG_3D_TEXT_LABEL:gEmpregoLabel[2][4];
new gEmpregoAtual[MAX_PLAYERS];
new gEmpregoEtapa[MAX_PLAYERS];
new gEmpregoPendente[MAX_PLAYERS];
new gEmpregoTimer[MAX_PLAYERS];
new gEmpregoObjetoSlot[MAX_PLAYERS];
// Pickups fixos para entrar/sair de servico das organizacoes publicas.
new gServicoPickup[3];
new Text3D:gServicoLabel[3];
forward EmpregoFinalizarAnimacao(playerid);
new bool:ServidorEmManutencao;
forward bool:TemAcessoManutencao(playerid);
// Um ciclo global de carga do EB por vez; os pontos e o estoque sobrevivem a reinicios.
new bool:CargaPontoAtivo[4]; // 0 base, 1 materiais para viagem, 2 destino final, 3 fabrica/estoque de armas EB
new STREAMER_TAG_PICKUP:CargaPickup[4];
new STREAMER_TAG_3D_TEXT_LABEL:CargaLabel[4];
new Float:CargaX[4], Float:CargaY[4], Float:CargaZ[4], Float:CargaR[4];
new CargaInterior[4], CargaMundo[4];
new CargaEtapa, CargaTruck = INVALID_VEHICLE_ID, CargaResponsavel = INVALID_PLAYER_ID;
new CargaOrgDestino, CargaQuantidade;
new CargaCarregador = INVALID_PLAYER_ID;
new STREAMER_TAG_OBJECT:CargaCaixasCarregadas[20];
new bool:CargaCaminhaoNoPorto;
new bool:CargaSaiuDoPorto;
new bool:CargaJaFoiAoPorto;
new STREAMER_TAG_3D_TEXT_LABEL:CargaTruckLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
new STREAMER_TAG_3D_TEXT_LABEL:CargaTruckRearLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
new STREAMER_TAG_OBJECT:CargaCaixa = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;

//
new const ArmaID[MAX_ARMAS] = {3, 22, 23, 24, 25, 28, 29, 30, 31};
new const ArmaMat[MAX_ARMAS] = {50, 150, 250, 300, 350, 400, 500, 700, 800};
new const ArmaBala[MAX_ARMAS] = {1, 100, 50, 50, 40, 150, 150, 120, 120};
new const ArmaNome[MAX_ARMAS][16] = {"Cacetete", "Colt 45", "Silenciada", "Desert Eagle", "Shotgun", "Uzi", "MP5", "AK-47", "M4"};
new const ArmaPreco[MAX_ARMAS] = {500, 1500, 3000, 5000, 2000, 1800, 4500, 6000, 7000};
new const SkinLoja[MAX_SKINS_LOJA] = {11, 12, 13, 7, 14, 15, 20, 21, 22, 23};
new const SkinPreco[MAX_SKINS_LOJA] = {500, 500, 500, 700, 700, 700, 900, 900, 900, 900};
new InvComida[MAX_PLAYERS];
new InvKitMedico[MAX_PLAYERS];
new InvMascara[MAX_PLAYERS];
new InvArma[MAX_PLAYERS][MAX_ARMAS];
new InvMunicao[MAX_PLAYERS][MAX_ARMAS];
new bool:InvSkin[MAX_PLAYERS][MAX_SKINS_LOJA];
//
new STREAMER_TAG_3D_TEXT_LABEL:NickLabel[MAX_PLAYERS];
new PlayerText:TradeTD[MAX_PLAYERS][47];
new TradeParceiro[MAX_PLAYERS];
new TradeConviteDe[MAX_PLAYERS];
new bool:TradeAtiva[MAX_PLAYERS];
new bool:TradeConfirmou[MAX_PLAYERS];
new TradeDinheiro[MAX_PLAYERS];
new TradeOfertaTipo[MAX_PLAYERS][MAX_TROCA_SLOTS];
new TradeItemMap[MAX_PLAYERS][32];
new TradeItemQtd[MAX_PLAYERS];
//
new bool:IntAtivo[MAX_INT];
new bool:IntPronto[MAX_INT];
new IntTipo[MAX_INT];
new IntNome[MAX_INT][32];
new Float:IntEX[MAX_INT];
new Float:IntEY[MAX_INT];
new Float:IntEZ[MAX_INT];
new Float:IntER[MAX_INT];
new Float:IntDX[MAX_INT];
new Float:IntDY[MAX_INT];
new Float:IntDZ[MAX_INT];
new Float:IntDR[MAX_INT];
new IntDInt[MAX_INT];
new STREAMER_TAG_PICKUP:IntPickE[MAX_INT];
new STREAMER_TAG_PICKUP:IntPickS[MAX_INT];
new STREAMER_TAG_3D_TEXT_LABEL:IntLblE[MAX_INT];
new STREAMER_TAG_3D_TEXT_LABEL:IntLblS[MAX_INT];
new STREAMER_TAG_PICKUP:IntBuyPick[MAX_INT];
new Float:IntBuyX[MAX_INT];
new Float:IntBuyY[MAX_INT];
new Float:IntBuyZ[MAX_INT];
new IntBuyInt[MAX_INT];
new IntBuyVW[MAX_INT];
new bool:IntBuyAtivo[MAX_INT];
new bool:IntEntradaAtiva[MAX_INT];
new bool:IntSaidaAtiva[MAX_INT];
// Garagens pessoais persistentes, configuradas pelo administrador.
new bool:GaragemAtiva[MAX_GARAGENS];
new Float:GaragemX[MAX_GARAGENS], Float:GaragemY[MAX_GARAGENS], Float:GaragemZ[MAX_GARAGENS], Float:GaragemR[MAX_GARAGENS];
new GaragemInt[MAX_GARAGENS], GaragemVW[MAX_GARAGENS];
new STREAMER_TAG_PICKUP:GaragemPickup[MAX_GARAGENS];
new STREAMER_TAG_3D_TEXT_LABEL:GaragemLabel[MAX_GARAGENS];
new GaragemUso[MAX_PLAYERS];
new bool:CasaAtiva[MAX_CASAS];
new CasaInterior[MAX_CASAS];
new CasaPreco[MAX_CASAS];
new CasaDono[MAX_CASAS][MAX_PLAYER_NAME];
new STREAMER_TAG_PICKUP:CasaPick[MAX_CASAS];
new STREAMER_TAG_PICKUP:LeilaoPick;
new CasaMenu[MAX_PLAYERS][MAX_CASAS];
new IntTick[MAX_PLAYERS];
new IntConfigEm[MAX_PLAYERS];
new bool:IntBloq[MAX_PLAYERS];
new Float:IntBX[MAX_PLAYERS];
new Float:IntBY[MAX_PLAYERS];
new Float:IntBZ[MAX_PLAYERS];
new bool:PrimeiroSpawn[MAX_PLAYERS];
//
new const Float:PresetX[MAX_PRESET] = {-25.8844, 246.3760, 384.8086, 363.4129, 365.7158, 372.5565};
new const Float:PresetY[MAX_PRESET] = {-185.8689, 109.2459, 173.8050, -74.5786, -9.8873, -131.6510};
new const Float:PresetZ[MAX_PRESET] = {1003.5469, 1003.2188, 1008.3828, 1001.5078, 1001.8516, 1001.4922};
new const PresetInt[MAX_PRESET] = {17, 10, 3, 10, 9, 5};
new const PresetNome[MAX_PRESET][24] = {"24/7", "Delegacia (LSPD)", "Prefeitura", "Burger Shot", "Cluckin Bell", "Pizza"};
//
new bool:AtmAtivo[MAX_ATM];
new AtmTipo[MAX_ATM];
new AtmInt[MAX_ATM];
new AtmVW[MAX_ATM];
new Float:AtmX[MAX_ATM];
new Float:AtmY[MAX_ATM];
new Float:AtmZ[MAX_ATM];
new STREAMER_TAG_PICKUP:AtmPick[MAX_ATM];
new STREAMER_TAG_3D_TEXT_LABEL:AtmLbl[MAX_ATM];
new AtmUso[MAX_PLAYERS];
new AtmTick[MAX_PLAYERS];
new bool:Inviz[MAX_PLAYERS];
new bool:EstaRegistrado[MAX_PLAYERS];
//
new PlayerText:TextdrawRegistro[10][MAX_PLAYERS];
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

// === Loja de acessorios (adicao isolada) ===
#define D_ACC_LOJA                  27
#define D_ANIM_MENU                 28
#define D_ANIM_LIST                 29
#define MAX_ACC_MODELOS             337
#define MAX_ACC_SLOTS               10
#define ACC_PRECO                   1000
#define ACC_PAGINA_ITENS            10
#define ARQ_ACC_LOJA                "Acessorios.ini"
new STREAMER_TAG_PICKUP:AccLojaPickup = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
new STREAMER_TAG_3D_TEXT_LABEL:AccLojaLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
new bool:AccLojaAtiva;
new Float:AccLojaX, Float:AccLojaY, Float:AccLojaZ;
new AccLojaInt, AccLojaVW;
new AccLojaPagina[MAX_PLAYERS];
new AccModeloEquipado[MAX_PLAYERS][MAX_ACC_SLOTS];
new AccOssoEquipado[MAX_PLAYERS][MAX_ACC_SLOTS];
new AnimCategoria[MAX_PLAYERS];
new AccModelos[MAX_ACC_MODELOS] = {
    3137, 13740, 13896, 3235, 13725, 13899, 13976, 13720, 13721, 13722,
    13723, 13724, 13726, 13727, 13728, 13729, 13730, 13731, 13734, 13735,
    13737, 13738, 13739, 13741, 13749, 13750, 13751, 13752, 13753, 13754,
    13755, 13756, 13757, 13758, 13759, 13760, 13761, 13762, 13763, 13764,
    13769, 13793, 13794, 13795, 13796, 13800, 13879, 13880, 13881, 13882,
    13883, 13884, 13885, 13886, 13887, 13888, 13889, 13890, 13891, 13892,
    13893, 13894, 13895, 13897, 13898, 13900, 13901, 13902, 13904, 13905,
    13906, 13907, 13908, 13909, 13910, 13911, 13913, 13914, 13916, 13917,
    13918, 13919, 13920, 13921, 13922, 13925, 13926, 13927, 13928, 13967,
    13968, 13969, 13970, 13971, 13972, 13973, 13974, 13975, 13977, 13978,
    8415, 8416, 8417, 8418, 8419, 8420, 8421, 8422, 8423, 8424,
    8426, 8425, 8427, 9556, 9557, 9558, 9559, 9560, 9561, 9562,
    9563, 9564, 9565, 9566, 9568, 9569, 9570, 9571, 9572, 9573,
    9574, 9575, 3143, 3148, 3149, 3150, 3152, 3151, 3144, 3145,
    3146, 3147, 3140, 3141, 3142, 3138, 3139, 3162, 3163, 3164,
    3165, 3166, 3167, 3168, 3169, 3176, 3177, 3178, 3174, 3179,
    3180, 3181, 3183, 3184, 3185, 3186, 3187, 3188, 3189, 3190,
    3172, 3191, 3192, 3196, 3194, 3195, 3193, 3198, 3182, 3197,
    3199, 3200, 3201, 3202, 3203, 3204, 3205, 3206, 3207, 3208,
    3209, 3210, 3211, 3212, 3213, 3215, 3216, 3217, 3214, 3223,
    3224, 3220, 3219, 3218, 3221, 3222, 3227, 3228, 3229, 3239,
    3240, 3241, 3234, 3230, 3231, 3232, 3233, 3237, 3236, 3261,
    3225, 3226, 3262, 3157, 3155, 3154, 3153, 3161, 3156, 14078,
    14079, 14080, 14081, 14082, 14083, 14084, 14085, 14086, 14087, 14088,
    14089, 14090, 14091, 14092, 14093, 14094, 14095, 14096, 14097, 14098,
    14099, 14100, 14101, 14102, 14103, 14104, 14105, 14106, 14107, 14108,
    14109, 14110, 14111, 14112, 14113, 14114, 14115, 14116, 14117, 14118,
    14119, 14120, 14121, 14122, 14123, 14124, 14125, 14126, 14127, 14128,
    14129, 14130, 14131, 14132, 14133, 14134, 14135, 14136, 14137, 14138,
    14139, 14140, 14141, 14142, 14143, 14144, 14145, 14146, 14147, 14148,
    14149, 14150, 14151, 14152, 14153, 14154, 14155, 14156, 14157, 14158,
    14159, 14160, 14161, 14162, 14163, 14164, 14165, 14166, 14167, 14168,
    14169, 14170, 14171, 14172, 14173, 14174, 14175, 14176, 14177, 14178,
    14179, 14180, 14181, 14182, 14183, 14184, 14185
};
new AccNomes[MAX_ACC_MODELOS][40] = {
    "Bulletbelt2", "obj68_bulletbelt", "SM_acc_pinkstyle", "CovertPouch", "obj44_marshm_1", "E_Aks_Eagle",
    "Head_Snail", "obj6_mask_1", "obj6_mask_2", "obj6_mask_3", "obj6_mask_4", "obj6_mask_5",
    "obj51_helm_horns", "obj51_c3po", "obj68_octopus", "obj60_skullgold", "obj50_mask_1", "rabbitears1",
    "obj51_hlm_chicken", "obj52_head_panam_6", "obj66_pandahead", "obj66_monster", "est23_spivyhead_1", "obj68_exoback",
    "obj51_angel_bp", "est23_spivytail_1", "est23_bag_1", "obj52_narutobp", "obj66_katanaback", "obj66_bluerab",
    "obj66_loofah", "obj66_safe", "obj66_squatter", "obj66_feline", "obj66_scribble", "obj66_silencer",
    "obj66_fastfood", "obj66_shark", "obj54_supreme_back", "obj58_guitarrick", "obj42_glasses_1", "newYear_Candy",
    "newYear_chrisbells", "newYear_EvilSanta", "newYear_penguinbp", "newYear_XmasBox", "E_acc_ChristHorn", "E_acc_DragMask",
    "E_acc_DragonW", "E_acc_FairyW", "E_Aks_BpOffRoad", "E_Aks_CatEars", "E_Aks_CherShlKR", "E_Aks_CrownKR",
    "E_Aks_DemWings", "E_Aks_HareMask", "E_Aks_HuntMask", "E_Aks_Hyde", "E_Aks_PinkQueen", "E_Aks_PinkRacer",
    "E_Aks_RabbitMask", "SM_prop_Ghost", "SM_acc_bag_sunrise", "E_Aks_VedroKR", "E_Aks_BoxShlemKR", "E_Aks_BlackCobra",
    "E_Aks_BeachGlass", "E_Aks_FishMCapKR", "E_Aks_HuntHat", "E_Aks_GoldSalad", "E_Aks_GuitarKR", "E_Aks_PaketKR",
    "SM_acc_MixBlue", "E_Aks_SummerBP", "E_Aks_AquaBP", "E_Aks_BoarKR", "E_Aks_GolubKR", "E_Aks_HelmPilotR",
    "SM_acc_SubWay", "E_Aks_OrangeSpace", "E_acc_ScarfBChrs", "SM_acc_LegacyBP", "E_Aks_SonykBPKR", "SM_acc_speedster",
    "SM_bp_acc_DarkSword", "E_Aks_PurpleEn", "E_Aks_RedPower", "E_Aks_ScovorodKR", "E_Aks_Serp", "BackPack_BlackWhite",
    "BackPack_DevilToy", "BackPack_IceCream", "BackPack_OrangeLogo", "BackPack_PixFuture", "BackPack_Red", "BackPack_Rocket",
    "BackPack_SupNoodles", "BackPack_TV", "Mask_Dali", "Glasses_Professor", "H25accsAxe", "H25accsHat01",
    "stmpGoogles", "Headband", "Mask_Carnival", "MaskSkull01", "MaskSkull02", "Mask_XX",
    "MaskCalaca1", "MaskCalaca2", "MaskAngryClown1", "MaskClown2", "HatKotelok", "NY26_Beard_003",
    "NY26_Beard_001", "NY26_Beard_002", "NY26_EarMask_002", "NY26_Feather", "NY26_hat_002", "NY26_hat_001",
    "NY26_paperCrwn003", "NY26_stripe", "NY26_glasses_02", "NY26_glasses_01", "NY26_glasses_04", "NY26_glasses_05",
    "NY26_EarMask_001", "NY26_Bag_002", "NY26_Bag_001", "NY26_knit_hat", "NY26_paperCrwn001", "NY26_paperCrwn002",
    "AngelWings2", "MaskPunk", "MaskPunkbear", "MaskPunkrabbit", "MaskPunkmouse", "MaskPunkdragon",
    "SkateboardFavela", "SkateboardGraffiti", "SkateboardBeach", "SkateboardFreak", "Boback", "Nunchucksback",
    "Saiback", "Skullsilver", "Heartsnimbus", "HatKoala", "HatCapybara", "HatKitty",
    "HatFrog", "HatPanda", "HatPlatypus", "HatLadybug", "HatShark", "SkaterBackpack",
    "WoodenBat", "CuteKitty", "ScarletMacaw", "CashBag", "AbyssWings", "PoliceCap",
    "KatanasOnBack", "RaceKingHelm", "BattleHandbag", "BalancianaBack", "CamoBack", "RioWhiteVest",
    "BattleBack", "GuitarraCaveira", "GreatCrown", "GoalGetterPack", "StripedHat", "BlackRaven",
    "MarshmallowsBack", "LifeJacket", "WatermelonParasol", "TamagotchiBack", "PropellerCap", "GoldPistol",
    "VoidWings", "StreetBandanaCap", "MechaSpine", "BioSyringe", "UrbanUmbrella", "StreetCompanion",
    "ReaperRifle", "ReaperHeadphones", "TravelerBackpack", "TheGreatestSword", "BubbleTea", "3DGlasses",
    "CyberVisor", "CyberHeadphones", "FanHand", "UrbanBackpack", "StreetSignBandana", "PandaCompanion",
    "DragonheartWings", "obj66_loofah_v2", "E_Aks_HelmPilotR_v2", "RetroBoombox", "EnergyCanister", "IronMask",
    "PopcornBox", "FootballCup", "NightDriftCap", "WinnerHelmet", "CryoEnergyBack", "FairyMask",
    "Falcon", "SunsetBackpack", "RioFizz", "VoltBalaclava", "VoltVest", "StopSign",
    "VelvetCap", "PinkBatSet", "CovertWrap", "GoldRChain", "SoundRioBack", "LegendRioCap",
    "LeopardBag", "GreenCarnFeathers", "RedCarnFeathers", "GreenCarnHat", "RedCarnHat", "GreenCarnShades",
    "RedCarnShades", "bluebandtex", "donwing", "E_acc_BlackSanta", "E_acc_bpBuran", "E_acc_ChristArt",
    "E_acc_PepeMask", "E_acc_PresentIns", "E_acc_SadCat", "E_Aks_Akul", "E_Aks_BoxPerchKR", "E_Aks_BpWerefolf",
    "E_Aks_CombatBP", "E_Aks_CosmicRacer", "E_Aks_DamnVoron", "E_Aks_Festermask", "E_Aks_HuntAxe", "E_Aks_HuntBelt",
    "E_Aks_HuntPanama", "E_Aks_KaskaKR", "E_Aks_Mops", "E_Aks_RogKR", "E_Aks_SmileMask", "E_Aks_Soldat",
    "E_Aks_SwordKR", "E_Aks_ToxSpider", "E_Aks_TravBP", "E_Aks_VampBat", "E_Aks_VampMask", "E_Aks_VedroMKR",
    "E_Aks_VoodoDoll", "E_AksBp7_ElfEar", "E_AksBp7_NgCat", "E_KvPr_SpringBp", "est23_drone_1", "mrparmcase",
    "mrpbandoll", "mrpbluepan", "mrpbpck1", "mrpcandy", "mrpcolmask", "mrpdastband",
    "mrpdemcreate", "mrpdemmsk", "mrpdonrev", "mrpfinchain", "mrpfiremask", "mrpgitcase",
    "mrpglassteam", "mrpglbl", "mrpgrprada", "mrpguscase", "mrphelmmay", "mrphotmask",
    "mrpiconch", "mrpjungshap", "mrpmagshap", "mrpmonmay", "mrpnwcig", "mrpnyadback",
    "mrpnycase", "mrpnygreenhead", "mrpnyhead", "mrpnymaghat", "mrpnyredhead", "mrpnysnmask",
    "mrpnystaffja", "mrpnysword", "mrpnyxcandy", "mrpparne", "mrpportmane", "mrpracbackpakc",
    "mrprolex", "mrpsaintl", "mrpsaktenw1", "mrpshap", "mrpskelanim", "mrpskullch",
    "mrpsymkaple", "mrptactmask", "newYear_SantaHat", "NY26_glasses_03", "obj37_vest_1", "obj42_backpack_1",
    "obj42_vest_1", "obj51_mask_shrek", "obj51_pepe", "obj51_wings_over", "obj52_donutsnimbus", "obj52_vestbojack",
    "obj52_vesthorde", "obj52_vestmk", "obj52_vestsimp", "obj52_vestuchiha", "obj54_funvest7", "obj54_wings_diam",
    "SM_acc_DarkBall", "SM_acc_energy", "SM_acc_Katana", "SM_acc_LeadGlasses", "SM_acc_racing", "SM_acc_Scroll",
    "SM_acc_SuperVest", "SM_acc_vest_skltn", "SM_hln_acc_flask", "SM_hln_acc_stuff", "vk_aks_wolf_bag", "VK_AksBp8_Grad",
    "VK_AksBp8_Lawn"
};
new AccOssos[MAX_ACC_MODELOS] = {
    1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 2, 2, 2, 1, 2,
    2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    2, 2, 2, 2, 2, 2, 1, 2, 1, 1, 1, 2, 1, 2, 1, 2, 2, 1, 1, 1,
    2, 1, 1, 1, 1, 1, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2,
    1, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    1, 1, 2, 2, 2, 2, 2, 1, 1, 2, 1, 1, 1, 2, 2, 2, 2, 2, 1, 1,
    1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1,
    1, 2, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 2, 1, 1, 1, 2, 1,
    1, 2, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1,
    2, 1, 1, 2, 1, 1, 2, 2, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1,
    1, 2, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1,
    1, 1, 1, 2, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 1, 2,
    1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1,
    2, 2, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 2, 1, 2, 2, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1
};
new Float:AccTransform[MAX_ACC_MODELOS][9];

// === Fim das declaracoes da loja de acessorios ===

main()
{
	print("\n----------------------------------");
	print(" Gamemode iniciado com sucesso");
	print("----------------------------------\n");
}

#define MAX_CARROS_CATALOGO 24
#define MAX_CARROS_PESSOAIS 3
#define D_CONC_CARRO                                                           198
#define D_CARGA_CONF                                                            30
#define ARQ_CONC "Concessionarias.ini"

new ConcModelo[3][MAX_CARROS_CATALOGO];
new ConcPreco[3][MAX_CARROS_CATALOGO];
new ConcQtd[3];
new bool:VitrineAtiva[MAX_INT];
new Float:VitrineX[MAX_INT], Float:VitrineY[MAX_INT], Float:VitrineZ[MAX_INT], Float:VitrineR[MAX_INT];
new VitrineInt[MAX_INT], VitrineVW[MAX_INT];
new STREAMER_TAG_PICKUP:VitrinePickup[MAX_INT];
new bool:ConcPickupAtivo;
new Float:ConcPickupX, Float:ConcPickupY, Float:ConcPickupZ;
new ConcPickupInt, ConcPickupVW;
new STREAMER_TAG_PICKUP:ConcPickup = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
new STREAMER_TAG_3D_TEXT_LABEL:VitrineLabel[MAX_INT];
new CarroComprado[MAX_PLAYERS][MAX_CARROS_PESSOAIS];
new CarroPessoalAtivo[MAX_PLAYERS];
new CarroPreview[MAX_PLAYERS];
new CarroVitrineAtual[MAX_PLAYERS];
new CarroIndiceAtual[MAX_PLAYERS];

stock ConcCategoriaInterior(tipo)
{
    if(tipo == 12) return 0;
    if(tipo == 13) return 1;
    if(tipo == 14) return 2;
    return -1;
}
stock ConcLimitesPreco(categoria, &minimo, &maximo)
{
    if(categoria == 0) { minimo = 2000; maximo = 10000; return 1; }
    if(categoria == 1) { minimo = 10001; maximo = 20000; return 1; }
    if(categoria == 2) { minimo = 50000; maximo = 1000000; return 1; }
    return 0;
}
stock ConcNomeModelo(modelo, nome[], tamanho)
{
    switch(modelo)
    {
        case 400: format(nome, tamanho, "Landstalker");
        case 401: format(nome, tamanho, "Bravura");
        case 404: format(nome, tamanho, "Perennial");
        case 405: format(nome, tamanho, "Sentinel");
        case 410: format(nome, tamanho, "Manana");
        case 411: format(nome, tamanho, "Infernus");
        case 415: format(nome, tamanho, "Cheetah");
        case 419: format(nome, tamanho, "Esperanto");
        case 421: format(nome, tamanho, "Washington");
        case 426: format(nome, tamanho, "Premier");
        case 429: format(nome, tamanho, "Banshee");
        case 436: format(nome, tamanho, "Previon");
        case 439: format(nome, tamanho, "Stallion");
        case 445: format(nome, tamanho, "Admiral");
        case 451: format(nome, tamanho, "Turismo");
        case 458: format(nome, tamanho, "Solair");
        case 466: format(nome, tamanho, "Glendale");
        case 467: format(nome, tamanho, "Oceanic");
        case 479: format(nome, tamanho, "Regina");
        case 540: format(nome, tamanho, "Vincent");
        case 541: format(nome, tamanho, "Bullet");
        case 545: format(nome, tamanho, "Hustler");
        case 550: format(nome, tamanho, "Sunrise");
        case 560: format(nome, tamanho, "Sultan");
        case 561: format(nome, tamanho, "Stratum");
        case 562: format(nome, tamanho, "Elegy");
        case 565: format(nome, tamanho, "Flash");
        case 587: format(nome, tamanho, "Euros");
        case 602: format(nome, tamanho, "Alpha");
        case 603: format(nome, tamanho, "Phoenix");
        default: format(nome, tamanho, "Veiculo modelo %d", modelo);
    }
    return 1;
}
stock ConcSalvarCatalogo()
{
    if(!DOF2_FileExists(ARQ_CONC)) DOF2_CreateFile(ARQ_CONC);
    for(new c = 0; c < 3; c++)
    {
        new chave[32];
        format(chave, sizeof(chave), "C%d_Qtd", c); DOF2_SetInt(ARQ_CONC, chave, ConcQtd[c]);
        for(new s = 0; s < MAX_CARROS_CATALOGO; s++)
        {
            format(chave, sizeof(chave), "C%d_M%d", c, s); DOF2_SetInt(ARQ_CONC, chave, ConcModelo[c][s]);
            format(chave, sizeof(chave), "C%d_P%d", c, s); DOF2_SetInt(ARQ_CONC, chave, ConcPreco[c][s]);
        }
    }
    DOF2_SaveFile();
    return 1;
}
stock ConcAdicionarInicial(categoria, modelo, preco)
{
    new slot = ConcQtd[categoria];
    if(slot >= MAX_CARROS_CATALOGO) return 0;
    ConcModelo[categoria][slot] = modelo; ConcPreco[categoria][slot] = preco; ConcQtd[categoria]++;
    return 1;
}
stock ConcCarregarCatalogo()
{
    if(!DOF2_FileExists(ARQ_CONC))
    {
        ConcAdicionarInicial(0, 401, 2500); ConcAdicionarInicial(0, 404, 3000);
        ConcAdicionarInicial(0, 410, 2500); ConcAdicionarInicial(0, 419, 4500);
        ConcAdicionarInicial(0, 426, 8000); ConcAdicionarInicial(0, 436, 5000);
        ConcAdicionarInicial(0, 439, 8000); ConcAdicionarInicial(0, 445, 9500);
        ConcAdicionarInicial(0, 466, 6500); ConcAdicionarInicial(0, 467, 4000);
        ConcAdicionarInicial(1, 405, 12500); ConcAdicionarInicial(1, 418, 11000);
        ConcAdicionarInicial(1, 421, 15500); ConcAdicionarInicial(1, 426, 14500);
        ConcAdicionarInicial(1, 458, 12000); ConcAdicionarInicial(1, 479, 11000);
        ConcAdicionarInicial(1, 540, 18500); ConcAdicionarInicial(1, 545, 19000);
        ConcAdicionarInicial(1, 550, 16000); ConcAdicionarInicial(1, 561, 20000);
        ConcAdicionarInicial(2, 411, 250000); ConcAdicionarInicial(2, 415, 195000);
        ConcAdicionarInicial(2, 429, 150000); ConcAdicionarInicial(2, 451, 350000);
        ConcAdicionarInicial(2, 541, 500000); ConcAdicionarInicial(2, 560, 80000);
        ConcAdicionarInicial(2, 562, 75000); ConcAdicionarInicial(2, 565, 65000);
        ConcAdicionarInicial(2, 587, 100000); ConcAdicionarInicial(2, 602, 120000);
        ConcSalvarCatalogo();
    }
    else
    {
        for(new c = 0; c < 3; c++)
        {
            new chave[32], qtd;
            format(chave, sizeof(chave), "C%d_Qtd", c); qtd = DOF2_GetInt(ARQ_CONC, chave);
            if(qtd < 0) qtd = 0; if(qtd > MAX_CARROS_CATALOGO) qtd = MAX_CARROS_CATALOGO;
            for(new s = 0; s < qtd; s++)
            {
                format(chave, sizeof(chave), "C%d_M%d", c, s); ConcModelo[c][s] = DOF2_GetInt(ARQ_CONC, chave);
                format(chave, sizeof(chave), "C%d_P%d", c, s); ConcPreco[c][s] = DOF2_GetInt(ARQ_CONC, chave);
                if(ConcModelo[c][s] >= 400 && ConcModelo[c][s] <= 611 && ConcPreco[c][s] > 0) ConcQtd[c]++;
            }
        }
    }
    return 1;
}
stock ConcSalvarVitrine(indice)
{
    if(!DOF2_FileExists(ARQ_CONC)) DOF2_CreateFile(ARQ_CONC);
    new chave[32];
    format(chave, sizeof(chave), "I%d_Vitrine", indice); DOF2_SetInt(ARQ_CONC, chave, VitrineAtiva[indice] ? 1 : 0);
    format(chave, sizeof(chave), "I%d_VX", indice); DOF2_SetFloat(ARQ_CONC, chave, VitrineX[indice]);
    format(chave, sizeof(chave), "I%d_VY", indice); DOF2_SetFloat(ARQ_CONC, chave, VitrineY[indice]);
    format(chave, sizeof(chave), "I%d_VZ", indice); DOF2_SetFloat(ARQ_CONC, chave, VitrineZ[indice]);
    format(chave, sizeof(chave), "I%d_VR", indice); DOF2_SetFloat(ARQ_CONC, chave, VitrineR[indice]);
    format(chave, sizeof(chave), "I%d_VInt", indice); DOF2_SetInt(ARQ_CONC, chave, VitrineInt[indice]);
    format(chave, sizeof(chave), "I%d_VW", indice); DOF2_SetInt(ARQ_CONC, chave, VitrineVW[indice]);
    DOF2_SaveFile(); return 1;
}
stock ConcCriarVisualVitrine(indice)
{
    if(indice < 0 || indice >= MAX_INT || !VitrineAtiva[indice] || !IntAtivo[indice]) return 0;
    if(VitrinePickup[indice] != STREAMER_TAG_PICKUP:INVALID_STREAMER_ID) DestroyDynamicPickup(VitrinePickup[indice]);
    if(VitrineLabel[indice] != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID) DestroyDynamic3DTextLabel(VitrineLabel[indice]);
    VitrinePickup[indice] = CreateDynamicPickup(1274, 1, VitrineX[indice], VitrineY[indice], VitrineZ[indice], VitrineVW[indice], VitrineInt[indice]);
    VitrineLabel[indice] = CreateDynamic3DTextLabel("{FFD700}CONCESSIONARIA\n{FFFFFF}Aperte para ver os veiculos", 0xFFFFFFFF, VitrineX[indice], VitrineY[indice], VitrineZ[indice] + 0.5, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, VitrineVW[indice], VitrineInt[indice]);
    return 1;
}
stock ConcCarregarVitrines()
{
    for(new i = 0; i < MAX_INT; i++)
    {
        VitrinePickup[i] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
        VitrineLabel[i] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
        if(!IntAtivo[i]) continue;
        new chave[32]; format(chave, sizeof(chave), "I%d_Vitrine", i);
        if(DOF2_GetInt(ARQ_CONC, chave) != 1) continue;
        VitrineAtiva[i] = true;
        format(chave, sizeof(chave), "I%d_VX", i); VitrineX[i] = DOF2_GetFloat(ARQ_CONC, chave);
        format(chave, sizeof(chave), "I%d_VY", i); VitrineY[i] = DOF2_GetFloat(ARQ_CONC, chave);
        format(chave, sizeof(chave), "I%d_VZ", i); VitrineZ[i] = DOF2_GetFloat(ARQ_CONC, chave);
        format(chave, sizeof(chave), "I%d_VR", i); VitrineR[i] = DOF2_GetFloat(ARQ_CONC, chave);
        format(chave, sizeof(chave), "I%d_VInt", i); VitrineInt[i] = DOF2_GetInt(ARQ_CONC, chave);
        format(chave, sizeof(chave), "I%d_VW", i); VitrineVW[i] = DOF2_GetInt(ARQ_CONC, chave);
        ConcCriarVisualVitrine(i);
    }
    return 1;
}
stock ConcAtualizarPreview(playerid)
{
    new i = CarroVitrineAtual[playerid], cat, modelo, Float:px, Float:py, Float:pz, Float:ang;
    if(i == -2) return 1;
    if(i < 0 || i >= MAX_INT || CarroIndiceAtual[playerid] < 0) return 0;
    cat = ConcCategoriaInterior(IntTipo[i]);
    if(cat < 0 || CarroIndiceAtual[playerid] >= ConcQtd[cat]) return 0;
    modelo = ConcModelo[cat][CarroIndiceAtual[playerid]];
    if(CarroPreview[playerid] > 0 && IsValidVehicle(CarroPreview[playerid])) DestroyVehicle(CarroPreview[playerid]);
    px = VitrineX[i] + 5.0 * floatsin(VitrineR[i], degrees);
    py = VitrineY[i] - 5.0 * floatcos(VitrineR[i], degrees);
    pz = VitrineZ[i];
    CarroPreview[playerid] = CreateVehicle(modelo, px, py, pz, VitrineR[i], 1, 1, -1);
    if(CarroPreview[playerid] > 0)
    {
        SetVehicleVirtualWorld(CarroPreview[playerid], VitrineVW[i]);
        LinkVehicleToInterior(CarroPreview[playerid], VitrineInt[i]);
        SetVehicleParamsForPlayer(CarroPreview[playerid], playerid, 0, 1);
    }
    return 1;
}
stock ConcAbrirDialogo(playerid)
{
    new i = CarroVitrineAtual[playerid], cat, nome[32], titulo[96], texto[128], preco;
    if(i == -2) cat = 0;
    else
    {
        if(i < 0 || i >= MAX_INT || !VitrineAtiva[i]) return 0;
        cat = ConcCategoriaInterior(IntTipo[i]);
    }
    if(cat < 0 || ConcQtd[cat] <= 0) return SCM(playerid, -1, "CONCESSIONARIA: Ainda nao ha veiculos cadastrados neste catalogo.");
    if(CarroIndiceAtual[playerid] >= ConcQtd[cat]) CarroIndiceAtual[playerid] = 0;
    ConcNomeModelo(ConcModelo[cat][CarroIndiceAtual[playerid]], nome, sizeof(nome));
    preco = (i == -2) ? (30000 + CarroIndiceAtual[playerid] * 20000) : ConcPreco[cat][CarroIndiceAtual[playerid]];
    format(titulo, sizeof(titulo), "%s | ID %d | $%d", nome, ConcModelo[cat][CarroIndiceAtual[playerid]], preco);
    format(texto, sizeof(texto), "<< Veiculo anterior\nComprar este veiculo\nProximo veiculo >>");
    ShowPlayerDialog(playerid, D_CONC_CARRO, DIALOG_STYLE_LIST, titulo, texto, "Selecionar", "Fechar");
    ConcAtualizarPreview(playerid);
    return 1;
}
stock ConcAbrirVitrine(playerid, indice)
{
    if(indice < 0 || indice >= MAX_INT || !VitrineAtiva[indice]) return 0;
    if(GetPlayerInterior(playerid) != VitrineInt[indice] || GetPlayerVirtualWorld(playerid) != VitrineVW[indice]) return 0;
    if(!IsPlayerInRangeOfPoint(playerid, 4.0, VitrineX[indice], VitrineY[indice], VitrineZ[indice])) return 0;
    CarroVitrineAtual[playerid] = indice; CarroIndiceAtual[playerid] = 0;
    return ConcAbrirDialogo(playerid);
}
stock ConcComprarSelecionado(playerid)
{
    new i = CarroVitrineAtual[playerid], cat, model, price, slot = -1, minp, maxp, msg[144], nome[32];
    if(i == -2)
    {
        if(!ConcPickupAtivo || GetPlayerInterior(playerid) != ConcPickupInt || GetPlayerVirtualWorld(playerid) != ConcPickupVW || !IsPlayerInRangeOfPoint(playerid, 5.0, ConcPickupX, ConcPickupY, ConcPickupZ)) return SCM(playerid, -1, "CONCESSIONARIA: Aproxime-se do pickup para concluir a compra.");
        cat = 0;
    }
    else
    {
        if(i < 0 || i >= MAX_INT || !VitrineAtiva[i] || !IsPlayerInRangeOfPoint(playerid, 5.0, VitrineX[i], VitrineY[i], VitrineZ[i])) return SCM(playerid, -1, "CONCESSIONARIA: Aproxime-se da vitrine para concluir a compra.");
        cat = ConcCategoriaInterior(IntTipo[i]);
    }
    if(cat < 0 || CarroIndiceAtual[playerid] < 0 || CarroIndiceAtual[playerid] >= ConcQtd[cat]) return 1;
    model = ConcModelo[cat][CarroIndiceAtual[playerid]]; price = (i == -2) ? (30000 + CarroIndiceAtual[playerid] * 20000) : ConcPreco[cat][CarroIndiceAtual[playerid]];
    if(i != -2)
    {
        ConcLimitesPreco(cat, minp, maxp);
        if(price < minp || price > maxp) return SCM(playerid, -1, "CONCESSIONARIA: Preco fora da faixa permitida; avise um administrador.");
    }
    for(new s = 0; s < MAX_CARROS_PESSOAIS; s++)
    {
        if(CarroComprado[playerid][s] == model) return SCM(playerid, -1, "CONCESSIONARIA: Voce ja possui esse modelo.");
        if(slot == -1 && CarroComprado[playerid][s] == 0) slot = s;
    }
    if(slot == -1) return SCM(playerid, -1, "CONCESSIONARIA: Sua garagem esta cheia (3 veiculos). Use /vendercarro [slot] para abrir espaco.");
    if(GetPlayerMoney(playerid) < price) return SCM(playerid, -1, "CONCESSIONARIA: Dinheiro insuficiente.");
    ConcNomeModelo(model, nome, sizeof(nome));
    GivePlayerMoney(playerid, -price); CarroComprado[playerid][slot] = model; SalvarDados(playerid);
    format(msg, sizeof(msg), "CONCESSIONARIA: %s (ID %d) comprado por $%d e salvo na garagem, vaga %d. Use /meucarro %d para retirar.", nome, model, price, slot + 1, slot + 1);
    SCM(playerid, -1, msg);
    if(CarroPreview[playerid] > 0 && IsValidVehicle(CarroPreview[playerid])) DestroyVehicle(CarroPreview[playerid]);
    CarroPreview[playerid] = 0; CarroVitrineAtual[playerid] = -1; CarroIndiceAtual[playerid] = -1;
    return 1;
}
stock ConcCriarVitrine(playerid)
{
    new tipo = TipoInteriorAtual(playerid), indice = IntConfigEm[playerid], cat, msg[160];
    if(!AdminCriacaoOk(playerid)) return 1;
    cat = ConcCategoriaInterior(tipo);
    if(cat < 0 || indice < 0 || indice >= MAX_INT) return SCM(playerid, -1, "Use /criar vitrine dentro da concessionaria Economica, Media ou Elite.");
    GetPlayerPos(playerid, VitrineX[indice], VitrineY[indice], VitrineZ[indice]);
    GetPlayerFacingAngle(playerid, VitrineR[indice]);
    VitrineInt[indice] = GetPlayerInterior(playerid); VitrineVW[indice] = GetPlayerVirtualWorld(playerid);
    VitrineAtiva[indice] = true; ConcSalvarVitrine(indice); ConcCriarVisualVitrine(indice);
    format(msg, sizeof(msg), "VITRINE: Ponto da concessionaria %s salvo. O pickup abre o catalogo; os carros aparecem 5m a frente.", tipo == 12 ? "Economica" : (tipo == 13 ? "Media" : "Elite"));
    return SCM(playerid, -1, msg);
}
stock ConcRemoverVitrine(playerid)
{
    new indice = IntConfigEm[playerid];
    if(!AdminOk(playerid)) return 1;
    if(indice < 0 || indice >= MAX_INT || ConcCategoriaInterior(TipoInteriorAtual(playerid)) < 0) return SCM(playerid, -1, "Use dentro de uma das tres concessionarias.");
    VitrineAtiva[indice] = false; ConcSalvarVitrine(indice);
    if(VitrinePickup[indice] != STREAMER_TAG_PICKUP:INVALID_STREAMER_ID) DestroyDynamicPickup(VitrinePickup[indice]);
    if(VitrineLabel[indice] != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID) DestroyDynamic3DTextLabel(VitrineLabel[indice]);
    VitrinePickup[indice] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    VitrineLabel[indice] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    return SCM(playerid, -1, "VITRINE: Pickup removido.");
}
stock ConcAdicionarCarro(playerid, categoria, modelo, preco)
{
    new minp, maxp, msg[128];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(categoria < 1 || categoria > 3) return SCM(playerid, -1, "Uso: /addcarro [1 economica | 2 media | 3 elite] [ID modelo 400-611] [preco].");
    categoria--;
    ConcLimitesPreco(categoria, minp, maxp);
    if(modelo < 400 || modelo > 611 || preco < minp || preco > maxp) return SCM(playerid, -1, "CONCESSIONARIA: Modelo deve ser 400-611 e o preco deve respeitar a faixa dessa loja.");
    if(ConcQtd[categoria] >= MAX_CARROS_CATALOGO) return SCM(playerid, -1, "CONCESSIONARIA: Catalogo cheio (24 carros).");
    for(new s = 0; s < ConcQtd[categoria]; s++) if(ConcModelo[categoria][s] == modelo) return SCM(playerid, -1, "CONCESSIONARIA: Esse modelo ja esta cadastrado nessa loja.");
    ConcModelo[categoria][ConcQtd[categoria]] = modelo; ConcPreco[categoria][ConcQtd[categoria]] = preco; ConcQtd[categoria]++;
    ConcSalvarCatalogo(); format(msg, sizeof(msg), "CONCESSIONARIA: Modelo %d adicionado ao catalogo %d por $%d.", modelo, categoria + 1, preco);
    return SCM(playerid, -1, msg);
}
stock ConcRemoverCarro(playerid, categoria, modelo)
{
    if(!AdminOk(playerid)) return 1;
    if(categoria < 1 || categoria > 3) return SCM(playerid, -1, "Uso: /delcarro [1 economica | 2 media | 3 elite] [ID modelo].");
    categoria--;
    for(new s = 0; s < ConcQtd[categoria]; s++)
    {
        if(ConcModelo[categoria][s] != modelo) continue;
        for(new j = s; j < ConcQtd[categoria] - 1; j++) { ConcModelo[categoria][j] = ConcModelo[categoria][j + 1]; ConcPreco[categoria][j] = ConcPreco[categoria][j + 1]; }
        ConcQtd[categoria]--; ConcSalvarCatalogo(); return SCM(playerid, -1, "CONCESSIONARIA: Veiculo removido do catalogo.");
    }
    return SCM(playerid, -1, "CONCESSIONARIA: Modelo nao encontrado nesse catalogo.");
}
CMD:addcarro(playerid, params[])
{
    new cat, model, preco;
    if(sscanf(params, "ddd", cat, model, preco)) return SCM(playerid, -1, "Uso: /addcarro [1 economica | 2 media | 3 elite] [ID modelo] [preco].");
    return ConcAdicionarCarro(playerid, cat, model, preco);
}
CMD:delcarro(playerid, params[])
{
    new cat, model;
    if(sscanf(params, "dd", cat, model)) return SCM(playerid, -1, "Uso: /delcarro [1|2|3] [ID modelo].");
    return ConcRemoverCarro(playerid, cat, model);
}
stock ConcCriarPickup(playerid)
{
    new msg[128];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(IsValidDynamicPickup(ConcPickup)) DestroyDynamicPickup(ConcPickup);
    GetPlayerPos(playerid, ConcPickupX, ConcPickupY, ConcPickupZ);
    ConcPickupInt = GetPlayerInterior(playerid); ConcPickupVW = GetPlayerVirtualWorld(playerid); ConcPickupAtivo = true;
    ConcPickup = CreateDynamicPickup(1274, 1, ConcPickupX, ConcPickupY, ConcPickupZ, ConcPickupVW, ConcPickupInt);
    format(msg, sizeof(msg), "CONCESSIONARIA: Pickup criado. Primeiro carro custa $30.000; cada proximo aumenta $20.000.");
    SCM(playerid, -1, msg);
    if(!DOF2_FileExists(ARQ_CONC)) DOF2_CreateFile(ARQ_CONC);
    DOF2_SetInt(ARQ_CONC, "PickupAtivo", 1); DOF2_SetFloat(ARQ_CONC, "PickupX", ConcPickupX); DOF2_SetFloat(ARQ_CONC, "PickupY", ConcPickupY); DOF2_SetFloat(ARQ_CONC, "PickupZ", ConcPickupZ);
    DOF2_SetInt(ARQ_CONC, "PickupInt", ConcPickupInt); DOF2_SetInt(ARQ_CONC, "PickupVW", ConcPickupVW); DOF2_SaveFile();
    return 1;
}
CMD:apagarpickupconce(playerid, params[])
{
    #pragma unused params
    if(!AdminOk(playerid)) return 1;
    if(!ConcPickupAtivo) return SCM(playerid, -1, "CONCESSIONARIA: Nao ha pickup criado.");
    if(IsValidDynamicPickup(ConcPickup)) DestroyDynamicPickup(ConcPickup);
    ConcPickup = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; ConcPickupAtivo = false;
    if(DOF2_FileExists(ARQ_CONC)) { DOF2_SetInt(ARQ_CONC, "PickupAtivo", 0); DOF2_SaveFile(); }
    return SCM(playerid, -1, "CONCESSIONARIA: Pickup removido.");
}
CMD:criarpickupconce(playerid, params[])
{
    #pragma unused params
    return ConcCriarPickup(playerid);
}
CMD:criarvitrine(playerid, params[])
{
    #pragma unused params
    return ConcCriarVitrine(playerid);
}
CMD:removervitrine(playerid, params[])
{
    #pragma unused params
    return ConcRemoverVitrine(playerid);
}
CMD:carros(playerid, params[])
{
    #pragma unused params
    new tipo = TipoInteriorAtual(playerid), cat = ConcCategoriaInterior(tipo), indice = IntConfigEm[playerid];
    if(cat < 0 || indice < 0 || indice >= MAX_INT || !VitrineAtiva[indice]) return SCM(playerid, -1, "CONCESSIONARIA: Entre numa loja configurada e use o pickup da vitrine.");
    return ConcAbrirVitrine(playerid, indice);
}
stock AbrirGaragemPessoal(playerid, garagem)
{
    new texto[300], linha[80];
    if(garagem < 0 || garagem >= MAX_GARAGENS || !GaragemAtiva[garagem]) return 0;
    GaragemUso[playerid] = garagem;
    texto[0] = '\0';
    for(new s = 0; s < MAX_CARROS_PESSOAIS; s++)
    {
        if(CarroComprado[playerid][s] == 0) format(linha, sizeof(linha), "Vaga %d: vazia\\n", s + 1);
        else format(linha, sizeof(linha), "Vaga %d: modelo ID %d\\n", s + 1, CarroComprado[playerid][s]);
        strcat(texto, linha, sizeof(texto));
    }
    return ShowPlayerDialog(playerid, D_GARAGEM_PESSOAL, DIALOG_STYLE_LIST, "Garagem Pessoal", texto, "Puxar", "Fechar");
}
stock RetirarCarroPessoal(playerid, slot, garagem)
{
    new Float:x, Float:y, Float:z, Float:a, model;
    if(slot < 1 || slot > MAX_CARROS_PESSOAIS) return SCM(playerid, -1, "GARAGEM: Vaga invalida.");
    model = CarroComprado[playerid][slot - 1];
    if(model == 0) return SCM(playerid, -1, "GARAGEM: Essa vaga esta vazia.");
    if(CarroPessoalAtivo[playerid] > 0 && IsValidVehicle(CarroPessoalAtivo[playerid])) DestroyVehicle(CarroPessoalAtivo[playerid]);
    if(garagem >= 0 && garagem < MAX_GARAGENS && GaragemAtiva[garagem])
    {
        x = GaragemX[garagem]; y = GaragemY[garagem]; z = GaragemZ[garagem]; a = GaragemR[garagem];
    }
    else
    {
        GetPlayerPos(playerid, x, y, z); GetPlayerFacingAngle(playerid, a);
    }
    CarroPessoalAtivo[playerid] = CreateVehicle(model, x + 3.0 * floatsin(a, degrees), y - 3.0 * floatcos(a, degrees), z, a, 1, 1, -1);
    if(CarroPessoalAtivo[playerid] <= 0) return SCM(playerid, -1, "GARAGEM: Nao foi possivel criar seu veiculo.");
    SetVehicleVirtualWorld(CarroPessoalAtivo[playerid], (garagem >= 0 && garagem < MAX_GARAGENS && GaragemAtiva[garagem]) ? GaragemVW[garagem] : GetPlayerVirtualWorld(playerid));
    LinkVehicleToInterior(CarroPessoalAtivo[playerid], (garagem >= 0 && garagem < MAX_GARAGENS && GaragemAtiva[garagem]) ? GaragemInt[garagem] : GetPlayerInterior(playerid));
    PutPlayerInVehicle(playerid, CarroPessoalAtivo[playerid], 0);
    return SCM(playerid, -1, "GARAGEM: Veiculo pessoal retirado.");
}
CMD:meucarro(playerid, params[])
{
    new slot;
    if(sscanf(params, "d", slot) || slot < 1 || slot > MAX_CARROS_PESSOAIS) return SCM(playerid, -1, "Uso: /meucarro [vaga 1-3].");
    return RetirarCarroPessoal(playerid, slot, -1);
}
CMD:garagem(playerid, params[])
{
    #pragma unused params
    return AbrirGaragemPessoal(playerid, -1) ? 1 : SCM(playerid, -1, "GARAGEM: Use o pickup de uma garagem para puxar seus veiculos.");
}
CMD:vendercarro(playerid, params[])
{
    new slot;
    if(sscanf(params, "d", slot) || slot < 1 || slot > MAX_CARROS_PESSOAIS) return SCM(playerid, -1, "Uso: /vendercarro [vaga 1-3].");
    if(CarroComprado[playerid][slot - 1] == 0) return SCM(playerid, -1, "GARAGEM: Essa vaga ja esta vazia.");
    CarroComprado[playerid][slot - 1] = 0; SalvarDados(playerid);
    return SCM(playerid, -1, "GARAGEM: Veiculo removido sem reembolso.");
}

stock SalvarPontoNPC(indice)
{
    new key[32];
    format(key, sizeof(key), "Ativo%d", indice); DOF2_SetInt(ARQ_NPC_POINTS, key, NpcAtivo[indice] ? 1 : 0);
    format(key, sizeof(key), "Skin%d", indice); DOF2_SetInt(ARQ_NPC_POINTS, key, NpcSkin[indice]);
    format(key, sizeof(key), "Pickup%d", indice); DOF2_SetInt(ARQ_NPC_POINTS, key, NpcPickupModelo[indice]);
    format(key, sizeof(key), "X%d", indice); DOF2_SetFloat(ARQ_NPC_POINTS, key, NpcX[indice]);
    format(key, sizeof(key), "Y%d", indice); DOF2_SetFloat(ARQ_NPC_POINTS, key, NpcY[indice]);
    format(key, sizeof(key), "Z%d", indice); DOF2_SetFloat(ARQ_NPC_POINTS, key, NpcZ[indice]);
    format(key, sizeof(key), "Angulo%d", indice); DOF2_SetFloat(ARQ_NPC_POINTS, key, NpcAngulo[indice]);
    format(key, sizeof(key), "Interior%d", indice); DOF2_SetInt(ARQ_NPC_POINTS, key, NpcInterior[indice]);
    format(key, sizeof(key), "Mundo%d", indice); DOF2_SetInt(ARQ_NPC_POINTS, key, NpcMundo[indice]);
    format(key, sizeof(key), "Nome%d", indice); DOF2_SetString(ARQ_NPC_POINTS, key, NpcNome[indice]);
    format(key, sizeof(key), "Dialogo%d", indice); DOF2_SetString(ARQ_NPC_POINTS, key, NpcDialogo[indice]);
    if(DOF2_GetInt(ARQ_NPC_POINTS, "Quantidade") < indice + 1) DOF2_SetInt(ARQ_NPC_POINTS, "Quantidade", indice + 1);
    DOF2_SaveFile();
    return 1;
}
stock bool:CriarAtorPickupNPC(indice)
{
    NpcAtor[indice] = CreateActor(NpcSkin[indice], NpcX[indice], NpcY[indice], NpcZ[indice], NpcAngulo[indice]);
    if(NpcAtor[indice] < 0) return false;
    SetActorVirtualWorld(NpcAtor[indice], NpcMundo[indice]);
    SetActorInvulnerable(NpcAtor[indice], true);
    NpcPickup[indice] = CreateDynamicPickup(NpcPickupModelo[indice], 1, NpcX[indice], NpcY[indice], NpcZ[indice], NpcMundo[indice], NpcInterior[indice]);
    return true;
}
stock CarregarPontosNPC()
{
    new key[32], quantidade = DOF2_GetInt(ARQ_NPC_POINTS, "Quantidade");
    if(quantidade < 0 || quantidade > MAX_NPC_POINTS) quantidade = MAX_NPC_POINTS;
    for(new i = 0; i < MAX_NPC_POINTS; i++)
    {
        NpcAtor[i] = -1;
        NpcPickup[i] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
        NpcAtivo[i] = false;
    }
    if(!DOF2_FileExists(ARQ_NPC_POINTS)) return 1;
    for(new i = 0; i < quantidade; i++)
    {
        format(key, sizeof(key), "Ativo%d", i);
        if(DOF2_GetInt(ARQ_NPC_POINTS, key) != 1) continue;
        NpcAtivo[i] = true;
        format(key, sizeof(key), "Skin%d", i); NpcSkin[i] = DOF2_GetInt(ARQ_NPC_POINTS, key);
        format(key, sizeof(key), "Pickup%d", i); NpcPickupModelo[i] = DOF2_GetInt(ARQ_NPC_POINTS, key);
        format(key, sizeof(key), "X%d", i); NpcX[i] = DOF2_GetFloat(ARQ_NPC_POINTS, key);
        format(key, sizeof(key), "Y%d", i); NpcY[i] = DOF2_GetFloat(ARQ_NPC_POINTS, key);
        format(key, sizeof(key), "Z%d", i); NpcZ[i] = DOF2_GetFloat(ARQ_NPC_POINTS, key);
        format(key, sizeof(key), "Angulo%d", i); NpcAngulo[i] = DOF2_GetFloat(ARQ_NPC_POINTS, key);
        format(key, sizeof(key), "Interior%d", i); NpcInterior[i] = DOF2_GetInt(ARQ_NPC_POINTS, key);
        format(key, sizeof(key), "Mundo%d", i); NpcMundo[i] = DOF2_GetInt(ARQ_NPC_POINTS, key);
        format(key, sizeof(key), "Nome%d", i); format(NpcNome[i], sizeof(NpcNome[]), "%s", DOF2_GetString(ARQ_NPC_POINTS, key));
        format(key, sizeof(key), "Dialogo%d", i); format(NpcDialogo[i], sizeof(NpcDialogo[]), "%s", DOF2_GetString(ARQ_NPC_POINTS, key));
        if(!strlen(NpcNome[i])) format(NpcNome[i], sizeof(NpcNome[]), "Atendente %d", i + 1);
        if(!strlen(NpcDialogo[i])) format(NpcDialogo[i], sizeof(NpcDialogo[]), "Ola! Como posso ajudar voce hoje?");
        CriarAtorPickupNPC(i);
    }
    return 1;
}
public OnGameModeInit()
{
    ShowPlayerMarkers(0);
	ShowNameTags(0);
	UsePlayerPedAnims();
	DisableInteriorEnterExits();
 	EnableStuntBonusForAll(0);
    SetGameModeText("Distrito Nobre");
    CarregarPontosNPC();
    CarregarFamilias();
    CriarPickupFamiliaSalvo();
    ServidorEmManutencao = false; // pacote entregue com a manutencao desativada
    if(DOF2_FileExists(ARQ_MANUTENCAO)) { DOF2_SetInt(ARQ_MANUTENCAO, "Ativa", 0); DOF2_SaveFile(); }
    IniciarOrgs();
    for(new vg = 0; vg < 5; vg++) for(new vs = 0; vs < MAX_VEICULOS_ORG; vs++) { VOrgPickup[vg][vs] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; VOrgLabel[vg][vs] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID; VOrgVeiculo[vg][vs] = 0; }
    for(new vv = 0; vv < MAX_VEHICLES; vv++) { VOrgRetiradoPor[vv] = -1; VOrgSaiuDaGaragem[vv] = false; }
    CarregarVeiculosOrg();
    SetTimer("VerificarGaragensOrg", 1000, true);
    CarregarTerritorios();
    CarregarConfigGuerra();
    GuerraCriarHUD();
    SetTimer("VerificarGuerra", 1000, true);
    SetTimer("AlternarCorGuerra", 500, true);
    CarregarAlugueis();
    CarregarCofres();
    LeilaoPick = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    CarregarInteriores();
    for(new gi = 0; gi < MAX_GARAGENS; gi++) { GaragemPickup[gi] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; GaragemLabel[gi] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID; }
    CarregarGaragens();
    ConcCarregarCatalogo();
    ConcCarregarVitrines();
    if(DOF2_GetInt(ARQ_CONC, "PickupAtivo") == 1)
    {
        ConcPickupAtivo = true; ConcPickupX = DOF2_GetFloat(ARQ_CONC, "PickupX"); ConcPickupY = DOF2_GetFloat(ARQ_CONC, "PickupY"); ConcPickupZ = DOF2_GetFloat(ARQ_CONC, "PickupZ");
        ConcPickupInt = DOF2_GetInt(ARQ_CONC, "PickupInt"); ConcPickupVW = DOF2_GetInt(ARQ_CONC, "PickupVW");
        ConcPickup = CreateDynamicPickup(1274, 1, ConcPickupX, ConcPickupY, ConcPickupZ, ConcPickupVW, ConcPickupInt);
    }
    CarregarCasas();
    CarregarAtms();
    CriarPontosArsenal();
    ConfigurarOffsetsPadraoAcc();
    CarregarOffsetsAcc();
    CarregarLojaAcc();
    CarregarPresidio();
    CriarPickupsPresidio();
    for(new po = 0; po < MAX_PORTAIS_ORG; po++)
    {
        PortalEntradaPickup[po] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
        PortalSaidaPickup[po] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    }
    CarregarPortaisOrg();
    CarregarDuelo();
    for(new mp = 0; mp < MAX_PLAYERS; mp++) MapObjEditando[mp] = -1;
    SetTimer("MapCargaInit", 500, false);
    SetTimer("CarregamentoTick", 1000, true);
    SetTimer("VerPresos", 1000, true);
    SetTimer("VerificarMortos", 1000, true);
    SetTimer("VerGuiados", 500, true);
    SetTimer("VerBloqInt", 500, true);
    SetTimer("VerTerritorios", 1000, true);
    EmpregosCriarPontos();
    CriarPickupsServico();
    return 1;
}

public OnGameModeExit()
{
    // Garante que as alteracoes do editor estejam em disco antes de reiniciar.
    MapObjSalvarTodos();
    DOF2_Exit();
    return 1;
}

stock OcultarTextdrawRegistro(playerid)
{
    for(new i = 0; i < 10; i++) PlayerTextDrawHide(playerid, TextdrawRegistro[i][playerid]);
    CancelSelectTextDraw(playerid);
    return 1;
}

public OnPlayerRequestClass(playerid, classid)
{
    format(arquivo, sizeof(arquivo), PASTA_CONTAS, PlayerName(playerid));
    if(!DOF2_FileExists(arquivo))
    {
        EstaRegistrado[playerid] = false;
        VSenha[playerid] = "-1";
        VGenero[playerid] = -1;
        PlayerTextDrawSetString(playerid, TextdrawRegistro[6][playerid], PlayerName(playerid));
        for(new i; i < 10; i++)
		{
			PlayerTextDrawShow(playerid, TextdrawRegistro[i][playerid]);
		}
		SelectTextDraw(playerid, 0xFF0000AA);
    }
    else if(DOF2_FileExists(arquivo))
    {
        EstaRegistrado[playerid] = true;
        VSenha[playerid] = "-1";
        TentativasSenha[playerid] = 0;
        PlayerTextDrawSetString(playerid, TextdrawRegistro[6][playerid], PlayerName(playerid));
        for(new i; i < 10; i++)
		{
			PlayerTextDrawShow(playerid, TextdrawRegistro[i][playerid]);
		}
		SelectTextDraw(playerid, 0xFF0000AA);
    }
    LimparChat(playerid, 30);
    TogglePlayerSpectating(playerid, 1);
    InterpolateCameraPos(playerid, 828.892395, -1470.234985, 159.147048, 1855.578247, -1356.315795, 106.570388, 90000);
    InterpolateCameraLookAt(playerid, 833.859008, -1469.715087, 158.897155, 1860.529296, -1355.671020, 106.302513, 90000);
    SetPlayerColor(playerid, 0xFFFF00AA);
    return 1;
}

public OnPlayerConnect(playerid)
{
    gEmpregoAtual[playerid] = EMPREGO_NENHUM;
    gEmpregoEtapa[playerid] = EMPREGO_ETAPA_NENHUMA;
    gEmpregoPendente[playerid] = EMPREGO_NENHUM;
    gEmpregoTimer[playerid] = 0;
    gEmpregoObjetoSlot[playerid] = -1;
    CarregarTextdrawPlayer(playerid);
    VerificarLogin[playerid] = false;
    FamiliaID[playerid] = -1;
    FamiliaCargo[playerid] = 0;
    FamiliaConviteDe[playerid] = INVALID_PLAYER_ID;
    FamiliaCargoAlvo[playerid] = INVALID_PLAYER_ID;
    FamiliaNomePendente[playerid][0] = EOS;
    PlayerVIP[playerid] = false; InvCelular[playerid] = false; GuiaEtapa[playerid] = 0; MuteAte[playerid] = 0;
    Inviz[playerid] = false;
    NickLabel[playerid] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    TradeParceiro[playerid] = INVALID_PLAYER_ID;
    TradeConviteDe[playerid] = INVALID_PLAYER_ID;
    TradeAtiva[playerid] = false;
    TradeConfirmou[playerid] = false;
    TradeDinheiro[playerid] = 0;
    for(new ts = 0; ts < MAX_TROCA_SLOTS; ts++) TradeOfertaTipo[playerid][ts] = 0;
    CofTick[playerid] = 0;
    info[playerid][Material] = 0;
    info[playerid][Banco] = 0;
    IntBloq[playerid] = false;
    IntTick[playerid] = 0;
    IntConfigEm[playerid] = -1;
    CarroPessoalAtivo[playerid] = 0; CarroPreview[playerid] = 0; CarroVitrineAtual[playerid] = -1; CarroIndiceAtual[playerid] = -1;
    GaragemUso[playerid] = -1;
    for(new cv = 0; cv < MAX_CARROS_PESSOAIS; cv++) CarroComprado[playerid][cv] = 0;
    AtmTick[playerid] = 0;
    AtmUso[playerid] = -1;
    AccLojaPagina[playerid] = 0;
    for(new as = 0; as < MAX_ACC_SLOTS; as++) { AccModeloEquipado[playerid][as] = 0; AccOssoEquipado[playerid][as] = 0; }
    InvComida[playerid] = 0;
    InvKitMedico[playerid] = 0;
    InvMascara[playerid] = 0;
    for(new wi = 0; wi < MAX_ARMAS; wi++) { InvArma[playerid][wi] = 0; InvMunicao[playerid][wi] = 0; }
    for(new si = 0; si < MAX_SKINS_LOJA; si++) InvSkin[playerid][si] = false;
    PrimeiroSpawn[playerid] = false;
    AutoTP[playerid] = 0;
    Trabalhando[playerid] = 0;
    PolTrab[playerid] = 0;
    SkinPolAntes[playerid] = 0;
    PresoTempo[playerid] = 0;
    PolAlgemado[playerid] = false;
    Morto[playerid] = false;
    MorteTick[playerid] = 0;
    MedTrab[playerid] = false;
    SkinMedAntes[playerid] = 0;
    EBTrab[playerid] = false;
    SkinEBAntes[playerid] = 0;
    AmbulanciaPedida[playerid] = false;
    HospitalPedido[playerid] = false;
    HospitalTick[playerid] = 0;
    GPSAmbulancia[playerid] = false;
    DueloConviteDe[playerid] = -1;
    DueloConviteValor[playerid] = 0;
    DueloRetornando[playerid] = false;
    DueloPontos[playerid] = 0;
    DueloUIValor[playerid] = 0;
    DueloUIArma[playerid] = 25;
    DueloUIAlvo[playerid] = -1;
    DueloListaQtd[playerid] = 0;
    DueloConviteArma[playerid] = 25;
    GuiadoPor[playerid] = -1;
    EscolhendoSpawn[playerid] = false;
    EstaTv[playerid] = 0;
    info[playerid][Admin] = 0;
    if(ServidorEmManutencao && !TemAcessoManutencao(playerid))
    {
        SCM(playerid, -1, "Servidor em manutenção.");
        SetTimerEx("KickarPlayer", 1000, false, "i", playerid);
    }
    info[playerid][Org] = 0;
    info[playerid][Cargo] = 0;
    ConviteOrg[playerid] = 0;
    ConviteDe[playerid] = -1;
    FamiliaConviteDe[playerid] = INVALID_PLAYER_ID;
    CriandoTR[playerid] = 0;
    GuerraRespawn[playerid] = false;
    PlayerTerr[playerid] = -1;
    AluguelVeh[playerid] = 0;
    AlTick[playerid] = 0;
    for(new t = 0; t < MAX_TERR; t++)
    {
        if(!TerrAtivo[t]) continue;
        if(GuerraAtiva && t == GuerraTerritorio)
        {
            GangZoneShowForPlayer(playerid, TerrZone[t], GuerraCorAtual ? COR_TR_ROXO : COR_TR_VERDE);
        }
        else if(TerrOrg[t] > 0) GangZoneShowForPlayer(playerid, TerrZone[t], CorTR(TerrOrg[t]));
    }
    if(GuerraAtiva || GuerraResultado) GuerraMostrarHUDParaJogador(playerid);

    new arqban[64], motivoban[64], strban[144];
    format(arqban, sizeof(arqban), PASTA_CONTAS, PlayerName(playerid));
    if(DOF2_FileExists(arqban) && DOF2_GetInt(arqban, "Banido") == 1)
    {
        format(motivoban, sizeof(motivoban), "%s", DOF2_GetString(arqban, "MotivoBan"));
        format(strban, sizeof(strban), "{FF0000}SERVER: Sua conta esta banida. Motivo: %s", motivoban);
        SCM(playerid, -1, strban);
        SetTimerEx("KickarPlayer", 1000, false, "i", playerid);
    }
	return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    // Salva a ultima posicao aplicada pelo streamer se o admin sair durante
    // a edicao, evitando perder o objeto ao relogar ou trocar de interior.
    MapObjSalvarEdicaoAtual(playerid);
    if(gEmpregoTimer[playerid] != 0)
    {
        KillTimer(gEmpregoTimer[playerid]);
        gEmpregoTimer[playerid] = 0;
    }
    if(gEmpregoObjetoSlot[playerid] >= 0 && gEmpregoObjetoSlot[playerid] < 10 &&
        IsPlayerAttachedObjectSlotUsed(playerid, gEmpregoObjetoSlot[playerid]))
        RemovePlayerAttachedObject(playerid, gEmpregoObjetoSlot[playerid]);
    gEmpregoObjetoSlot[playerid] = -1;
    gEmpregoAtual[playerid] = EMPREGO_NENHUM;
    gEmpregoEtapa[playerid] = EMPREGO_ETAPA_NENHUMA;
    gEmpregoPendente[playerid] = EMPREGO_NENHUM;
    if(DueloAtivo && (playerid == DueloA || playerid == DueloB)) CancelarDuelo(playerid);
    DisablePlayerCheckpoint(playerid);
    DisablePlayerRaceCheckpoint(playerid);
    GPSAmbulancia[playerid] = false;
    if(TradeAtiva[playerid]) CancelarTroca(playerid, "A troca foi cancelada porque um jogador saiu.");
    else if(TradeConviteDe[playerid] != INVALID_PLAYER_ID) TradeConviteDe[playerid] = INVALID_PLAYER_ID;
    if(IsValidDynamic3DTextLabel(NickLabel[playerid])) DestroyDynamic3DTextLabel(NickLabel[playerid]);
    NickLabel[playerid] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    Inviz[playerid] = false;
    if(VerificarLogin[playerid] == true)
    {
        SalvarDados(playerid);
    }
    if(CarroPreview[playerid] > 0 && IsValidVehicle(CarroPreview[playerid])) DestroyVehicle(CarroPreview[playerid]);
    if(CarroPessoalAtivo[playerid] > 0 && IsValidVehicle(CarroPessoalAtivo[playerid])) DestroyVehicle(CarroPessoalAtivo[playerid]);
    for(new ov = 1; ov < MAX_VEHICLES; ov++) if(IsValidVehicle(ov) && VOrgDono[ov] > 0 && VOrgRetiradoPor[ov] == playerid) GuardarInstanciaVeiculoOrg(ov, false);
    CarroPreview[playerid] = 0; CarroPessoalAtivo[playerid] = 0;
    if(AluguelVeh[playerid] != 0)
    {
        DestroyVehicle(AluguelVeh[playerid]);
        AluguelVeh[playerid] = 0;
    }
    PolAlgemado[playerid] = false;
    GuiadoPor[playerid] = -1;
    for(new g = 0; g < MAX_PLAYERS; g++) if(GuiadoPor[g] == playerid) GuiadoPor[g] = -1;
    ConviteOrg[playerid] = 0;
    FamiliaConviteDe[playerid] = INVALID_PLAYER_ID;
    for(new fc = 0; fc < MAX_PLAYERS; fc++) if(FamiliaConviteDe[fc] == playerid) FamiliaConviteDe[fc] = INVALID_PLAYER_ID;
    CriandoTR[playerid] = 0;
    EscolhendoSpawn[playerid] = false;
    MapObjEditando[playerid] = -1;
    if(CargaCarregador == playerid && CargaEtapa == 1)
    {
        if(CargaCaixa != STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) DestroyDynamicObject(CargaCaixa);
        CargaCaixa = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID; CargaCarregador = INVALID_PLAYER_ID;
        CargaSalvarConfig();
    }
    if(CargaResponsavel == playerid) CargaZerar();
	return 1;
}

public OnPlayerSpawn(playerid)
{
    if(VerificarLogin[playerid] == false)
    {
        Kick(playerid);
    }
    else if(DueloRetornando[playerid])
    {
        SetPlayerInterior(playerid, DueloOrigInt[playerid]);
        SetPlayerVirtualWorld(playerid, DueloOrigVW[playerid]);
        SetPlayerPos(playerid, DueloOrigX[playerid], DueloOrigY[playerid], DueloOrigZ[playerid]);
        SetPlayerFacingAngle(playerid, DueloOrigR[playerid]);
        SetPlayerHealth(playerid, 100.0);
        SetPlayerArmour(playerid, 0.0);
        RestaurarArmasDuelo(playerid);
        TogglePlayerControllable(playerid, 1);
        DueloRetornando[playerid] = false;
        SetCameraBehindPlayer(playerid);
    }
    else if(GuerraRespawn[playerid])
    {
        new org = info[playerid][Org];
        GuerraRespawn[playerid] = false;
        if(org < 1 || org > 2) org = 1;
        if(GuerraSpawnAtivo[org])
        {
            SetPlayerInterior(playerid, GuerraSpawnInt[org]);
            SetPlayerVirtualWorld(playerid, GuerraSpawnVW[org]);
            SetPlayerPos(playerid, GuerraSpawnX[org], GuerraSpawnY[org], GuerraSpawnZ[org]);
            SetPlayerFacingAngle(playerid, GuerraSpawnR[org]);
        }
        else
        {
            SetPlayerInterior(playerid, 0);
            SetPlayerVirtualWorld(playerid, 0);
            SetPlayerPos(playerid, CofX[org], CofY[org], CofZ[org]);
            SetPlayerFacingAngle(playerid, 0.0);
        }
        SetPlayerHealth(playerid, 100.0);
        SetPlayerArmour(playerid, 0.0);
        TogglePlayerControllable(playerid, 1);
        SetCameraBehindPlayer(playerid);
    }
    else if(Morto[playerid])
    {
        SetPlayerInterior(playerid, MorteInt[playerid]);
        SetPlayerVirtualWorld(playerid, MorteVW[playerid]);
        SetPlayerPos(playerid, MorteX[playerid], MorteY[playerid], MorteZ[playerid]);
        SetPlayerFacingAngle(playerid, MorteR[playerid]);
        SetPlayerHealth(playerid, 100.0);
        TogglePlayerControllable(playerid, 0);
        SetCameraBehindPlayer(playerid);
        ShowPlayerDialog(playerid, D_MORTE, DIALOG_STYLE_LIST, "Voce esta incapacitado", "Ir para o hospital ($50) - aguarda 50 segundos\nChamar ambulancia", "Selecionar", "Fechar");
    }
    else if(PrimeiroSpawn[playerid])
    {
        PrimeiroSpawn[playerid] = false;
        SetPlayerInterior(playerid, info[playerid][Interior]);
        SetPlayerVirtualWorld(playerid, info[playerid][VirtualW]);
        if(info[playerid][VidaHP] < 1.0) info[playerid][VidaHP] = 100.0;
        SetPlayerHealth(playerid, info[playerid][VidaHP]);
        SetPlayerArmour(playerid, info[playerid][ColeteHP]);
        for(new wi = 0; wi < MAX_ARMAS; wi++) if(InvArma[playerid][wi] && InvMunicao[playerid][wi] > 0) GivePlayerWeapon(playerid, ArmaID[wi], InvMunicao[playerid][wi]);
        SetCameraBehindPlayer(playerid);
        if(GuiaEtapa[playerid] >= 1 && GuiaEtapa[playerid] <= 4) SetTimerEx("MostrarGuiaNovato", 3000, false, "i", playerid);
    }
    else if(PresoTempo[playerid] > 0 && PresAtivo)
    {
        SetPlayerInterior(playerid, PresInt);
        SetPlayerVirtualWorld(playerid, PresVW);
    }
    else
    {
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);
    }
    ReequiparAccs(playerid);
	return 1;
}

public OnPlayerDeath(playerid, killerid, reason)
{
    if(DueloAtivo && (playerid == DueloA || playerid == DueloB))
    {
        FinalizarDuelo(killerid == DueloA || killerid == DueloB ? killerid : (playerid == DueloA ? DueloB : DueloA), playerid);
        return 1;
    }
    if(VerificarLogin[playerid] && GuerraAtiva && (info[playerid][Org] == 1 || info[playerid][Org] == 2))
    {
        new Float:vx, Float:vy, Float:vz;
        GetPlayerPos(playerid, vx, vy, vz);
        if(PontoNoTR(GuerraTerritorio, vx, vy))
        {
            new vitimaSlot = GuerraRegistrarJogador(playerid);
            if(vitimaSlot >= 0)
            {
                GuerraMortesJogador[vitimaSlot]++;
                GuerraMortesOrg[info[playerid][Org]]++;
            }
            // A vítima confirma que a morte ocorreu dentro do TR. Não exigir que
            // o atirador ainda esteja dentro do polígono: lag/knockback pode
            // deslocá-lo antes de OnPlayerDeath e invalidar uma kill legítima.
            if(killerid != INVALID_PLAYER_ID && IsPlayerConnected(killerid) && killerid != playerid &&
                VerificarLogin[killerid] && (info[killerid][Org] == 1 || info[killerid][Org] == 2) &&
                info[killerid][Org] != info[playerid][Org])
            {
                new killerSlot = GuerraRegistrarJogador(killerid);
                if(killerSlot >= 0)
                {
                    GuerraKillsJogador[killerSlot]++;
                    GuerraKillsOrg[info[killerid][Org]]++;
                    if(FamiliaID[killerid] >= 0 && FamiliaID[killerid] < MAX_FAMILIAS && FamiliaAtiva[FamiliaID[killerid]])
                    {
                        FamiliaTokens[FamiliaID[killerid]]++;
                        FamiliaGuerras[FamiliaID[killerid]]++;
                        SalvarFamilia(FamiliaID[killerid]);
                    }
                }
            }
            GuerraAtualizarHUD();
        }
        Morto[playerid] = false;
        HospitalPedido[playerid] = false;
        GuerraRespawn[playerid] = true;
        new orgRespawn = info[playerid][Org];
        new Float:sx, Float:sy, Float:sz, Float:sr;
        if(GuerraSpawnAtivo[orgRespawn])
        {
            sx = GuerraSpawnX[orgRespawn]; sy = GuerraSpawnY[orgRespawn]; sz = GuerraSpawnZ[orgRespawn]; sr = GuerraSpawnR[orgRespawn];
        }
        else
        {
            sx = CofX[orgRespawn]; sy = CofY[orgRespawn]; sz = CofZ[orgRespawn]; sr = 0.0;
        }
        SetSpawnInfo(playerid, NO_TEAM, GetPlayerSkin(playerid), sx, sy, sz, sr, 0, 0, 0, 0, 0, 0);
        return 1;
    }
    if(VerificarLogin[playerid])
    {
        GetPlayerPos(playerid, MorteX[playerid], MorteY[playerid], MorteZ[playerid]);
        GetPlayerFacingAngle(playerid, MorteR[playerid]);
        MorteInt[playerid] = GetPlayerInterior(playerid);
        MorteVW[playerid] = GetPlayerVirtualWorld(playerid);
        MorteTick[playerid] = gettime();
        HospitalPedido[playerid] = false;
        HospitalTick[playerid] = 0;
        AmbulanciaPedida[playerid] = false;
        Morto[playerid] = true;
        SetSpawnInfo(playerid, NO_TEAM, GetPlayerSkin(playerid), MorteX[playerid], MorteY[playerid], MorteZ[playerid], MorteR[playerid], 0, 0, 0, 0, 0, 0);
        return 1;
    }
    if(PresoTempo[playerid] > 0 && PresAtivo)
    {
        SetSpawnInfo(playerid, NO_TEAM, GetPlayerSkin(playerid), PresX, PresY, PresZ, PresR, 0, 0, 0, 0, 0, 0);
        return 1;
    }
    SetSpawnInfo(playerid, NO_TEAM, GetPlayerSkin(playerid), SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_R, 0, 0, 0, 0, 0, 0);
	return 1;
}


public OnVehicleSpawn(vehicleid)
{
	return 1;
}

public OnVehicleDeath(vehicleid, killerid)
{
    if(vehicleid > 0 && VOrgDono[vehicleid] > 0)
    {
        new grupo = IndiceVeiculoOrg(VOrgDono[vehicleid]), slot = VOrgSlot[vehicleid] % MAX_VEICULOS_ORG;
        if(grupo >= 0 && slot >= 0 && slot < MAX_VEICULOS_ORG)
        {
            VOrgDono[vehicleid] = 0; VOrgVeiculo[grupo][slot] = 0; VOrgRetiradoPor[vehicleid] = -1; VOrgSaiuDaGaragem[vehicleid] = false;
            DestroyVehicle(vehicleid);
            return 1;
        }
    }
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && AluguelVeh[i] == vehicleid)
        {
            DestroyVehicle(vehicleid);
            AluguelVeh[i] = 0;
            SCM(i, -1, "{FF8080}ALUGUEL:{FFFFFF} Sua scooter foi destruida.");
        }
    }
	return 1;
}

public OnPlayerText(playerid, text[])
{
    if(!VerificarLogin[playerid])
    {
        MensagemText(playerid, "~r~ERRO: ~w~Voce nao pode falar no chat.");
        return 0;
    }
    if(MuteAte[playerid] > gettime())
    {
        new restante = MuteAte[playerid] - gettime(), aviso[96];
        format(aviso, sizeof(aviso), "MUTE: Voce esta mutado por mais %d segundo(s).", restante);
        SCM(playerid, -1, aviso);
        return 0;
    }
    // Chat local por proximidade: virtual world diferente nao bloqueia a conversa.
    new Float:x, Float:y, Float:z, mensagem[144];
    GetPlayerPos(playerid, x, y, z);
    format(mensagem, sizeof(mensagem), "%s diz: %s", PlayerName(playerid), text);
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !VerificarLogin[i]) continue;
        if(GetPlayerInterior(i) != GetPlayerInterior(playerid)) continue;
        if(!IsPlayerInRangeOfPoint(i, 20.0, x, y, z)) continue;
        SendClientMessage(i, GetPlayerColor(playerid), mensagem);
    }
    return 0;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
	return 0;
}

public OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
	return 1;
}

public OnPlayerExitVehicle(playerid, vehicleid)
{
	return 1;
}

public OnPlayerStateChange(playerid, newstate, oldstate)
{
    if(newstate == PLAYER_STATE_DRIVER || newstate == PLAYER_STATE_PASSENGER)
    {
        new vehicleid = GetPlayerVehicleID(playerid);
        if(vehicleid > 0 && VOrgDono[vehicleid] > 0 && info[playerid][Org] != VOrgDono[vehicleid] && info[playerid][Admin] < 10)
        {
            RemovePlayerFromVehicle(playerid);
            SCM(playerid, -1, "SERVER: Este veiculo pertence a outra organizacao.");
        }
        else if((newstate == PLAYER_STATE_DRIVER || newstate == PLAYER_STATE_PASSENGER) && vehicleid == CargaTruck && CargaEtapa == 2 && (info[playerid][Org] == 1 || info[playerid][Org] == 2))
        {
            CargaTentarRoubar(playerid);
        }
    }
    return 1;
}

public OnPlayerEnterCheckpoint(playerid)
{
    if(EmpregoTratarCheckpoint(playerid)) return 1;
    DisablePlayerCheckpoint(playerid);
    if(GPSAmbulancia[playerid])
    {
        DisablePlayerRaceCheckpoint(playerid);
        GPSAmbulancia[playerid] = false;
        SCM(playerid, -1, "{FF69B4}HP:{FFFFFF} Voce chegou ao local da ocorrencia.");
    }
	return 1;
}

public OnPlayerLeaveCheckpoint(playerid)
{
	return 1;
}

public OnPlayerEnterRaceCheckpoint(playerid)
{
    if(GPSAmbulancia[playerid])
    {
        DisablePlayerRaceCheckpoint(playerid);
        DisablePlayerCheckpoint(playerid);
        GPSAmbulancia[playerid] = false;
        SCM(playerid, -1, "{FF69B4}HP:{FFFFFF} Voce chegou ao local da ocorrencia.");
    }
	return 1;
}

public OnPlayerLeaveRaceCheckpoint(playerid)
{
	return 1;
}

public OnRconCommand(cmd[])
{
	return 1;
}

public OnPlayerRequestSpawn(playerid)
{
	if(!VerificarLogin[playerid])
	{
		SCM(playerid, -1, "SERVER: Finalize o login e escolha o local de nascimento antes de entrar.");
		return 0;
	}
	return 1;
}

public OnObjectMoved(objectid)
{
	return 1;
}

public OnPlayerObjectMoved(playerid, objectid)
{
	return 1;
}

public OnPlayerPickUpPickup(playerid, pickupid)
{
    if(ServicoTratarPickup(playerid, pickupid)) return 1;
    if(EmpregoTratarPickup(playerid, pickupid)) return 1;
    if(HPArsenalAtivo && pickupid == HPArsenalPickup && GetPlayerInterior(playerid) == HPArsenalInt && GetPlayerVirtualWorld(playerid) == HPArsenalVW)
    {
        if(info[playerid][Org] != ORG_HP) return SCM(playerid, -1, "HP: Somente funcionarios do hospital podem retirar medicamentos.");
        if(InvKitMedico[playerid] >= 10) return SCM(playerid, -1, "HP: Voce ja esta com o limite de 10 medicamentos.");
        if(HPMedicamentos < 10) return SCM(playerid, -1, "HP: Estoque de medicamentos esgotado.");
        InvKitMedico[playerid] += 10; if(InvKitMedico[playerid] > 10) InvKitMedico[playerid] = 10;
        HPMedicamentos -= 10; SalvarDados(playerid); SalvarPontoArsenal(1);
        SCM(playerid, -1, "HP: Voce retirou 10 kits/medicamentos. Limite pessoal: 10."); return 1;
    }
    if(PFArsenalAtivo && pickupid == PFArsenalPickup && GetPlayerInterior(playerid) == PFArsenalInt && GetPlayerVirtualWorld(playerid) == PFArsenalVW)
    {
        if(info[playerid][Org] != 3) return SCM(playerid, -1, "PF: Somente policiais podem usar o arsenal.");
        GivePlayerWeapon(playerid, 24, 50); SetPlayerArmour(playerid, 100.0);
        SCM(playerid, -1, "PF: Arsenal forneceu Desert Eagle, 50 municoes e colete completo."); return 1;
    }
    for(new gi = 0; gi < MAX_GARAGENS; gi++)
    {
        if(GaragemAtiva[gi] && GaragemPickup[gi] == pickupid)
        {
            if(GetPlayerInterior(playerid) != GaragemInt[gi] || GetPlayerVirtualWorld(playerid) != GaragemVW[gi]) return 1;
            if(!IsPlayerInRangeOfPoint(playerid, 3.0, GaragemX[gi], GaragemY[gi], GaragemZ[gi])) return 1;
            return AbrirGaragemPessoal(playerid, gi);
        }
    }
    if(PresEntradaAtiva && pickupid == PresEntradaPickup)
    {
        if(GetPlayerInterior(playerid) != PresEntradaInt || GetPlayerVirtualWorld(playerid) != PresEntradaVW)
            return SCM(playerid, -1, "SERVER: Essa entrada nao pertence a este interior ou mundo virtual.");
        if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER || GetPlayerState(playerid) == PLAYER_STATE_PASSENGER) RemovePlayerFromVehicle(playerid);
        SetPlayerInterior(playerid, PRESIDIO_INTERIOR);
        if(PresAtivo && PresInt == PRESIDIO_INTERIOR)
        {
            SetPlayerVirtualWorld(playerid, PresVW);
            SetPlayerPos(playerid, PresX, PresY, PresZ);
            SetPlayerFacingAngle(playerid, PresR);
            SCM(playerid, -1, "{1E90FF}PRESIDIO:{FFFFFF} Voce entrou no presidio.");
        }
        else
        {
            SetPlayerVirtualWorld(playerid, 0);
            SetPlayerPos(playerid, PRESIDIO_REF_X, PRESIDIO_REF_Y, PRESIDIO_REF_Z);
            SetPlayerFacingAngle(playerid, 0.0);
            SCM(playerid, -1, "{1E90FF}PRESIDIO:{FFFFFF} Voce entrou no interior 9. Administrador: use /setpresidio aqui para salvar a saida.");
        }
        SetCameraBehindPlayer(playerid);
        return 1;
    }
    if(PresEntradaAtiva && pickupid == PresSaidaPickup)
    {
        if(GetPlayerInterior(playerid) != PRESIDIO_INTERIOR || GetPlayerVirtualWorld(playerid) != PresVW)
            return SCM(playerid, -1, "SERVER: Essa saida nao pertence a este interior ou mundo virtual.");
        if(PresoTempo[playerid] > 0)
            return SCM(playerid, -1, "SERVER: Presos devem cumprir o tempo antes de sair.");
        // A saida sempre retorna exatamente ao local salvo em /criarpresidio.
        // SolX/SolY/SolZ continuam reservados ao ponto de soltura configuravel.
        SetPlayerInterior(playerid, PresEntradaInt);
        SetPlayerVirtualWorld(playerid, PresEntradaVW);
        SetPlayerPos(playerid, PresEntradaX, PresEntradaY, PresEntradaZ);
        SetPlayerFacingAngle(playerid, PresEntradaR);
        SetCameraBehindPlayer(playerid);
        SCM(playerid, -1, "{1E90FF}PRESIDIO:{FFFFFF} Voce saiu do presidio e retornou a entrada externa.");
        return 1;
    }
    for(new o = 1; o <= 3; o++)
    {
        if(CofAtivo[o] && CofPickup[o] == pickupid)
        {
            AbrirMenuCofre(playerid, o);
            return 1;
        }
    }
    for(new a = 0; a < MAX_ALUGUEL; a++)
    {
        if(AlAtivo[a] && AlPickup[a] == pickupid)
        {
            AlugarScooter(playerid, a);
            break;
        }
    }
    if(DueloPontoAtivo && pickupid == DueloPickup)
    {
        if(GetPlayerInterior(playerid) != DueloPontoInt || GetPlayerVirtualWorld(playerid) != DueloPontoVW)
            return SCM(playerid, -1, "SERVER: Esse ponto de duelo pertence a outro interior ou mundo virtual.");
        return AbrirMenuDuelo(playerid);
    }
    if(FamiliaPickupAtivo && pickupid == FamiliaPickup) return AbrirCriacaoFamilia(playerid);
	for(new npc = 0; npc < MAX_NPC_POINTS; npc++)
	{
	    if(NpcAtivo[npc] && NpcPickup[npc] == pickupid)
	    {
	        if(GetPlayerInterior(playerid) != NpcInterior[npc] || GetPlayerVirtualWorld(playerid) != NpcMundo[npc]) return 1;
	        new textoNPC[220];
	        format(textoNPC, sizeof(textoNPC), "%s\n\n%s", NpcNome[npc], NpcDialogo[npc]);
	        ShowPlayerDialog(playerid, D_NPC_INTERACT, DIALOG_STYLE_MSGBOX, "Conversar com NPC", textoNPC, "Fechar", "");
	        return 1;
	    }
	}
	return 1;
}

public OnVehicleMod(playerid, vehicleid, componentid)
{
	return 1;
}

public OnVehiclePaintjob(playerid, vehicleid, paintjobid)
{
	return 1;
}

public OnVehicleRespray(playerid, vehicleid, color1, color2)
{
	return 1;
}

forward QuebrarText(playerid);
forward KickarPlayer(playerid);
forward VerTerritorios();
forward BanirPlayer(playerid, motivo[]);
forward UmSegundo();
forward VerBloqInt();
forward VerPresos();
forward VerificarMortos();

public OnPlayerSelectedMenuRow(playerid, row)
{
	return 1;
}

public OnPlayerExitedMenu(playerid)
{
	return 1;
}

public OnPlayerInteriorChange(playerid, newinteriorid, oldinteriorid)
{
	return 1;
}

public OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    #pragma unused oldkeys
    if(newkeys & KEY_YES)
    {
        if(CargaEtapa >= 1 && CargaEtapa <= 7) return CargaInteragir(playerid);
    }
	return 1;
}
public OnRconLoginAttempt(ip[], password[], success)
{
	return 1;
}

public OnPlayerUpdate(playerid)
{
	return 1;
}

public OnPlayerStreamIn(playerid, forplayerid)
{
	return 1;
}

public OnPlayerStreamOut(playerid, forplayerid)
{
	return 1;
}

public OnVehicleStreamIn(vehicleid, forplayerid)
{
	return 1;
}

public OnVehicleStreamOut(vehicleid, forplayerid)
{
	return 1;
}

stock AbrirMenuAnim(playerid)
{
    ShowPlayerDialog(playerid, D_ANIM_MENU, DIALOG_STYLE_LIST, "Painel de Animacoes", "Posturas\nGestos\nArmas\nFumar\nBeijar\nDancas\nSentar / Deitar\nComer / Beber\nParar animacao", "Abrir", "Fechar");
    return 1;
}
stock AbrirListaAnim(playerid, categoria)
{
    AnimCategoria[playerid] = categoria;
    switch(categoria)
    {
        case 0: ShowPlayerDialog(playerid, D_ANIM_LIST, DIALOG_STYLE_LIST, "Posturas", "Postura 1 - bracos cruzados (Hulk Hide)\nPostura 2 - bracos cruzados olhando o relogio\nPostura 3 - pensando\nPostura 4 - esperando\nPostura 5 - parado casual\nPostura 6 - cansado\nPostura 7 - musculoso\nPostura 8 - gangue", "Usar", "Voltar");
        case 1: ShowPlayerDialog(playerid, D_ANIM_LIST, DIALOG_STYLE_LIST, "Gestos", "Acenar\nSinal de mao 1\nSinal de mao 2\nSinal de mao 3\nSinal de mao 4\nSinal de mao 5", "Usar", "Voltar");
        case 2: ShowPlayerDialog(playerid, D_ANIM_LIST, DIALOG_STYLE_LIST, "Armas - segurar e usar", "Ficar com pistola em punho\nSegurar rifle\nFicar com arma (musculoso)\nSegurar arma pesada\nPistola - disparar\nPistola - recarregar\nUzi - disparar\nUzi - recarregar\nRifle - disparar\nRifle - recarregar\nShotgun - disparar\nM4 - disparar", "Usar", "Voltar");
        case 3: ShowPlayerDialog(playerid, D_ANIM_LIST, DIALOG_STYLE_LIST, "Fumar", "Fumar parado\nFumar encostado\nAcender cigarro\nTragar\nApagar cigarro\nFumar (feminino)", "Usar", "Voltar");
        case 4: ShowPlayerDialog(playerid, D_ANIM_LIST, DIALOG_STYLE_LIST, "Beijar", "Beijo 1\nBeijo 2\nBeijo 3\nBeijo 4\nBeijo 5\nBeijo 6", "Usar", "Voltar");
        case 5: ShowPlayerDialog(playerid, D_ANIM_LIST, DIALOG_STYLE_LIST, "Dancas", "Danca A\nDanca B\nDanca C\nDanca D\nDanca E\nDanca F\nDanca G\nDanca H", "Usar", "Voltar");
        case 6: ShowPlayerDialog(playerid, D_ANIM_LIST, DIALOG_STYLE_LIST, "Sentar / Deitar", "Sentar (masculino)\nSentar (feminino)\nSentar e esperar\nDeitar relaxado\nTomar sol", "Usar", "Voltar");
        case 7: ShowPlayerDialog(playerid, D_ANIM_LIST, DIALOG_STYLE_LIST, "Comer / Beber", "Beber\nComer\nBeber (variante)\nComer hamburguer\nComer pizza", "Usar", "Voltar");
    }
    return 1;
}
stock TocarAnimEscolhida(playerid, categoria, item)
{
    new biblioteca[24], nomeAnim[32], bool:loop = true;
    switch(categoria)
    {
        case 0:
        {
            switch(item)
            {
                case 0: { format(biblioteca, sizeof(biblioteca), "COP_AMBIENT"); format(nomeAnim, sizeof(nomeAnim), "Coplook_loop"); }
                case 1: { format(biblioteca, sizeof(biblioteca), "COP_AMBIENT"); format(nomeAnim, sizeof(nomeAnim), "Coplook_watch"); }
                case 2: { format(biblioteca, sizeof(biblioteca), "COP_AMBIENT"); format(nomeAnim, sizeof(nomeAnim), "Coplook_think"); }
                case 3: { format(biblioteca, sizeof(biblioteca), "COP_AMBIENT"); format(nomeAnim, sizeof(nomeAnim), "Coplook_shake"); }
                case 4: { format(biblioteca, sizeof(biblioteca), "PED"); format(nomeAnim, sizeof(nomeAnim), "IDLE_stance"); }
                case 5: { format(biblioteca, sizeof(biblioteca), "PED"); format(nomeAnim, sizeof(nomeAnim), "IDLE_tired"); }
                case 6: { format(biblioteca, sizeof(biblioteca), "MUSCULAR"); format(nomeAnim, sizeof(nomeAnim), "MuscleIdle"); }
                case 7: { format(biblioteca, sizeof(biblioteca), "PED"); format(nomeAnim, sizeof(nomeAnim), "IDLE_gang1"); }
                default: return 1;
            }
        }
        case 1:
        {
            if(item == 0)
            {
                format(biblioteca, sizeof(biblioteca), "PED");
                format(nomeAnim, sizeof(nomeAnim), "WAVE");
                loop = false;
            }
            else
            {
                format(biblioteca, sizeof(biblioteca), "GHANDS");
                switch(item)
                {
                    case 1: format(nomeAnim, sizeof(nomeAnim), "gsign1");
                    case 2: format(nomeAnim, sizeof(nomeAnim), "gsign2");
                    case 3: format(nomeAnim, sizeof(nomeAnim), "gsign3");
                    case 4: format(nomeAnim, sizeof(nomeAnim), "gsign4");
                    case 5: format(nomeAnim, sizeof(nomeAnim), "gsign5");
                    default: return 1;
                }
            }
        }
        case 2:
        {
            switch(item)
            {
                case 0: { format(biblioteca, sizeof(biblioteca), "PED"); format(nomeAnim, sizeof(nomeAnim), "IDLE_armed"); }
                case 1: { format(biblioteca, sizeof(biblioteca), "PED"); format(nomeAnim, sizeof(nomeAnim), "Gun_2_IDLE"); }
                case 2: { format(biblioteca, sizeof(biblioteca), "MUSCULAR"); format(nomeAnim, sizeof(nomeAnim), "MuscleIdle_armed"); }
                case 3: { format(biblioteca, sizeof(biblioteca), "PED"); format(nomeAnim, sizeof(nomeAnim), "IDLE_ROCKET"); }
                case 4: { format(biblioteca, sizeof(biblioteca), "COLT45"); format(nomeAnim, sizeof(nomeAnim), "COLT45_fire"); loop = false; }
                case 5: { format(biblioteca, sizeof(biblioteca), "COLT45"); format(nomeAnim, sizeof(nomeAnim), "COLT45_reload"); loop = false; }
                case 6: { format(biblioteca, sizeof(biblioteca), "UZI"); format(nomeAnim, sizeof(nomeAnim), "UZI_fire"); loop = false; }
                case 7: { format(biblioteca, sizeof(biblioteca), "UZI"); format(nomeAnim, sizeof(nomeAnim), "UZI_reload"); loop = false; }
                case 8: { format(biblioteca, sizeof(biblioteca), "RIFLE"); format(nomeAnim, sizeof(nomeAnim), "RIFLE_fire"); loop = false; }
                case 9: { format(biblioteca, sizeof(biblioteca), "RIFLE"); format(nomeAnim, sizeof(nomeAnim), "RIFLE_load"); loop = false; }
                case 10: { format(biblioteca, sizeof(biblioteca), "SHOTGUN"); format(nomeAnim, sizeof(nomeAnim), "shotgun_fire"); loop = false; }
                case 11: { format(biblioteca, sizeof(biblioteca), "M4"); format(nomeAnim, sizeof(nomeAnim), "M4_fire"); loop = false; }
                default: return 1;
            }
        }
        case 3:
        {
            format(biblioteca, sizeof(biblioteca), "SMOKING");
            switch(item)
            {
                case 0: format(nomeAnim, sizeof(nomeAnim), "M_smkstnd_loop");
                case 1: format(nomeAnim, sizeof(nomeAnim), "M_smklean_loop");
                case 2: { format(nomeAnim, sizeof(nomeAnim), "M_smk_in"); loop = false; }
                case 3: { format(nomeAnim, sizeof(nomeAnim), "M_smk_drag"); loop = false; }
                case 4: { format(nomeAnim, sizeof(nomeAnim), "M_smk_out"); loop = false; }
                case 5: format(nomeAnim, sizeof(nomeAnim), "F_smkstnd_loop");
                default: return 1;
            }
        }
        case 4:
        {
            format(biblioteca, sizeof(biblioteca), "KISSING");
            switch(item)
            {
                case 0: format(nomeAnim, sizeof(nomeAnim), "Playa_Kiss_01");
                case 1: format(nomeAnim, sizeof(nomeAnim), "Playa_Kiss_02");
                case 2: format(nomeAnim, sizeof(nomeAnim), "Playa_Kiss_03");
                case 3: format(nomeAnim, sizeof(nomeAnim), "Playa_Kiss_04");
                case 4: format(nomeAnim, sizeof(nomeAnim), "Playa_Kiss_05");
                case 5: format(nomeAnim, sizeof(nomeAnim), "Playa_Kiss_06");
                default: return 1;
            }
            loop = false;
        }
        case 5:
        {
            format(biblioteca, sizeof(biblioteca), "DANCING");
            switch(item)
            {
                case 0: format(nomeAnim, sizeof(nomeAnim), "dnce_M_a");
                case 1: format(nomeAnim, sizeof(nomeAnim), "dnce_M_b");
                case 2: format(nomeAnim, sizeof(nomeAnim), "dnce_M_c");
                case 3: format(nomeAnim, sizeof(nomeAnim), "dnce_M_d");
                case 4: format(nomeAnim, sizeof(nomeAnim), "dnce_M_e");
                case 5: format(nomeAnim, sizeof(nomeAnim), "dnce_M_f");
                case 6: format(nomeAnim, sizeof(nomeAnim), "dnce_M_g");
                case 7: format(nomeAnim, sizeof(nomeAnim), "dnce_M_h");
                default: return 1;
            }
        }
        case 6:
        {
            format(biblioteca, sizeof(biblioteca), "BEACH");
            switch(item)
            {
                case 0: format(nomeAnim, sizeof(nomeAnim), "ParkSit_M_loop");
                case 1: format(nomeAnim, sizeof(nomeAnim), "ParkSit_W_loop");
                case 2: format(nomeAnim, sizeof(nomeAnim), "SitnWait_loop_W");
                case 3: format(nomeAnim, sizeof(nomeAnim), "Lay_Bac_Loop");
                case 4: format(nomeAnim, sizeof(nomeAnim), "ParkSit_M_loop");
                default: return 1;
            }
        }
        case 7:
        {
            switch(item)
            {
                case 0: { format(biblioteca, sizeof(biblioteca), "VENDING"); format(nomeAnim, sizeof(nomeAnim), "VEND_Drink_P"); loop = false; }
                case 1: { format(biblioteca, sizeof(biblioteca), "VENDING"); format(nomeAnim, sizeof(nomeAnim), "VEND_Eat_P"); loop = false; }
                case 2: { format(biblioteca, sizeof(biblioteca), "VENDING"); format(nomeAnim, sizeof(nomeAnim), "VEND_Drink2_P"); loop = false; }
                case 3: { format(biblioteca, sizeof(biblioteca), "FOOD"); format(nomeAnim, sizeof(nomeAnim), "EAT_Burger"); loop = false; }
                case 4: { format(biblioteca, sizeof(biblioteca), "FOOD"); format(nomeAnim, sizeof(nomeAnim), "EAT_Pizza"); loop = false; }
                default: return 1;
            }
        }
        default: return 1;
    }
    ApplyAnimation(playerid, biblioteca, nomeAnim, 4.1, loop, 0, 0, 0, 0, 1);
    new msg[100];
    format(msg, sizeof(msg), "ANIM: %s / %s", biblioteca, nomeAnim);
    SCM(playerid, -1, msg);
    return 1;
}
CMD:anim(playerid, params[])
{
    #pragma unused params
    return AbrirMenuAnim(playerid);
}
CMD:anims(playerid, params[])
{
    #pragma unused params
    return AbrirMenuAnim(playerid);
}
stock PararAnimacaoPlayer(playerid)
{
    ClearAnimations(playerid);
    SCM(playerid, -1, "ANIM: Voce parou a animacao.");
    return 1;
}
CMD:pararanim(playerid, params[])
{
    #pragma unused params
    return PararAnimacaoPlayer(playerid);
}
CMD:pararanimacao(playerid, params[])
{
    #pragma unused params
    return PararAnimacaoPlayer(playerid);
}
CMD:stopanim(playerid, params[])
{
    #pragma unused params
    return PararAnimacaoPlayer(playerid);
}

stock TradeNomeItem(tipo, destino[], tamanho)
{
    if(tipo == 1) format(destino, tamanho, "Comida");
    else if(tipo == 2) format(destino, tamanho, "Kit medico");
    else if(tipo == 3) format(destino, tamanho, "Mascara");
    else if(tipo == 4) format(destino, tamanho, "Celular");
    else if(tipo >= 100 && tipo < 100 + MAX_ARMAS) format(destino, tamanho, "Arma: %s", ArmaNome[tipo - 100]);
    else if(tipo >= 200 && tipo < 200 + MAX_SKINS_LOJA) format(destino, tamanho, "Skin: %d", SkinLoja[tipo - 200]);
    else format(destino, tamanho, "Vazio");
    return 1;
}

stock TradeTemOferta(playerid, tipo)
{
    for(new i = 0; i < MAX_TROCA_SLOTS; i++) if(TradeOfertaTipo[playerid][i] == tipo) return 1;
    return 0;
}

stock TradePodeReceberItem(playerid, tipo)
{
    if(tipo == 4) return !InvCelular[playerid];
    if(tipo >= 200 && tipo < 200 + MAX_SKINS_LOJA) return !InvSkin[playerid][tipo - 200];
    return 1;
}

stock TradePossuiItem(playerid, tipo)
{
    if(tipo == 1) return InvComida[playerid] > 0;
    if(tipo == 2) return InvKitMedico[playerid] > 0;
    if(tipo == 3) return InvMascara[playerid] > 0;
    if(tipo == 4) return InvCelular[playerid];
    if(tipo >= 100 && tipo < 100 + MAX_ARMAS) return InvArma[playerid][tipo - 100] > 0 && InvMunicao[playerid][tipo - 100] > 0;
    if(tipo >= 200 && tipo < 200 + MAX_SKINS_LOJA) return InvSkin[playerid][tipo - 200];
    return 0;
}

stock TradeAdicionarItem(playerid, tipo)
{
    if(!TradeAtiva[playerid] || !TradePossuiItem(playerid, tipo)) return 0;
    if(TradeTemOferta(playerid, tipo)) return SCM(playerid, -1, "TROCA: Esse item ja esta ofertado.");
    for(new i = 0; i < MAX_TROCA_SLOTS; i++)
    {
        if(TradeOfertaTipo[playerid][i] == 0)
        {
            TradeOfertaTipo[playerid][i] = tipo;
            TradeConfirmou[playerid] = false;
            new p = TradeParceiro[playerid];
            TradeConfirmou[p] = false;
            TradeAtualizarTela(playerid); TradeAtualizarTela(p);
            return 1;
        }
    }
    return SCM(playerid, -1, "TROCA: Seus tres slots de itens ja estao ocupados.");
}

stock TradeMontarListaItens(playerid)
{
    new texto[900], linha[96], tipo, nome[48];
    texto[0] = EOS; TradeItemQtd[playerid] = 0;
    if(InvComida[playerid] > 0) { tipo = 1; TradeItemMap[playerid][TradeItemQtd[playerid]++] = tipo; TradeNomeItem(tipo, nome, sizeof(nome)); format(linha, sizeof(linha), "%s (%d)\n", nome, InvComida[playerid]); strcat(texto, linha, sizeof(texto)); }
    if(InvKitMedico[playerid] > 0) { tipo = 2; TradeItemMap[playerid][TradeItemQtd[playerid]++] = tipo; TradeNomeItem(tipo, nome, sizeof(nome)); format(linha, sizeof(linha), "%s (%d)\n", nome, InvKitMedico[playerid]); strcat(texto, linha, sizeof(texto)); }
    if(InvMascara[playerid] > 0) { tipo = 3; TradeItemMap[playerid][TradeItemQtd[playerid]++] = tipo; TradeNomeItem(tipo, nome, sizeof(nome)); format(linha, sizeof(linha), "%s (%d)\n", nome, InvMascara[playerid]); strcat(texto, linha, sizeof(texto)); }
    if(InvCelular[playerid]) { tipo = 4; TradeItemMap[playerid][TradeItemQtd[playerid]++] = tipo; TradeNomeItem(tipo, nome, sizeof(nome)); format(linha, sizeof(linha), "%s\n", nome); strcat(texto, linha, sizeof(texto)); }
    for(new i = 0; i < MAX_ARMAS; i++) if(InvArma[playerid][i] && InvMunicao[playerid][i] > 0) { tipo = 100 + i; TradeItemMap[playerid][TradeItemQtd[playerid]++] = tipo; TradeNomeItem(tipo, nome, sizeof(nome)); format(linha, sizeof(linha), "%s (%d balas)\n", nome, InvMunicao[playerid][i]); strcat(texto, linha, sizeof(texto)); }
    for(new i = 0; i < MAX_SKINS_LOJA; i++) if(InvSkin[playerid][i]) { tipo = 200 + i; TradeItemMap[playerid][TradeItemQtd[playerid]++] = tipo; TradeNomeItem(tipo, nome, sizeof(nome)); format(linha, sizeof(linha), "%s\n", nome); strcat(texto, linha, sizeof(texto)); }
    if(!TradeItemQtd[playerid]) return SCM(playerid, -1, "TROCA: Voce nao possui itens negociaveis.");
    return ShowPlayerDialog(playerid, D_TROCA_ITENS, DIALOG_STYLE_LIST, "Escolha um item", texto, "Ofertar", "Voltar");
}

stock TradeGradeAdicionar(playerid, tipo, &slot)
{
    new nome[48], texto[96];
    if(slot < 0 || slot >= MAX_TROCA_SLOTS) return 0;
    TradeItemMap[playerid][slot] = tipo;
    TradeItemQtd[playerid] = slot + 1;
    TradeNomeItem(tipo, nome, sizeof(nome));
    if(TradeTemOferta(playerid, tipo))
    {
        format(texto, sizeof(texto), "%s\nOFERTADO", nome);
        PlayerTextDrawBoxColor(playerid, TradeTD[playerid][slot + 1], 0x168A38EE);
    }
    else
    {
        format(texto, sizeof(texto), "%s", nome);
        PlayerTextDrawBoxColor(playerid, TradeTD[playerid][slot + 1], 0x263544EE);
    }
    PlayerTextDrawSetString(playerid, TradeTD[playerid][slot + 1], texto);
    slot++;
    return 1;
}

stock TradeAtualizarTela(playerid)
{
    if(!TradeAtiva[playerid]) return 0;
    new p = TradeParceiro[playerid], nome[48], texto[96], i, slot = 0;
    format(texto, sizeof(texto), "%s", PlayerName(playerid)); PlayerTextDrawSetString(playerid, TradeTD[playerid][41], texto);
    format(texto, sizeof(texto), "%s", PlayerName(p)); PlayerTextDrawSetString(playerid, TradeTD[playerid][42], texto);
    TradeItemQtd[playerid] = 0;
    for(i = 0; i < MAX_TROCA_SLOTS; i++)
    {
        TradeItemMap[playerid][i] = 0;
        PlayerTextDrawSetString(playerid, TradeTD[playerid][i + 1], "Vazio");
        PlayerTextDrawBoxColor(playerid, TradeTD[playerid][i + 1], 0x263544EE);
        if(TradeOfertaTipo[p][i])
        {
            TradeNomeItem(TradeOfertaTipo[p][i], nome, sizeof(nome));
            format(texto, sizeof(texto), "%s", nome);
        }
        else format(texto, sizeof(texto), "Vazio");
        PlayerTextDrawSetString(playerid, TradeTD[playerid][i + 21], texto);
    }
    if(InvComida[playerid] > 0) TradeGradeAdicionar(playerid, 1, slot);
    if(InvKitMedico[playerid] > 0) TradeGradeAdicionar(playerid, 2, slot);
    if(InvMascara[playerid] > 0) TradeGradeAdicionar(playerid, 3, slot);
    if(InvCelular[playerid]) TradeGradeAdicionar(playerid, 4, slot);
    for(i = 0; i < MAX_ARMAS; i++) if(InvArma[playerid][i] && InvMunicao[playerid][i] > 0) TradeGradeAdicionar(playerid, 100 + i, slot);
    for(i = 0; i < MAX_SKINS_LOJA; i++) if(InvSkin[playerid][i]) TradeGradeAdicionar(playerid, 200 + i, slot);
    format(texto, sizeof(texto), "Seu dinheiro: $%d", TradeDinheiro[playerid]); PlayerTextDrawSetString(playerid, TradeTD[playerid][43], texto);
    format(texto, sizeof(texto), "Dinheiro: $%d", TradeDinheiro[p]); PlayerTextDrawSetString(playerid, TradeTD[playerid][44], texto);
    for(i = 1; i <= 46; i++) PlayerTextDrawShow(playerid, TradeTD[playerid][i]);
    return 1;
}

stock TradeCriarTela(playerid)
{
    new Float:x, Float:y, texto[64], i, col, row;
    TradeTD[playerid][0] = CreatePlayerTextDraw(playerid, 320.0, 18.0, "TROCA DE ITENS");
    PlayerTextDrawLetterSize(playerid, TradeTD[playerid][0], 0.32, 1.4);
    PlayerTextDrawAlignment(playerid, TradeTD[playerid][0], 2);
    PlayerTextDrawColor(playerid, TradeTD[playerid][0], 0xFFFFFFFF);
    PlayerTextDrawTextSize(playerid, TradeTD[playerid][0], 0.0, 0.0);
    PlayerTextDrawShow(playerid, TradeTD[playerid][0]);
    for(i = 0; i < MAX_TROCA_SLOTS; i++)
    {
        col = i % 5; row = i / 5;
        x = 38.0 + (col * 53.0); y = 64.0 + (row * 37.0);
        format(texto, sizeof(texto), "Vazio");
        TradeTD[playerid][i + 1] = CreatePlayerTextDraw(playerid, x, y, texto);
        PlayerTextDrawTextSize(playerid, TradeTD[playerid][i + 1], x + 49.0, y + 32.0);
        PlayerTextDrawLetterSize(playerid, TradeTD[playerid][i + 1], 0.14, 0.78);
        PlayerTextDrawAlignment(playerid, TradeTD[playerid][i + 1], 1);
        PlayerTextDrawColor(playerid, TradeTD[playerid][i + 1], 0xFFFFFFFF);
        PlayerTextDrawSetOutline(playerid, TradeTD[playerid][i + 1], 1);
        PlayerTextDrawBoxColor(playerid, TradeTD[playerid][i + 1], 0x263544EE);
        PlayerTextDrawUseBox(playerid, TradeTD[playerid][i + 1], 1);
        PlayerTextDrawSetSelectable(playerid, TradeTD[playerid][i + 1], 1);
        PlayerTextDrawShow(playerid, TradeTD[playerid][i + 1]);
        x = 342.0 + (col * 53.0);
        TradeTD[playerid][i + 21] = CreatePlayerTextDraw(playerid, x, y, texto);
        PlayerTextDrawTextSize(playerid, TradeTD[playerid][i + 21], x + 49.0, y + 32.0);
        PlayerTextDrawLetterSize(playerid, TradeTD[playerid][i + 21], 0.14, 0.78);
        PlayerTextDrawAlignment(playerid, TradeTD[playerid][i + 21], 1);
        PlayerTextDrawColor(playerid, TradeTD[playerid][i + 21], 0xFFFFFFFF);
        PlayerTextDrawSetOutline(playerid, TradeTD[playerid][i + 21], 1);
        PlayerTextDrawBoxColor(playerid, TradeTD[playerid][i + 21], 0x263544EE);
        PlayerTextDrawUseBox(playerid, TradeTD[playerid][i + 21], 1);
        PlayerTextDrawSetSelectable(playerid, TradeTD[playerid][i + 21], 0);
        PlayerTextDrawShow(playerid, TradeTD[playerid][i + 21]);
    }
    TradeTD[playerid][41] = CreatePlayerTextDraw(playerid, 170.0, 43.0, "SEUS ITENS - TOQUE PARA OFERTAR");
    TradeTD[playerid][42] = CreatePlayerTextDraw(playerid, 475.0, 43.0, "ITENS DO PARCEIRO");
    for(i = 41; i <= 42; i++)
    {
        PlayerTextDrawAlignment(playerid, TradeTD[playerid][i], 2);
        PlayerTextDrawLetterSize(playerid, TradeTD[playerid][i], 0.16, 0.85);
        PlayerTextDrawTextSize(playerid, TradeTD[playerid][i], 0.0, 0.0);
        PlayerTextDrawColor(playerid, TradeTD[playerid][i], 0xFFFFFFFF);
        PlayerTextDrawShow(playerid, TradeTD[playerid][i]);
    }
    TradeTD[playerid][43] = CreatePlayerTextDraw(playerid, 38.0, 224.0, "Seu dinheiro: $0");
    TradeTD[playerid][44] = CreatePlayerTextDraw(playerid, 342.0, 224.0, "Dinheiro: $0");
    for(i = 43; i <= 44; i++)
    {
        PlayerTextDrawTextSize(playerid, TradeTD[playerid][i], (i == 43) ? 330.0 : 634.0, 247.0);
        PlayerTextDrawLetterSize(playerid, TradeTD[playerid][i], 0.17, 0.8);
        PlayerTextDrawColor(playerid, TradeTD[playerid][i], 0xFFFFFFFF);
        PlayerTextDrawBoxColor(playerid, TradeTD[playerid][i], 0x202A35EE);
        PlayerTextDrawUseBox(playerid, TradeTD[playerid][i], 1);
        PlayerTextDrawSetSelectable(playerid, TradeTD[playerid][i], i == 43);
        PlayerTextDrawShow(playerid, TradeTD[playerid][i]);
    }
    TradeTD[playerid][45] = CreatePlayerTextDraw(playerid, 205.0, 263.0, "CONFIRMAR TROCA");
    TradeTD[playerid][46] = CreatePlayerTextDraw(playerid, 390.0, 263.0, "CANCELAR");
    for(i = 45; i <= 46; i++)
    {
        PlayerTextDrawTextSize(playerid, TradeTD[playerid][i], (i == 45) ? 370.0 : 470.0, 289.0);
        PlayerTextDrawLetterSize(playerid, TradeTD[playerid][i], 0.20, 0.95);
        PlayerTextDrawColor(playerid, TradeTD[playerid][i], 0xFFFFFFFF);
        PlayerTextDrawBoxColor(playerid, TradeTD[playerid][i], (i == 45) ? 0x168A38EE : 0xAA2222EE);
        PlayerTextDrawUseBox(playerid, TradeTD[playerid][i], 1);
        PlayerTextDrawSetSelectable(playerid, TradeTD[playerid][i], 1);
        PlayerTextDrawShow(playerid, TradeTD[playerid][i]);
    }
    SelectTextDraw(playerid, 0x33AAFFFF);
    TradeAtualizarTela(playerid);
    return 1;
}
stock TradeFecharTela(playerid)
{
    for(new i = 0; i < 47; i++) { PlayerTextDrawHide(playerid, TradeTD[playerid][i]); PlayerTextDrawDestroy(playerid, TradeTD[playerid][i]); }
    CancelSelectTextDraw(playerid); return 1;
}

stock CancelarTroca(playerid, const motivo[])
{
    new p = TradeParceiro[playerid];
    if(TradeAtiva[playerid]) { TradeFecharTela(playerid); TradeAtiva[playerid] = false; }
    TradeParceiro[playerid] = INVALID_PLAYER_ID; TradeConfirmou[playerid] = false; TradeDinheiro[playerid] = 0;
    for(new i = 0; i < MAX_TROCA_SLOTS; i++) TradeOfertaTipo[playerid][i] = 0;
    if(p != INVALID_PLAYER_ID && IsPlayerConnected(p) && TradeAtiva[p])
    {
        SCM(p, -1, motivo); TradeFecharTela(p); TradeAtiva[p] = false; TradeParceiro[p] = INVALID_PLAYER_ID; TradeConfirmou[p] = false; TradeDinheiro[p] = 0;
        for(new i = 0; i < MAX_TROCA_SLOTS; i++) TradeOfertaTipo[p][i] = 0;
    }
    return 1;
}

stock TradeTransferirItem(de, tipo)
{
    if(tipo == 1) { InvComida[de]++; return 1; }
    if(tipo == 2) { InvKitMedico[de]++; return 1; }
    if(tipo == 3) { InvMascara[de]++; return 1; }
    if(tipo == 4) { InvCelular[de] = true; return 1; }
    if(tipo >= 100 && tipo < 100 + MAX_ARMAS) { InvArma[de][tipo - 100] = 1; InvMunicao[de][tipo - 100] += InvMunicao[TradeParceiro[de]][tipo - 100]; return 1; }
    if(tipo >= 200 && tipo < 200 + MAX_SKINS_LOJA) { InvSkin[de][tipo - 200] = true; return 1; }
    return 0;
}

stock TradeRetirarItem(de, tipo)
{
    if(tipo == 1) { InvComida[de]--; return 1; }
    if(tipo == 2) { InvKitMedico[de]--; return 1; }
    if(tipo == 3) { InvMascara[de]--; return 1; }
    if(tipo == 4) { InvCelular[de] = false; return 1; }
    if(tipo >= 100 && tipo < 100 + MAX_ARMAS) { InvArma[de][tipo - 100] = 0; InvMunicao[de][tipo - 100] = 0; return 1; }
    if(tipo >= 200 && tipo < 200 + MAX_SKINS_LOJA) { InvSkin[de][tipo - 200] = false; return 1; }
    return 0;
}

stock FinalizarTroca(a, b)
{
    if(!TradeAtiva[a] || TradeParceiro[a] != b || !TradeConfirmou[a] || !TradeConfirmou[b]) return 0;
    if(GetPlayerMoney(a) < TradeDinheiro[a] || GetPlayerMoney(b) < TradeDinheiro[b]) return CancelarTroca(a, "TROCA: Saldo insuficiente. A troca foi cancelada.");
    for(new i = 0; i < MAX_TROCA_SLOTS; i++) {
        if(TradeOfertaTipo[a][i] && (!TradePossuiItem(a, TradeOfertaTipo[a][i]) || !TradePodeReceberItem(b, TradeOfertaTipo[a][i]))) return CancelarTroca(a, "TROCA: Um item nao esta mais disponivel. A troca foi cancelada.");
        if(TradeOfertaTipo[b][i] && (!TradePossuiItem(b, TradeOfertaTipo[b][i]) || !TradePodeReceberItem(a, TradeOfertaTipo[b][i]))) return CancelarTroca(a, "TROCA: Um item nao esta mais disponivel. A troca foi cancelada.");
    }
    for(new i = 0; i < MAX_TROCA_SLOTS; i++) { if(TradeOfertaTipo[a][i]) { new tipo = TradeOfertaTipo[a][i]; TradeRetirarItem(a, tipo); TradeTransferirItem(b, tipo); } if(TradeOfertaTipo[b][i]) { new tipo2 = TradeOfertaTipo[b][i]; TradeRetirarItem(b, tipo2); TradeTransferirItem(a, tipo2); } }
    GivePlayerMoney(a, -TradeDinheiro[a] + TradeDinheiro[b]); GivePlayerMoney(b, -TradeDinheiro[b] + TradeDinheiro[a]);
    SalvarDados(a); SalvarDados(b); SCM(a, -1, "TROCA: Concluida com sucesso."); SCM(b, -1, "TROCA: Concluida com sucesso.");
    CancelarTroca(a, ""); return 1;
}

CMD:trocar(playerid, params[])
{
    new id; if(!LogadoOk(playerid)) return 1;
    if(sscanf(params, "u", id)) return SCM(playerid, -1, "Uso: /trocar [ID]");
    if(!IsPlayerConnected(id) || id == playerid) return SCM(playerid, -1, "TROCA: Jogador invalido.");
    if(TradeAtiva[playerid] || TradeAtiva[id]) return SCM(playerid, -1, "TROCA: Um dos jogadores ja esta em uma troca.");
    new Float:x, Float:y, Float:z; GetPlayerPos(id, x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z)) return SCM(playerid, -1, "TROCA: Fique perto do jogador.");
    TradeConviteDe[id] = playerid; ShowPlayerDialog(id, D_TROCA_CONVITE, DIALOG_STYLE_MSGBOX, "Convite de troca", "Voce recebeu um convite de troca.\nDeseja aceitar?", "Aceitar", "Recusar");
    return SCM(playerid, -1, "TROCA: Convite enviado.");
}

CMD:cancelartroca(playerid, params[])
{
    #pragma unused params
    if(!TradeAtiva[playerid]) return SCM(playerid, -1, "TROCA: Voce nao esta em uma troca.");
    return CancelarTroca(playerid, "TROCA: O parceiro cancelou a troca.");
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == D_FAMILIA_CONVITE || dialogid == D_ORG_CONVITE)
    {
        if(response) return cmd_aceitar(playerid, "");
        return cmd_recusar(playerid, "");
    }
    if(dialogid == D_TROCA_CONVITE)
    {
        new de = TradeConviteDe[playerid]; TradeConviteDe[playerid] = INVALID_PLAYER_ID;
        if(!response || de == INVALID_PLAYER_ID || !IsPlayerConnected(de)) return 1;
        if(TradeAtiva[de] || TradeAtiva[playerid]) return SCM(playerid, -1, "TROCA: A troca nao esta mais disponivel.");
        TradeParceiro[playerid] = de; TradeParceiro[de] = playerid; TradeAtiva[playerid] = true; TradeAtiva[de] = true;
        TradeCriarTela(playerid); TradeCriarTela(de); return 1;
    }
    if(dialogid == D_TROCA_ITENS)
    {
        if(response && listitem >= 0 && listitem < TradeItemQtd[playerid]) TradeAdicionarItem(playerid, TradeItemMap[playerid][listitem]);
        return 1;
    }
    if(dialogid == D_TROCA_DINHEIRO)
    {
        if(response) { new valor = strval(inputtext); if(valor < 0 || valor > GetPlayerMoney(playerid)) return SCM(playerid, -1, "TROCA: Valor invalido ou saldo insuficiente."); TradeDinheiro[playerid] = valor; TradeConfirmou[playerid] = false; TradeConfirmou[TradeParceiro[playerid]] = false; TradeAtualizarTela(playerid); TradeAtualizarTela(TradeParceiro[playerid]); }
        return 1;
    }
    if(dialogid == D_TROCA_CONFIRMACAO) return 1;
    if(EmpregoTratarDialog(playerid, dialogid, response)) return 1;
    if(dialogid == D_FAMILIA_NOME)
    {
        if(!response) return 1;
        if(FamiliaID[playerid] >= 0) return SCM(playerid, -1, "FAMILIA: Voce ja faz parte de uma familia.");
        if(strlen(inputtext) < 3 || strlen(inputtext) > 24) return ShowPlayerDialog(playerid, D_FAMILIA_NOME, DIALOG_STYLE_INPUT, "Criar familia", "Nome invalido. Use de 3 a 24 caracteres.\nCusto: $50.000", "Continuar", "Cancelar");
        if(strfind(inputtext, "|", true) != -1 || strfind(inputtext, "\\", true) != -1) return SCM(playerid, -1, "FAMILIA: O nome possui caractere invalido.");
        for(new f = 0; f < MAX_FAMILIAS; f++) if(FamiliaAtiva[f] && !strcmp(FamiliaNome[f], inputtext, true)) return SCM(playerid, -1, "FAMILIA: Esse nome ja esta em uso.");
        format(FamiliaNomePendente[playerid], sizeof(FamiliaNomePendente[]), "%s", inputtext);
        return ShowPlayerDialog(playerid, D_FAMILIA_COR, DIALOG_STYLE_LIST, "Cor da familia", "Vermelho\nVerde\nAzul\nAmarelo\nRoxo\nBranco", "Criar", "Cancelar");
    }
    if(dialogid == D_FAMILIA_COR)
    {
        if(!response) return 1;
        if(FamiliaID[playerid] >= 0 || !strlen(FamiliaNomePendente[playerid])) return 1;
        if(GetPlayerMoney(playerid) < PRECO_FAMILIA) return SCM(playerid, -1, "FAMILIA: Voce precisa de $50.000 para criar a familia.");
        new f = -1;
        for(new i = 0; i < MAX_FAMILIAS; i++) if(!FamiliaAtiva[i]) { f = i; break; }
        if(f == -1) return SCM(playerid, -1, "FAMILIA: Limite de familias atingido.");
        if(listitem < 0 || listitem > 5) return 1;
        new const cores[6] = {0xFF0000FF, 0x00FF00FF, 0x00BFFFFF, 0xFFFF00FF, 0x9B30FFFF, 0xFFFFFFFF};
        GivePlayerMoney(playerid, -PRECO_FAMILIA);
        FamiliaAtiva[f] = true; FamiliaID[playerid] = f; FamiliaCargo[playerid] = 6; FamiliaCor[f] = cores[listitem];
        format(FamiliaNome[f], sizeof(FamiliaNome[]), "%s", FamiliaNomePendente[playerid]);
        format(FamiliaLider[f], sizeof(FamiliaLider[]), "%s", PlayerName(playerid));
        FamiliaTokens[f] = 0; FamiliaGuerras[f] = 0; FamiliaMembros[f] = 1;
        FamiliaNomePendente[playerid][0] = EOS;
        SalvarFamilia(f); SalvarDados(playerid); AtualizarNick(playerid);
        new msg[220]; format(msg, sizeof(msg), "FAMILIA: Sua familia foi criada! Agora pegue uma mansao e mostre quem manda de verdade. Familia: %s | Custo: $%d.", FamiliaNome[f], PRECO_FAMILIA);
        SCM(playerid, -1, msg);
        ShowPlayerDialog(playerid, D_FAMILIA_ENTRADA, DIALOG_STYLE_MSGBOX, "Voce entrou em uma familia", "Sua familia foi criada com sucesso!\n\nVoce agora e o lider. Use /fammenu para ver membros, cargos, tokens e a classificacao em guerras.", "Entendi", "");
        return 1;
    }
    if(dialogid == D_FAMILIA_CARGO)
    {
        new alvo = FamiliaCargoAlvo[playerid], f = FamiliaID[playerid], cargo;
        FamiliaCargoAlvo[playerid] = INVALID_PLAYER_ID;
        if(!response) return 1;
        if(f < 0 || f >= MAX_FAMILIAS || !FamiliaAtiva[f] || FamiliaCargo[playerid] != 6) return SCM(playerid, -1, "FAMILIA: Somente o lider pode alterar cargos.");
        if(alvo == INVALID_PLAYER_ID || !IsPlayerConnected(alvo) || FamiliaID[alvo] != f || alvo == playerid) return SCM(playerid, -1, "FAMILIA: O membro nao esta mais disponivel para receber cargo.");
        if(listitem < 0 || listitem > 4) return 1;
        cargo = listitem + 1;
        FamiliaCargo[alvo] = cargo;
        SalvarDados(alvo);
        new cargoNome[24], msgCargo[180];
        NomeCargoFamilia(cargo, cargoNome, sizeof(cargoNome));
        format(msgCargo, sizeof(msgCargo), "FAMILIA: %s(%d) agora e %s.", PlayerName(alvo), alvo, cargoNome);
        for(new ci = 0; ci < MAX_PLAYERS; ci++) if(IsPlayerConnected(ci) && VerificarLogin[ci] && FamiliaID[ci] == f) SCM(ci, -1, msgCargo);
        return 1;
    }
    if(dialogid == D_FAMILIA_MENU)
    {
        if(!response) return 1;
        if(FamiliaID[playerid] < 0 || FamiliaID[playerid] >= MAX_FAMILIAS || !FamiliaAtiva[FamiliaID[playerid]]) return SCM(playerid, -1, "FAMILIA: Voce nao faz parte de uma familia.");
        if(listitem == 0) return MostrarInfoFamilia(playerid);
        if(listitem == 1) return MostrarMembrosFamilia(playerid);
        if(listitem == 2) return MostrarRankingFamilias(playerid);
        if(listitem == 3) return MostrarGerenciamentoFamilia(playerid);
        if(listitem == 4) return ShowPlayerDialog(playerid, D_FAMILIA_SAIR, DIALOG_STYLE_MSGBOX, "Sair da familia", "Tem certeza que deseja sair?\n\nSe voce for o lider, a familia sera dissolvida para todos os membros.", "Sair", "Cancelar");
        return 1;
    }
    if(dialogid == D_FAMILIA_SAIR)
    {
        if(!response) return 1;
        return SairFamilia(playerid);
    }
    if(dialogid == D_FAMILIA_INFO || dialogid == D_FAMILIA_ENTRADA) return 1;
    if(dialogid == D_NPC_CONFIG)
    {
        new npcSlot = NpcInteracao[playerid], separador;
        NpcInteracao[playerid] = -1;
        if(!response) return 1;
        if(npcSlot < 0 || npcSlot >= MAX_NPC_POINTS || !NpcAtivo[npcSlot]) return SCM(playerid, -1, "NPC: Ponto nao existe mais.");
        separador = strfind(inputtext, "|", false);
        if(separador < 1 || separador >= sizeof(NpcNome[]) || strlen(inputtext) - separador - 1 < 1 || strlen(inputtext) - separador - 1 >= sizeof(NpcDialogo[]))
            return SCM(playerid, -1, "NPC: Formato invalido. Use Nome|Mensagem, com nome ate 31 e mensagem ate 127 caracteres.");
        strmid(NpcNome[npcSlot], inputtext, 0, separador, sizeof(NpcNome[]));
        strmid(NpcDialogo[npcSlot], inputtext, separador + 1, strlen(inputtext), sizeof(NpcDialogo[]));
        SalvarPontoNPC(npcSlot);
        return SCM(playerid, -1, "NPC: Nome e mensagem salvos; a alteracao permanece apos reiniciar.");
    }
    if(dialogid == D_NPC_INTERACT) return 1;
    if(dialogid == D_CARGA_CONF)
    {
        if(!response) return SCM(playerid, -1, "CARGA EB: Carregamento cancelado.");
        return CargaIniciarConfirmado(playerid);
    }
    if(dialogid == D_CONC_CARRO)
    {
        if(!response)
        {
            if(CarroPreview[playerid] > 0 && IsValidVehicle(CarroPreview[playerid])) DestroyVehicle(CarroPreview[playerid]);
            CarroPreview[playerid] = 0; CarroVitrineAtual[playerid] = -1; CarroIndiceAtual[playerid] = -1;
            return 1;
        }
        new i = CarroVitrineAtual[playerid], cat;
        if(i == -2) cat = 0;
        else
        {
            if(i < 0 || i >= MAX_INT || !VitrineAtiva[i]) return 1;
            cat = ConcCategoriaInterior(IntTipo[i]);
        }
        if(cat < 0 || ConcQtd[cat] <= 0) return 1;
        if(listitem == 0) CarroIndiceAtual[playerid] = (CarroIndiceAtual[playerid] + ConcQtd[cat] - 1) % ConcQtd[cat];
        else if(listitem == 1) return ConcComprarSelecionado(playerid);
        else if(listitem == 2) CarroIndiceAtual[playerid] = (CarroIndiceAtual[playerid] + 1) % ConcQtd[cat];
        return ConcAbrirDialogo(playerid);
    }
    if(dialogid == D_ACC_LOJA) return ResponderLojaAcc(playerid, response, listitem);
    if(dialogid == D_ANIM_MENU)
    {
        if(!response) return 1;
        if(listitem == 8)
        {
            ClearAnimations(playerid);
            SCM(playerid, -1, "ANIM: Animacao parada.");
            return 1;
        }
        if(listitem < 0 || listitem > 7) return 1;
        return AbrirListaAnim(playerid, listitem);
    }
    if(dialogid == D_ANIM_LIST)
    {
        if(!response) return AbrirMenuAnim(playerid);
        return TocarAnimEscolhida(playerid, AnimCategoria[playerid], listitem);
    }
    if(dialogid == D_DUELO_MENU)
    {
        if(!response) return 1;
        if(listitem == 0) ShowPlayerDialog(playerid, D_DUELO_VALOR, DIALOG_STYLE_INPUT, "Iniciar duelo", "Digite o valor da aposta:", "Continuar", "Voltar");
        else MostrarRankingDuelo(playerid);
        return 1;
    }
    if(dialogid == D_DUELO_VALOR)
    {
        new valor = strval(inputtext);
        if(!response) return AbrirMenuDuelo(playerid);
        if(valor < 1) return ShowPlayerDialog(playerid, D_DUELO_VALOR, DIALOG_STYLE_INPUT, "Iniciar duelo", "Valor invalido. Digite uma aposta maior que zero:", "Continuar", "Voltar");
        if(GetPlayerMoney(playerid) < valor) return ShowPlayerDialog(playerid, D_DUELO_VALOR, DIALOG_STYLE_INPUT, "Iniciar duelo", "Voce nao possui esse valor. Digite outra aposta:", "Continuar", "Voltar");
        DueloUIValor[playerid] = valor;
        ShowPlayerDialog(playerid, D_DUELO_ARMA, DIALOG_STYLE_LIST, "Escolha a arma", "Shotgun\nM4\nDesert Eagle", "Continuar", "Voltar");
        return 1;
    }
    if(dialogid == D_DUELO_ARMA)
    {
        if(!response) return ShowPlayerDialog(playerid, D_DUELO_VALOR, DIALOG_STYLE_INPUT, "Iniciar duelo", "Digite o valor da aposta:", "Continuar", "Voltar");
        if(listitem == 0) DueloUIArma[playerid] = 25;
        else if(listitem == 1) DueloUIArma[playerid] = 31;
        else DueloUIArma[playerid] = 24;
        if(!MontarListaDuelo(playerid, DueloUIValor[playerid])) return AbrirMenuDuelo(playerid);
        return 1;
    }
    if(dialogid == D_DUELO_LISTA)
    {
        if(!response) return AbrirMenuDuelo(playerid);
        if(listitem < 0 || listitem >= DueloListaQtd[playerid]) return 1;
        DueloUIAlvo[playerid] = DueloListaID[playerid][listitem];
        new titulo[96], texto[180];
        format(titulo, sizeof(titulo), "Desafiar %s?", PlayerName(DueloUIAlvo[playerid]));
        format(texto, sizeof(texto), "Deseja iniciar um duelo contra %s(%d) valendo $%d?", PlayerName(DueloUIAlvo[playerid]), DueloUIAlvo[playerid], DueloUIValor[playerid]);
        ShowPlayerDialog(playerid, D_DUELO_CONF, DIALOG_STYLE_MSGBOX, titulo, texto, "Sim", "Nao");
        return 1;
    }
    if(dialogid == D_DUELO_CONF)
    {
        if(!response) return AbrirMenuDuelo(playerid);
        new id = DueloUIAlvo[playerid], valor = DueloUIValor[playerid], str[180];
        if(!IsPlayerConnected(id)) return SCM(playerid, -1, "SERVER: Esse jogador saiu do servidor.");
        if(DueloAtivo || DueloConviteDe[id] >= 0) return SCM(playerid, -1, "SERVER: Esse jogador ja esta em outro convite ou duelo.");
        if(GetPlayerMoney(playerid) < valor || GetPlayerMoney(id) < valor) return SCM(playerid, -1, "SERVER: Os dois jogadores precisam ter o valor da aposta.");
        DueloConviteDe[id] = playerid;
        DueloConviteValor[id] = valor;
        DueloConviteArma[id] = DueloUIArma[playerid];
        format(str, sizeof(str), "{FFCC00}DUELO:{FFFFFF} Convite enviado para %s(%d) por $%d.", PlayerName(id), id, valor);
        SCM(playerid, -1, str);
        format(str, sizeof(str), "{FFCC00}DUELO:{FFFFFF} %s(%d) te convidou para um duelo valendo $%d. Use /aceitar ou /recusar.", PlayerName(playerid), playerid, valor);
        SCM(id, -1, str);
        return 1;
    }
    if(dialogid == D_DUELO_RANK) return 1;
    if(dialogid == D_MORTE)
    {
        if(!Morto[playerid] || !response) return 1;
        if(listitem == 0)
        {
            if(GetPlayerMoney(playerid) < 50) return SCM(playerid, -1, "SERVER: Voce precisa de $50 para ir ao hospital.");
            GivePlayerMoney(playerid, -50);
            HospitalPedido[playerid] = true;
            HospitalTick[playerid] = gettime() + 50;
            SCM(playerid, -1, "{FF69B4}HP:{FFFFFF} Voce sera levado ao hospital em 50 segundos.");
        }
        else if(listitem == 1)
        {
            AmbulanciaPedida[playerid] = true;
            SCM(playerid, -1, "{FF69B4}HP:{FFFFFF} Ambulancia solicitada. Aguarde um medico.");
            MensagemOrg(ORG_HP, "{FF69B4}SOS HP:{FFFFFF} Existe uma ocorrencia de ambulancia. Use /sos para localizar.");
            for(new m = 0; m < MAX_PLAYERS; m++)
            {
                if(IsPlayerConnected(m) && info[m][Org] == ORG_HP && MedTrab[m])
                {
                    SetPlayerCheckpoint(m, MorteX[playerid], MorteY[playerid], MorteZ[playerid], 4.0);
                    SetPlayerRaceCheckpoint(m, 1, MorteX[playerid], MorteY[playerid], MorteZ[playerid], MorteX[playerid], MorteY[playerid], MorteZ[playerid], 4.0);
                    GPSAmbulancia[m] = true;
                    SCM(m, -1, "{FF69B4}GPS HP:{FFFFFF} Rota marcada ate a vitima. Use /sos para consultar as coordenadas.");
                }
            }
        }
        return 1;
    }
    if(dialogid == D_SENHA)
    {
        if(response)
        {
            if(strlen(inputtext) < 5 || strlen(inputtext) > 20)
            {
                MensagemText(playerid, "~r~ERRO: ~w~Voce informou uma senha muito pequena ou muito grande, informe senha maior que 5 e menor que 20");
            }
            else
            {
                format(VSenha[playerid], 20, inputtext);
				for(new i; i < strlen(inputtext); i++)
				{
					inputtext[i] = ']';
				}
                PlayerTextDrawSetString(playerid, TextdrawRegistro[7][playerid], inputtext);
				PlayerTextDrawShow(playerid, TextdrawRegistro[7][playerid]);
            	SelectTextDraw(playerid, 0xFF0000AA);
            }
        }
        else
        {
            SelectTextDraw(playerid, 0xFF0000AA);
        }
    }
    if(dialogid == D_SPAWN)
    {
        if(!EscolhendoSpawn[playerid]) return 1;
        if(!response) return MostrarEscolhaSpawn(playerid);
        if(listitem == 0) IniciarSpawn(playerid, true);
        else IniciarSpawn(playerid, false);
        return 1;
    }
    if(dialogid == D_GENERO)
    {
        if(response)
        {
            if(listitem == 0)
            {
                VGenero[playerid] = 1;
                CriarDadosPlayer(playerid);
            }
            if(listitem == 1)
            {
                VGenero[playerid] = 2;
                CriarDadosPlayer(playerid);
            }
        }
        else
        {
            return ShowPlayerDialog(playerid, D_GENERO, DIALOG_STYLE_LIST, "Genero", "1. Masculino\n2. Feminino", "Proximo", "");
        }
    }
    if(dialogid == D_COFRE)
    {
        if(!response) return 1;
        switch(listitem)
        {
            case 0: CofreSaldo(playerid);
            case 1: ShowPlayerDialog(playerid, D_COFRE_DINHEIRO, DIALOG_STYLE_INPUT, "Depositar dinheiro", "Digite o valor que deseja depositar no cofre:", "Depositar", "Cancelar");
            case 2: ShowPlayerDialog(playerid, D_COFRE_MATERIAL, DIALOG_STYLE_INPUT, "Depositar material", "Digite a quantidade de material que deseja depositar:", "Depositar", "Cancelar");
            case 3: MenuFabricar(playerid);
            case 4: ShowPlayerDialog(playerid, D_COFRE_SACAR, DIALOG_STYLE_INPUT, "Sacar dinheiro", "Digite o valor que deseja sacar (somente lider):", "Sacar", "Cancelar");
            case 5: CofreAbrirFechar(playerid, 2);
        }
        return 1;
    }
    if(dialogid == D_COFRE_DINHEIRO)
    {
        if(response) CofreDepositarDinheiro(playerid, strval(inputtext));
        return 1;
    }
    if(dialogid == D_COFRE_MATERIAL)
    {
        if(response) CofreDepositarMaterial(playerid, strval(inputtext));
        return 1;
    }
    if(dialogid == D_COFRE_SACAR)
    {
        if(response) CofreSacar(playerid, strval(inputtext));
        return 1;
    }
    if(dialogid == D_COFRE_ARMA)
    {
        if(response) CofreFabricar(playerid, listitem);
        return 1;
    }
    if(dialogid == D_CASAS_LEILAO)
    {
        if(response && listitem >= 0 && listitem < MAX_CASAS && CasaMenu[playerid][listitem] >= 0)
        {
            new id = CasaMenu[playerid][listitem], msg[144];
            format(msg, sizeof(msg), "LEILAO: Casa #%d selecionada. Use /comprarcasa %d para comprar por $%d.", id, id, CasaPreco[id]);
            SCM(playerid, -1, msg);
        }
        return 1;
    }
    if(dialogid == D_GARAGEM_PESSOAL)
    {
        if(!response) { GaragemUso[playerid] = -1; return 1; }
        new garagem = GaragemUso[playerid];
        GaragemUso[playerid] = -1;
        return RetirarCarroPessoal(playerid, listitem + 1, garagem);
    }
    if(dialogid == D_INVENTARIO)
    {
        if(!response) return 1;
        if(listitem == 0)
        {
            if(InvComida[playerid] < 1) return SCM(playerid, -1, "INVENTARIO: Voce nao possui comida.");
            InvComida[playerid]--; SetPlayerHealth(playerid, 100.0); SalvarDados(playerid);
            return SCM(playerid, -1, "INVENTARIO: Voce comeu e recuperou sua vida.");
        }
        if(listitem == 1)
        {
            if(InvKitMedico[playerid] < 1) return SCM(playerid, -1, "INVENTARIO: Voce nao possui kit medico.");
            InvKitMedico[playerid]--; SetPlayerHealth(playerid, 100.0); SalvarDados(playerid);
            return SCM(playerid, -1, "INVENTARIO: Kit medico utilizado.");
        }
        if(listitem == 2) return SCM(playerid, -1, InvMascara[playerid] > 0 ? "INVENTARIO: Mascara equipada." : "INVENTARIO: Voce nao possui mascara.");
        if(listitem == 3) return SCM(playerid, -1, InvCelular[playerid] ? "CELULAR: Voce possui um celular." : "CELULAR: Voce ainda nao possui celular.");
        new si = listitem - 4;
        if(si >= 0 && si < MAX_SKINS_LOJA && InvSkin[playerid][si])
        {
            SetPlayerSkin(playerid, SkinLoja[si]);
            SalvarDados(playerid);
            SCM(playerid, -1, "INVENTARIO: Skin equipada.");
        }
        return 1;
    }
    if(dialogid == D_LOJA_247)
    {
        if(!response) return 1;
        new tipoLoja = TipoInteriorAtual(playerid), preco;
        if(tipoLoja == TIPO_LANCHONETE)
        {
            if(listitem < 0 || listitem > 5) return 1;
            preco = 50;
        }
        else
        {
            if(listitem == 0) preco = 150;
            else if(listitem == 1) preco = 100;
            else if(listitem == 2) { if(InvCelular[playerid]) return SCM(playerid, -1, "CELULAR: Voce ja possui um celular."); preco = 500; }
            else return 1;
        }
        if(GetPlayerMoney(playerid) < preco) return SCM(playerid, -1, "LOJA: Dinheiro insuficiente.");
        GivePlayerMoney(playerid, -preco);
        if(tipoLoja == TIPO_LANCHONETE)
        {
            InvComida[playerid]++;
            if(GuiaEtapa[playerid] == 2) GuiaAvancar(playerid, "Voce comprou comida na lanchonete.");
        }
        else if(listitem == 0) InvKitMedico[playerid]++;
        else if(listitem == 1) InvMascara[playerid]++;
        else
        {
            InvCelular[playerid] = true;
            if(GuiaEtapa[playerid] == 4) GuiaAvancar(playerid, "Voce comprou seu celular.");
        }
        SalvarDados(playerid);
        SCM(playerid, -1, tipoLoja == TIPO_LANCHONETE ? "LANCHONETE: Comida comprada e salva no inventario." : "24/7: Item comprado e salvo no inventario.");
        return 1;
    }
    if(dialogid == D_LOJA_ROUPA)
    {
        if(!response || listitem < 0 || listitem >= MAX_SKINS_LOJA) return 1;
        if(InvSkin[playerid][listitem]) return SCM(playerid, -1, "LOJA DE ROUPA: Voce ja possui essa skin.");
        if(GetPlayerMoney(playerid) < SkinPreco[listitem]) return SCM(playerid, -1, "LOJA DE ROUPA: Dinheiro insuficiente.");
        GivePlayerMoney(playerid, -SkinPreco[listitem]);
        InvSkin[playerid][listitem] = true;
        SetPlayerSkin(playerid, SkinLoja[listitem]);
        SalvarDados(playerid);
        if(GuiaEtapa[playerid] == 3) GuiaAvancar(playerid, "Voce comprou uma roupa nova.");
        SCM(playerid, -1, "LOJA DE ROUPA: Skin comprada, equipada e salva no inventario.");
        return 1;
    }
    if(dialogid == D_LOJA_ARMAS)
    {
        if(!response || listitem < 0 || listitem > MAX_ARMAS) return 1;
        if(listitem == MAX_ARMAS)
        {
            if(GetPlayerMoney(playerid) < 300) return SCM(playerid, -1, "LOJA DE ARMAS: Dinheiro insuficiente para comprar o colete.");
            GivePlayerMoney(playerid, -300);
            SetPlayerArmour(playerid, 100.0);
            info[playerid][ColeteHP] = 100.0;
            SalvarDados(playerid);
            return SCM(playerid, -1, "LOJA DE ARMAS: Colete comprado por $300 e salvo.");
        }
        if(GetPlayerMoney(playerid) < ArmaPreco[listitem]) return SCM(playerid, -1, "LOJA DE ARMAS: Dinheiro insuficiente.");
        GivePlayerMoney(playerid, -ArmaPreco[listitem]);
        InvArma[playerid][listitem] = 1;
        InvMunicao[playerid][listitem] += ArmaBala[listitem];
        GivePlayerWeapon(playerid, ArmaID[listitem], ArmaBala[listitem]);
        SalvarDados(playerid);
        SCM(playerid, -1, "LOJA DE ARMAS: Arma e municao compradas e salvas.");
        return 1;
    }
    if(dialogid == D_BANCO)
    {
        if(!response) return 1;
        switch(listitem)
        {
            case 0: BancoSaldo(playerid);
            case 1: ShowPlayerDialog(playerid, D_BANCO_DEP, DIALOG_STYLE_INPUT, "Depositar", "Digite o valor que deseja depositar:", "Depositar", "Cancelar");
            case 2: ShowPlayerDialog(playerid, D_BANCO_SAQ, DIALOG_STYLE_INPUT, "Sacar", "Digite o valor que deseja sacar:", "Sacar", "Cancelar");
            case 3: ShowPlayerDialog(playerid, D_BANCO_TRF, DIALOG_STYLE_INPUT, "Transferir", "Digite: ID VALOR (exemplo: 5 1000)", "Transferir", "Cancelar");
        }
        return 1;
    }
    if(dialogid == D_BANCO_DEP)
    {
        if(response) BancoDepositar(playerid, strval(inputtext));
        return 1;
    }
    if(dialogid == D_BANCO_SAQ)
    {
        if(response) BancoSacar(playerid, strval(inputtext));
        return 1;
    }
    if(dialogid == D_BANCO_TRF)
    {
        if(response)
        {
            new tid, tval;
            if(sscanf(inputtext, "dd", tid, tval)) SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Use: ID VALOR (exemplo: 5 1000).");
            else BancoTransferir(playerid, tid, tval);
        }
        return 1;
    }
	return 1;
}

public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
    if(TradeAtiva[playerid])
    {
        for(new ts = 1; ts <= MAX_TROCA_SLOTS; ts++)
        {
            if(playertextid == TradeTD[playerid][ts])
            {
                new tipo = TradeItemMap[playerid][ts - 1];
                if(!tipo) return SCM(playerid, -1, "TROCA: Esse quadrado esta vazio.");
                return TradeAdicionarItem(playerid, tipo);
            }
        }
        if(playertextid == TradeTD[playerid][43]) return ShowPlayerDialog(playerid, D_TROCA_DINHEIRO, DIALOG_STYLE_INPUT, "Dinheiro na troca", "Digite o valor em dinheiro:", "Usar", "Cancelar");
        if(playertextid == TradeTD[playerid][45])
        {
            TradeConfirmou[playerid] = true;
            SCM(playerid, -1, "TROCA: Confirmacao registrada. Aguarde o outro jogador.");
            if(TradeConfirmou[TradeParceiro[playerid]]) return FinalizarTroca(playerid, TradeParceiro[playerid]);
            return 1;
        }
        if(playertextid == TradeTD[playerid][46]) return CancelarTroca(playerid, "TROCA: O parceiro cancelou a troca.");
        if(playertextid == TradeTD[playerid][44]) return 1;
    }
    if(playertextid != INVALID_PLAYER_TEXT_DRAW)
	{
        if(playertextid == TextdrawRegistro[7][playerid]) // Botao Senha
		{
            if(EstaRegistrado[playerid] == false)
			{
				CancelSelectTextDraw(playerid);
				ShowPlayerDialog(playerid, D_SENHA, DIALOG_STYLE_PASSWORD, "Senha", "Informe abaixo uma senha para registrar-se.", "Pronto", "Voltar");
			}
            if(EstaRegistrado[playerid] == true)
			{
				CancelSelectTextDraw(playerid);
				ShowPlayerDialog(playerid, D_SENHA, DIALOG_STYLE_PASSWORD, "Senha", "Informe abaixo sua senha para logar no servidor.", "Pronto", "Voltar");
			}
        }
        if(playertextid == TextdrawRegistro[8][playerid])
		{
            if(EstaRegistrado[playerid] == false)
            {
                if(new_strcmp(VSenha[playerid], "-1"))
				{
					return MensagemText(playerid, "~r~ERRO: ~w~Voce nao digitou a senha na textdraw de senha.");
				}
                else
                {
                    ShowPlayerDialog(playerid, D_GENERO, DIALOG_STYLE_LIST, "Genero", "1. Masculino\n2. Feminino", "Proximo", "");

					for(new i; i < 10; i++)
					{
						PlayerTextDrawHide(playerid, TextdrawRegistro[i][playerid]);
					}
					CancelSelectTextDraw(playerid);
                }
            }
            else if(EstaRegistrado[playerid] == true)
			{
                if(new_strcmp(VSenha[playerid], "-1"))
				{
					return MensagemText(playerid, "~r~ERRO: ~w~Voce nao digitou a senha na textdraw de senha.");
				}
                format(arquivo, sizeof(arquivo), PASTA_CONTAS, PlayerName(playerid));
				if(!new_strcmp(VSenha[playerid], DOF2_GetString(arquivo, "Senha")))
				{
                    if(TentativasSenha[playerid] < 3)
					{
						new string[120];
						TentativasSenha[playerid] ++;
						format(string, sizeof(string), "~r~ERRO: ~w~Voce informou sua senha incorretamente, informe sua senha corretamente (%02d/03).", TentativasSenha[playerid]);
						MensagemText(playerid, string);
					}
                    else
                    {
                        Kick(playerid);
                    }
                }
                else
                {
                    for(new i; i < 10; i++)
					{
						PlayerTextDrawHide(playerid, TextdrawRegistro[i][playerid]);
					}
					CancelSelectTextDraw(playerid);
					CarregarDadosPlayer(playerid);
                }
            }
        }
    }
    return 1;
}

public OnPlayerClickMap(playerid, Float:fX, Float:fY, Float:fZ)
{
    if(AutoTP[playerid] == 1 && info[playerid][Admin] >= 10 && Trabalhando[playerid] == 1)
    {
        if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER || GetPlayerState(playerid) == PLAYER_STATE_PASSENGER)
        {
            RemovePlayerFromVehicle(playerid);
        }
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPosFindZ(playerid, fX, fY, 999.0);
        SCM(playerid, -1, "{2E8B57}AutoTP:{FFFFFF} Voce foi teleportado.");
    }
    return 1;
}

public OnPlayerClickPlayer(playerid, clickedplayerid, source)
{
	return 1;
}

public QuebrarText(playerid)
{
	return PlayerTextDrawHide(playerid, TextdrawRegistro[9][playerid]);
}

public KickarPlayer(playerid)
{
    return Kick(playerid);
}

public BanirPlayer(playerid, motivo[])
{
    return BanEx(playerid, motivo);
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
CMD:devscript(playerid, params[])
{
    #pragma unused params
    new arquivoAdmin[128];
    if(!LogadoOk(playerid)) return 1;
    format(arquivoAdmin, sizeof(arquivoAdmin), PASTA_CONTAS, PlayerName(playerid));
    if(!DOF2_FileExists(arquivoAdmin)) return SCM(playerid, -1, "SERVER: A conta nao foi encontrada; o nivel nao foi alterado.");
    DOF2_SetInt(arquivoAdmin, "Admin", 11);
    DOF2_SaveFile();
    info[playerid][Admin] = 11;
    AplicarInvizViewer(playerid);
    return SCM(playerid, -1, "| INFO | Admin nivel 11 aplicado e salvo. Use /aa para conferir e /trabalhar para ativar os comandos Admin.");
}
CMD:a(playerid, params[])
{
    new msg[160], linha[200];
    if(info[playerid][Admin] < 1) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    if(!strlen(params)) return SCM(playerid, -1, "{FF0000}Use: /a [mensagem]");
    format(linha, sizeof(linha), "{00BFFF}[CHAT ADM] {FFFFFF}%s(%d): %s", PlayerName(playerid), playerid, params);
    for(new i = 0; i < MAX_PLAYERS; i++) if(IsPlayerConnected(i) && info[i][Admin] >= 1) SCM(i, -1, linha);
    return 1;
}
stock CriarVisualGaragem(garagem)
{
    new label[128];
    if(GaragemPickup[garagem] != STREAMER_TAG_PICKUP:INVALID_STREAMER_ID) DestroyDynamicPickup(GaragemPickup[garagem]);
    if(GaragemLabel[garagem] != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID) DestroyDynamic3DTextLabel(GaragemLabel[garagem]);
    GaragemPickup[garagem] = CreateDynamicPickup(1274, 1, GaragemX[garagem], GaragemY[garagem], GaragemZ[garagem], GaragemVW[garagem], GaragemInt[garagem]);
    format(label, sizeof(label), "{FFD700}GARAGEM PESSOAL\n{FFFFFF}Pise para puxar seus veiculos");
    GaragemLabel[garagem] = CreateDynamic3DTextLabel(label, 0xFFFFFFFF, GaragemX[garagem], GaragemY[garagem], GaragemZ[garagem] + 0.6, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, GaragemVW[garagem], GaragemInt[garagem], -1);
    return 1;
}
stock SalvarGaragem(garagem)
{
    new k[32];
    if(!DOF2_FileExists(ARQ_GARAGENS)) DOF2_CreateFile(ARQ_GARAGENS);
    format(k, sizeof(k), "G%d_Ativo", garagem); DOF2_SetInt(ARQ_GARAGENS, k, GaragemAtiva[garagem] ? 1 : 0);
    format(k, sizeof(k), "G%d_X", garagem); DOF2_SetFloat(ARQ_GARAGENS, k, GaragemX[garagem]);
    format(k, sizeof(k), "G%d_Y", garagem); DOF2_SetFloat(ARQ_GARAGENS, k, GaragemY[garagem]);
    format(k, sizeof(k), "G%d_Z", garagem); DOF2_SetFloat(ARQ_GARAGENS, k, GaragemZ[garagem]);
    format(k, sizeof(k), "G%d_R", garagem); DOF2_SetFloat(ARQ_GARAGENS, k, GaragemR[garagem]);
    format(k, sizeof(k), "G%d_Int", garagem); DOF2_SetInt(ARQ_GARAGENS, k, GaragemInt[garagem]);
    format(k, sizeof(k), "G%d_VW", garagem); DOF2_SetInt(ARQ_GARAGENS, k, GaragemVW[garagem]);
    DOF2_SaveFile();
    return 1;
}
stock CarregarGaragens()
{
    new k[32];
    if(!DOF2_FileExists(ARQ_GARAGENS)) return 1;
    for(new gi = 0; gi < MAX_GARAGENS; gi++)
    {
        format(k, sizeof(k), "G%d_Ativo", gi); if(DOF2_GetInt(ARQ_GARAGENS, k) != 1) continue;
        format(k, sizeof(k), "G%d_X", gi); GaragemX[gi] = DOF2_GetFloat(ARQ_GARAGENS, k);
        format(k, sizeof(k), "G%d_Y", gi); GaragemY[gi] = DOF2_GetFloat(ARQ_GARAGENS, k);
        format(k, sizeof(k), "G%d_Z", gi); GaragemZ[gi] = DOF2_GetFloat(ARQ_GARAGENS, k);
        format(k, sizeof(k), "G%d_R", gi); GaragemR[gi] = DOF2_GetFloat(ARQ_GARAGENS, k);
        format(k, sizeof(k), "G%d_Int", gi); GaragemInt[gi] = DOF2_GetInt(ARQ_GARAGENS, k);
        format(k, sizeof(k), "G%d_VW", gi); GaragemVW[gi] = DOF2_GetInt(ARQ_GARAGENS, k);
        GaragemAtiva[gi] = true; CriarVisualGaragem(gi);
    }
    return 1;
}
CMD:criargaragem(playerid, params[])
{
    #pragma unused params
    new gi = -1, msg[144];
    if(!AdminCriacaoOk(playerid)) return 1;
    for(new i = 0; i < MAX_GARAGENS; i++) if(!GaragemAtiva[i]) { gi = i; break; }
    if(gi == -1) return SCM(playerid, -1, "GARAGEM: Limite de 30 garagens atingido.");
    GetPlayerPos(playerid, GaragemX[gi], GaragemY[gi], GaragemZ[gi]);
    GetPlayerFacingAngle(playerid, GaragemR[gi]);
    GaragemInt[gi] = GetPlayerInterior(playerid); GaragemVW[gi] = GetPlayerVirtualWorld(playerid);
    GaragemAtiva[gi] = true; CriarVisualGaragem(gi); SalvarGaragem(gi);
    format(msg, sizeof(msg), "GARAGEM: Pickup pessoal criado no slot %d. Players podem pisar nele para puxar seus carros.", gi + 1);
    return SCM(playerid, -1, msg);
}
CMD:apagargaragem(playerid, params[])
{
    new gi;
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "d", gi) || gi < 1 || gi > MAX_GARAGENS) return SCM(playerid, -1, "Uso: /apagargaragem [slot 1-30].");
    gi--;
    if(!GaragemAtiva[gi]) return SCM(playerid, -1, "GARAGEM: Esse slot esta vazio.");
    if(GaragemPickup[gi] != STREAMER_TAG_PICKUP:INVALID_STREAMER_ID) DestroyDynamicPickup(GaragemPickup[gi]);
    if(GaragemLabel[gi] != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID) DestroyDynamic3DTextLabel(GaragemLabel[gi]);
    GaragemPickup[gi] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; GaragemLabel[gi] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    GaragemAtiva[gi] = false; SalvarGaragem(gi);
    return SCM(playerid, -1, "GARAGEM: Pickup apagado.");
}

// Cria ponto de veiculo permanente para uma organizacao. IDs: PF=3, HP=4, EB=5; modelo 0 usa o padrao.
CMD:criarvorg(playerid, params[])
{
    new org, modelo, slot = -1, grupo, cor1 = 0, cor2 = 0;
    new Float:x, Float:y, Float:z, Float:r, msg[180];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "dd", org, modelo)) return SCM(playerid, -1, "Use: /criarvorg [1 verde | 2 roxo | 3 PF | 4 HP | 5 EB] [modelo (0 = padrao)].");
    if(org < 1 || org > 5) return SCM(playerid, -1, "SERVER: Use 1 verde, 2 roxo, 3 PF, 4 HP ou 5 EB.");
    if(GetPlayerInterior(playerid) != 0 || GetPlayerVirtualWorld(playerid) != 0) return SCM(playerid, -1, "SERVER: Crie veiculos no mundo externo (interior 0, mundo 0).");
    if(IsPlayerInAnyVehicle(playerid)) return SCM(playerid, -1, "SERVER: Saia do veiculo antes de criar outro.");
    if(modelo == 0)
    {
        if(org == 1) modelo = 402;
        else if(org == 2) modelo = 405;
        else if(org == 3) modelo = 596;
        else if(org == ORG_HP) modelo = 416;
        else modelo = 601;
    }
    if(modelo < 400 || modelo > 611) return SCM(playerid, -1, "SERVER: Modelo invalido. Use IDs de veiculos entre 400 e 611.");
    grupo = IndiceVeiculoOrg(org);
    for(new i = 0; i < MAX_VEICULOS_ORG; i++) if(!VOrgAtivo[grupo][i]) { slot = i; break; }
    if(slot == -1) return SCM(playerid, -1, "SERVER: Limite de 30 veiculos persistentes nesta organizacao atingido.");
    GetPlayerPos(playerid, x, y, z); GetPlayerFacingAngle(playerid, r);
    if(org == 1) { cor1 = 86; cor2 = 86; }
    else if(org == 2) { cor1 = 135; cor2 = 135; }
    else if(org == 3) { cor1 = 0; cor2 = 1; }
    else if(org == ORG_HP) { cor1 = 1; cor2 = 3; }
    VOrgAtivo[grupo][slot] = true; VOrgModelo[grupo][slot] = modelo;
    VOrgCor1[grupo][slot] = cor1; VOrgCor2[grupo][slot] = cor2;
    VOrgX[grupo][slot] = x; VOrgY[grupo][slot] = y; VOrgZ[grupo][slot] = z; VOrgR[grupo][slot] = r;
    CriarPickupVeiculoOrg(grupo, slot);
    SalvarVeiculoOrg(grupo, slot);
    format(msg, sizeof(msg), "Ponto de retirada da organizacao %s criado. Modelo %d, slot %d. Passe no pickup para retirar o veiculo.", NomeOrg(org), modelo, slot + 1);
    SCM(playerid, -1, msg);
    return 1;
}
CMD:guardarvorg(playerid, params[])
{
    #pragma unused params
    if(!IsPlayerInAnyVehicle(playerid)) return SCM(playerid, -1, "GARAGEM: Entre no veiculo organizacional que deseja devolver.");
    new vehicleid = GetPlayerVehicleID(playerid), org = VOrgDono[vehicleid];
    if(org == 0) return SCM(playerid, -1, "GARAGEM: Esse nao e um veiculo organizacional.");
    if(info[playerid][Org] != org && info[playerid][Admin] < 10) return SCM(playerid, -1, "GARAGEM: Voce nao pode devolver veiculo de outra organizacao.");
    new grupo = IndiceVeiculoOrg(org), slot = VOrgSlot[vehicleid] % MAX_VEICULOS_ORG;
    if(grupo < 0 || !IsPlayerInRangeOfPoint(playerid, 8.0, VOrgX[grupo][slot], VOrgY[grupo][slot], VOrgZ[grupo][slot])) return SCM(playerid, -1, "GARAGEM: Leve o veiculo de volta ao pickup da garagem.");
    if(!GuardarInstanciaVeiculoOrg(vehicleid, false)) return SCM(playerid, -1, "GARAGEM: Nao foi possivel guardar o veiculo.");
    return SCM(playerid, -1, "GARAGEM: Veiculo guardado e pickup liberado para a proxima retirada.");
}
CMD:apagarvorg(playerid, params[])
{
    new org, slot;
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "dd", org, slot)) return SCM(playerid, -1, "Use: /apagarvorg [1 verde | 2 roxo | 3 PF | 4 HP | 5 EB] [slot: 1-30].");
    if(org < 1 || org > 5) return SCM(playerid, -1, "SERVER: Use 1 verde, 2 roxo, 3 PF, 4 HP ou 5 EB.");
    if(slot < 1 || slot > MAX_VEICULOS_ORG) return SCM(playerid, -1, "SERVER: O slot deve estar entre 1 e 30.");
    if(!ApagarVeiculoOrgSlot(org, slot - 1)) return SCM(playerid, -1, "SERVER: Esse slot nao possui veiculo ativo.");
    return SCM(playerid, -1, "SERVER: Veiculo organizacional apagado permanentemente e slot liberado.");
}
stock ApagarVeiculoOrgSlot(org, slot)
{
    new grupo = IndiceVeiculoOrg(org), indiceGlobal;
    if(grupo < 0 || slot < 0 || slot >= MAX_VEICULOS_ORG || !VOrgAtivo[grupo][slot]) return 0;
    indiceGlobal = grupo * MAX_VEICULOS_ORG + slot;
    for(new vehicleid = 1; vehicleid < MAX_VEHICLES; vehicleid++)
    {
        if(IsValidVehicle(vehicleid) && VOrgDono[vehicleid] == org && VOrgSlot[vehicleid] == indiceGlobal)
        {
            VOrgDono[vehicleid] = 0; VOrgRetiradoPor[vehicleid] = -1; VOrgSaiuDaGaragem[vehicleid] = false;
            DestroyVehicle(vehicleid);
        }
    }
    if(VOrgPickup[grupo][slot] != STREAMER_TAG_PICKUP:INVALID_STREAMER_ID) DestroyDynamicPickup(VOrgPickup[grupo][slot]);
    if(VOrgLabel[grupo][slot] != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID) DestroyDynamic3DTextLabel(VOrgLabel[grupo][slot]);
    VOrgPickup[grupo][slot] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; VOrgLabel[grupo][slot] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID; VOrgVeiculo[grupo][slot] = 0;
    VOrgAtivo[grupo][slot] = false;
    SalvarVeiculoOrg(grupo, slot);
    return 1;
}

stock IndiceVeiculoOrg(org)
{
    if(org == ORG_EB) return 0;
    if(org == 3) return 1;
    if(org == ORG_HP) return 2;
    if(org == 1) return 3;
    if(org == 2) return 4;
    return -1;
}
stock OrgDoIndiceVeiculo(grupo)
{
    if(grupo == 0) return ORG_EB;
    if(grupo == 1) return 3;
    if(grupo == 2) return ORG_HP;
    if(grupo == 3) return 1;
    return 2;
}
stock CriarPickupVeiculoOrg(grupo, slot)
{
    if(grupo < 0 || grupo >= 5 || slot < 0 || slot >= MAX_VEICULOS_ORG || !VOrgAtivo[grupo][slot]) return 0;
    if(VOrgPickup[grupo][slot] != STREAMER_TAG_PICKUP:INVALID_STREAMER_ID) DestroyDynamicPickup(VOrgPickup[grupo][slot]);
    if(VOrgLabel[grupo][slot] != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID) DestroyDynamic3DTextLabel(VOrgLabel[grupo][slot]);
    VOrgPickup[grupo][slot] = CreateDynamicPickup(1274, 1, VOrgX[grupo][slot], VOrgY[grupo][slot], VOrgZ[grupo][slot], 0, 0);
    new label[96];
    format(label, sizeof(label), "{FFD700}%s | Modelo %d | Slot %d\n{FFFFFF}Passe no pickup para retirar", NomeOrg(OrgDoIndiceVeiculo(grupo)), VOrgModelo[grupo][slot], slot + 1);
    VOrgLabel[grupo][slot] = CreateDynamic3DTextLabel(label, 0xFFFFFFFF, VOrgX[grupo][slot], VOrgY[grupo][slot], VOrgZ[grupo][slot] + 0.5, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0);
    return 1;
}
stock RetirarVeiculoOrg(playerid, grupo, slot)
{
    new vehicleid, org = OrgDoIndiceVeiculo(grupo);
    if(!VOrgAtivo[grupo][slot]) return 0;
    if(info[playerid][Org] != org && info[playerid][Admin] < 10) return SCM(playerid, -1, "GARAGEM: Esse veiculo e exclusivo de outra organizacao.");
    if(VOrgVeiculo[grupo][slot] > 0 && IsValidVehicle(VOrgVeiculo[grupo][slot]))
    {
        if(VOrgRetiradoPor[VOrgVeiculo[grupo][slot]] != playerid) return SCM(playerid, -1, "GARAGEM: Este veiculo ja foi retirado por outro membro.");
        if(!VOrgSaiuDaGaragem[VOrgVeiculo[grupo][slot]]) return SCM(playerid, -1, "GARAGEM: Leve o veiculo para fora da garagem antes de devolve-lo no pickup.");
        GuardarInstanciaVeiculoOrg(VOrgVeiculo[grupo][slot], false);
        return SCM(playerid, -1, "GARAGEM: Veiculo devolvido automaticamente; pickup liberado.");
    }
    if(IsPlayerInAnyVehicle(playerid)) return SCM(playerid, -1, "GARAGEM: Saia do veiculo antes de retirar outro.");
    vehicleid = CriarInstanciaVeiculoOrg(grupo, slot);
    if(vehicleid == INVALID_VEHICLE_ID) return SCM(playerid, -1, "GARAGEM: Nao foi possivel criar o veiculo.");
    VOrgVeiculo[grupo][slot] = vehicleid; VOrgRetiradoPor[vehicleid] = playerid;
    PutPlayerInVehicle(playerid, vehicleid, 0);
    return SCM(playerid, -1, "GARAGEM: Veiculo retirado. Use /guardarvorg enquanto estiver dirigindo para devolve-lo.");
}
stock CriarInstanciaVeiculoOrg(grupo, slot)
{
    new vehicleid, org = OrgDoIndiceVeiculo(grupo);
    new Float:sx = VOrgX[grupo][slot] + 4.0 * floatsin(VOrgR[grupo][slot], degrees);
    new Float:sy = VOrgY[grupo][slot] - 4.0 * floatcos(VOrgR[grupo][slot], degrees);
    vehicleid = CreateVehicle(VOrgModelo[grupo][slot], sx, sy, VOrgZ[grupo][slot], VOrgR[grupo][slot], VOrgCor1[grupo][slot], VOrgCor2[grupo][slot], 60);
    if(vehicleid == INVALID_VEHICLE_ID) return INVALID_VEHICLE_ID;
    VOrgDono[vehicleid] = org; VOrgSlot[vehicleid] = slot + (grupo * MAX_VEICULOS_ORG); VOrgVeiculo[grupo][slot] = vehicleid;
    VOrgRetiradoPor[vehicleid] = INVALID_PLAYER_ID; VOrgSaiuDaGaragem[vehicleid] = false;
    return vehicleid;
}
stock GuardarInstanciaVeiculoOrg(vehicleid, bool:avisar = false)
{
    if(vehicleid <= 0 || vehicleid >= MAX_VEHICLES || !IsValidVehicle(vehicleid) || VOrgDono[vehicleid] == 0) return 0;
    new grupo = IndiceVeiculoOrg(VOrgDono[vehicleid]), slot = VOrgSlot[vehicleid] % MAX_VEICULOS_ORG, dono = VOrgRetiradoPor[vehicleid];
    if(grupo < 0 || slot < 0 || slot >= MAX_VEICULOS_ORG) return 0;
    for(new p = 0; p < MAX_PLAYERS; p++) if(IsPlayerConnected(p) && IsPlayerInVehicle(p, vehicleid)) RemovePlayerFromVehicle(p);
    VOrgDono[vehicleid] = 0; VOrgVeiculo[grupo][slot] = 0; VOrgRetiradoPor[vehicleid] = -1; VOrgSaiuDaGaragem[vehicleid] = false;
    DestroyVehicle(vehicleid);
    if(avisar && dono >= 0 && dono < MAX_PLAYERS && IsPlayerConnected(dono)) SCM(dono, -1, "GARAGEM: Seu veiculo foi guardado e o pickup esta liberado.");
    return 1;
}
forward VerificarGaragensOrg();
public VerificarGaragensOrg()
{
    new Float:dist;
    for(new grupo = 0; grupo < 5; grupo++)
    {
        for(new slot = 0; slot < MAX_VEICULOS_ORG; slot++)
        {
            new vehicleid = VOrgVeiculo[grupo][slot];
            if(vehicleid <= 0 || vehicleid >= MAX_VEHICLES || !IsValidVehicle(vehicleid) || VOrgDono[vehicleid] == 0) continue;
            new owner = VOrgRetiradoPor[vehicleid];
            if(owner < 0 || owner >= MAX_PLAYERS || !IsPlayerConnected(owner)) { GuardarInstanciaVeiculoOrg(vehicleid, false); continue; }
            dist = GetVehicleDistanceFromPoint(vehicleid, VOrgX[grupo][slot], VOrgY[grupo][slot], VOrgZ[grupo][slot]);
            if(dist > 12.0) VOrgSaiuDaGaragem[vehicleid] = true;
            if(VOrgSaiuDaGaragem[vehicleid] && IsPlayerInRangeOfPoint(owner, 3.5, VOrgX[grupo][slot], VOrgY[grupo][slot], VOrgZ[grupo][slot]))
                GuardarInstanciaVeiculoOrg(vehicleid, true);
        }
    }
    return 1;
}
stock SalvarVeiculoOrg(grupo, slot)
{
    new k[32];
    if(!DOF2_FileExists(ARQ_VEICULOS_ORG)) DOF2_CreateFile(ARQ_VEICULOS_ORG);
    format(k, sizeof(k), "V%d_Ativo", grupo * MAX_VEICULOS_ORG + slot); DOF2_SetInt(ARQ_VEICULOS_ORG, k, VOrgAtivo[grupo][slot] ? 1 : 0);
    format(k, sizeof(k), "V%d_Org", grupo * MAX_VEICULOS_ORG + slot); DOF2_SetInt(ARQ_VEICULOS_ORG, k, OrgDoIndiceVeiculo(grupo));
    format(k, sizeof(k), "V%d_Modelo", grupo * MAX_VEICULOS_ORG + slot); DOF2_SetInt(ARQ_VEICULOS_ORG, k, VOrgModelo[grupo][slot]);
    format(k, sizeof(k), "V%d_Cor1", grupo * MAX_VEICULOS_ORG + slot); DOF2_SetInt(ARQ_VEICULOS_ORG, k, VOrgCor1[grupo][slot]);
    format(k, sizeof(k), "V%d_Cor2", grupo * MAX_VEICULOS_ORG + slot); DOF2_SetInt(ARQ_VEICULOS_ORG, k, VOrgCor2[grupo][slot]);
    format(k, sizeof(k), "V%d_X", grupo * MAX_VEICULOS_ORG + slot); DOF2_SetFloat(ARQ_VEICULOS_ORG, k, VOrgX[grupo][slot]);
    format(k, sizeof(k), "V%d_Y", grupo * MAX_VEICULOS_ORG + slot); DOF2_SetFloat(ARQ_VEICULOS_ORG, k, VOrgY[grupo][slot]);
    format(k, sizeof(k), "V%d_Z", grupo * MAX_VEICULOS_ORG + slot); DOF2_SetFloat(ARQ_VEICULOS_ORG, k, VOrgZ[grupo][slot]);
    format(k, sizeof(k), "V%d_R", grupo * MAX_VEICULOS_ORG + slot); DOF2_SetFloat(ARQ_VEICULOS_ORG, k, VOrgR[grupo][slot]);
    DOF2_SaveFile(); return 1;
}
stock CarregarVeiculosOrg()
{
    new k[32], idx;
    if(!DOF2_FileExists(ARQ_VEICULOS_ORG)) return 1;
    for(new grupo = 0; grupo < 5; grupo++)
    {
        for(new slot = 0; slot < MAX_VEICULOS_ORG; slot++)
        {
            idx = grupo * MAX_VEICULOS_ORG + slot;
            format(k, sizeof(k), "V%d_Ativo", idx); if(DOF2_GetInt(ARQ_VEICULOS_ORG, k) != 1) continue;
            format(k, sizeof(k), "V%d_Modelo", idx); VOrgModelo[grupo][slot] = DOF2_GetInt(ARQ_VEICULOS_ORG, k);
            format(k, sizeof(k), "V%d_Cor1", idx); VOrgCor1[grupo][slot] = DOF2_GetInt(ARQ_VEICULOS_ORG, k);
            format(k, sizeof(k), "V%d_Cor2", idx); VOrgCor2[grupo][slot] = DOF2_GetInt(ARQ_VEICULOS_ORG, k);
            format(k, sizeof(k), "V%d_X", idx); VOrgX[grupo][slot] = DOF2_GetFloat(ARQ_VEICULOS_ORG, k);
            format(k, sizeof(k), "V%d_Y", idx); VOrgY[grupo][slot] = DOF2_GetFloat(ARQ_VEICULOS_ORG, k);
            format(k, sizeof(k), "V%d_Z", idx); VOrgZ[grupo][slot] = DOF2_GetFloat(ARQ_VEICULOS_ORG, k);
            format(k, sizeof(k), "V%d_R", idx); VOrgR[grupo][slot] = DOF2_GetFloat(ARQ_VEICULOS_ORG, k);
            VOrgAtivo[grupo][slot] = true; CriarPickupVeiculoOrg(grupo, slot);
        }
    }
    return 1;
}

stock AbrirCriacaoFamilia(playerid)
{
    if(!FamiliaPickupAtivo) return SCM(playerid, -1, "FAMILIA: O ponto de criacao ainda nao foi configurado.");
    if(GetPlayerInterior(playerid) != FamiliaPickupInt || GetPlayerVirtualWorld(playerid) != FamiliaPickupVW || !IsPlayerInRangeOfPoint(playerid, 4.0, FamiliaPickupX, FamiliaPickupY, FamiliaPickupZ))
        return SCM(playerid, -1, "FAMILIA: Chegue mais perto do NPC de criacao.");
    if(!LogadoOk(playerid)) return 1;
    if(FamiliaID[playerid] >= 0) return SCM(playerid, -1, "FAMILIA: Voce ja faz parte de uma familia.");
    FamiliaNomePendente[playerid][0] = EOS;
    return ShowPlayerDialog(playerid, D_FAMILIA_NOME, DIALOG_STYLE_INPUT, "Criar familia", "Digite o nome da familia (3 a 24 caracteres).\nCusto: $50.000", "Continuar", "Cancelar");
}

stock SalvarFamilia(f)
{
    if(f < 0 || f >= MAX_FAMILIAS) return 0;
    if(!DOF2_FileExists(ARQ_FAMILIAS)) DOF2_CreateFile(ARQ_FAMILIAS);
    new k[32];
    format(k, sizeof(k), "F%d_Ativo", f); DOF2_SetInt(ARQ_FAMILIAS, k, FamiliaAtiva[f] ? 1 : 0);
    if(FamiliaAtiva[f])
    {
        format(k, sizeof(k), "F%d_Nome", f); DOF2_SetString(ARQ_FAMILIAS, k, FamiliaNome[f]);
        format(k, sizeof(k), "F%d_Lider", f); DOF2_SetString(ARQ_FAMILIAS, k, FamiliaLider[f]);
        format(k, sizeof(k), "F%d_Cor", f); DOF2_SetInt(ARQ_FAMILIAS, k, FamiliaCor[f]);
        format(k, sizeof(k), "F%d_Tokens", f); DOF2_SetInt(ARQ_FAMILIAS, k, FamiliaTokens[f]);
        format(k, sizeof(k), "F%d_Guerras", f); DOF2_SetInt(ARQ_FAMILIAS, k, FamiliaGuerras[f]);
        format(k, sizeof(k), "F%d_Membros", f); DOF2_SetInt(ARQ_FAMILIAS, k, FamiliaMembros[f]);
    }
    DOF2_SaveFile(); return 1;
}
stock CarregarFamilias()
{
    new k[32];
    for(new f = 0; f < MAX_FAMILIAS; f++) { FamiliaAtiva[f] = false; FamiliaMembros[f] = 0; }
    if(!DOF2_FileExists(ARQ_FAMILIAS)) return 1;
    for(new f = 0; f < MAX_FAMILIAS; f++)
    {
        format(k, sizeof(k), "F%d_Ativo", f); if(DOF2_GetInt(ARQ_FAMILIAS, k) != 1) continue;
        FamiliaAtiva[f] = true;
        format(k, sizeof(k), "F%d_Nome", f); format(FamiliaNome[f], sizeof(FamiliaNome[]), "%s", DOF2_GetString(ARQ_FAMILIAS, k));
        format(k, sizeof(k), "F%d_Lider", f); format(FamiliaLider[f], sizeof(FamiliaLider[]), "%s", DOF2_GetString(ARQ_FAMILIAS, k));
        format(k, sizeof(k), "F%d_Cor", f); FamiliaCor[f] = DOF2_GetInt(ARQ_FAMILIAS, k);
        format(k, sizeof(k), "F%d_Tokens", f); FamiliaTokens[f] = DOF2_GetInt(ARQ_FAMILIAS, k);
        format(k, sizeof(k), "F%d_Guerras", f); FamiliaGuerras[f] = DOF2_GetInt(ARQ_FAMILIAS, k);
        format(k, sizeof(k), "F%d_Membros", f); FamiliaMembros[f] = DOF2_GetInt(ARQ_FAMILIAS, k);
    }
    return 1;
}
stock SalvarPickupFamilia()
{
    if(!DOF2_FileExists(ARQ_PICKUP_FAMILIA)) DOF2_CreateFile(ARQ_PICKUP_FAMILIA);
    DOF2_SetInt(ARQ_PICKUP_FAMILIA, "Ativo", FamiliaPickupAtivo ? 1 : 0);
    DOF2_SetFloat(ARQ_PICKUP_FAMILIA, "X", FamiliaPickupX); DOF2_SetFloat(ARQ_PICKUP_FAMILIA, "Y", FamiliaPickupY); DOF2_SetFloat(ARQ_PICKUP_FAMILIA, "Z", FamiliaPickupZ);
    DOF2_SetInt(ARQ_PICKUP_FAMILIA, "Interior", FamiliaPickupInt); DOF2_SetInt(ARQ_PICKUP_FAMILIA, "Mundo", FamiliaPickupVW); DOF2_SaveFile(); return 1;
}
stock CriarPickupFamiliaSalvo()
{
    FamiliaPickupAtivo = false; FamiliaPickup = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; FamiliaAtor = -1;
    if(!DOF2_FileExists(ARQ_PICKUP_FAMILIA) || DOF2_GetInt(ARQ_PICKUP_FAMILIA, "Ativo") != 1) return 1;
    FamiliaPickupAtivo = true; FamiliaPickupX = DOF2_GetFloat(ARQ_PICKUP_FAMILIA, "X"); FamiliaPickupY = DOF2_GetFloat(ARQ_PICKUP_FAMILIA, "Y"); FamiliaPickupZ = DOF2_GetFloat(ARQ_PICKUP_FAMILIA, "Z"); FamiliaPickupInt = DOF2_GetInt(ARQ_PICKUP_FAMILIA, "Interior"); FamiliaPickupVW = DOF2_GetInt(ARQ_PICKUP_FAMILIA, "Mundo");
    FamiliaAtor = CreateActor(SKIN_NPC_FAMILIA, FamiliaPickupX, FamiliaPickupY, FamiliaPickupZ, 0.0); if(FamiliaAtor >= 0) { SetActorVirtualWorld(FamiliaAtor, FamiliaPickupVW); SetActorInvulnerable(FamiliaAtor, true); }
    FamiliaPickup = CreateDynamicPickup(1274, 1, FamiliaPickupX, FamiliaPickupY, FamiliaPickupZ, FamiliaPickupVW, FamiliaPickupInt);
    FamiliaPickupLabel = CreateDynamic3DTextLabel("{FFD700}CRIACAO DE FAMILIA\n{FFFFFF}Pise aqui ou use /criarfamilia\n{AAAAAA}Custo: $50.000", 0xFFFFFFFF, FamiliaPickupX, FamiliaPickupY, FamiliaPickupZ + 1.0, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, FamiliaPickupVW, FamiliaPickupInt);
    return 1;
}
CMD:criarpickupfam(playerid, params[])
{
    #pragma unused params
    if(!AdminCriacaoOk(playerid)) return 1;
    if(IsValidDynamicPickup(FamiliaPickup)) DestroyDynamicPickup(FamiliaPickup);
    if(IsValidDynamic3DTextLabel(FamiliaPickupLabel)) DestroyDynamic3DTextLabel(FamiliaPickupLabel);
    if(FamiliaAtor >= 0) DestroyActor(FamiliaAtor);
    GetPlayerPos(playerid, FamiliaPickupX, FamiliaPickupY, FamiliaPickupZ); FamiliaPickupInt = GetPlayerInterior(playerid); FamiliaPickupVW = GetPlayerVirtualWorld(playerid); FamiliaPickupAtivo = true;
    FamiliaAtor = CreateActor(SKIN_NPC_FAMILIA, FamiliaPickupX, FamiliaPickupY, FamiliaPickupZ, 0.0); if(FamiliaAtor >= 0) { SetActorVirtualWorld(FamiliaAtor, FamiliaPickupVW); SetActorInvulnerable(FamiliaAtor, true); }
    FamiliaPickup = CreateDynamicPickup(1274, 1, FamiliaPickupX, FamiliaPickupY, FamiliaPickupZ, FamiliaPickupVW, FamiliaPickupInt);
    FamiliaPickupLabel = CreateDynamic3DTextLabel("{FFD700}CRIACAO DE FAMILIA\n{FFFFFF}Pise aqui ou use /criarfamilia\n{AAAAAA}Custo: $50.000", 0xFFFFFFFF, FamiliaPickupX, FamiliaPickupY, FamiliaPickupZ + 1.0, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, FamiliaPickupVW, FamiliaPickupInt);
    SalvarPickupFamilia();
    return SCM(playerid, -1, "FAMILIA: NPC com skin 4 e pickup criado. Agora os jogadores podem pisar nele ou usar /criarfamilia.");
}
CMD:criarfamilia(playerid, params[])
{
    #pragma unused params
    return AbrirCriacaoFamilia(playerid);
}
CMD:apagarpickupfam(playerid, params[])
{
    #pragma unused params
    if(!AdminCriacaoOk(playerid)) return 1;
    if(IsValidDynamicPickup(FamiliaPickup)) DestroyDynamicPickup(FamiliaPickup);
    if(IsValidDynamic3DTextLabel(FamiliaPickupLabel)) DestroyDynamic3DTextLabel(FamiliaPickupLabel);
    if(FamiliaAtor >= 0) DestroyActor(FamiliaAtor);
    FamiliaPickup = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    FamiliaPickupLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    FamiliaAtor = -1;
    FamiliaPickupAtivo = false;
    SalvarPickupFamilia();
    return SCM(playerid, -1, "FAMILIA: NPC, pickup e texto 3D removidos. A remocao foi salva.");
}
CMD:convidarfam(playerid, params[])
{
    new id, f, str[180];
    if(!LogadoOk(playerid)) return 1;
    f = FamiliaID[playerid];
    if(f < 0 || f >= MAX_FAMILIAS || !FamiliaAtiva[f]) return SCM(playerid, -1, "FAMILIA: Voce nao faz parte de uma familia.");
    if(FamiliaCargo[playerid] < 5) return SCM(playerid, -1, "FAMILIA: Apenas o lider ou vice-lider pode convidar jogadores.");
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "FAMILIA: Use /convidarfam [ID].");
    if(!AlvoOk(playerid, id)) return 1;
    if(id == playerid) return SCM(playerid, -1, "FAMILIA: Voce nao pode convidar a si mesmo.");
    if(FamiliaID[id] >= 0 && FamiliaAtiva[FamiliaID[id]]) return SCM(playerid, -1, "FAMILIA: Esse jogador ja faz parte de uma familia.");
    if(FamiliaConviteDe[id] != INVALID_PLAYER_ID) return SCM(playerid, -1, "FAMILIA: Esse jogador ja possui um convite pendente.");
    FamiliaConviteDe[id] = playerid;
    format(str, sizeof(str), "FAMILIA: Voce convidou %s(%d) para a familia %s.", PlayerName(id), id, FamiliaNome[f]);
    SCM(playerid, -1, str);
    format(str, sizeof(str), "%s(%d) esta te convidando para se juntar a familia %s.\n\nDeseja aceitar o convite?", PlayerName(playerid), playerid, FamiliaNome[f]);
    ShowPlayerDialog(id, D_FAMILIA_CONVITE, DIALOG_STYLE_MSGBOX, "Convite para familia", str, "Aceitar", "Recusar");
    return 1;
}

CMD:fammenu(playerid, params[])
{
    #pragma unused params
    if(!LogadoOk(playerid)) return 1;
    if(FamiliaID[playerid] < 0 || !FamiliaAtiva[FamiliaID[playerid]]) return SCM(playerid, -1, "FAMILIA: Voce nao faz parte de uma familia.");
    OcultarTextdrawRegistro(playerid); return ShowPlayerDialog(playerid, D_FAMILIA_MENU, DIALOG_STYLE_LIST, "Menu da Familia", "Informacoes da familia\nLista de membros\nClassificacao em Guerras\nGerenciamento\nSair da familia", "Abrir", "Fechar");
}
stock MostrarInfoFamilia(playerid)
{
    new f = FamiliaID[playerid], t[700];
    format(t, sizeof(t), "Familia: %s\nLider: %s\nMembros: %d\nTotal de tokens: %d\nPontos em guerras: %d", FamiliaNome[f], FamiliaLider[f], FamiliaMembros[f], FamiliaTokens[f], FamiliaGuerras[f]);
    return ShowPlayerDialog(playerid, D_FAMILIA_INFO, DIALOG_STYLE_MSGBOX, "Informacoes da familia", t, "Fechar", "");
}
stock NomeCargoFamilia(cargo, destino[], tamanho)
{
    switch(cargo)
    {
        case 1: format(destino, tamanho, "Novato");
        case 2: format(destino, tamanho, "Recrutador");
        case 3: format(destino, tamanho, "Confidente");
        case 4: format(destino, tamanho, "Gerente");
        case 5: format(destino, tamanho, "Vice-Lider");
        case 6: format(destino, tamanho, "Lider");
        default: format(destino, tamanho, "Sem cargo");
    }
    return 1;
}
stock MostrarMembrosFamilia(playerid)
{
    new f = FamiliaID[playerid], t[1800], linha[128], cargo[24], online, offline;
    t[0] = EOS;
    format(linha, sizeof(linha), "Familia: %s\n\n", FamiliaNome[f]); strcat(t, linha, sizeof(t));
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !VerificarLogin[i] || FamiliaID[i] != f) continue;
        NomeCargoFamilia(FamiliaCargo[i], cargo, sizeof(cargo));
        format(linha, sizeof(linha), "%s(%d) - %s%s\n", PlayerName(i), i, cargo, (i == playerid) ? " (voce)" : "");
        strcat(t, linha, sizeof(t)); online++;
    }
    offline = FamiliaMembros[f] - online;
    if(offline < 0) offline = 0;
    format(linha, sizeof(linha), "\nOnline: %d | Offline: %d", online, offline); strcat(t, linha, sizeof(t));
    if(!online) strcat(t, "\nNenhum membro online.", sizeof(t));
    return ShowPlayerDialog(playerid, D_FAMILIA_INFO, DIALOG_STYLE_MSGBOX, "Membros da Familia", t, "Fechar", "");
}
stock DissolverFamilia(f)
{
    if(f < 0 || f >= MAX_FAMILIAS) return 0;
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || FamiliaID[i] != f) continue;
        FamiliaID[i] = -1; FamiliaCargo[i] = 0; SalvarDados(i); AtualizarNick(i);
        SCM(i, -1, "FAMILIA: A familia foi dissolvida porque o lider saiu.");
    }
    FamiliaAtiva[f] = false; FamiliaMembros[f] = 0; FamiliaTokens[f] = 0; FamiliaGuerras[f] = 0;
    FamiliaNome[f][0] = EOS; FamiliaLider[f][0] = EOS; FamiliaCor[f] = 0;
    SalvarFamilia(f);
    return 1;
}
stock SairFamilia(playerid)
{
    new f = FamiliaID[playerid];
    if(f < 0 || f >= MAX_FAMILIAS || !FamiliaAtiva[f]) return SCM(playerid, -1, "FAMILIA: Voce nao faz parte de uma familia.");
    if(FamiliaCargo[playerid] == 6 || !strcmp(FamiliaLider[f], PlayerName(playerid), true))
    {
        DissolverFamilia(f);
        return 1;
    }
    FamiliaID[playerid] = -1; FamiliaCargo[playerid] = 0;
    if(FamiliaMembros[f] > 0) FamiliaMembros[f]--;
    SalvarFamilia(f); SalvarDados(playerid); AtualizarNick(playerid);
    return SCM(playerid, -1, "FAMILIA: Voce saiu da familia com sucesso.");
}

stock MostrarRankingFamilias(playerid)
{
    new t[1200], linha[96], usados[MAX_FAMILIAS], melhor, pos;
    t[0] = EOS;
    for(pos = 0; pos < MAX_FAMILIAS; pos++)
    {
        melhor = -1;
        for(new f = 0; f < MAX_FAMILIAS; f++) if(FamiliaAtiva[f] && !usados[f] && (melhor == -1 || FamiliaGuerras[f] > FamiliaGuerras[melhor] || (FamiliaGuerras[f] == FamiliaGuerras[melhor] && FamiliaTokens[f] > FamiliaTokens[melhor]))) melhor = f;
        if(melhor == -1) break;
        usados[melhor] = 1; format(linha, sizeof(linha), "%d. %s - %d pontos | %d tokens\n", pos + 1, FamiliaNome[melhor], FamiliaGuerras[melhor], FamiliaTokens[melhor]); strcat(t, linha, sizeof(t));
    }
    if(!strlen(t)) format(t, sizeof(t), "Nenhuma familia criada ainda.");
    return ShowPlayerDialog(playerid, D_FAMILIA_INFO, DIALOG_STYLE_MSGBOX, "Classificacao em Guerras", t, "Fechar", "");
}
stock MostrarGerenciamentoFamilia(playerid)
{
    new f = FamiliaID[playerid], t[500];
    format(t, sizeof(t), "Familia: %s\nLider: %s\n\nMembros online sao exibidos pela tag [Familia] acima do nome.\n\nGerenciamento disponivel:\n- Consultar informacoes\n- Acompanhar tokens\n- Acompanhar classificacao em guerras", FamiliaNome[f], FamiliaLider[f]);
    return ShowPlayerDialog(playerid, D_FAMILIA_INFO, DIALOG_STYLE_MSGBOX, "Gerenciamento da Familia", t, "Fechar", "");
}

CMD:aa(playerid, params[])
{
    #pragma unused params
    new Str[1500];
    if(info[playerid][Admin] < 1) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    format(Str, sizeof(Str), "Seu nivel administrativo: %d\n", info[playerid][Admin]);
    if(info[playerid][Admin] < 10) strcat(Str, "\n{FFFFFF}Nivel 1-9: nenhum comando de moderacao adicional esta liberado neste gamemode.\n");
    if(info[playerid][Admin] >= 10)
    {
        strcat(Str, "\n{FFD700}ADMIN NIVEL 10+ (exigem modo trabalho):\n");
        strcat(Str, "{2E8B57}Moderacao: /warn /mute /kick /jail /unjail /ban /banip /desban /desbanip\n");
        strcat(Str, "Gestao: /setadm /setlevel /setarma /setorg /setdinheiro /setvip\n");
        strcat(Str, "Utilidades: /trabalhar /tp /ir /trazer /tv /tvoff /aviso /sethora /setclima\n");
    }
    if(info[playerid][Admin] >= 11)
    {
        strcat(Str, "\n{FF8080}ADMIN NIVEL 11+ (modo trabalho):\n");
        strcat(Str, "{2E8B57}Familias: /convidarfam [ID] /cargo [ID] [1=Membro/2=Vice] /aceitar /recusar\n{2E8B57}Criacao/configuracao de pontos: /criarpickupnpc /confignpc /apagarpickupnpc\n");
        strcat(Str, "/criarpickupconce /apagarpickupconce /criarpickuphp /criarpickuppf /criarpickupfam /apagarpickupfam /manutencao\n");
        strcat(Str, "Outros comandos de mapeamento, interiores, organizacoes e veiculos de org.");
    }
    ShowPlayerDialog(playerid, D_ADMINISTRADOR, DIALOG_STYLE_MSGBOX, "Comandos Admin /aa", Str, "Fechar", "");
    return 1;
}
CMD:comandosadm(playerid, params[]) return cmd_aa(playerid, params);
CMD:setadm(playerid,params[])
{
	new id,adm,funcao[999],str[999];
	if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
	{
	    if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
	    {
			if(sscanf(params,"dds",id,adm,funcao)) return SCM(playerid,-1,"{FF0000}Use: /setadm [ID] [NIVEL] [FUNCAO].");

            format(str,sizeof(str),"SERVER: voce deu administrador {2E8B57}%d{FFFFFF} Funcao {2E8B57}%s{FFFFFF} Para {FFFFFF}{F0E68C}%s(%d){FFFFFF}{FFFFFF}.",adm,funcao,PlayerName(id),id);
			SCM(playerid,-1,str);
			format(str,sizeof(str),"SERVER: O Administrador {FFFFFF}{2E8B57}%s(%d){FFFFFF}{FFFFFF} te deu admin nivel {2E8B57}%d{FFFFFF} Funcao {2E8B57}%s{FFFFFF}.",PlayerName(playerid),playerid,adm,funcao);
			SCM(id,-1,str);
			format(arquivo, sizeof(arquivo), PASTA_CONTAS, PlayerName(id));
			if(DOF2_FileExists(arquivo))
			{
			    info[id][Admin] = adm;
			    AplicarInvizViewer(id);
				DOF2_SetInt(arquivo, "Admin", adm);
				DOF2_SetString(arquivo, "Funcao", funcao);
				DOF2_SaveFile();
			}
		}
	}
	return 1;
}
CMD:limparchat(playerid,params[])
{
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
	{
	    if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
	    {
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, " ");
            SendClientMessageToAll(-1, "SERVER: Chat limpo!");
        }
    }
    return 1;
}
CMD:sethora(playerid,params[])
{
    new hora;
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
	{
        if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
	    {
            if(sscanf(params,"d",hora)) return SCM(playerid,-1,"{FF0000}Use: /sethora [HORA].");
			SetWorldTime(hora);
        }
    }
    return 1;
}

CMD:setclima(playerid,params[])
{
    new clima;
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    {
        if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
        {
           	if(sscanf(params,"d",clima)) return SCM(playerid,-1,"{FF0000}Use: /setclima [CLIMA].");
 			SetWeather(clima);
        }
    }
    return 1;
}
CMD:cv(playerid,params[])
{
    new Vehi[MAX_PLAYERS],CAR,C1,C2,Float:X,Float:Y,Float:Z,Float:R;
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    {
       if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
        {
            Gasolina[playerid] = 100;
			if(sscanf(params,"ddd",CAR,C1,C2)) return  SCM(playerid, -1, "{FF0000}Use: /cv [CAR] [COR1] [COR2]");
			GetPlayerPos(playerid,X,Y,Z);
			GetPlayerFacingAngle(playerid, R);
			Vehi[playerid] = CreateVehicle(CAR,X,Y,Z,R,C1,C2,-1);
			PutPlayerInVehicle(playerid, Vehi[playerid],0);
        }
    }
    return 1;
}
CMD:trabalhar(playerid, params[])
{
    new str[999];
    if(info[playerid][Admin] < 10)
    {
        // quem nao e admin mas e da Policia Federal usa o /trabalhar como entrar/sair de servico
        if(info[playerid][Org] == 3) return PolicialServico(playerid);
        if(info[playerid][Org] == ORG_HP) return MedicoServico(playerid);
        return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    }
    {
        if(Trabalhando[playerid] > 0)
	    {
	        SetPlayerSkin(playerid,skinadm[playerid]);
			Trabalhando[playerid] = 0;
			Inviz[playerid] = false;
			AplicarInviz(playerid);
			AutoTP[playerid] = 0;
			AtualizarNick(playerid);
 			SetPlayerHealth(playerid,100);
			SetPlayerArmour(playerid,0);
			SendClientMessageToAll(-1, "{2E8B57}|_______________ {FFFFFF}Aviso da Administracao{2E8B57} _______________|");
			format(str,sizeof(str),"{FFFFFF}O Admin {FFFFFF}{2E8B57}%s(%d){FFFFFF}{FFFFFF} Esta Jogando.",PlayerName(playerid),playerid);
			SendClientMessageToAll(-1, str);
		}
		else
		{
		    skinadm[playerid] = GetPlayerSkin(playerid);
			Trabalhando[playerid] = 1;
			AtualizarNick(playerid);
			AutoTP[playerid] = 1;
			SCM(playerid, -1, "{2E8B57}AutoTP:{FFFFFF} Ativado. Marque um ponto no mapa para teleportar (/tp off desativa).");
			SetPlayerHealth(playerid,99999);
			SetPlayerArmour(playerid,99999);
			if(info[playerid][Org] != 3) SetPlayerSkin(playerid,217);
			SendClientMessageToAll(-1, "{2E8B57}|_______________ {FFFFFF}Aviso da Administracao{2E8B57} _______________|");
			format(str,sizeof(str),"{FFFFFF}O Admin {FFFFFF}{2E8B57}%s(%d){FFFFFF}{FFFFFF} Esta Trabalhando.",PlayerName(playerid),playerid);
			SendClientMessageToAll(-1, str);
		}
    }
    return 1;
}
// Policia Federal: entrar/sair de servico preservando a skin escolhida pelo policial.
CMD:servico(playerid, params[])
{
    return PolicialServico(playerid);
}

stock PolicialServico(playerid)
{
    new str[144];
    if(!VerificarLogin[playerid]) return 1;
    if(info[playerid][Org] != 3) return SCM(playerid, -1, "SERVER: Apenas membros da Policia Federal podem usar isso.");
    if(PolTrab[playerid])
    {
        PolTrab[playerid] = 0;
        if(SkinPolAntes[playerid] > 0) SetPlayerSkin(playerid, SkinPolAntes[playerid]);
        format(str, sizeof(str), "{1E90FF}PF:{FFFFFF} %s(%d) saiu de servico e sua skin foi restaurada.", PlayerName(playerid), playerid);
    }
    else
    {
        SkinPolAntes[playerid] = GetPlayerSkin(playerid);
        PolTrab[playerid] = 1;
        AplicarSkinCargoOrg(playerid);
        format(str, sizeof(str), "{1E90FF}PF:{FFFFFF} %s(%d) entrou em servico com a skin do cargo.", PlayerName(playerid), playerid);
    }
    MensagemOrg(3, str);
    return 1;
}

// Comandos operacionais da Policia Federal.
stock PolicialOperacional(playerid)
{
    if(!VerificarLogin[playerid]) return 0;
    if(info[playerid][Org] != 3) return 0;
    if(!PolTrab[playerid]) return 0;
    return 1;
}
stock PolicialAlgemar(playerid, id)
{
    if(!PolicialOperacional(playerid)) return SCM(playerid, -1, "SERVER: Voce precisa ser Policial Federal em servico.");
    if(!AlvoOk(playerid, id) || id == playerid) return 1;
    new Float:x, Float:y, Float:z;
    GetPlayerPos(id, x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z) || GetPlayerVirtualWorld(playerid) != GetPlayerVirtualWorld(id) || GetPlayerInterior(playerid) != GetPlayerInterior(id)) return SCM(playerid, -1, "SERVER: Fique perto do jogador e no mesmo interior/mundo.");
    if(PolAlgemado[id]) return SCM(playerid, -1, "SERVER: Esse jogador ja esta algemado.");
    PolAlgemado[id] = true;
    GuiadoPor[id] = -1;
    TogglePlayerControllable(id, 0);
    SetPlayerSpecialAction(id, SPECIAL_ACTION_HANDSUP);
    SCM(id, -1, "{1E90FF}PF:{FFFFFF} Voce foi algemado por um policial.");
    SCM(playerid, -1, "{1E90FF}PF:{FFFFFF} Jogador algemado.");
    return 1;
}
CMD:algemar(playerid, params[])
{
    new id;
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /algemar [ID].");
    return PolicialAlgemar(playerid, id);
}
CMD:desalgemar(playerid, params[])
{
    new id;
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /desalgemar [ID].");
    if(!PolicialOperacional(playerid)) return SCM(playerid, -1, "SERVER: Voce precisa ser Policial Federal em servico.");
    if(!AlvoOk(playerid, id)) return 1;
    if(!PolAlgemado[id]) return SCM(playerid, -1, "SERVER: Esse jogador nao esta algemado.");
    PolAlgemado[id] = false;
    GuiadoPor[id] = -1;
    TogglePlayerControllable(id, 1);
    SetPlayerSpecialAction(id, SPECIAL_ACTION_NONE);
    SCM(id, -1, "{1E90FF}PF:{FFFFFF} Voce foi desalgemado.");
    SCM(playerid, -1, "{1E90FF}PF:{FFFFFF} Jogador desalgemado.");
    return 1;
}
CMD:aprender(playerid, params[])
{
    // Alias solicitado para apreender: deixa o alvo algemado e retira as armas.
    new id;
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /aprender [ID].");
    if(!PolicialOperacional(playerid)) return SCM(playerid, -1, "SERVER: Voce precisa ser Policial Federal em servico.");
    if(!AlvoOk(playerid, id) || id == playerid) return 1;
    new Float:x, Float:y, Float:z;
    GetPlayerPos(id, x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z)) return SCM(playerid, -1, "SERVER: Fique perto do jogador.");
    ResetPlayerWeapons(id);
    if(!PolAlgemado[id]) PolicialAlgemar(playerid, id);
    SCM(playerid, -1, "{1E90FF}PF:{FFFFFF} Jogador apreendido e desarmado.");
    return 1;
}
CMD:apreender(playerid, params[])
{
    return cmd_aprender(playerid, params);
}
CMD:guiar(playerid, params[])
{
    new id;
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /guiar [ID].");
    if(!PolicialOperacional(playerid)) return SCM(playerid, -1, "SERVER: Voce precisa ser Policial Federal em servico.");
    if(!AlvoOk(playerid, id) || id == playerid) return 1;
    if(!PolAlgemado[id]) return SCM(playerid, -1, "SERVER: Algeme o jogador antes de guia-lo.");
    GuiadoPor[id] = playerid;
    SCM(id, -1, "{1E90FF}PF:{FFFFFF} Voce esta sendo guiado por um policial.");
    SCM(playerid, -1, "{1E90FF}PF:{FFFFFF} Jogador sendo guiado.");
    return 1;
}
CMD:desguiar(playerid, params[])
{
    new id;
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /desguiar [ID].");
    if(!PolicialOperacional(playerid)) return SCM(playerid, -1, "SERVER: Voce precisa ser Policial Federal em servico.");
    if(!AlvoOk(playerid, id)) return 1;
    if(GuiadoPor[id] == playerid) GuiadoPor[id] = -1;
    SCM(playerid, -1, "{1E90FF}PF:{FFFFFF} Guia encerrada.");
    return 1;
}
CMD:colocar(playerid, params[])
{
    new id, veh;
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /colocar [ID]. O policial precisa estar dirigindo a viatura.");
    if(!PolicialOperacional(playerid)) return SCM(playerid, -1, "SERVER: Voce precisa ser Policial Federal em servico.");
    if(!AlvoOk(playerid, id) || !PolAlgemado[id]) return SCM(playerid, -1, "SERVER: O jogador precisa estar conectado e algemado.");
    if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SCM(playerid, -1, "SERVER: Entre como motorista da viatura antes de usar /colocar.");
    veh = GetPlayerVehicleID(playerid);
    if(GetPlayerInterior(playerid) != GetPlayerInterior(id) || GetPlayerVirtualWorld(playerid) != GetPlayerVirtualWorld(id)) return SCM(playerid, -1, "SERVER: O jogador precisa estar no mesmo interior e mundo.");
    GuiadoPor[id] = -1;
    TogglePlayerControllable(id, 1);
    PutPlayerInVehicle(id, veh, 1);
    SCM(id, -1, "{1E90FF}PF:{FFFFFF} Voce foi colocado na viatura.");
    SCM(playerid, -1, "{1E90FF}PF:{FFFFFF} Jogador colocado na viatura.");
    return 1;
}
CMD:tirar(playerid, params[])
{
    new id;
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /tirar [ID].");
    if(!PolicialOperacional(playerid)) return SCM(playerid, -1, "SERVER: Voce precisa ser Policial Federal em servico.");
    if(!AlvoOk(playerid, id)) return 1;
    if(GetPlayerVehicleID(playerid) == 0 || GetPlayerVehicleID(playerid) != GetPlayerVehicleID(id)) return SCM(playerid, -1, "SERVER: O jogador nao esta na sua viatura.");
    RemovePlayerFromVehicle(id);
    SetPlayerInterior(id, GetPlayerInterior(playerid));
    SetPlayerVirtualWorld(id, GetPlayerVirtualWorld(playerid));
    TogglePlayerControllable(id, 0);
    SCM(playerid, -1, "{1E90FF}PF:{FFFFFF} Jogador retirado da viatura.");
    return 1;
}
public VerGuiados()
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(GuiadoPor[i] < 0) continue;
        new p = GuiadoPor[i];
        if(!IsPlayerConnected(i) || !IsPlayerConnected(p) || !PolAlgemado[i]) { GuiadoPor[i] = -1; continue; }
        if(GetPlayerState(i) != PLAYER_STATE_ONFOOT) continue;
        new Float:x, Float:y, Float:z, Float:r;
        GetPlayerPos(p, x, y, z);
        GetPlayerFacingAngle(p, r);
        x -= floatsin(r, degrees) * 1.0;
        y -= floatcos(r, degrees) * 1.0;
        SetPlayerInterior(i, GetPlayerInterior(p));
        SetPlayerVirtualWorld(i, GetPlayerVirtualWorld(p));
        SetPlayerPos(i, x, y, z);
        SetPlayerFacingAngle(i, r);
    }
    return 1;
}
// RADIO da organizacao: so quem e da mesma org escuta (verde, roxo e PF cada um com o seu)
// Anuncios publicos de recrutamento/servico: EB, Policia Federal e HP.
CMD:gov(playerid, params[])
{
    new str[220], org = info[playerid][Org];
    if(!VerificarLogin[playerid]) return 1;
    if(org != ORG_EB && org != 3 && org != ORG_HP) return SCM(playerid, -1, "GOV: Apenas membros do EB, PF ou HP podem anunciar.");
    if(isnull(params)) return SCM(playerid, -1, "Use: /gov [anuncio de recrutamento/servico].");
    format(str, sizeof(str), "{FFD700}[GOV %s] {FFFFFF}%s(%d): %s", NomeOrg(org), PlayerName(playerid), playerid, params);
    SendClientMessageToAll(-1, str);
    return 1;
}
// Radio conjunta, visivel somente ao EB, PF e HP.
CMD:d(playerid, params[])
{
    new str[220], org = info[playerid][Org];
    if(!VerificarLogin[playerid]) return 1;
    if(org != ORG_EB && org != 3 && org != ORG_HP) return SCM(playerid, -1, "B: Apenas membros do EB, PF ou HP podem usar este canal.");
    if(isnull(params)) return SCM(playerid, -1, "Use: /d [mensagem] (canal EB/PF/HP).");
    format(str, sizeof(str), "{00BFFF}[CANAL EB/PF/HP] %s %s(%d): {FFFFFF}%s", NomeOrg(org), PlayerName(playerid), playerid, params);
    for(new i = 0; i < MAX_PLAYERS; i++)
        if(IsPlayerConnected(i) && VerificarLogin[i] && (info[i][Org] == ORG_EB || info[i][Org] == 3 || info[i][Org] == ORG_HP)) SCM(i, -1, str);
    return 1;
}
// Canal de lideranca das organizacoes Verde/Roxo para gerente (cargo 4) e acima.
CMD:l(playerid, params[])
{
    new str[220], org = info[playerid][Org];
    if(!VerificarLogin[playerid]) return 1;
    if((org != 1 && org != 2) || info[playerid][Cargo] < 4) return SCM(playerid, -1, "L: Apenas gerente, vice-lider ou lider do Verde/Roxo pode usar este canal.");
    if(isnull(params)) return SCM(playerid, -1, "Use: /l [mensagem] (lideranca Verde/Roxo).");
    format(str, sizeof(str), "{FF8C00}[LIDERES %s] %s %s(%d): {FFFFFF}%s", NomeOrg(org), CargoNome(org, info[playerid][Cargo]), PlayerName(playerid), playerid, params);
    for(new i = 0; i < MAX_PLAYERS; i++)
        if(IsPlayerConnected(i) && VerificarLogin[i] && (info[i][Org] == 1 || info[i][Org] == 2) && info[i][Cargo] >= 4) SCM(i, -1, str);
    return 1;
}

CMD:f(playerid, params[])
{
    new str[200], cor[10];
    if(!VerificarLogin[playerid]) return 1;
    if(info[playerid][Org] < 1) return SCM(playerid, -1, "SERVER: Voce nao faz parte de nenhuma organizacao.");
    if(isnull(params)) return SCM(playerid, -1, "{FF0000}Use: /f [mensagem] (radio da sua organizacao).");
    format(cor, sizeof(cor), "%s", CorOrgTxt(info[playerid][Org]));
    format(str, sizeof(str), "%s[RADIO %s] %s %s(%d): {FFFFFF}%s", cor, NomeOrg(info[playerid][Org]), CargoNome(info[playerid][Org], info[playerid][Cargo]), PlayerName(playerid), playerid, params);
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && VerificarLogin[i] && info[i][Org] == info[playerid][Org]) SCM(i, -1, str);
    }
    return 1;
}

// Entradas/saidas administrativas persistentes dos interiores militares e mafiosos.
CMD:criareb(playerid, params[]) return CriarEntradaPortalOrg(playerid, 0);
CMD:saidaeb(playerid, params[]) return CriarSaidaPortalOrg(playerid, 0);
CMD:criarm1(playerid, params[]) return CriarEntradaPortalOrg(playerid, 1);
CMD:saidam1(playerid, params[]) return CriarSaidaPortalOrg(playerid, 1);
CMD:criarm2(playerid, params[]) return CriarEntradaPortalOrg(playerid, 2);
CMD:saidam2(playerid, params[]) return CriarSaidaPortalOrg(playerid, 2);
CMD:setdesteb(playerid, params[]) return DefinirDestinoPortalOrg(playerid, 0);
CMD:setdestm1(playerid, params[]) return DefinirDestinoPortalOrg(playerid, 1);
CMD:setdestm2(playerid, params[]) return DefinirDestinoPortalOrg(playerid, 2);
stock CriarEntradaPortalOrg(playerid, portal)
{
    if(!AdminCriacaoOk(playerid)) return 1;
    GetPlayerPos(playerid, PortalEX[portal], PortalEY[portal], PortalEZ[portal]); GetPlayerFacingAngle(playerid, PortalER[portal]);
    PortalEInt[portal] = GetPlayerInterior(playerid); PortalEVW[portal] = GetPlayerVirtualWorld(playerid); PortalAtivo[portal] = true;
    CriarPickupsPortalOrg(portal); SalvarPortalOrg(portal);
    new msg[96]; format(msg, sizeof(msg), "Entrada de %s criada com sucesso.", PortalNome[portal]); SCM(playerid, -1, msg); return 1;
}
stock CriarSaidaPortalOrg(playerid, portal)
{
    if(!AdminCriacaoOk(playerid)) return 1;
    if(!PortalAtivo[portal]) return SCM(playerid, -1, "SERVER: Crie a entrada antes da saida.");
    if(GetPlayerInterior(playerid) != PortalDestinoInt[portal] || GetPlayerVirtualWorld(playerid) != PortalDestinoVW[portal]) return SCM(playerid, -1, "SERVER: Voce precisa estar no interior e mundo virtual corretos.");
    GetPlayerPos(playerid, PortalSX[portal], PortalSY[portal], PortalSZ[portal]); GetPlayerFacingAngle(playerid, PortalSR[portal]);
    PortalSInt[portal] = GetPlayerInterior(playerid); PortalSVW[portal] = GetPlayerVirtualWorld(playerid); PortalSaidaAtiva[portal] = true;
    CriarPickupsPortalOrg(portal); SalvarPortalOrg(portal);
    new msg[96]; format(msg, sizeof(msg), "Saida de %s criada com sucesso.", PortalNome[portal]); SCM(playerid, -1, msg); return 1;
}
stock DefinirDestinoPortalOrg(playerid, portal)
{
    if(!AdminOk(playerid)) return 1;
    if(GetPlayerInterior(playerid) != PortalDestinoInt[portal]) return SCM(playerid, -1, "SERVER: Voce precisa estar no interior correto deste mapa.");
    GetPlayerPos(playerid, PortalDestinoX[portal], PortalDestinoY[portal], PortalDestinoZ[portal]);
    GetPlayerFacingAngle(playerid, PortalDestinoR[portal]);
    PortalDestinoVW[portal] = GetPlayerVirtualWorld(playerid);
    PortalDestinoCustom[portal] = true;
    SalvarPortalOrg(portal);
    new msg[128]; format(msg, sizeof(msg), "Ponto de chegada de %s gravado: X %.3f Y %.3f Z %.3f (ajuste vertical aplicado somente ao ponto padrao).", PortalNome[portal], PortalDestinoX[portal], PortalDestinoY[portal], PortalDestinoZ[portal]);
    SCM(playerid, -1, msg); return 1;
}
stock CriarPickupsPortalOrg(portal)
{
    if(IsValidDynamicPickup(PortalEntradaPickup[portal])) DestroyDynamicPickup(PortalEntradaPickup[portal]);
    if(IsValidDynamicPickup(PortalSaidaPickup[portal])) DestroyDynamicPickup(PortalSaidaPickup[portal]);
    PortalEntradaPickup[portal] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; PortalSaidaPickup[portal] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    if(PortalAtivo[portal]) PortalEntradaPickup[portal] = CreateDynamicPickup(1318, 1, PortalEX[portal], PortalEY[portal], PortalEZ[portal], PortalEVW[portal], PortalEInt[portal]);
    if(PortalSaidaAtiva[portal]) PortalSaidaPickup[portal] = CreateDynamicPickup(1318, 1, PortalSX[portal], PortalSY[portal], PortalSZ[portal], PortalSVW[portal], PortalSInt[portal]);
    return 1;
}
stock SalvarPortalOrg(portal)
{
    new k[32]; if(!DOF2_FileExists(ARQ_PORTAIS_ORG)) DOF2_CreateFile(ARQ_PORTAIS_ORG);
    format(k, sizeof(k), "P%d_Ativo", portal); DOF2_SetInt(ARQ_PORTAIS_ORG, k, PortalAtivo[portal] ? 1 : 0);
    format(k, sizeof(k), "P%d_SaidaAtiva", portal); DOF2_SetInt(ARQ_PORTAIS_ORG, k, PortalSaidaAtiva[portal] ? 1 : 0);
    format(k, sizeof(k), "P%d_EX", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalEX[portal]); format(k, sizeof(k), "P%d_EY", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalEY[portal]);
    format(k, sizeof(k), "P%d_EZ", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalEZ[portal]); format(k, sizeof(k), "P%d_ER", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalER[portal]);
    format(k, sizeof(k), "P%d_EInt", portal); DOF2_SetInt(ARQ_PORTAIS_ORG, k, PortalEInt[portal]); format(k, sizeof(k), "P%d_EVW", portal); DOF2_SetInt(ARQ_PORTAIS_ORG, k, PortalEVW[portal]);
    format(k, sizeof(k), "P%d_SX", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalSX[portal]); format(k, sizeof(k), "P%d_SY", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalSY[portal]);
    format(k, sizeof(k), "P%d_SZ", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalSZ[portal]); format(k, sizeof(k), "P%d_SR", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalSR[portal]);
    format(k, sizeof(k), "P%d_SInt", portal); DOF2_SetInt(ARQ_PORTAIS_ORG, k, PortalSInt[portal]); format(k, sizeof(k), "P%d_SVW", portal); DOF2_SetInt(ARQ_PORTAIS_ORG, k, PortalSVW[portal]);
    format(k, sizeof(k), "P%d_DInt", portal); DOF2_SetInt(ARQ_PORTAIS_ORG, k, PortalDestinoInt[portal]);
    format(k, sizeof(k), "P%d_DVW", portal); DOF2_SetInt(ARQ_PORTAIS_ORG, k, PortalDestinoVW[portal]);
    format(k, sizeof(k), "P%d_DX", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalDestinoX[portal]); format(k, sizeof(k), "P%d_DY", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalDestinoY[portal]);
    format(k, sizeof(k), "P%d_DZ", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalDestinoZ[portal]);
    format(k, sizeof(k), "P%d_DR", portal); DOF2_SetFloat(ARQ_PORTAIS_ORG, k, PortalDestinoR[portal]);
    format(k, sizeof(k), "P%d_DCustom", portal); DOF2_SetInt(ARQ_PORTAIS_ORG, k, PortalDestinoCustom[portal] ? 1 : 0); DOF2_SaveFile(); return 1;
}
stock CarregarPortaisOrg()
{
    new k[32]; if(!DOF2_FileExists(ARQ_PORTAIS_ORG)) return 1;
    for(new po = 0; po < MAX_PORTAIS_ORG; po++)
    {
        format(k, sizeof(k), "P%d_Ativo", po); PortalAtivo[po] = (DOF2_GetInt(ARQ_PORTAIS_ORG, k) == 1); format(k, sizeof(k), "P%d_SaidaAtiva", po); PortalSaidaAtiva[po] = (DOF2_GetInt(ARQ_PORTAIS_ORG, k) == 1);
        format(k, sizeof(k), "P%d_EX", po); PortalEX[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k); format(k, sizeof(k), "P%d_EY", po); PortalEY[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k);
        format(k, sizeof(k), "P%d_EZ", po); PortalEZ[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k); format(k, sizeof(k), "P%d_ER", po); PortalER[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k);
        format(k, sizeof(k), "P%d_EInt", po); PortalEInt[po] = DOF2_GetInt(ARQ_PORTAIS_ORG, k); format(k, sizeof(k), "P%d_EVW", po); PortalEVW[po] = DOF2_GetInt(ARQ_PORTAIS_ORG, k);
        format(k, sizeof(k), "P%d_SX", po); PortalSX[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k); format(k, sizeof(k), "P%d_SY", po); PortalSY[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k);
        format(k, sizeof(k), "P%d_SZ", po); PortalSZ[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k); format(k, sizeof(k), "P%d_SR", po); PortalSR[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k);
        format(k, sizeof(k), "P%d_SInt", po); PortalSInt[po] = DOF2_GetInt(ARQ_PORTAIS_ORG, k); format(k, sizeof(k), "P%d_SVW", po); PortalSVW[po] = DOF2_GetInt(ARQ_PORTAIS_ORG, k);
        format(k, sizeof(k), "P%d_DCustom", po); PortalDestinoCustom[po] = (DOF2_GetInt(ARQ_PORTAIS_ORG, k) == 1);
        format(k, sizeof(k), "P%d_DInt", po);
        if(PortalDestinoCustom[po] && DOF2_GetInt(ARQ_PORTAIS_ORG, k) > 0)
        {
            PortalDestinoInt[po] = DOF2_GetInt(ARQ_PORTAIS_ORG, k);
            format(k, sizeof(k), "P%d_DVW", po); PortalDestinoVW[po] = DOF2_GetInt(ARQ_PORTAIS_ORG, k);
            format(k, sizeof(k), "P%d_DX", po); PortalDestinoX[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k);
            format(k, sizeof(k), "P%d_DY", po); PortalDestinoY[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k);
            format(k, sizeof(k), "P%d_DZ", po); PortalDestinoZ[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k);
            format(k, sizeof(k), "P%d_DR", po); PortalDestinoR[po] = DOF2_GetFloat(ARQ_PORTAIS_ORG, k);
        }
        CriarPickupsPortalOrg(po);
    }
    return 1;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// PRESIDIO (Policia Federal)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// ADMIN: cria/salva a entrada externa na posicao atual; o ponto interno continua configuravel.
CMD:criarpresidio(playerid, params[])
{
    if(!AdminCriacaoOk(playerid)) return 1;
    GetPlayerPos(playerid, PresEntradaX, PresEntradaY, PresEntradaZ);
    GetPlayerFacingAngle(playerid, PresEntradaR);
    PresEntradaInt = GetPlayerInterior(playerid);
    PresEntradaVW = GetPlayerVirtualWorld(playerid);
    PresEntradaAtiva = true;
    PresAtivo = false;
    PresInt = PRESIDIO_INTERIOR;
    PresVW = 0;
    SalvarPresidio();
    CriarPickupsPresidio();
    SCM(playerid, -1, "{1E90FF}PRESIDIO:{FFFFFF} Entrada criada. Agora entre no mapa no interior 9 e use /setpresidio para configurar a saida.");
    return 1;
}

// ADMIN: va ate DENTRO do predio do presidio e use /setpresidio (salva posicao + interior)
CMD:setpresidio(playerid, params[])
{
    if(!AdminOk(playerid)) return 1;
    GetPlayerPos(playerid, PresX, PresY, PresZ);
    GetPlayerFacingAngle(playerid, PresR);
    PresInt = PRESIDIO_INTERIOR;
    PresVW = GetPlayerVirtualWorld(playerid);
    PresAtivo = true;
    SalvarPresidio();
    CriarPickupsPresidio();
    new str[144];
    format(str, sizeof(str), "{1E90FF}PRESIDIO:{FFFFFF} Presidio definido aqui (X %.2f | Y %.2f | Z %.2f | Interior %d | VW %d).", PresX, PresY, PresZ, PresInt, PresVW);
    SCM(playerid, -1, str);
    return 1;
}

// ADMIN: ponto onde o preso aparece quando e solto (ex: na porta do presidio)
CMD:setsoltura(playerid, params[])
{
    if(!AdminOk(playerid)) return 1;
    GetPlayerPos(playerid, SolX, SolY, SolZ);
    GetPlayerFacingAngle(playerid, SolR);
    SolInt = GetPlayerInterior(playerid);
    SolVW = GetPlayerVirtualWorld(playerid);
    SalvarPresidio();
    SCM(playerid, -1, "{1E90FF}PRESIDIO:{FFFFFF} Ponto de soltura definido aqui.");
    return 1;
}

CMD:prender(playerid, params[])
{
    new id, minutos, str[144], Float:x, Float:y, Float:z;
    if(info[playerid][Org] != 3) return SCM(playerid, -1, "SERVER: Apenas a Policia Federal pode prender.");
    if(!PolTrab[playerid]) return SCM(playerid, -1, "SERVER: Voce precisa estar em servico (/servico) para prender.");
    if(sscanf(params, "dd", id, minutos)) return SCM(playerid, -1, "{FF0000}Use: /prender [ID] [minutos].");
    if(!PresAtivo) return SCM(playerid, -1, "SERVER: O presidio ainda nao foi definido por um administrador (/setpresidio).");
    if(!AlvoOk(playerid, id)) return 1;
    if(id == playerid) return SCM(playerid, -1, "SERVER: Voce nao pode prender a si mesmo.");
    if(minutos < 1 || minutos > MAX_PRENDER_MIN) { format(str, sizeof(str), "SERVER: Tempo invalido. Use de 1 a %d minutos.", MAX_PRENDER_MIN); return SCM(playerid, -1, str); }
    if(PresoTempo[id] > 0) return SCM(playerid, -1, "SERVER: Esse player ja esta preso.");
    GetPlayerPos(id, x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z) || GetPlayerVirtualWorld(playerid) != GetPlayerVirtualWorld(id)) return SCM(playerid, -1, "SERVER: Voce precisa estar perto do player para prender.");
    PresoTempo[id] = minutos * 60;
    EnviarProPresidio(id);
    format(str, sizeof(str), "{1E90FF}PF:{FFFFFF} %s(%d) prendeu %s(%d) por %d minuto(s).", PlayerName(playerid), playerid, PlayerName(id), id, minutos);
    MensagemOrg(3, str);
    format(str, sizeof(str), "{1E90FF}PRESIDIO:{FFFFFF} Voce foi preso por %d minuto(s) por %s.", minutos, PlayerName(playerid));
    SCM(id, -1, str);
    SalvarDados(id);
    return 1;
}

// Delegado / Chefe da Policia soltam antes do tempo
CMD:soltar(playerid, params[])
{
    new id, str[144];
    if(info[playerid][Org] != 3 || info[playerid][Cargo] < 5) return SCM(playerid, -1, "SERVER: Apenas Delegado ou Chefe da Policia podem soltar.");
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /soltar [ID].");
    if(!AlvoOk(playerid, id)) return 1;
    if(PresoTempo[id] < 1) return SCM(playerid, -1, "SERVER: Esse player nao esta preso.");
    SoltarPreso(id);
    format(str, sizeof(str), "{1E90FF}PF:{FFFFFF} %s(%d) soltou %s(%d).", PlayerName(playerid), playerid, PlayerName(id), id);
    MensagemOrg(3, str);
    return 1;
}

stock EnviarProPresidio(id)
{
    if(GetPlayerState(id) == PLAYER_STATE_DRIVER || GetPlayerState(id) == PLAYER_STATE_PASSENGER) RemovePlayerFromVehicle(id);
    ResetPlayerWeapons(id);
    SetPlayerInterior(id, PresInt);
    SetPlayerVirtualWorld(id, PresVW);
    SetPlayerPos(id, PresX, PresY, PresZ);
    SetPlayerFacingAngle(id, PresR);
    SetCameraBehindPlayer(id);
    return 1;
}

stock SoltarPreso(id)
{
    PresoTempo[id] = 0;
    SetPlayerInterior(id, SolInt);
    SetPlayerVirtualWorld(id, SolVW);
    SetPlayerPos(id, SolX, SolY, SolZ);
    SetPlayerFacingAngle(id, SolR);
    SetCameraBehindPlayer(id);
    SCM(id, -1, "{1E90FF}PRESIDIO:{FFFFFF} Voce cumpriu sua pena e foi solto.");
    SalvarDados(id);
    return 1;
}

public VerPresos()
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !VerificarLogin[i] || PresoTempo[i] < 1) continue;
        PresoTempo[i]--;
        if(PresoTempo[i] < 1) { SoltarPreso(i); continue; }
        // nao deixa fugir do presidio
        if(PresAtivo && (GetPlayerInterior(i) != PresInt || GetPlayerVirtualWorld(i) != PresVW || !IsPlayerInRangeOfPoint(i, 80.0, PresX, PresY, PresZ)))
        {
            SetPlayerInterior(i, PresInt);
            SetPlayerVirtualWorld(i, PresVW);
            SetPlayerPos(i, PresX, PresY, PresZ);
        }
        if(PresoTempo[i] % 60 == 0)
        {
            new s[96];
            format(s, sizeof(s), "{1E90FF}PRESIDIO:{FFFFFF} Faltam %d minuto(s) para sua soltura.", PresoTempo[i] / 60);
            SCM(i, -1, s);
        }
    }
    return 1;
}

stock DestruirPickupsPresidio()
{
    if(PresEntradaPickup != -1) { DestroyPickup(PresEntradaPickup); PresEntradaPickup = -1; }
    if(PresSaidaPickup != -1) { DestroyPickup(PresSaidaPickup); PresSaidaPickup = -1; }
    return 1;
}

stock CriarPickupsPresidio()
{
    DestruirPickupsPresidio();
    if(!PresEntradaAtiva) return 1;
    PresEntradaPickup = CreatePickup(1318, 1, PresEntradaX, PresEntradaY, PresEntradaZ, PresEntradaVW);
    if(PresAtivo && PresInt == PRESIDIO_INTERIOR)
        PresSaidaPickup = CreatePickup(1318, 1, PresX, PresY, PresZ, PresVW);
    return 1;
}

stock SalvarPresidio()
{
    if(!DOF2_FileExists(ARQ_PRESIDIO)) DOF2_CreateFile(ARQ_PRESIDIO);
    DOF2_SetInt(ARQ_PRESIDIO, "Ativo", PresAtivo ? 1 : 0);
    DOF2_SetInt(ARQ_PRESIDIO, "EntradaAtiva", PresEntradaAtiva ? 1 : 0);
    DOF2_SetFloat(ARQ_PRESIDIO, "EntradaX", PresEntradaX); DOF2_SetFloat(ARQ_PRESIDIO, "EntradaY", PresEntradaY);
    DOF2_SetFloat(ARQ_PRESIDIO, "EntradaZ", PresEntradaZ); DOF2_SetFloat(ARQ_PRESIDIO, "EntradaR", PresEntradaR);
    DOF2_SetInt(ARQ_PRESIDIO, "EntradaInt", PresEntradaInt); DOF2_SetInt(ARQ_PRESIDIO, "EntradaVW", PresEntradaVW);
    DOF2_SetFloat(ARQ_PRESIDIO, "X", PresX); DOF2_SetFloat(ARQ_PRESIDIO, "Y", PresY);
    DOF2_SetFloat(ARQ_PRESIDIO, "Z", PresZ); DOF2_SetFloat(ARQ_PRESIDIO, "R", PresR);
    DOF2_SetInt(ARQ_PRESIDIO, "Int", PresInt); DOF2_SetInt(ARQ_PRESIDIO, "VW", PresVW);
    DOF2_SetFloat(ARQ_PRESIDIO, "SX", SolX); DOF2_SetFloat(ARQ_PRESIDIO, "SY", SolY);
    DOF2_SetFloat(ARQ_PRESIDIO, "SZ", SolZ); DOF2_SetFloat(ARQ_PRESIDIO, "SR", SolR);
    DOF2_SetInt(ARQ_PRESIDIO, "SInt", SolInt); DOF2_SetInt(ARQ_PRESIDIO, "SVW", SolVW);
    DOF2_SaveFile();
    return 1;
}

stock CarregarPresidio()
{
    if(!DOF2_FileExists(ARQ_PRESIDIO)) return 1;
    PresAtivo = (DOF2_GetInt(ARQ_PRESIDIO, "Ativo") == 1);
    PresEntradaAtiva = (DOF2_GetInt(ARQ_PRESIDIO, "EntradaAtiva") == 1);
    PresEntradaX = DOF2_GetFloat(ARQ_PRESIDIO, "EntradaX"); PresEntradaY = DOF2_GetFloat(ARQ_PRESIDIO, "EntradaY");
    PresEntradaZ = DOF2_GetFloat(ARQ_PRESIDIO, "EntradaZ"); PresEntradaR = DOF2_GetFloat(ARQ_PRESIDIO, "EntradaR");
    PresEntradaInt = DOF2_GetInt(ARQ_PRESIDIO, "EntradaInt"); PresEntradaVW = DOF2_GetInt(ARQ_PRESIDIO, "EntradaVW");
    PresX = DOF2_GetFloat(ARQ_PRESIDIO, "X"); PresY = DOF2_GetFloat(ARQ_PRESIDIO, "Y");
    PresZ = DOF2_GetFloat(ARQ_PRESIDIO, "Z"); PresR = DOF2_GetFloat(ARQ_PRESIDIO, "R");
    PresInt = PRESIDIO_INTERIOR; PresVW = DOF2_GetInt(ARQ_PRESIDIO, "VW");
    SolX = DOF2_GetFloat(ARQ_PRESIDIO, "SX"); SolY = DOF2_GetFloat(ARQ_PRESIDIO, "SY");
    SolZ = DOF2_GetFloat(ARQ_PRESIDIO, "SZ"); SolR = DOF2_GetFloat(ARQ_PRESIDIO, "SR");
    SolInt = DOF2_GetInt(ARQ_PRESIDIO, "SInt"); SolVW = DOF2_GetInt(ARQ_PRESIDIO, "SVW");
    if(SolX == 0.0 && SolY == 0.0)
    {
        SolX = SPAWN_X; SolY = SPAWN_Y; SolZ = SPAWN_Z; SolR = SPAWN_R;
    }
    return 1;
}

CMD:setskin(playerid, params[])
{
    new ID,SKIN,str[999];
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    {
        if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
        {
            if(sscanf(params, "dd",ID,SKIN)) return SCM(playerid, -1, "{FF0000}Use: /setskin [ID] [SKIN]");
			{
                format(str,sizeof(str), "SERVER: Voce deu skin {FFFFFF}%d{FFFFFF} Para {2E8B57}%s(%d){FFFFFF}.", SKIN, PlayerName(ID), ID);
				SCM(playerid, -1, str);
				format(str,sizeof(str), "SERVER: O Administrador {FFFFFF}{2E8B57}%s(%d){FFFFFF}{FFFFFF} te deu Skin {2E8B57}%d{FFFFFF}.",PlayerName(playerid), playerid,SKIN);
				SCM(ID, -1, str);
	         	format(arquivo, sizeof(arquivo), PASTA_CONTAS, PlayerName(ID));
				if(DOF2_FileExists(arquivo))
                {
                    SetPlayerSkin(ID, SKIN);
		 			DOF2_SetInt(arquivo, "Skin", SKIN);
				    DOF2_SaveFile();
                }
            }
        }
    }
    return 1;
}
CMD:dv(playerid,params[])
{
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    {
        if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
        {
            new vehicleid = GetPlayerVehicleID(playerid);
            if(vehicleid > 0 && VOrgDono[vehicleid] > 0)
            {
                new grupo = IndiceVeiculoOrg(VOrgDono[vehicleid]), slot = VOrgSlot[vehicleid] % MAX_VEICULOS_ORG;
                if(grupo >= 0 && slot >= 0 && slot < MAX_VEICULOS_ORG)
                {
                    ApagarVeiculoOrgSlot(VOrgDono[vehicleid], slot);
                    return SCM(playerid, -1, "SERVER: Veiculo organizacional e seu pickup removidos permanentemente.");
                }
            }
            if(vehicleid > 0) DestroyVehicle(vehicleid);
        }
    }
    return 1;
}
CMD:rc(playerid, params[])
{
    new total = 0, msg[144];
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
    for(new grupo = 0; grupo < 5; grupo++)
    {
        for(new slot = 0; slot < MAX_VEICULOS_ORG; slot++)
        {
            if(VOrgAtivo[grupo][slot])
            {
                if(VOrgVeiculo[grupo][slot] > 0 && IsValidVehicle(VOrgVeiculo[grupo][slot])) DestroyVehicle(VOrgVeiculo[grupo][slot]);
                VOrgVeiculo[grupo][slot] = 0;
                if(VOrgPickup[grupo][slot] != STREAMER_TAG_PICKUP:INVALID_STREAMER_ID) DestroyDynamicPickup(VOrgPickup[grupo][slot]);
                if(VOrgLabel[grupo][slot] != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID) DestroyDynamic3DTextLabel(VOrgLabel[grupo][slot]);
                VOrgPickup[grupo][slot] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; VOrgLabel[grupo][slot] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
                VOrgAtivo[grupo][slot] = false;
                SalvarVeiculoOrg(grupo, slot);
            }
        }
    }
    for(new vehicleid = 1; vehicleid < MAX_VEHICLES; vehicleid++)
    {
        if(IsValidVehicle(vehicleid))
        {
            VOrgDono[vehicleid] = 0; VOrgRetiradoPor[vehicleid] = -1; VOrgSaiuDaGaragem[vehicleid] = false;
            DestroyVehicle(vehicleid);
            total++;
        }
    }
    format(msg, sizeof(msg), "SERVER: RC removeu %d veiculo(s) do servidor e apagou pontos de retirada de Green/Purple, PF, HP e EB.", total);
    return SCM(playerid, -1, msg);
}
CMD:rcar(playerid,params[])
{
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    {
        if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
        {
            RepairVehicle(GetPlayerVehicleID(playerid));
        }
    }
    return 1;
}
CMD:aviso(playerid,params[])
{
    new str[999],TEXTO;
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    {
        if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
        {
            if(sscanf(params, "s",TEXTO)) return SCM(playerid, -1, "{FF0000}Use: /aviso [TEXTO]");
			{
			  	SendClientMessageToAll(-1, "{2E8B57}|_______________ {FFFFFF}Aviso da Administracao{2E8B57} _______________|");
				format(str, 128, "{FFFFFF}Admin {2E8B57}%s(%d){FFFFFF}{FFFFFF}: %s.",PlayerName(playerid), playerid, TEXTO);
				SendClientMessageToAll(-1, str);
			}
        }
    }
    return 1;
}
CMD:tv(playerid,params[])
{
    new id;
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    if(EstaTv[playerid] == 0)
    {
        if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
        {
            if(sscanf(params,"i",id)) return SCM(playerid, -1, "Use /tv [ID]");
    	    if(id == playerid) return SCM(playerid, 0xFF0000AA, "Voce nao pode assistir!");
    	    if(!IsPlayerConnected(id)) return SCM(playerid, -1, "SERVER: Esse player nao esta online.");
    	    SCM(playerid, 0xFF0000AA, "Para parar de assistir use /tvoff.");
    		TogglePlayerSpectating(playerid, 1);
    		PlayerSpectatePlayer(playerid, id);
    		PlayerSpectateVehicle(playerid, GetPlayerVehicleID(id));
    	    EstaTv[playerid] = 1;
      }
  	  }else {
  		SCM(playerid, -1, "Voce ja esta tv em alguem, Use: /tvoff");
    }
    return 1;
}
CMD:tvoff(playerid,params[])
{
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    if(EstaTv[playerid] == 1){
    if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
 	{
		TogglePlayerSpectating(playerid, 0);
		PlayerSpectatePlayer(playerid, playerid);
		PlayerSpectateVehicle(playerid, GetPlayerVehicleID(playerid));
	    EstaTv[playerid] = 0;
    }
    }else {
    	SCM(playerid, 0xFF0000AA, "Voce nao esta tv em alguem.");
    }
   	return 1;
}
CMD:ir(playerid,params[])
{
    new id, Float:PedPos[3], string[999];
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    {
        if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
        {
            if(sscanf(params, "d", id)) return SCM(playerid, 0xFF0000AA, "use: /ir [ID].");
            if(!IsPlayerConnected(id)) return SCM(playerid, -1, "SERVER: Esse player nao esta online.");
            GetPlayerPos(id, PedPos[0], PedPos[1], PedPos[2]);
            SetPlayerInterior(playerid, GetPlayerInterior(id));
            SetPlayerVirtualWorld(playerid, GetPlayerVirtualWorld(id));
            SetPlayerPos(playerid, PedPos[0], PedPos[1], PedPos[2]);
            format(string, 999, "SERVER: Voce foi ate o player {2E8B57}%s{FFFFFF}.", PlayerName(id));
            SCM(playerid, -1, string);
        }
    }
    return 1;
}
CMD:trazer(playerid,params[])
{
    new id, Float:PedPos[3], string[999];
    if(info[playerid][Admin] < 10) return SCM(playerid, -1, "SERVER: Voce nao tem permissao.");
    {
        if(Trabalhando[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho.");
        {
            if(sscanf(params, "d", id)) return SCM(playerid, 0xFF0000AA, "use: /trazer [ID].");
            if(!IsPlayerConnected(id)) return SCM(playerid, -1, "SERVER: Esse player nao esta online.");
            GetPlayerPos(playerid, PedPos[0], PedPos[1], PedPos[2]);
            SetPlayerInterior(id, GetPlayerInterior(playerid));
            SetPlayerVirtualWorld(id, GetPlayerVirtualWorld(playerid));
            SetPlayerPos(id, PedPos[0], PedPos[1], PedPos[2]);
            format(string, 999, "SERVER: O administrador trouxe o Player {2E8B57}%s{FFFFFF}.", PlayerName(id));
            SCM(playerid, -1, string);
        }
    }
    return 1;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// NOVOS COMANDOS ADMIN
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
CMD:tp(playerid, params[])
{
    if(!AdminOk(playerid)) return 1;
    if(!strcmp(params, "off", true))
    {
        AutoTP[playerid] = 0;
        SCM(playerid, -1, "{2E8B57}AutoTP:{FFFFFF} Desativado.");
    }
    else
    {
        AutoTP[playerid] = 1;
        SCM(playerid, -1, "{2E8B57}AutoTP:{FFFFFF} Ativado. Marque um ponto no mapa para teleportar (/tp off desativa).");
    }
    return 1;
}

CMD:setlevel(playerid, params[])
{
    new id, level, str[144];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "dd", id, level)) return SCM(playerid, -1, "{FF0000}Use: /setlevel [ID] [LEVEL].");
    if(!AlvoOk(playerid, id)) return 1;
    SetPlayerScore(id, level);
    info[id][Level] = level;
    SalvarDados(id);
    format(str, sizeof(str), "SERVER: Voce setou level {2E8B57}%d{FFFFFF} para {2E8B57}%s(%d){FFFFFF}.", level, PlayerName(id), id);
    SCM(playerid, -1, str);
    format(str, sizeof(str), "SERVER: O Administrador {2E8B57}%s(%d){FFFFFF} setou seu level para {2E8B57}%d{FFFFFF}.", PlayerName(playerid), playerid, level);
    SCM(id, -1, str);
    return 1;
}

CMD:setarma(playerid, params[])
{
    new id, arma, municao, str[144];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "ddd", id, arma, municao)) return SCM(playerid, -1, "{FF0000}Use: /setarma [ID] [ARMA] [MUNICAO].");
    if(!AlvoOk(playerid, id)) return 1;
    if(arma < 1 || arma > 46) return SCM(playerid, -1, "SERVER: ID de arma invalido (1 a 46).");
    if(municao < 1 || municao > 9999) return SCM(playerid, -1, "SERVER: Municao invalida (1 a 9999).");
    GivePlayerWeapon(id, arma, municao);
    format(str, sizeof(str), "SERVER: Voce deu a arma {2E8B57}%d{FFFFFF} com {2E8B57}%d{FFFFFF} de municao para {2E8B57}%s(%d){FFFFFF}.", arma, municao, PlayerName(id), id);
    SCM(playerid, -1, str);
    format(str, sizeof(str), "SERVER: O Administrador {2E8B57}%s(%d){FFFFFF} te deu a arma {2E8B57}%d{FFFFFF} com {2E8B57}%d{FFFFFF} de municao.", PlayerName(playerid), playerid, arma, municao);
    SCM(id, -1, str);
    return 1;
}

CMD:setorg(playerid, params[])
{
    new id, org, str[144];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "dd", id, org)) return SCM(playerid, -1, "{FF0000}Use: /setorg [ID] [1 Verde | 2 Roxo | 3 PF | 4 HP | 5 EB | 6 Mina | 7 Litoral | 0 Remover].");
    if(!AlvoOk(playerid, id)) return 1;
    if(org < 0 || org > MAX_ORG_ID) return SCM(playerid, -1, "SERVER: Organizacao invalida. Use 1-7 (0 remove); IDs 5, 6 e 7 sao EB, Mafia da Mina e Mafia do Litoral.");
    LimparLider(id);
    if(org == 0) info[id][Cargo] = 0;
    else if(info[id][Org] != org) info[id][Cargo] = 1;
    info[id][Org] = org;
    AplicarOrg(id, true);
    SalvarDados(id);
    format(str, sizeof(str), "SERVER: Voce setou {2E8B57}%s(%d){FFFFFF} na organizacao {2E8B57}%s{FFFFFF}.", PlayerName(id), id, NomeOrg(org));
    SCM(playerid, -1, str);
    format(str, sizeof(str), "SERVER: O Administrador {2E8B57}%s(%d){FFFFFF} te colocou na organizacao {2E8B57}%s{FFFFFF}.", PlayerName(playerid), playerid, NomeOrg(org));
    SCM(id, -1, str);
    return 1;
}

CMD:setdinheiro(playerid, params[])
{
    new id, valor, str[144];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "dd", id, valor)) return SCM(playerid, -1, "{FF0000}Use: /setdinheiro [ID] [VALOR].");
    if(!AlvoOk(playerid, id)) return 1;
    ResetPlayerMoney(id);
    GivePlayerMoney(id, valor);
    SalvarDados(id);
    format(str, sizeof(str), "SERVER: Voce setou {2E8B57}$%d{FFFFFF} para {2E8B57}%s(%d){FFFFFF}.", valor, PlayerName(id), id);
    SCM(playerid, -1, str);
    format(str, sizeof(str), "SERVER: O Administrador {2E8B57}%s(%d){FFFFFF} setou seu dinheiro para {2E8B57}$%d{FFFFFF}.", PlayerName(playerid), playerid, valor);
    SCM(id, -1, str);
    return 1;
}

CMD:setdinhero(playerid, params[])
{
    return cmd_setdinheiro(playerid, params);
}

CMD:setvip(playerid, params[])
{
    new id, estado, conta[128], msg[120];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "dd", id, estado) || (estado != 0 && estado != 1)) return SCM(playerid, -1, "Uso: /setvip [ID] [0 remove | 1 ativa].");
    if(!AlvoOk(playerid, id)) return 1;
    PlayerVIP[id] = (estado == 1);
    format(conta, sizeof(conta), PASTA_CONTAS, PlayerName(id));
    if(DOF2_FileExists(conta)) { DOF2_SetInt(conta, "VIP", estado); DOF2_SaveFile(); }
    format(msg, sizeof(msg), "VIP: %s agora esta %s.", PlayerName(id), estado ? "VIP" : "sem VIP");
    return SCM(playerid, -1, msg);
}
CMD:v(playerid, params[])
{
    new msg[160];
    if(!LogadoOk(playerid)) return 1;
    if(!PlayerVIP[playerid]) return SCM(playerid, -1, "VIP: Somente jogadores VIP podem usar o chat.");
    if(!strlen(params)) return SCM(playerid, -1, "Uso: /v [mensagem].");
    format(msg, sizeof(msg), "{FFD700}[CHAT VIP] %s(%d): {FFFFFF}%s", PlayerName(playerid), playerid, params);
    for(new i = 0; i < MAX_PLAYERS; i++) if(IsPlayerConnected(i) && VerificarLogin[i] && PlayerVIP[i]) SCM(i, -1, msg);
    return 1;
}
CMD:mute(playerid, params[])
{
    new id, minutos, motivo[64], msg[180];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "dds[64]", id, minutos, motivo)) return SCM(playerid, -1, "Uso: /mute [ID] [minutos] [motivo].");
    if(!AlvoOk(playerid, id) || minutos < 1 || minutos > 1440) return SCM(playerid, -1, "Mute: ID ou duracao invalida (1-1440 minutos).");
    if(id == playerid || (info[id][Admin] > 0 && info[id][Admin] >= info[playerid][Admin])) return SCM(playerid, -1, "Mute: nao pode punir a si mesmo ou admin de nivel igual/superior.");
    MuteAte[id] = gettime() + minutos * 60;
    format(msg, sizeof(msg), "MUTE: %s foi mutado por %d minuto(s). Motivo: %s", PlayerName(id), minutos, motivo);
    SendClientMessageToAll(0xFF8080FF, msg);
    return 1;
}
CMD:kick(playerid, params[])
{
    new id, motivo[64], msg[180];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "ds[64]", id, motivo)) return SCM(playerid, -1, "Uso: /kick [ID] [motivo].");
    if(!AlvoOk(playerid, id)) return 1;
    if(id == playerid || (info[id][Admin] > 0 && info[id][Admin] >= info[playerid][Admin])) return SCM(playerid, -1, "Kick: nao pode expulsar a si mesmo ou admin de nivel igual/superior.");
    format(msg, sizeof(msg), "PUNICAO: %s(%d) foi expulso por %s. Motivo: %s", PlayerName(id), id, PlayerName(playerid), motivo);
    SendClientMessageToAll(0xFF8080FF, msg);
    SCM(id, -1, "PUNICAO: Voce sera desconectado em instantes.");
    SetTimerEx("KickarPlayer", 1000, false, "i", id);
    return 1;
}
CMD:jail(playerid, params[])
{
    new id, minutos, motivo[64], msg[200];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "dds[64]", id, minutos, motivo)) return SCM(playerid, -1, "Uso: /jail [ID] [minutos 1-60] [motivo].");
    if(!AlvoOk(playerid, id)) return 1;
    if(id == playerid || (info[id][Admin] > 0 && info[id][Admin] >= info[playerid][Admin])) return SCM(playerid, -1, "Jail: nao pode prender a si mesmo ou admin de nivel igual/superior.");
    if(!PresAtivo) return SCM(playerid, -1, "Jail: o presidio ainda nao foi configurado (/setpresidio).");
    if(minutos < 1 || minutos > MAX_PRENDER_MIN) return SCM(playerid, -1, "Jail: duracao deve ser de 1 a 60 minutos.");
    PresoTempo[id] = minutos * 60;
    EnviarProPresidio(id);
    format(msg, sizeof(msg), "PUNICAO: %s(%d) foi preso por %d minuto(s) por %s. Motivo: %s", PlayerName(id), id, minutos, PlayerName(playerid), motivo);
    SendClientMessageToAll(0xFF8080FF, msg);
    SalvarDados(id);
    return 1;
}
CMD:unjail(playerid, params[])
{
    new id, msg[144];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "Uso: /unjail [ID].");
    if(!AlvoOk(playerid, id)) return 1;
    if(PresoTempo[id] <= 0) return SCM(playerid, -1, "Unjail: esse jogador nao esta preso.");
    SoltarPreso(id);
    format(msg, sizeof(msg), "PUNICAO: %s(%d) foi libertado por %s.", PlayerName(id), id, PlayerName(playerid));
    SendClientMessageToAll(0xFF8080FF, msg);
    return 1;
}
CMD:warn(playerid, params[])
{
    new id, motivo[64], msg[180], conta[128], avisos;
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "ds[64]", id, motivo)) return SCM(playerid, -1, "Uso: /warn [ID] [motivo].");
    if(!AlvoOk(playerid, id)) return 1;
    if(id == playerid || (info[id][Admin] > 0 && info[id][Admin] >= info[playerid][Admin])) return SCM(playerid, -1, "Warn: nao pode advertir a si mesmo ou admin de nivel igual/superior.");
    format(conta, sizeof(conta), PASTA_CONTAS, PlayerName(id));
    if(DOF2_FileExists(conta))
    {
        avisos = DOF2_GetInt(conta, "Avisos") + 1;
        DOF2_SetInt(conta, "Avisos", avisos);
        DOF2_SaveFile();
    }
    else avisos = 1;
    format(msg, sizeof(msg), "ADVERTENCIA %d: %s recebeu aviso de %s. Motivo: %s", avisos, PlayerName(id), PlayerName(playerid), motivo);
    SendClientMessageToAll(0xFFCC00FF, msg);
    return 1;
}
// Ban da CONTA (sem banir o IP)
CMD:ban(playerid, params[])
{
    new id, motivo[64], str[200], arq[64];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "ds[64]", id, motivo)) return SCM(playerid, -1, "{FF0000}Use: /ban [ID] [MOTIVO].");
    if(!IsPlayerConnected(id)) return SCM(playerid, -1, "SERVER: Esse player nao esta online.");
    if(id == playerid) return SCM(playerid, -1, "SERVER: Voce nao pode banir a si mesmo.");
    if(info[id][Admin] >= info[playerid][Admin] && info[id][Admin] > 0) return SCM(playerid, -1, "SERVER: Voce nao pode banir um administrador de nivel igual ou superior.");
    format(arq, sizeof(arq), PASTA_CONTAS, PlayerName(id));
    if(!DOF2_FileExists(arq)) return SCM(playerid, -1, "SERVER: Esse player nao tem conta registrada. Use /banip.");
    DOF2_SetInt(arq, "Banido", 1);
    DOF2_SetString(arq, "MotivoBan", motivo);
    DOF2_SetString(arq, "BanidoPor", PlayerName(playerid));
    DOF2_SaveFile();
    format(str, sizeof(str), "{FF0000}SERVER: O Administrador %s baniu %s. Motivo: %s", PlayerName(playerid), PlayerName(id), motivo);
    SendClientMessageToAll(-1, str);
    SCM(id, -1, "{FF0000}SERVER: Sua conta foi banida.");
    SetTimerEx("KickarPlayer", 1000, false, "i", id);
    return 1;
}

// Ban por IP
CMD:banip(playerid, params[])
{
    new id, motivo[64], str[200], ip[16];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "ds[64]", id, motivo)) return SCM(playerid, -1, "{FF0000}Use: /banip [ID] [MOTIVO].");
    if(!IsPlayerConnected(id)) return SCM(playerid, -1, "SERVER: Esse player nao esta online.");
    if(id == playerid) return SCM(playerid, -1, "SERVER: Voce nao pode banir a si mesmo.");
    if(info[id][Admin] > 0 && info[id][Admin] >= info[playerid][Admin]) return SCM(playerid, -1, "SERVER: Voce nao pode banir o IP de admin de nivel igual ou superior.");
    GetPlayerIp(id, ip, sizeof(ip));
    format(str, sizeof(str), "{FF0000}SERVER: O Administrador %s baniu o IP de %s. Motivo: %s", PlayerName(playerid), PlayerName(id), motivo);
    SendClientMessageToAll(-1, str);
    format(str, sizeof(str), "SERVER: IP banido: {2E8B57}%s{FFFFFF} (use /desbanip %s para liberar).", ip, ip);
    SCM(playerid, -1, str);
    SCM(id, -1, "{FF0000}SERVER: Seu IP foi banido.");
    SetTimerEx("BanirPlayer", 1000, false, "is", id, motivo);
    return 1;
}

// Desban da CONTA (por nome)
CMD:desban(playerid, params[])
{
    new nome[MAX_PLAYER_NAME], arq[64], str[144];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "s[24]", nome)) return SCM(playerid, -1, "{FF0000}Use: /desban [NOME_DA_CONTA].");
    if(strfind(nome, "/") != -1 || strfind(nome, "\\") != -1 || strfind(nome, "..") != -1) return SCM(playerid, -1, "SERVER: Nome invalido.");
    format(arq, sizeof(arq), PASTA_CONTAS, nome);
    if(!DOF2_FileExists(arq)) return SCM(playerid, -1, "SERVER: Conta nao encontrada.");
    if(DOF2_GetInt(arq, "Banido") != 1) return SCM(playerid, -1, "SERVER: Essa conta nao esta banida.");
    DOF2_SetInt(arq, "Banido", 0);
    DOF2_SetString(arq, "MotivoBan", "");
    DOF2_SaveFile();
    format(str, sizeof(str), "SERVER: Conta {2E8B57}%s{FFFFFF} desbanida.", nome);
    SCM(playerid, -1, str);
    return 1;
}

// Desban por IP
CMD:desbanip(playerid, params[])
{
    new ip[16], str[64];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "s[16]", ip)) return SCM(playerid, -1, "{FF0000}Use: /desbanip [IP].");
    if(strlen(ip) < 7) return SCM(playerid, -1, "SERVER: IP invalido.");
    for(new i = 0; ip[i] != '\0'; i++)
    {
        if(!((ip[i] >= '0' && ip[i] <= '9') || ip[i] == '.')) return SCM(playerid, -1, "SERVER: IP invalido.");
    }
    format(str, sizeof(str), "unbanip %s", ip);
    SendRconCommand(str);
    SendRconCommand("reloadbans");
    format(str, sizeof(str), "SERVER: IP {2E8B57}%s{FFFFFF} desbanido.", ip);
    SCM(playerid, -1, str);
    return 1;
}

stock bool:TemAcessoManutencao(playerid)
{
    if(info[playerid][Admin] >= 11) return true;
    new conta[128];
    format(conta, sizeof(conta), PASTA_CONTAS, PlayerName(playerid));
    if(DOF2_FileExists(conta) && DOF2_GetInt(conta, "Admin") >= 11) return true;
    return false;
}
CMD:manutencao(playerid, params[])
{
    #pragma unused params
    if(!AdminCriacaoOk(playerid)) return 1;
    ServidorEmManutencao = !ServidorEmManutencao;
    if(!DOF2_FileExists(ARQ_MANUTENCAO)) DOF2_CreateFile(ARQ_MANUTENCAO);
    DOF2_SetInt(ARQ_MANUTENCAO, "Ativa", ServidorEmManutencao ? 1 : 0);
    DOF2_SaveFile();
    if(ServidorEmManutencao)
    {
        SCM(playerid, -1, "MANUTENÇÃO: ativada. Jogadores sem admin level 11+ serão desconectados e bloqueados.");
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(!IsPlayerConnected(i) || TemAcessoManutencao(i)) continue;
            SCM(i, -1, "Servidor em manutenção.");
            SetTimerEx("KickarPlayer", 1000, false, "i", i);
        }
    }
    else SCM(playerid, -1, "MANUTENÇÃO: desativada. A entrada no servidor foi liberada.");
    return 1;
}
stock AdminOk(playerid)
{
    if(info[playerid][Admin] < 10) { SCM(playerid, -1, "SERVER: Voce nao tem permissao."); return 0; }
    if(Trabalhando[playerid] < 1) { SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho."); return 0; }
    return 1;
}

stock AdminCriacaoOk(playerid)
{
    if(info[playerid][Admin] < 11) { SCM(playerid, -1, "SERVER: Somente administradores level 11 ou superior podem criar/configurar estes pontos."); return 0; }
    if(Trabalhando[playerid] < 1) { SCM(playerid, -1, "SERVER: Voce nao esta em modo trabalho."); return 0; }
    return 1;
}

stock AlvoOk(playerid, id)
{
    if(!IsPlayerConnected(id)) { SCM(playerid, -1, "SERVER: Esse player nao esta online."); return 0; }
    if(!VerificarLogin[id]) { SCM(playerid, -1, "SERVER: Esse player ainda nao logou."); return 0; }
    return 1;
}

stock NomeOrg(org)
{
    new nome[20];
    if(org == 1) nome = "Verde";
    else if(org == 2) nome = "Roxo";
    else if(org == 3) nome = "Policia Federal";
    else if(org == ORG_HP) nome = "Hospital";
    else if(org == ORG_EB) nome = "Exercito Brasileiro";
    else if(org == ORG_MAFIA_MINA) nome = "Mafia da Mina";
    else if(org == ORG_MAFIA_LITORAL) nome = "Mafia do Litoral";
    else nome = "Nenhuma";
    return nome;
}

stock AplicarSkinCargoOrg(playerid, bool:usarPadraoSeNaoDefinida = false)
{
    new org = info[playerid][Org], cargo = info[playerid][Cargo], skin = -1;
    if(org == 1) // Verde
    {
        switch(cargo)
        {
            case 1: skin = 106; // Zumbi
            case 2: skin = 107; // Guardiao
            case 3: skin = 269; // Soldado do Morro
            case 4: skin = 105; // Gerente
            case 5: skin = 270; // Lider
            case 6: skin = 86;  // Chefe da Familia Changreta
        }
    }
    else if(org == 2) // Roxo
    {
        switch(cargo)
        {
            case 1: skin = 19;  // Atividade
            case 2: skin = 260; // Vapor
            case 3: skin = 166; // Seguranca do Morro
            case 4: skin = 51;  // Gerente
            case 5: skin = 161; // Frente
            case 6: skin = 121; // Dono do Morro
        }
    }
    else if(org == 3) // PF: todos os cargos usam a skin 284
    {
        if(cargo >= 1 && cargo <= 6) skin = 284;
    }
    else if(org == ORG_EB) // EB
    {
        switch(cargo)
        {
            case 1: skin = 289; // Privado
            case 2: skin = 291; // Sargento
            case 3: skin = 286; // Tenente
            case 4: skin = 287; // Major
            case 5: skin = 267; // Coronel
            case 6: skin = 255; // General
        }
    }
    else if(org == ORG_HP)
    {
        switch(cargo)
        {
            case 1: skin = 70;      // Socorrista
            case 2: skin = 70;      // Enfermeiro
            case 3: skin = 275;     // Paramedico
            case 4: skin = 275;     // Medico
            case 5: skin = 276;     // Supervisor HP
            default: skin = SKIN_HP; // Enfermeiro / Diretor do Hospital
        }
    }

    if(skin >= 0) SetPlayerSkin(playerid, skin);
    else if(usarPadraoSeNaoDefinida && org == 1) SetPlayerSkin(playerid, SKIN_ORG_VERDE);
    else if(usarPadraoSeNaoDefinida && org == 2) SetPlayerSkin(playerid, SKIN_ORG_ROXO);
    return 1;
}

stock AplicarOrg(playerid, bool:trocarSkin)
{
    if(info[playerid][Org] == 1)
    {
        SetPlayerColor(playerid, COR_ORG_VERDE);
        if(trocarSkin) SetPlayerSkin(playerid, SKIN_ORG_VERDE);
        AplicarSkinCargoOrg(playerid);
    }
    else if(info[playerid][Org] == 2)
    {
        SetPlayerColor(playerid, COR_ORG_ROXO);
        if(trocarSkin) SetPlayerSkin(playerid, SKIN_ORG_ROXO);
        AplicarSkinCargoOrg(playerid);
    }
    else if(info[playerid][Org] == 3)
    {
        SetPlayerColor(playerid, COR_ORG_PF);
        AplicarSkinCargoOrg(playerid, true);
    }
    else if(info[playerid][Org] == ORG_HP)
    {
        SetPlayerColor(playerid, 0xFF69B4AA);
        if(trocarSkin) SetPlayerSkin(playerid, SKIN_HP);
        AplicarSkinCargoOrg(playerid);
    }
    else if(info[playerid][Org] == ORG_EB) SetPlayerColor(playerid, 0x4169E1AA); // Nao troca skin ao entrar/em servico.
    else if(info[playerid][Org] == ORG_MAFIA_MINA) SetPlayerColor(playerid, 0x8B4513AA);
    else if(info[playerid][Org] == ORG_MAFIA_LITORAL) SetPlayerColor(playerid, 0x20B2AAAA);
    else
    {
        SetPlayerColor(playerid, 0xFFFFFFAA);
    }
    if(info[playerid][Org] != 3) PolTrab[playerid] = 0;
    AtualizarNick(playerid);
    return 1;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// ORGANIZACOES (Verde / Roxo)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
stock MostrarEstatisticas(playerid)
{
    new texto[512], legalidade[64], procurado = GetPlayerWantedLevel(playerid);
    if(!LogadoOk(playerid)) return 1;
    if(procurado > 0) format(legalidade, sizeof(legalidade), "Procurado (%d estrela%s)", procurado, procurado == 1 ? "" : "s");
    else format(legalidade, sizeof(legalidade), "Regular");
    format(texto, sizeof(texto), "{FFFFFF}Jogador: {F0E68C}%s\n{FFFFFF}Nivel: {F0E68C}%d\n\n{FFFFFF}Legalidade: {F0E68C}%s\n{FFFFFF}Dinheiro em maos: {2E8B57}$%d\n{FFFFFF}Dinheiro no banco: {2E8B57}$%d",
        PlayerName(playerid), GetPlayerScore(playerid), legalidade, GetPlayerMoney(playerid), info[playerid][Banco]);
    return ShowPlayerDialog(playerid, D_PAINEL, DIALOG_STYLE_MSGBOX, "Estatisticas do Jogador", texto, "Fechar", "");
}
CMD:mm(playerid, params[])
{
    #pragma unused params
    return MostrarEstatisticas(playerid);
}
CMD:painelorg(playerid, params[])
{
    if(!LogadoOk(playerid)) return 1;
    new org = info[playerid][Org];
    if(org < 1) return SCM(playerid, -1, "SERVER: Voce nao faz parte de nenhuma organizacao.");
    new arq[32], lider[24], str[1500], linha[96], membros, subs;
    OrgArq(org, arq, sizeof(arq));
    format(lider, sizeof(lider), "%s", DOF2_GetString(arq, "LiderNome"));
    if(!strlen(lider)) format(lider, sizeof(lider), "Nenhum");
    format(str, sizeof(str), "{FFFFFF}Organizacao: %s%s\n{FFFFFF}%s: {F0E68C}%s\n{FFFFFF}Seu cargo: {F0E68C}%d - %s\n{FFFFFF}Cofre: {2E8B57}$%d\n{FFFFFF}Material: {2E8B57}%d\n\n",
        CorOrgTxt(org), NomeOrg(org), CargoNome(org, 6), lider, info[playerid][Cargo], CargoNome(org, info[playerid][Cargo]), DOF2_GetInt(arq, "Cofre"), DOF2_GetInt(arq, "Material"));
    format(linha, sizeof(linha), "{FFFFFF}%s (sub-lideres) online:\n", CargoNome(org, 5));
    strcat(str, linha, sizeof(str));
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && info[i][Org] == org && info[i][Cargo] == 5)
        {
            format(linha, sizeof(linha), "{F0E68C}%s(%d)\n", PlayerName(i), i);
            strcat(str, linha, sizeof(str));
            subs++;
        }
    }
    if(!subs) strcat(str, "{AAAAAA}Nenhum online\n", sizeof(str));
    strcat(str, "\n{FFFFFF}Membros online:\n", sizeof(str));
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && info[i][Org] == org)
        {
            format(linha, sizeof(linha), "{FFFFFF}%s(%d) - {F0E68C}%s\n", PlayerName(i), i, CargoNome(org, info[i][Cargo]));
            strcat(str, linha, sizeof(str));
            membros++;
        }
    }
    format(linha, sizeof(linha), "\n{FFFFFF}Total online: {2E8B57}%d", membros);
    strcat(str, linha, sizeof(str));
    ShowPlayerDialog(playerid, D_PAINEL, DIALOG_STYLE_MSGBOX, "Painel da Organizacao", str, "Fechar", "");
    return 1;
}

CMD:menulider(playerid, params[])
{
    #pragma unused params
    new org = info[playerid][Org], msg[700], arq[32];
    if(!LogadoOk(playerid)) return 1;
    if(org < 1 || info[playerid][Cargo] < 6) return SCM(playerid, -1, "LIDER: Apenas lideres de organizacao podem abrir o tablet.");
    OrgArq(org, arq, sizeof(arq));
    format(msg, sizeof(msg), "{FFD700}TABLET DE LIDERANCA\n\n{FFFFFF}Organizacao: %s\nLider: %s\n\n{FFFFFF}Estoque de materiais: {2E8B57}%d\n{FFFFFF}Saldo do cofre: {2E8B57}$%d\n\n{AAAAAA}Registros de operacoes detalhados ainda nao sao armazenados por este gamemode.", NomeOrg(org), PlayerName(playerid), DOF2_GetInt(arq, "Material"), DOF2_GetInt(arq, "Cofre"));
    return ShowPlayerDialog(playerid, D_PAINEL, DIALOG_STYLE_MSGBOX, "Tablet da Organizacao", msg, "Fechar", "");
}
CMD:convidar(playerid, params[])
{
    new id, str[144];
    if(!LogadoOk(playerid)) return 1;
    if(info[playerid][Org] < 1 || info[playerid][Cargo] < 5) return SCM(playerid, -1, "SERVER: Apenas lideres de organizacao podem convidar.");
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /convidar [ID].");
    if(!AlvoOk(playerid, id)) return 1;
    if(id == playerid) return SCM(playerid, -1, "SERVER: Voce nao pode convidar a si mesmo.");
    if(info[id][Org] > 0) return SCM(playerid, -1, "SERVER: Esse player ja faz parte de uma organizacao.");
    ConviteOrg[id] = info[playerid][Org];
    ConviteDe[id] = playerid;
    format(str, sizeof(str), "{2E8B57}ORG:{FFFFFF} Voce convidou %s(%d) para a organizacao %s.", PlayerName(id), id, NomeOrg(info[playerid][Org]));
    SCM(playerid, -1, str);
    format(str, sizeof(str), "%s(%d) esta te convidando para se juntar a organizacao %s.\n\nDeseja aceitar o convite?", PlayerName(playerid), playerid, NomeOrg(info[playerid][Org]));
    ShowPlayerDialog(id, D_ORG_CONVITE, DIALOG_STYLE_MSGBOX, "Convite para organizacao", str, "Aceitar", "Recusar");
    return 1;
}

CMD:aceitar(playerid, params[])
{
    if(DueloConviteDe[playerid] >= 0) return AceitarDuelo(playerid);
    if(FamiliaConviteDe[playerid] != INVALID_PLAYER_ID)
    {
        new fde = FamiliaConviteDe[playerid], ff, fstr[180];
        FamiliaConviteDe[playerid] = INVALID_PLAYER_ID;
        if(!IsPlayerConnected(fde) || FamiliaID[fde] < 0 || FamiliaID[fde] >= MAX_FAMILIAS || !FamiliaAtiva[FamiliaID[fde]] || FamiliaCargo[fde] < 5)
            return SCM(playerid, -1, "FAMILIA: Esse convite nao e mais valido.");
        ff = FamiliaID[fde];
        if(FamiliaID[playerid] >= 0 && FamiliaAtiva[FamiliaID[playerid]]) return SCM(playerid, -1, "FAMILIA: Voce ja faz parte de uma familia.");
        FamiliaID[playerid] = ff;
        FamiliaCargo[playerid] = 1;
        FamiliaMembros[ff]++;
        SalvarFamilia(ff);
        SalvarDados(playerid);
        AtualizarNick(playerid);
        format(fstr, sizeof(fstr), "FAMILIA: %s(%d) entrou na familia %s como Membro.", PlayerName(playerid), playerid, FamiliaNome[ff]);
        for(new fi = 0; fi < MAX_PLAYERS; fi++) if(IsPlayerConnected(fi) && VerificarLogin[fi] && FamiliaID[fi] == ff) SCM(fi, -1, fstr);
        return 1;
    }
    new str[144], de = ConviteDe[playerid], org = ConviteOrg[playerid];
    if(!LogadoOk(playerid)) return 1;
    if(org < 1 || !IsPlayerConnected(de)) return SCM(playerid, -1, "SERVER: Voce nao tem nenhum convite.");
    if(info[de][Org] != org || info[de][Cargo] < 5) { ConviteOrg[playerid] = 0; return SCM(playerid, -1, "SERVER: Esse convite nao e mais valido."); }
    if(info[playerid][Org] > 0) return SCM(playerid, -1, "SERVER: Voce ja faz parte de uma organizacao.");
    info[playerid][Org] = org;
    info[playerid][Cargo] = 1;
    ConviteOrg[playerid] = 0;
    AplicarOrg(playerid, true);
    SalvarDados(playerid);
    format(str, sizeof(str), "{2E8B57}ORG:{FFFFFF} %s(%d) entrou na organizacao como {F0E68C}%s{FFFFFF}.", PlayerName(playerid), playerid, CargoNome(org, 1));
    MensagemOrg(org, str);
    return 1;
}

CMD:recusar(playerid, params[])
{
    if(DueloConviteDe[playerid] >= 0) return RecusarDuelo(playerid);
    if(FamiliaConviteDe[playerid] != INVALID_PLAYER_ID)
    {
        new fde = FamiliaConviteDe[playerid];
        FamiliaConviteDe[playerid] = INVALID_PLAYER_ID;
        if(IsPlayerConnected(fde)) SCM(fde, -1, "FAMILIA: O convite foi recusado.");
        return SCM(playerid, -1, "FAMILIA: Convite recusado.");
    }
    if(ConviteOrg[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao tem nenhum convite.");
    if(IsPlayerConnected(ConviteDe[playerid])) SCM(ConviteDe[playerid], -1, "{2E8B57}ORG:{FFFFFF} O convite foi recusado.");
    ConviteOrg[playerid] = 0;
    SCM(playerid, -1, "{2E8B57}ORG:{FFFFFF} Convite recusado.");
    return 1;
}

CMD:cargo(playerid, params[])
{
    new id, str[160];
    if(!LogadoOk(playerid)) return 1;
    if(FamiliaID[playerid] >= 0 && FamiliaAtiva[FamiliaID[playerid]])
    {
        if(FamiliaCargo[playerid] != 6) return SCM(playerid, -1, "FAMILIA: Somente o lider pode alterar cargos.");
        if(sscanf(params, "d", id)) return SCM(playerid, -1, "FAMILIA: Use /cargo [ID].");
        if(!AlvoOk(playerid, id)) return 1;
        if(id == playerid || FamiliaID[id] != FamiliaID[playerid]) return SCM(playerid, -1, "FAMILIA: O jogador precisa estar na sua familia.");
        FamiliaCargoAlvo[playerid] = id;
        return ShowPlayerDialog(playerid, D_FAMILIA_CARGO, DIALOG_STYLE_LIST, "Escolher cargo da familia", "Novato\nRecrutador\nConfidente\nGerente\nVice-Lider", "Definir", "Cancelar");
    }
    if(info[playerid][Org] < 1 || info[playerid][Cargo] < 5) return SCM(playerid, -1, "SERVER: Apenas lideres de organizacao podem alterar cargos.");
    new cargo;
    if(sscanf(params, "dd", id, cargo)) return SCM(playerid, -1, "{FF0000}Use: /cargo [ID] [cargo].");
    if(!AlvoOk(playerid, id)) return 1;
    if(id == playerid) return SCM(playerid, -1, "SERVER: Voce nao pode alterar o proprio cargo.");
    if(info[id][Org] != info[playerid][Org]) return SCM(playerid, -1, "SERVER: Esse player nao e da sua organizacao.");
    if(info[id][Cargo] >= info[playerid][Cargo]) return SCM(playerid, -1, "SERVER: Voce nao pode alterar o cargo de alguem do seu nivel ou acima.");
    if(cargo < 1 || cargo >= info[playerid][Cargo])
    {
        format(str, sizeof(str), "SERVER: Voce so pode dar cargo de 1 a %d.", info[playerid][Cargo] - 1);
        return SCM(playerid, -1, str);
    }
    info[id][Cargo] = cargo;
    AplicarSkinCargoOrg(id, true);
    SalvarDados(id);
    format(str, sizeof(str), "{2E8B57}ORG:{FFFFFF} %s(%d) agora e {F0E68C}%s{FFFFFF} (cargo %d), alterado por %s.", PlayerName(id), id, CargoNome(info[id][Org], cargo), cargo, PlayerName(playerid));
    MensagemOrg(info[id][Org], str);
    return 1;
}

CMD:expulsar(playerid, params[])
{
    new id, str[144];
    if(!LogadoOk(playerid)) return 1;
    if(FamiliaID[playerid] >= 0 && FamiliaAtiva[FamiliaID[playerid]] && FamiliaCargo[playerid] == 6)
    {
        if(sscanf(params, "d", id)) return SCM(playerid, -1, "FAMILIA: Use /expulsar [ID].");
        if(!AlvoOk(playerid, id)) return 1;
        if(id == playerid) return SCM(playerid, -1, "FAMILIA: O lider nao pode expulsar a si mesmo. Use Sair da familia no /fammenu.");
        if(FamiliaID[id] != FamiliaID[playerid]) return SCM(playerid, -1, "FAMILIA: Esse player nao e da sua familia.");
        if(FamiliaCargo[id] >= 6) return SCM(playerid, -1, "FAMILIA: Voce nao pode expulsar o lider.");
        format(str, sizeof(str), "FAMILIA: %s(%d) foi expulso da familia por %s.", PlayerName(id), id, PlayerName(playerid));
        for(new i = 0; i < MAX_PLAYERS; i++) if(IsPlayerConnected(i) && VerificarLogin[i] && FamiliaID[i] == FamiliaID[playerid]) SCM(i, -1, str);
        FamiliaID[id] = -1; FamiliaCargo[id] = 0;
        if(FamiliaMembros[FamiliaID[playerid]] > 0) FamiliaMembros[FamiliaID[playerid]]--;
        SalvarFamilia(FamiliaID[playerid]); SalvarDados(id); AtualizarNick(id);
        return 1;
    }
    if(info[playerid][Org] < 1 || info[playerid][Cargo] < 5) return SCM(playerid, -1, "SERVER: Apenas lideres de organizacao podem expulsar.");
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /expulsar [ID].");
    if(!AlvoOk(playerid, id)) return 1;
    if(id == playerid) return SCM(playerid, -1, "SERVER: Use /sairorg para sair.");
    if(info[id][Org] != info[playerid][Org]) return SCM(playerid, -1, "SERVER: Esse player nao e da sua organizacao.");
    if(info[id][Cargo] >= info[playerid][Cargo]) return SCM(playerid, -1, "SERVER: Voce nao pode expulsar alguem do seu nivel ou acima.");
    format(str, sizeof(str), "{2E8B57}ORG:{FFFFFF} %s(%d) foi expulso da organizacao por %s.", PlayerName(id), id, PlayerName(playerid));
    MensagemOrg(info[id][Org], str);
    SairDaOrg(id);
    return 1;
}

CMD:sairorg(playerid, params[])
{
    if(!LogadoOk(playerid)) return 1;
    if(info[playerid][Org] < 1) return SCM(playerid, -1, "SERVER: Voce nao faz parte de nenhuma organizacao.");
    new str[128];
    format(str, sizeof(str), "{2E8B57}ORG:{FFFFFF} %s(%d) saiu da organizacao.", PlayerName(playerid), playerid);
    MensagemOrg(info[playerid][Org], str);
    SairDaOrg(playerid);
    return 1;
}

CMD:depositar(playerid, params[])
{
    new valor;
    if(sscanf(params, "d", valor)) return SCM(playerid, -1, "{FF0000}Use: /depositar [VALOR] (no cofre da organizacao).");
    return CofreDepositarDinheiro(playerid, valor);
}

CMD:sacar(playerid, params[])
{
    new valor;
    if(sscanf(params, "d", valor)) return SCM(playerid, -1, "{FF0000}Use: /sacar [VALOR] (no cofre da organizacao).");
    return CofreSacar(playerid, valor);
}

// ADMIN: define o lider (cargo 6) da organizacao
CMD:setlider(playerid, params[])
{
    new id, org, arq[32], antigo[24], str[144];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "dd", id, org)) return SCM(playerid, -1, "{FF0000}Use: /setlider [ID] [1 Verde | 2 Roxo | 3 PF | 4 HP | 5 EB | 6 Mina | 7 Litoral].");
    if(!AlvoOk(playerid, id)) return 1;
    if(org < 1 || org > MAX_ORG_ID) return SCM(playerid, -1, "SERVER: Organizacao invalida. Use IDs 1 a 7 (PF=3, HP=4, EB=5, Mina=6, Litoral=7).");
    OrgArq(org, arq, sizeof(arq));
    format(antigo, sizeof(antigo), "%s", DOF2_GetString(arq, "LiderNome"));
    if(strlen(antigo) && strcmp(antigo, PlayerName(id), true) != 0) AjustarCargoConta(antigo, 5);
    LimparLider(id);
    info[id][Org] = org;
    info[id][Cargo] = 6;
    AplicarOrg(id, true);
    if(org == ORG_EB) SetPlayerSkin(id, 255); // Skin solicitada para o General ao usar /setlider 5.
    DOF2_SetString(arq, "LiderNome", PlayerName(id));
    DOF2_SaveFile();
    SalvarDados(id);
    format(str, sizeof(str), "SERVER: {2E8B57}%s(%d){FFFFFF} agora e {F0E68C}%s{FFFFFF} da organizacao %s.", PlayerName(id), id, CargoNome(org, 6), NomeOrg(org));
    SCM(playerid, -1, str);
    format(str, sizeof(str), "SERVER: Voce agora e {F0E68C}%s{FFFFFF} da organizacao %s.", CargoNome(org, 6), NomeOrg(org));
    SCM(id, -1, str);
    return 1;
}

// ADMIN: remove o lider da organizacao (vira cargo 1)
CMD:removerlider(playerid, params[])
{
    new org, arq[32], lider[24], str[144];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "d", org)) return SCM(playerid, -1, "{FF0000}Use: /removerlider [1 Verde | 2 Roxo | 3 PF | 4 HP | 5 EB | 6 Mina | 7 Litoral].");
    if(org < 1 || org > MAX_ORG_ID) return SCM(playerid, -1, "SERVER: Organizacao invalida. Use IDs 1 a 7 (PF=3, HP=4, EB=5, Mina=6, Litoral=7).");
    OrgArq(org, arq, sizeof(arq));
    format(lider, sizeof(lider), "%s", DOF2_GetString(arq, "LiderNome"));
    if(!strlen(lider)) return SCM(playerid, -1, "SERVER: Essa organizacao nao tem lider.");
    AjustarCargoConta(lider, 1);
    DOF2_SetString(arq, "LiderNome", "");
    DOF2_SaveFile();
    format(str, sizeof(str), "SERVER: Lider {2E8B57}%s{FFFFFF} removido da organizacao %s.", lider, NomeOrg(org));
    SCM(playerid, -1, str);
    return 1;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TERRITORIOS
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
CMD:criar(playerid, params[])
{
    if(!AdminCriacaoOk(playerid)) return 1;
    if(!strcmp(params, "aluguel", true)) return cmd_criaraluguel(playerid, "");
    if(!strcmp(params, "vitrine", true)) return ConcCriarVitrine(playerid);
    new org;
    if(!strcmp(params, "tr", true) || !strcmp(params, "tr verde", true)) org = 1;
    else if(!strcmp(params, "tr roxo", true)) org = 2;
    else return SCM(playerid, -1, "{FF0000}Use: /criartr (neutro) | /criar tr verde|roxo | /criar aluguel | /criar vitrine");
    if(CriandoTR[playerid] > 0) return SCM(playerid, -1, "SERVER: Voce ja esta criando um territorio. Use /terminar tr ou /cancelar tr.");
    for(new i = 0; i < MAX_PTS; i++) TmpSet[playerid][i] = false;
    CriandoTR[playerid] = org;
    new str[144];
    format(str, sizeof(str), "{2E8B57}TR:{FFFFFF} Defina os pontos em sequencia (/tr1, /tr2 ... /tr%d) para desenhar a area. O territorio nasce neutro; finalize com /terminar tr.", MAX_PTS);
    SCM(playerid, -1, str);
    return 1;
}
CMD:criartr(playerid, params[])
{
    #pragma unused params
    new comando[4] = "tr";
    return cmd_criar(playerid, comando);
}

CMD:setspawntr(playerid, params[])
{
    new org, str[160];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", org) || org < 1 || org > 2) return SCM(playerid, -1, "{FF0000}Use: /setspawntr [1=Verde | 2=Roxo] no local desejado.");
    GetPlayerPos(playerid, GuerraSpawnX[org], GuerraSpawnY[org], GuerraSpawnZ[org]);
    GetPlayerFacingAngle(playerid, GuerraSpawnR[org]);
    GuerraSpawnInt[org] = GetPlayerInterior(playerid);
    GuerraSpawnVW[org] = GetPlayerVirtualWorld(playerid);
    GuerraSpawnAtivo[org] = true;
    SalvarConfigGuerra();
    format(str, sizeof(str), "{2E8B57}GUERRA:{FFFFFF} Spawn de guerra da faccao %s salvo em (%.2f, %.2f, %.2f), interior %d, mundo %d.", NomeOrg(org), GuerraSpawnX[org], GuerraSpawnY[org], GuerraSpawnZ[org], GuerraSpawnInt[org], GuerraSpawnVW[org]);
    SCM(playerid, -1, str);
    return 1;
}

CMD:iniciarguerra(playerid, params[])
{
    new id;
    if(!AdminOk(playerid)) return 1;
    if(GuerraAtiva) return SCM(playerid, -1, "SERVER: Ja existe uma guerra de territorio em andamento.");
    if(GuerraResultado) { GuerraResultado = false; GuerraEsconderHUD(); }
    if(sscanf(params, "d", id) || id < 1 || id > MAX_TERR) return SCM(playerid, -1, "{FF0000}Use: /iniciarguerra [ID do TR].");
    new t = id - 1;
    if(!TerrAtivo[t]) return SCM(playerid, -1, "SERVER: Esse TR ainda nao foi criado.");
    for(new org = 1; org <= 2; org++) if(!GuerraSpawnAtivo[org] && !CofAtivo[org]) return SCM(playerid, -1, "SERVER: Defina os dois spawns com /setspawntr 1 e /setspawntr 2 (ou crie os dois cofres) antes da guerra.");
    GuerraAtiva = true;
    GuerraTerritorio = t;
    GuerraFim = gettime() + GUERRA_DURACAO;
    for(new i = 0; i < 3; i++) { GuerraKillsOrg[i] = 0; GuerraMortesOrg[i] = 0; }
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        GuerraKillsJogador[i] = 0; GuerraMortesJogador[i] = 0; GuerraOrgJogador[i] = 0; GuerraNick[i][0] = '\0';
        if(IsPlayerConnected(i) && VerificarLogin[i] && (info[i][Org] == 1 || info[i][Org] == 2)) GuerraRegistrarJogador(i);
    }
    GuerraCorAtual = false;
    GangZoneShowForAll(TerrZone[t], COR_TR_VERDE);
    GuerraAtualizarHUD();
    GuerraMostrarHUD();
    new str[160];
    format(str, sizeof(str), "{FFFF00}GUERRA TR #%d iniciada! Duracao: 10 minutos. Verde contra Roxo; kills contam dentro da area.", id);
    SendClientMessageToAll(-1, str);
    return 1;
}

CMD:terminar(playerid, params[])
{
    if(!AdminCriacaoOk(playerid)) return 1;
    if(strcmp(params, "tr", true) != 0) return SCM(playerid, -1, "{FF0000}Use: /terminar tr");
    if(CriandoTR[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta criando nenhum territorio. Use /criartr.");
    new total = 0;
    for(new i = 0; i < MAX_PTS; i++) if(TmpSet[playerid][i]) total = i + 1;
    if(total < 3) return SCM(playerid, -1, "SERVER: Salve pelo menos 3 pontos (/tr1, /tr2, /tr3...).");
    for(new i = 0; i < total; i++)
    {
        if(!TmpSet[playerid][i])
        {
            new msg[64];
            format(msg, sizeof(msg), "SERVER: Falta salvar o ponto /tr%d.", i + 1);
            return SCM(playerid, -1, msg);
        }
    }
    new t = -1;
    for(new i = 0; i < MAX_TERR; i++) if(!TerrAtivo[i]) { t = i; break; }
    if(t == -1) return SCM(playerid, -1, "SERVER: Limite de territorios atingido. Use /apagartr [ID].");
    TerrAtivo[t] = true;
    TerrOrg[t] = 0;
    TerrQtd[t] = total;
    for(new i = 0; i < total; i++)
    {
        TerrX[t][i] = TmpX[playerid][i];
        TerrY[t][i] = TmpY[playerid][i];
    }
    CriarZonaTR(t);
    SalvarTerritorio(t);
    new str[144];
    format(str, sizeof(str), "{2E8B57}TR:{FFFFFF} Territorio neutro {F0E68C}#%d{FFFFFF} criado com %d pontos. ID para guerra: %d.", t + 1, total, t + 1);
    SCM(playerid, -1, str);
    CriandoTR[playerid] = 0;
    return 1;
}

CMD:cancelar(playerid, params[])
{
    if(!AdminCriacaoOk(playerid)) return 1;
    if(strcmp(params, "tr", true) != 0) return SCM(playerid, -1, "{FF0000}Use: /cancelar tr");
    if(CriandoTR[playerid] < 1) return SCM(playerid, -1, "SERVER: Voce nao esta criando nenhum territorio.");
    CriandoTR[playerid] = 0;
    SCM(playerid, -1, "{2E8B57}TR:{FFFFFF} Criacao cancelada.");
    return 1;
}

CMD:apagartr(playerid, params[])
{
    new t, str[96];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "d", t) || t < 1 || t > MAX_TERR) return SCM(playerid, -1, "{FF0000}Use: /apagartr [ID_DO_TERRITORIO 1-20].");
    t--;
    if(!TerrAtivo[t]) return SCM(playerid, -1, "SERVER: Territorio nao encontrado.");
    if(GuerraAtiva && GuerraTerritorio == t) return SCM(playerid, -1, "SERVER: Nao pode apagar o TR enquanto ele esta em guerra.");
    GangZoneDestroy(TerrZone[t]);
    TerrAtivo[t] = false;
    SalvarTerritorio(t);
    format(str, sizeof(str), "{2E8B57}TR:{FFFFFF} Territorio #%d apagado.", t + 1);
    SCM(playerid, -1, str);
    return 1;
}

CMD:tr1(playerid, params[]) return SalvarPontoTR(playerid, 1);
CMD:tr2(playerid, params[]) return SalvarPontoTR(playerid, 2);
CMD:tr3(playerid, params[]) return SalvarPontoTR(playerid, 3);
CMD:tr4(playerid, params[]) return SalvarPontoTR(playerid, 4);
CMD:tr5(playerid, params[]) return SalvarPontoTR(playerid, 5);
CMD:tr6(playerid, params[]) return SalvarPontoTR(playerid, 6);
CMD:tr7(playerid, params[]) return SalvarPontoTR(playerid, 7);
CMD:tr8(playerid, params[]) return SalvarPontoTR(playerid, 8);
CMD:tr9(playerid, params[]) return SalvarPontoTR(playerid, 9);
CMD:tr10(playerid, params[]) return SalvarPontoTR(playerid, 10);
CMD:tr11(playerid, params[]) return SalvarPontoTR(playerid, 11);
CMD:tr12(playerid, params[]) return SalvarPontoTR(playerid, 12);
CMD:tr13(playerid, params[]) return SalvarPontoTR(playerid, 13);
CMD:tr14(playerid, params[]) return SalvarPontoTR(playerid, 14);
CMD:tr15(playerid, params[]) return SalvarPontoTR(playerid, 15);
CMD:tr16(playerid, params[]) return SalvarPontoTR(playerid, 16);
CMD:tr17(playerid, params[]) return SalvarPontoTR(playerid, 17);
CMD:tr18(playerid, params[]) return SalvarPontoTR(playerid, 18);
CMD:tr19(playerid, params[]) return SalvarPontoTR(playerid, 19);
CMD:tr20(playerid, params[]) return SalvarPontoTR(playerid, 20);
CMD:tr21(playerid, params[]) return SalvarPontoTR(playerid, 21);

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// COORDENADAS
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
CMD:coords(playerid, params[])
{
    if(!AdminOk(playerid)) return 1;
    new Float:x, Float:y, Float:z, Float:r, str[200], nome[32], File:f;
    GetPlayerPos(playerid, x, y, z);
    GetPlayerFacingAngle(playerid, r);
    if(strlen(params)) format(nome, sizeof(nome), "%s", params);
    else format(nome, sizeof(nome), "sem nome");
    format(str, sizeof(str), "{2E8B57}COORDS:{FFFFFF} X %.4f | Y %.4f | Z %.4f | R %.4f | Int %d | VW %d", x, y, z, r, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));
    SCM(playerid, -1, str);
    format(str, sizeof(str), "{FFFFFF}%.4f, %.4f, %.4f, %.4f\n\nInterior: %d\nVirtual World: %d\n\nSalva em scriptfiles/coordenadas.txt", x, y, z, r, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));
    ShowPlayerDialog(playerid, D_COORDS, DIALOG_STYLE_MSGBOX, "Coordenadas", str, "Fechar", "");
    f = fopen("coordenadas.txt", io_append);
    if(f)
    {
        format(str, sizeof(str), "%.4f, %.4f, %.4f, %.4f // %s (interior %d, vw %d)\r\n", x, y, z, r, nome, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));
        fwrite(f, str);
        fclose(f);
    }
    return 1;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// ALUGUEL DE SCOOTER
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
CMD:criaraluguel(playerid, params[])
{
    if(!AdminCriacaoOk(playerid)) return 1;
    new a = -1;
    for(new i = 0; i < MAX_ALUGUEL; i++) if(!AlAtivo[i]) { a = i; break; }
    if(a == -1) return SCM(playerid, -1, "SERVER: Limite de pontos de aluguel atingido. Use /apagaraluguel.");
    GetPlayerPos(playerid, AlX[a], AlY[a], AlZ[a]);
    GetPlayerFacingAngle(playerid, AlR[a]);
    AlAtivo[a] = true;
    CriarPickupAluguel(a);
    SalvarAluguel(a);
    new str[96];
    format(str, sizeof(str), "{2E8B57}ALUGUEL:{FFFFFF} Ponto de aluguel #%d criado aqui.", a);
    SCM(playerid, -1, str);
    return 1;
}

CMD:apagaraluguel(playerid, params[])
{
    if(!AdminOk(playerid)) return 1;
    for(new a = 0; a < MAX_ALUGUEL; a++)
    {
        if(AlAtivo[a] && IsPlayerInRangeOfPoint(playerid, 3.0, AlX[a], AlY[a], AlZ[a]))
        {
            DestroyPickup(AlPickup[a]);
            Delete3DTextLabel(AlLabel[a]);
            AlAtivo[a] = false;
            SalvarAluguel(a);
            SCM(playerid, -1, "{2E8B57}ALUGUEL:{FFFFFF} Ponto de aluguel apagado.");
            return 1;
        }
    }
    return SCM(playerid, -1, "SERVER: Chegue perto (3m) do pickup de aluguel que quer apagar.");
}

CMD:devolver(playerid, params[])
{
    if(AluguelVeh[playerid] == 0) return SCM(playerid, -1, "SERVER: Voce nao tem nenhuma scooter alugada.");
    DestroyVehicle(AluguelVeh[playerid]);
    AluguelVeh[playerid] = 0;
    SCM(playerid, -1, "{2E8B57}ALUGUEL:{FFFFFF} Scooter devolvida.");
    return 1;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// FUNCOES DE APOIO (orgs, territorios, aluguel)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
stock LogadoOk(playerid)
{
    if(!VerificarLogin[playerid]) { SCM(playerid, -1, "SERVER: Voce precisa estar logado."); return 0; }
    return 1;
}

stock OrgArq(org, dest[], len)
{
    if(org == 3) format(dest, len, "Org_PF.ini");
    else if(org == ORG_HP) format(dest, len, "Org_HP.ini");
    else if(org == ORG_EB) format(dest, len, "Org_EB.ini");
    else if(org == ORG_MAFIA_MINA) format(dest, len, "Org_Mafia_Mina.ini");
    else if(org == ORG_MAFIA_LITORAL) format(dest, len, "Org_Mafia_Litoral.ini");
    else format(dest, len, "Org_%s.ini", NomeOrg(org));
    return 1;
}

stock IniciarOrgs()
{
    new arq[32];
    for(new o = 1; o <= MAX_ORG_ID; o++)
    {
        OrgArq(o, arq, sizeof(arq));
        if(!DOF2_FileExists(arq))
        {
            DOF2_CreateFile(arq);
            DOF2_SetInt(arq, "Cofre", 0);
            DOF2_SetString(arq, "LiderNome", "");
    		DOF2_SaveFile();
        }
    }
    return 1;
}

stock CargoNome(org, cargo)
{
    new nome[40];
    if(org == 1)
    {
        switch(cargo)
        {
            case 1: format(nome, sizeof(nome), "Zumbi");
            case 2: format(nome, sizeof(nome), "Guardiao");
            case 3: format(nome, sizeof(nome), "Soldado");
            case 4: format(nome, sizeof(nome), "Gerente");
            case 5: format(nome, sizeof(nome), "Lider");
            case 6: format(nome, sizeof(nome), "Chefe da Familia Changreta");
            default: format(nome, sizeof(nome), "Sem cargo");
        }
    }
    else if(org == 2)
    {
        switch(cargo)
        {
            case 1: format(nome, sizeof(nome), "Atividade");
            case 2: format(nome, sizeof(nome), "Vapor");
            case 3: format(nome, sizeof(nome), "Seguranca do Morro");
            case 4: format(nome, sizeof(nome), "Gerente");
            case 5: format(nome, sizeof(nome), "Frente");
            case 6: format(nome, sizeof(nome), "Dono do Morro");
            default: format(nome, sizeof(nome), "Sem cargo");
        }
    }
    else if(org == 3)
    {
        switch(cargo)
        {
            case 1: format(nome, sizeof(nome), "Guarda Municipal");
            case 2: format(nome, sizeof(nome), "Agente de Policia");
            case 3: format(nome, sizeof(nome), "Tatico");
            case 4: format(nome, sizeof(nome), "Escrivao");
            case 5: format(nome, sizeof(nome), "Delegado");
            case 6: format(nome, sizeof(nome), "Chefe da Policia");
            default: format(nome, sizeof(nome), "Sem cargo");
        }
    }
    else if(org == ORG_HP)
    {
        switch(cargo)
        {
            case 1: format(nome, sizeof(nome), "Socorrista");
            case 2: format(nome, sizeof(nome), "Enfermeiro");
            case 3: format(nome, sizeof(nome), "Paramedico");
            case 4: format(nome, sizeof(nome), "Medico");
            case 5: format(nome, sizeof(nome), "Supervisor HP");
            case 6: format(nome, sizeof(nome), "Diretor do Hospital");
            default: format(nome, sizeof(nome), "Sem cargo");
        }
    }
    else if(org == ORG_EB)
    {
        switch(cargo)
        {
            case 1: format(nome, sizeof(nome), "Privado");
            case 2: format(nome, sizeof(nome), "Sargento");
            case 3: format(nome, sizeof(nome), "Tenente");
            case 4: format(nome, sizeof(nome), "Major");
            case 5: format(nome, sizeof(nome), "Coronel");
            case 6: format(nome, sizeof(nome), "General");
            default: format(nome, sizeof(nome), "Sem cargo");
        }
    }
    else if(org == ORG_MAFIA_MINA || org == ORG_MAFIA_LITORAL)
    {
        switch(cargo)
        {
            case 1: format(nome, sizeof(nome), "Membro");
            case 2: format(nome, sizeof(nome), "Recruta");
            case 3: format(nome, sizeof(nome), "Associado");
            case 4: format(nome, sizeof(nome), "Soldado");
            case 5: format(nome, sizeof(nome), "Vice-Lider");
            case 6: format(nome, sizeof(nome), "Lider");
            default: format(nome, sizeof(nome), "Sem cargo");
        }
    }
    else format(nome, sizeof(nome), "Sem cargo");
    return nome;
}
stock MensagemOrg(org, const msg[])
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && info[i][Org] == org) SCM(i, -1, msg);
    }
    return 1;
}

// se o player era lider (cargo 6), limpa o nome do lider no arquivo da org
stock LimparLider(id)
{
    if(info[id][Org] < 1 || info[id][Cargo] != 6) return 0;
    new arq[32];
    OrgArq(info[id][Org], arq, sizeof(arq));
    DOF2_SetString(arq, "LiderNome", "");
    DOF2_SaveFile();
    return 1;
}

stock SairDaOrg(id)
{
    LimparLider(id);
    PolTrab[id] = 0;
    info[id][Org] = 0;
    info[id][Cargo] = 0;
    if(info[id][Genero] == 2) SetPlayerSkin(id, 93);
    else SetPlayerSkin(id, 23);
    AplicarOrg(id, false);
    SalvarDados(id);
    return 1;
}

// altera o cargo de uma conta pelo nome (online ou offline)
stock AjustarCargoConta(nome[], cargo)
{
    new n[MAX_PLAYER_NAME], arq[64];
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i)) continue;
        GetPlayerName(i, n, sizeof(n));
        if(!strcmp(n, nome, true))
        {
            info[i][Cargo] = cargo;
            if(VerificarLogin[i])
            {
                AplicarSkinCargoOrg(i, true);
                SalvarDados(i);
            }
            SCM(i, -1, "{2E8B57}ORG:{FFFFFF} Seu cargo na organizacao foi alterado.");
            return 1;
        }
    }
    format(arq, sizeof(arq), PASTA_CONTAS, nome);
    if(DOF2_FileExists(arq))
    {
        DOF2_SetInt(arq, "Cargo", cargo);
        DOF2_SaveFile();
    }
    return 1;
}

stock CorOrgTxt(org)
{
    new cor[10];
    if(org == 1) format(cor, sizeof(cor), "{00FF00}");
    else if(org == ORG_EB) format(cor, sizeof(cor), "{4169E1}");
    else if(org == ORG_MAFIA_MINA) format(cor, sizeof(cor), "{8B4513}");
    else if(org == ORG_MAFIA_LITORAL) format(cor, sizeof(cor), "{20B2AA}");
    else if(org == 3) format(cor, sizeof(cor), "{1E90FF}");
    else format(cor, sizeof(cor), "{9B30FF}");
    return cor;
}

stock CorTR(org)
{
    if(org == 1) return COR_TR_VERDE;
    if(org == 2) return COR_TR_ROXO;
    return 0x77777755;
}

stock SalvarPontoTR(playerid, n)
{
    if(!AdminCriacaoOk(playerid)) return 1;
    if(CriandoTR[playerid] < 1) return SCM(playerid, -1, "SERVER: Use /criar tr verde ou /criar tr roxo primeiro.");
    new Float:x, Float:y, Float:z, str[96];
    GetPlayerPos(playerid, x, y, z);
    TmpX[playerid][n - 1] = x;
    TmpY[playerid][n - 1] = y;
    TmpSet[playerid][n - 1] = true;
    format(str, sizeof(str), "{2E8B57}TR:{FFFFFF} Ponto %d salvo (%.1f, %.1f).", n, x, y);
    SCM(playerid, -1, str);
    return 1;
}

stock PontoNoTR(t, Float:px, Float:py)
{
    new dentro = 0, n = TerrQtd[t], j = TerrQtd[t] - 1;
    for(new i = 0; i < n; i++)
    {
        if((TerrY[t][i] > py) != (TerrY[t][j] > py))
        {
            if(px < (TerrX[t][j] - TerrX[t][i]) * (py - TerrY[t][i]) / (TerrY[t][j] - TerrY[t][i]) + TerrX[t][i])
            {
                dentro = !dentro;
            }
        }
        j = i;
    }
    return dentro;
}

stock CriarZonaTR(t)
{
    new Float:minx = TerrX[t][0], Float:maxx = TerrX[t][0], Float:miny = TerrY[t][0], Float:maxy = TerrY[t][0];
    for(new i = 1; i < TerrQtd[t]; i++)
    {
        if(TerrX[t][i] < minx) minx = TerrX[t][i];
        if(TerrX[t][i] > maxx) maxx = TerrX[t][i];
        if(TerrY[t][i] < miny) miny = TerrY[t][i];
        if(TerrY[t][i] > maxy) maxy = TerrY[t][i];
    }
    TerrZone[t] = GangZoneCreate(minx, miny, maxx, maxy);
    if(TerrOrg[t] == 1 || TerrOrg[t] == 2) GangZoneShowForAll(TerrZone[t], CorTR(TerrOrg[t]));
    return 1;
}

stock SalvarTerritorio(t)
{
    new key[32];
    if(!DOF2_FileExists(ARQ_TR)) DOF2_CreateFile(ARQ_TR);
    format(key, sizeof(key), "T%d_Ativo", t);
    DOF2_SetInt(ARQ_TR, key, TerrAtivo[t] ? 1 : 0);
    if(TerrAtivo[t])
    {
        format(key, sizeof(key), "T%d_Org", t);
        DOF2_SetInt(ARQ_TR, key, TerrOrg[t]);
        format(key, sizeof(key), "T%d_Qtd", t);
        DOF2_SetInt(ARQ_TR, key, TerrQtd[t]);
        for(new j = 0; j < TerrQtd[t]; j++)
        {
            format(key, sizeof(key), "T%d_X%d", t, j);
            DOF2_SetFloat(ARQ_TR, key, TerrX[t][j]);
            format(key, sizeof(key), "T%d_Y%d", t, j);
            DOF2_SetFloat(ARQ_TR, key, TerrY[t][j]);
        }
    }
    DOF2_SaveFile();
    return 1;
}

stock CarregarTerritorios()
{
    new key[32];
    if(!DOF2_FileExists(ARQ_TR))
    {
        DOF2_CreateFile(ARQ_TR);
        DOF2_SaveFile();
        return 1;
    }
    for(new t = 0; t < MAX_TERR; t++)
    {
        format(key, sizeof(key), "T%d_Ativo", t);
        if(DOF2_GetInt(ARQ_TR, key) != 1) continue;
        format(key, sizeof(key), "T%d_Org", t);
        TerrOrg[t] = DOF2_GetInt(ARQ_TR, key);
        format(key, sizeof(key), "T%d_Qtd", t);
        TerrQtd[t] = DOF2_GetInt(ARQ_TR, key);
        if(TerrQtd[t] < 3 || TerrQtd[t] > MAX_PTS) continue;
        for(new j = 0; j < TerrQtd[t]; j++)
        {
            format(key, sizeof(key), "T%d_X%d", t, j);
            TerrX[t][j] = DOF2_GetFloat(ARQ_TR, key);
            format(key, sizeof(key), "T%d_Y%d", t, j);
            TerrY[t][j] = DOF2_GetFloat(ARQ_TR, key);
        }
        if(TerrOrg[t] < 0 || TerrOrg[t] > 2) TerrOrg[t] = 0;
        TerrAtivo[t] = true;
        CriarZonaTR(t);
    }
    return 1;
}

public VerTerritorios()
{
    new Float:x, Float:y, Float:z, atual, str[96];
    for(new p = 0; p < MAX_PLAYERS; p++)
    {
        if(!IsPlayerConnected(p) || !VerificarLogin[p]) continue;
        GetPlayerPos(p, x, y, z);
        atual = -1;
        for(new t = 0; t < MAX_TERR; t++)
        {
            if(TerrAtivo[t] && PontoNoTR(t, x, y)) { atual = t; break; }
        }
        if(atual != PlayerTerr[p])
        {
            if(atual >= 0)
            {
                if(GuerraAtiva && atual == GuerraTerritorio) format(str, sizeof(str), "{FFFF00}TERRITORIO:{FFFFFF} Area em disputa (#%d).", atual + 1);
                else if(TerrOrg[atual] == 0) format(str, sizeof(str), "{AAAAAA}TERRITORIO:{FFFFFF} Area neutra (#%d).", atual + 1);
                else format(str, sizeof(str), "%sTERRITORIO:{FFFFFF} Area da faccao %s (#%d).", CorOrgTxt(TerrOrg[atual]), NomeOrg(TerrOrg[atual]), atual + 1);
                SCM(p, -1, str);
            }
            else SCM(p, -1, "{AAAAAA}TERRITORIO: Voce saiu do territorio.");
            PlayerTerr[p] = atual;
        }
    }
    return 1;
}

// Persistencia das posicoes de respawn de guerra, uma para Verde (1) e outra para Roxo (2).
stock SalvarConfigGuerra()
{
    if(!DOF2_FileExists(ARQ_GUERRA)) DOF2_CreateFile(ARQ_GUERRA);
    for(new org = 1; org <= 2; org++)
    {
        new key[32];
        format(key, sizeof(key), "S%d_Ativo", org); DOF2_SetInt(ARQ_GUERRA, key, GuerraSpawnAtivo[org] ? 1 : 0);
        format(key, sizeof(key), "S%d_X", org); DOF2_SetFloat(ARQ_GUERRA, key, GuerraSpawnX[org]);
        format(key, sizeof(key), "S%d_Y", org); DOF2_SetFloat(ARQ_GUERRA, key, GuerraSpawnY[org]);
        format(key, sizeof(key), "S%d_Z", org); DOF2_SetFloat(ARQ_GUERRA, key, GuerraSpawnZ[org]);
        format(key, sizeof(key), "S%d_R", org); DOF2_SetFloat(ARQ_GUERRA, key, GuerraSpawnR[org]);
        format(key, sizeof(key), "S%d_Int", org); DOF2_SetInt(ARQ_GUERRA, key, GuerraSpawnInt[org]);
        format(key, sizeof(key), "S%d_VW", org); DOF2_SetInt(ARQ_GUERRA, key, GuerraSpawnVW[org]);
    }
    DOF2_SaveFile();
    return 1;
}
stock CarregarConfigGuerra()
{
    if(!DOF2_FileExists(ARQ_GUERRA)) return 1;
    for(new org = 1; org <= 2; org++)
    {
        new key[32];
        format(key, sizeof(key), "S%d_Ativo", org); GuerraSpawnAtivo[org] = DOF2_GetInt(ARQ_GUERRA, key) == 1;
        format(key, sizeof(key), "S%d_X", org); GuerraSpawnX[org] = DOF2_GetFloat(ARQ_GUERRA, key);
        format(key, sizeof(key), "S%d_Y", org); GuerraSpawnY[org] = DOF2_GetFloat(ARQ_GUERRA, key);
        format(key, sizeof(key), "S%d_Z", org); GuerraSpawnZ[org] = DOF2_GetFloat(ARQ_GUERRA, key);
        format(key, sizeof(key), "S%d_R", org); GuerraSpawnR[org] = DOF2_GetFloat(ARQ_GUERRA, key);
        format(key, sizeof(key), "S%d_Int", org); GuerraSpawnInt[org] = DOF2_GetInt(ARQ_GUERRA, key);
        format(key, sizeof(key), "S%d_VW", org); GuerraSpawnVW[org] = DOF2_GetInt(ARQ_GUERRA, key);
    }
    return 1;
}

stock GuerraRegistrarJogador(playerid)
{
    new nome[MAX_PLAYER_NAME + 1];
    GetPlayerName(playerid, nome, sizeof(nome));
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(GuerraNick[i][0] && !strcmp(GuerraNick[i], nome, true))
        {
            GuerraOrgJogador[i] = info[playerid][Org];
            return i;
        }
    }
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!GuerraNick[i][0])
        {
            format(GuerraNick[i], sizeof(GuerraNick[]), "%s", nome);
            GuerraOrgJogador[i] = info[playerid][Org];
            return i;
        }
    }
    return -1;
}

stock GuerraConfigurarTextDraw(Text:td, color)
{
    TextDrawLetterSize(td, 0.17, 0.62);
    TextDrawFont(td, 1);
    TextDrawSetOutline(td, 1);
    TextDrawSetShadow(td, 1);
    TextDrawColor(td, color);
    return 1;
}

stock GuerraCriarHUD()
{
    GuerraHUDTitulo = TextDrawCreate(8.0, 150.0, "TR#1 V:0 R:0 10:00");
    GuerraConfigurarTextDraw(GuerraHUDTitulo, 0xFFD700FF);
    TextDrawUseBox(GuerraHUDTitulo, 1);
    TextDrawBoxColor(GuerraHUDTitulo, 0x202020DD);
    TextDrawTextSize(GuerraHUDTitulo, 156.0, 0.0);

    GuerraHUDVerde = TextDrawCreate(8.0, 162.0, "VERDE: 0 KILLS");
    GuerraConfigurarTextDraw(GuerraHUDVerde, 0x00FF00FF);
    TextDrawUseBox(GuerraHUDVerde, 1);
    TextDrawBoxColor(GuerraHUDVerde, 0x004000CC);
    TextDrawTextSize(GuerraHUDVerde, 128.0, 0.0);

    GuerraHUDRoxo = TextDrawCreate(8.0, 174.0, "ROXO: 0 KILLS");
    GuerraConfigurarTextDraw(GuerraHUDRoxo, 0x9B30FFFF);
    TextDrawUseBox(GuerraHUDRoxo, 1);
    TextDrawBoxColor(GuerraHUDRoxo, 0x3D0066CC);
    TextDrawTextSize(GuerraHUDRoxo, 128.0, 0.0);

    GuerraHUDLider = TextDrawCreate(8.0, 186.0, "LIDER: EMPATE");
    GuerraConfigurarTextDraw(GuerraHUDLider, 0xFFFFFFFF);
    GuerraHUDLabelRank = TextDrawCreate(8.0, 200.0, "RANKING K/M");
    GuerraConfigurarTextDraw(GuerraHUDLabelRank, 0xFFFFFFFF);

    GuerraHUDTempo = TextDrawCreate(8.0, 263.0, "TEMPO: 10:00");
    GuerraConfigurarTextDraw(GuerraHUDTempo, 0xFFD700FF);
    TextDrawUseBox(GuerraHUDTempo, 1);
    TextDrawBoxColor(GuerraHUDTempo, 0x8A6800DD);
    TextDrawTextSize(GuerraHUDTempo, 128.0, 0.0);

    GuerraHUDTempoFinal = TextDrawCreate(8.0, 263.0, "FIM DE GUERRA");
    GuerraConfigurarTextDraw(GuerraHUDTempoFinal, 0xFFD700FF);
    TextDrawUseBox(GuerraHUDTempoFinal, 1);
    TextDrawBoxColor(GuerraHUDTempoFinal, 0x8A6800DD);
    TextDrawTextSize(GuerraHUDTempoFinal, 128.0, 0.0);

    new Float:y = 212.0;
    for(new i = 0; i < 10; i++)
    {
        GuerraHUDRankPrefix[i] = TextDrawCreate(8.0, y, "");
        GuerraHUDRankNome[i] = TextDrawCreate(32.0, y, "");
        GuerraHUDRankStats[i] = TextDrawCreate(105.0, y, "");
        GuerraConfigurarTextDraw(GuerraHUDRankPrefix[i], 0xFFFFFFFF);
        GuerraConfigurarTextDraw(GuerraHUDRankNome[i], 0xFFFFFFFF);
        GuerraConfigurarTextDraw(GuerraHUDRankStats[i], 0xFFFFFFFF);
        y += 9.0;
    }
    return 1;
}

stock GuerraMostrarHUD()
{
    TextDrawShowForAll(GuerraHUDTitulo);
    TextDrawHideForAll(GuerraHUDVerde);
    TextDrawHideForAll(GuerraHUDRoxo);
    TextDrawHideForAll(GuerraHUDLider);
    TextDrawHideForAll(GuerraHUDLabelRank);
    TextDrawHideForAll(GuerraHUDTempo);
    TextDrawHideForAll(GuerraHUDTempoFinal);
    for(new i = 0; i < 10; i++)
    {
        TextDrawHideForAll(GuerraHUDRankPrefix[i]);
        TextDrawHideForAll(GuerraHUDRankNome[i]);
        TextDrawHideForAll(GuerraHUDRankStats[i]);
    }
    return 1;
}
stock GuerraMostrarHUDParaJogador(playerid)
{
    TextDrawShowForPlayer(playerid, GuerraHUDTitulo);
    TextDrawHideForPlayer(playerid, GuerraHUDVerde);
    TextDrawHideForPlayer(playerid, GuerraHUDRoxo);
    TextDrawHideForPlayer(playerid, GuerraHUDLider);
    TextDrawHideForPlayer(playerid, GuerraHUDLabelRank);
    TextDrawHideForPlayer(playerid, GuerraHUDTempo);
    TextDrawHideForPlayer(playerid, GuerraHUDTempoFinal);
    for(new i = 0; i < 10; i++)
    {
        TextDrawHideForPlayer(playerid, GuerraHUDRankPrefix[i]);
        TextDrawHideForPlayer(playerid, GuerraHUDRankNome[i]);
        TextDrawHideForPlayer(playerid, GuerraHUDRankStats[i]);
    }
    return 1;
}
stock GuerraEsconderHUD()
{
    TextDrawHideForAll(GuerraHUDTitulo);
    TextDrawHideForAll(GuerraHUDVerde);
    TextDrawHideForAll(GuerraHUDRoxo);
    TextDrawHideForAll(GuerraHUDLider);
    TextDrawHideForAll(GuerraHUDLabelRank);
    TextDrawHideForAll(GuerraHUDTempo);
    TextDrawHideForAll(GuerraHUDTempoFinal);
    for(new i = 0; i < 10; i++)
    {
        TextDrawHideForAll(GuerraHUDRankPrefix[i]);
        TextDrawHideForAll(GuerraHUDRankNome[i]);
        TextDrawHideForAll(GuerraHUDRankStats[i]);
    }
    return 1;
}

stock GuerraAtualizarHUD(bool:resultado = false)
{
    if(!GuerraAtiva && !resultado) return 1;
    new restante = GuerraFim - gettime();
    if(restante < 0) restante = 0;
    new usados[MAX_PLAYERS], limite;
    new lider[24], titulo[40], verde[48], roxo[48], linhaLider[48], ranking[48], tempo[40], prefixo[24], nome[MAX_PLAYER_NAME + 1], stats[32];
    if(GuerraKillsOrg[1] > GuerraKillsOrg[2]) format(lider, sizeof(lider), "VERDE");
    else if(GuerraKillsOrg[2] > GuerraKillsOrg[1]) format(lider, sizeof(lider), "ROXO");
    else format(lider, sizeof(lider), "EMPATE");

    if(resultado)
    {
        format(titulo, sizeof(titulo), "TR#%d V:%d R:%d FIM", GuerraResultadoTR, GuerraKillsOrg[1], GuerraKillsOrg[2]);
        format(linhaLider, sizeof(linhaLider), "VENCEDOR: %s", lider);
        format(ranking, sizeof(ranking), "TOP 10 K/M");
        format(tempo, sizeof(tempo), "FIM - TR #%d", GuerraResultadoTR);
        limite = 10;
    }
    else
    {
        format(titulo, sizeof(titulo), "TR#%d V:%d R:%d %02d:%02d", GuerraTerritorio + 1, GuerraKillsOrg[1], GuerraKillsOrg[2], restante / 60, restante % 60);
        format(linhaLider, sizeof(linhaLider), "LIDER: %s", lider);
        format(ranking, sizeof(ranking), "TOP 5 K/M");
        format(tempo, sizeof(tempo), "TR #%d %02d:%02d", GuerraTerritorio + 1, restante / 60, restante % 60);
        limite = 5;
    }
    format(verde, sizeof(verde), "VERDE: %d KILLS", GuerraKillsOrg[1]);
    format(roxo, sizeof(roxo), "ROXO: %d KILLS", GuerraKillsOrg[2]);
    TextDrawSetString(GuerraHUDTitulo, titulo);
    TextDrawSetString(GuerraHUDVerde, verde);
    TextDrawSetString(GuerraHUDRoxo, roxo);
    TextDrawSetString(GuerraHUDLider, linhaLider);
    TextDrawSetString(GuerraHUDLabelRank, ranking);
    if(resultado) TextDrawSetString(GuerraHUDTempoFinal, tempo);
    else TextDrawSetString(GuerraHUDTempo, tempo);
    TextDrawColor(GuerraHUDLider, lider[0] == 'V' ? 0x00FF00FF : (lider[0] == 'R' ? 0x9B30FFFF : 0xFFD700FF));

    GuerraHUDRankVisiveis = 0;
    for(new pos = 0; pos < limite; pos++)
    {
        new melhor = -1;
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(usados[i] || !GuerraNick[i][0]) continue;
            if(melhor == -1 || GuerraKillsJogador[i] > GuerraKillsJogador[melhor] ||
                (GuerraKillsJogador[i] == GuerraKillsJogador[melhor] && GuerraMortesJogador[i] < GuerraMortesJogador[melhor])) melhor = i;
        }
        if(melhor == -1) break;
        usados[melhor] = 1;
        GuerraHUDRankVisiveis++;
        if(pos == 0 && GuerraKillsJogador[melhor] > 0)
        {
            format(prefixo, sizeof(prefixo), "[COROA]");
            TextDrawColor(GuerraHUDRankPrefix[pos], 0xFFD700FF);
        }
        else
        {
            format(prefixo, sizeof(prefixo), "%d.", pos + 1);
            TextDrawColor(GuerraHUDRankPrefix[pos], 0xFFFFFFFF);
        }
        format(nome, sizeof(nome), "%s", GuerraNick[melhor]);
        format(stats, sizeof(stats), "K:%d M:%d", GuerraKillsJogador[melhor], GuerraMortesJogador[melhor]);
        TextDrawSetString(GuerraHUDRankPrefix[pos], prefixo);
        TextDrawSetString(GuerraHUDRankNome[pos], nome);
        TextDrawSetString(GuerraHUDRankStats[pos], stats);
        TextDrawColor(GuerraHUDRankNome[pos], GuerraOrgJogador[melhor] == 1 ? 0x00FF00FF : 0x9B30FFFF);
        TextDrawColor(GuerraHUDRankStats[pos], 0xFFFFFFFF);
    }
    for(new i = GuerraHUDRankVisiveis; i < 10; i++)
    {
        TextDrawSetString(GuerraHUDRankPrefix[i], "");
        TextDrawSetString(GuerraHUDRankNome[i], "");
        TextDrawSetString(GuerraHUDRankStats[i], "");
    }
    return 1;
}
public AlternarCorGuerra()
{
    if(!GuerraAtiva) return 1;
    GuerraCorAtual = !GuerraCorAtual;
    GangZoneShowForAll(TerrZone[GuerraTerritorio], GuerraCorAtual ? COR_TR_ROXO : COR_TR_VERDE);
    return 1;
}

public VerificarGuerra()
{
    if(!GuerraAtiva)
    {
        if(GuerraResultado && gettime() >= GuerraResultadoFim)
        {
            GuerraResultado = false;
            GuerraEsconderHUD();
        }
        return 1;
    }
    if(gettime() >= GuerraFim)
    {
        new t = GuerraTerritorio, vencedor = 0, str[192];
        if(GuerraKillsOrg[1] > GuerraKillsOrg[2]) vencedor = 1;
        else if(GuerraKillsOrg[2] > GuerraKillsOrg[1]) vencedor = 2;
        GuerraAtiva = false;
        if(vencedor > 0)
        {
            TerrOrg[t] = vencedor;
            SalvarTerritorio(t);
            GangZoneShowForAll(TerrZone[t], CorTR(vencedor));
            new arqOrg[32];
            OrgArq(vencedor, arqOrg, sizeof(arqOrg));
            DOF2_SetInt(arqOrg, "Material", DOF2_GetInt(arqOrg, "Material") + GUERRA_RECOMPENSA_MATERIAL);
            DOF2_SaveFile();
            format(str, sizeof(str), "{FFFF00}GUERRA TR #%d encerrada! %s venceu com %d kills e capturou o territorio. +%d materiais no cofre da faccao.", t + 1, NomeOrg(vencedor), GuerraKillsOrg[vencedor], GUERRA_RECOMPENSA_MATERIAL);
        }
        else
        {
            if(TerrOrg[t] == 0) GangZoneHideForAll(TerrZone[t]);
            else GangZoneShowForAll(TerrZone[t], CorTR(TerrOrg[t]));
            if(GuerraKillsOrg[1] == GuerraKillsOrg[2]) format(str, sizeof(str), "{FFFF00}GUERRA TR #%d encerrada empatada (%d a %d). O dono nao mudou.", t + 1, GuerraKillsOrg[1], GuerraKillsOrg[2]);
            else format(str, sizeof(str), "{FFFF00}GUERRA TR #%d encerrada. O dono nao mudou.", t + 1);
        }
        SendClientMessageToAll(-1, str);
        GuerraResultado = false;
        GuerraResultadoTR = t + 1;
        GuerraTerritorio = -1;
        GuerraEsconderHUD();
        return 1;
    }
    GuerraAtualizarHUD();
    return 1;
}

stock CriarPickupAluguel(a)
{
    AlPickup[a] = CreatePickup(1239, 1, AlX[a], AlY[a], AlZ[a], -1);
    AlLabel[a] = Create3DTextLabel("{2E8B57}Aluguel de Scooter\n{FFFFFF}Pise aqui para alugar", -1, AlX[a], AlY[a], AlZ[a] + 0.7, 15.0, 0, 0);
    return 1;
}

stock SalvarAluguel(a)
{
    new key[32];
    if(!DOF2_FileExists(ARQ_ALUGUEL)) DOF2_CreateFile(ARQ_ALUGUEL);
    format(key, sizeof(key), "A%d_Ativo", a);
    DOF2_SetInt(ARQ_ALUGUEL, key, AlAtivo[a] ? 1 : 0);
    format(key, sizeof(key), "A%d_X", a);
    DOF2_SetFloat(ARQ_ALUGUEL, key, AlX[a]);
    format(key, sizeof(key), "A%d_Y", a);
    DOF2_SetFloat(ARQ_ALUGUEL, key, AlY[a]);
    format(key, sizeof(key), "A%d_Z", a);
    DOF2_SetFloat(ARQ_ALUGUEL, key, AlZ[a]);
    format(key, sizeof(key), "A%d_R", a);
    DOF2_SetFloat(ARQ_ALUGUEL, key, AlR[a]);
    DOF2_SaveFile();
    return 1;
}

stock CarregarAlugueis()
{
    new key[32];
    if(!DOF2_FileExists(ARQ_ALUGUEL))
    {
        DOF2_CreateFile(ARQ_ALUGUEL);
        DOF2_SaveFile();
        return 1;
    }
    for(new a = 0; a < MAX_ALUGUEL; a++)
    {
        format(key, sizeof(key), "A%d_Ativo", a);
        if(DOF2_GetInt(ARQ_ALUGUEL, key) != 1) continue;
        format(key, sizeof(key), "A%d_X", a);
        AlX[a] = DOF2_GetFloat(ARQ_ALUGUEL, key);
        format(key, sizeof(key), "A%d_Y", a);
        AlY[a] = DOF2_GetFloat(ARQ_ALUGUEL, key);
        format(key, sizeof(key), "A%d_Z", a);
        AlZ[a] = DOF2_GetFloat(ARQ_ALUGUEL, key);
        format(key, sizeof(key), "A%d_R", a);
        AlR[a] = DOF2_GetFloat(ARQ_ALUGUEL, key);
        AlAtivo[a] = true;
        CriarPickupAluguel(a);
    }
    return 1;
}

stock AlugarScooter(playerid, a)
{
    if(!VerificarLogin[playerid]) return 1;
    if(GetTickCount() - AlTick[playerid] < 3000) return 1;
    AlTick[playerid] = GetTickCount();
    if(AluguelVeh[playerid] != 0) return SCM(playerid, -1, "{FF8080}ALUGUEL:{FFFFFF} Voce ja tem uma scooter alugada. Use /devolver.");
    if(GetPlayerMoney(playerid) < PRECO_ALUGUEL) return SCM(playerid, -1, "{FF8080}ALUGUEL:{FFFFFF} Voce nao tem dinheiro suficiente.");
    if(PRECO_ALUGUEL > 0) GivePlayerMoney(playerid, -PRECO_ALUGUEL);
    new Float:vx = AlX[a] + 2.0 * floatsin(-AlR[a], degrees);
    new Float:vy = AlY[a] + 2.0 * floatcos(-AlR[a], degrees);
    AluguelVeh[playerid] = CreateVehicle(MODELO_ALUGUEL, vx, vy, AlZ[a] + 0.5, AlR[a], 1, 1, -1);
    PutPlayerInVehicle(playerid, AluguelVeh[playerid], 0);
    if(GuiaEtapa[playerid] == 1) GuiaAvancar(playerid, "Voce concluiu a missao da scooter.");
    new str[96];
    format(str, sizeof(str), "{2E8B57}ALUGUEL:{FFFFFF} Voce alugou uma Scooter por $%d. Use /devolver quando terminar.", PRECO_ALUGUEL);
    SCM(playerid, -1, str);
    return 1;
}

forward MostrarGuiaNovato(playerid);
public MostrarGuiaNovato(playerid)
{
    if(!IsPlayerConnected(playerid) || !VerificarLogin[playerid] || GuiaEtapa[playerid] < 1 || GuiaEtapa[playerid] > 4) return 1;
    SendClientMessage(playerid, 0xFFD700FF, "CHAMADA RECEBIDA: Dr. Nobre esta ligando para orientar seu inicio na cidade.");
    ShowPlayerDialog(playerid, 260, DIALOG_STYLE_MSGBOX, "Guia de Iniciantes - Dr. Nobre", "Bem-vindo! Vamos fazer algumas missoes simples para conhecer a cidade.\n\nMissao 1: alugue uma scooter em um pickup de aluguel. Depois volte para receber sua recompensa.", "Entendi", "Fechar");
    return 1;
}
stock GuiaAvancar(playerid, const aviso[])
{
    if(GuiaEtapa[playerid] < 1 || GuiaEtapa[playerid] > 4) return 0;
    new msg[160];
    GuiaEtapa[playerid]++;
    GivePlayerMoney(playerid, 300);
    SetPlayerScore(playerid, GetPlayerScore(playerid) + 1);
    SalvarDados(playerid);
    format(msg, sizeof(msg), "GUIA: %s Recompensa: $300 e +1 nivel.", aviso);
    SCM(playerid, -1, msg);
    if(GuiaEtapa[playerid] == 2) SCM(playerid, -1, "GUIA DR. NOBRE: Missao 2: compre uma refeicao na lanchonete.");
    else if(GuiaEtapa[playerid] == 3) SCM(playerid, -1, "GUIA DR. NOBRE: Missao 3: compre uma roupa/skin na loja de roupas.");
    else if(GuiaEtapa[playerid] == 4) SCM(playerid, -1, "GUIA DR. NOBRE: Missao 4: compre um celular em qualquer 24/7.");
    else { GuiaEtapa[playerid] = 0; SalvarDados(playerid); SCM(playerid, -1, "GUIA DR. NOBRE: Parabens, voce concluiu o guia de iniciantes!"); }
    SalvarDados(playerid);
    return 1;
}
stock CriarDadosPlayer(playerid)
{
    format(arquivo, sizeof(arquivo), PASTA_CONTAS, PlayerName(playerid));
	if(!DOF2_FileExists(arquivo))
	{
        DOF2_CreateFile(arquivo);
		DOF2_SetString(arquivo, "Senha", VSenha[playerid]);
		DOF2_SetInt(arquivo, "Dinheiro", 800);
		DOF2_SetInt(arquivo, "Level", 0);
        if(VGenero[playerid] == 1) // H
		{
			DOF2_SetInt(arquivo, "Skin", 23);
		}
		else if(VGenero[playerid] == 2) // M
		{
			DOF2_SetInt(arquivo, "Skin", 93);
		}
        DOF2_SetInt(arquivo, "Genero", VGenero[playerid]);
        DOF2_SetInt(arquivo, "Admin", 0);
        DOF2_SetInt(arquivo, "Org", 0);
        DOF2_SetInt(arquivo, "Cargo", 0);
        DOF2_SetInt(arquivo, "DueloPontos", 0);
        DOF2_SetInt(arquivo, "Material", 0);
        DOF2_SetInt(arquivo, "Banco", 0);
        DOF2_SetInt(arquivo, "VIP", 0);
        DOF2_SetInt(arquivo, "Celular", 0);
        DOF2_SetInt(arquivo, "GuiaEtapa", 1);
        DOF2_SetInt(arquivo, "Banido", 0);

        DOF2_SetInt(arquivo, "Interior", 0);
		DOF2_SetInt(arquivo, "VirtualW", 0);
        DOF2_SetInt(arquivo, "InvComida", 0);
        DOF2_SetInt(arquivo, "InvKitMedico", 0);
        DOF2_SetInt(arquivo, "InvMascara", 0);

		DOF2_SetFloat(arquivo, "VidaHP", 100.0);
		DOF2_SetFloat(arquivo, "ColeteHP", 0.0);

		DOF2_SetFloat(arquivo, "PosX", SPAWN_X);
		DOF2_SetFloat(arquivo, "PosY", SPAWN_Y);
		DOF2_SetFloat(arquivo, "PosZ", SPAWN_Z);
		DOF2_SetFloat(arquivo, "PosR", SPAWN_R);

        DOF2_SaveFile();

		VSenha[playerid] = "-1";
		VGenero[playerid] = -1;
		CarregarDadosPlayer(playerid, true);
    }
    return 1;
}

stock CarregarAccsDaConta(playerid)
{
    new conta[128], chave[32], modelo;
    format(conta, sizeof(conta), PASTA_CONTAS, PlayerName(playerid));
    if(!DOF2_FileExists(conta)) return 0;
    for(new slot = 0; slot < MAX_ACC_SLOTS; slot++)
    {
        AccModeloEquipado[playerid][slot] = 0;
        AccOssoEquipado[playerid][slot] = 0;
        format(chave, sizeof(chave), "AcessorioSlot%d", slot);
        modelo = DOF2_GetInt(conta, chave);
        if(modelo <= 0) continue;
        for(new i = 0; i < MAX_ACC_MODELOS; i++)
        {
            if(AccModelos[i] != modelo) continue;
            AccModeloEquipado[playerid][slot] = modelo;
            AccOssoEquipado[playerid][slot] = AccOssos[i];
            break;
        }
    }
    return 1;
}

stock CarregarDadosPlayer(playerid, bool:novo = false)
{
	format(arquivo, sizeof(arquivo), PASTA_CONTAS, PlayerName(playerid));
	if(DOF2_FileExists(arquivo))
	{
		GivePlayerMoney(playerid, DOF2_GetInt(arquivo, "Dinheiro"));
		SetPlayerScore(playerid, DOF2_GetInt(arquivo, "Level"));
		SetPlayerSkin(playerid, DOF2_GetInt(arquivo, "Skin"));
		info[playerid][Genero] = DOF2_GetInt(arquivo, "Genero");
		info[playerid][Admin] = DOF2_GetInt(arquivo, "Admin");
        PlayerVIP[playerid] = (DOF2_GetInt(arquivo, "VIP") == 1);
        InvCelular[playerid] = (DOF2_GetInt(arquivo, "Celular") == 1);
        GuiaEtapa[playerid] = DOF2_GetInt(arquivo, "GuiaEtapa");
        info[playerid][Level] = DOF2_GetInt(arquivo, "Level");
        info[playerid][Org] = DOF2_GetInt(arquivo, "Org");
        info[playerid][Cargo] = DOF2_GetInt(arquivo, "Cargo");
        FamiliaID[playerid] = DOF2_GetInt(arquivo, "FamiliaID");
        FamiliaCargo[playerid] = DOF2_GetInt(arquivo, "FamiliaCargo");
        if(FamiliaID[playerid] < 0 || FamiliaID[playerid] >= MAX_FAMILIAS || !FamiliaAtiva[FamiliaID[playerid]]) { FamiliaID[playerid] = -1; FamiliaCargo[playerid] = 0; }
        else if(!strcmp(FamiliaLider[FamiliaID[playerid]], PlayerName(playerid), true)) FamiliaCargo[playerid] = 6;
        else if(FamiliaCargo[playerid] == 2) FamiliaCargo[playerid] = 5;
        else if(FamiliaCargo[playerid] < 1 || FamiliaCargo[playerid] > 5) FamiliaCargo[playerid] = 1;
        DueloPontos[playerid] = DOF2_GetInt(arquivo, "DueloPontos");
		info[playerid][Material] = DOF2_GetInt(arquivo, "Material");
        info[playerid][Banco] = DOF2_GetInt(arquivo, "Banco");
        InvComida[playerid] = DOF2_GetInt(arquivo, "InvComida");
        InvKitMedico[playerid] = DOF2_GetInt(arquivo, "InvKitMedico");
        InvMascara[playerid] = DOF2_GetInt(arquivo, "InvMascara");
        for(new cv = 0; cv < MAX_CARROS_PESSOAIS; cv++) { new ck[24]; format(ck, sizeof(ck), "CarroPessoal%d", cv); CarroComprado[playerid][cv] = DOF2_GetInt(arquivo, ck); }
        for(new wi = 0; wi < MAX_ARMAS; wi++) {
            new ik[24], im[24];
            format(ik, sizeof(ik), "InvArma%d", wi);
            format(im, sizeof(im), "InvMunicao%d", wi);
            InvArma[playerid][wi] = DOF2_GetInt(arquivo, ik);
            InvMunicao[playerid][wi] = DOF2_GetInt(arquivo, im);
        }
        for(new si = 0; si < MAX_SKINS_LOJA; si++) {
            new sk[24];
            format(sk, sizeof(sk), "SkinLoja%d", si);
            InvSkin[playerid][si] = (DOF2_GetInt(arquivo, sk) == 1);
        }
        SetPlayerInterior(playerid, DOF2_GetInt(arquivo, "Interior"));
		SetPlayerVirtualWorld(playerid, DOF2_GetInt(arquivo, "VirtualW"));
		SetPlayerHealth(playerid, DOF2_GetFloat(arquivo, "VidaHP"));
		SetPlayerArmour(playerid, DOF2_GetFloat(arquivo, "ColeteHP"));
		info[playerid][PosX] = DOF2_GetFloat(arquivo, "PosX");
		info[playerid][PosY] = DOF2_GetFloat(arquivo, "PosY");
		info[playerid][PosZ] = DOF2_GetFloat(arquivo, "PosZ");
		info[playerid][PosR] = DOF2_GetFloat(arquivo, "PosR");

		info[playerid][Interior] = DOF2_GetInt(arquivo, "Interior");
		info[playerid][VirtualW] = DOF2_GetInt(arquivo, "VirtualW");
		info[playerid][VidaHP] = DOF2_GetFloat(arquivo, "VidaHP");
		info[playerid][ColeteHP] = DOF2_GetFloat(arquivo, "ColeteHP");
		PolTrab[playerid] = 0;
		PresoTempo[playerid] = DOF2_GetInt(arquivo, "Preso");
		CarregarAccsDaConta(playerid);

		new string[128];
		format(string, sizeof(string), "{FF8080}SERVER:{FFFFFF} Seja bem-Vindo(a) %s!", PlayerName(playerid));
		SendClientMessage(playerid, -1, string);

		// conta nova vai direto pro spawn civil; conta antiga escolhe onde nascer
		if(PresoTempo[playerid] > 0 && PresAtivo)
		{
			// ainda cumprindo pena: volta direto pro presidio
			info[playerid][PosX] = PresX; info[playerid][PosY] = PresY; info[playerid][PosZ] = PresZ; info[playerid][PosR] = PresR;
			info[playerid][Interior] = PresInt; info[playerid][VirtualW] = PresVW;
			IniciarSpawn(playerid, true);
		}
		else if(novo) IniciarSpawn(playerid, false);
		else MostrarEscolhaSpawn(playerid);
	}
	return 1;
}

// tela que aparece depois do login: ultima posicao ou spawn civil
stock MostrarEscolhaSpawn(playerid)
{
    EscolhendoSpawn[playerid] = true;
    ShowPlayerDialog(playerid, D_SPAWN, DIALOG_STYLE_LIST, "Onde voce quer nascer?", "Ultima posicao\nSpawn Civil", "Escolher", "");
    return 1;
}

stock IniciarSpawn(playerid, bool:ultimaPos)
{
    EscolhendoSpawn[playerid] = false;
    if(!ultimaPos)
    {
        info[playerid][PosX] = SPAWN_X;
        info[playerid][PosY] = SPAWN_Y;
        info[playerid][PosZ] = SPAWN_Z;
        info[playerid][PosR] = SPAWN_R;
        info[playerid][Interior] = 0;
        info[playerid][VirtualW] = 0;
    }
    PrimeiroSpawn[playerid] = true;
    VerificarLogin[playerid] = true;
    AplicarOrg(playerid, false);
    AplicarInvizViewer(playerid);
    SetSpawnInfo(playerid, NO_TEAM, GetPlayerSkin(playerid), info[playerid][PosX], info[playerid][PosY], info[playerid][PosZ], info[playerid][PosR], 0, 0, 0, 0, 0, 0);
    // sair do modo spectate ja faz o player nascer (chama OnPlayerSpawn)
    TogglePlayerSpectating(playerid, 0);
    OcultarTextdrawRegistro(playerid);
    return 1;
}

stock SalvarDados(playerid)
{
	new Float:X, Float:Y, Float:Z, Float:R, Float:health, Float:armour;
	new chaveAcc[32];
	GetPlayerPos(playerid, Float:X, Float:Y, Float:Z);
	GetPlayerFacingAngle(playerid, Float:R);
	GetPlayerHealth(playerid, Float:health);
	GetPlayerArmour(playerid, Float:armour);

	format(arquivo, sizeof(arquivo), PASTA_CONTAS, PlayerName(playerid));
	if(DOF2_FileExists(arquivo))
	{
		DOF2_SetInt(arquivo, "Dinheiro", GetPlayerMoney(playerid));
		DOF2_SetInt(arquivo, "Level", GetPlayerScore(playerid));
		if(PolTrab[playerid] && info[playerid][Org] == 3 && SkinPolAntes[playerid] > 0) DOF2_SetInt(arquivo, "Skin", SkinPolAntes[playerid]);
        else if(MedTrab[playerid] && info[playerid][Org] == ORG_HP && SkinMedAntes[playerid] > 0) DOF2_SetInt(arquivo, "Skin", SkinMedAntes[playerid]);
        else if(EBTrab[playerid] && info[playerid][Org] == ORG_EB && SkinEBAntes[playerid] > 0) DOF2_SetInt(arquivo, "Skin", SkinEBAntes[playerid]);
		else DOF2_SetInt(arquivo, "Skin", GetPlayerSkin(playerid));
		DOF2_SetInt(arquivo, "Genero", info[playerid][Genero]);
		DOF2_SetInt(arquivo, "Admin", info[playerid][Admin]);
        DOF2_SetInt(arquivo, "VIP", PlayerVIP[playerid] ? 1 : 0);
        DOF2_SetInt(arquivo, "Celular", InvCelular[playerid] ? 1 : 0);
        DOF2_SetInt(arquivo, "GuiaEtapa", GuiaEtapa[playerid]);
        DOF2_SetInt(arquivo, "Org", info[playerid][Org]);
        DOF2_SetInt(arquivo, "Cargo", info[playerid][Cargo]);
        DOF2_SetInt(arquivo, "FamiliaID", FamiliaID[playerid]);
        DOF2_SetInt(arquivo, "FamiliaCargo", FamiliaCargo[playerid]);
        DOF2_SetInt(arquivo, "DueloPontos", DueloPontos[playerid]);
		DOF2_SetInt(arquivo, "Material", info[playerid][Material]);
        DOF2_SetInt(arquivo, "Banco", info[playerid][Banco]);
        DOF2_SetInt(arquivo, "InvComida", InvComida[playerid]);
        DOF2_SetInt(arquivo, "InvKitMedico", InvKitMedico[playerid]);
        DOF2_SetInt(arquivo, "InvMascara", InvMascara[playerid]);
        for(new cv = 0; cv < MAX_CARROS_PESSOAIS; cv++) { new ck[24]; format(ck, sizeof(ck), "CarroPessoal%d", cv); DOF2_SetInt(arquivo, ck, CarroComprado[playerid][cv]); }
        for(new wi = 0; wi < MAX_ARMAS; wi++) {
            new ik[24], im[24];
            format(ik, sizeof(ik), "InvArma%d", wi);
            format(im, sizeof(im), "InvMunicao%d", wi);
            DOF2_SetInt(arquivo, ik, InvArma[playerid][wi]);
            DOF2_SetInt(arquivo, im, InvMunicao[playerid][wi]);
        }
        for(new si = 0; si < MAX_SKINS_LOJA; si++) {
            new sk[24];
            format(sk, sizeof(sk), "SkinLoja%d", si);
            DOF2_SetInt(arquivo, sk, InvSkin[playerid][si] ? 1 : 0);
        }
		DOF2_SetInt(arquivo, "Preso", PresoTempo[playerid]);
        DOF2_SetInt(arquivo, "Interior", GetPlayerInterior(playerid));
		DOF2_SetInt(arquivo, "VirtualW", GetPlayerVirtualWorld(playerid));

		DOF2_SetFloat(arquivo, "VidaHP", health);
		DOF2_SetFloat(arquivo, "ColeteHP", armour);

		DOF2_SetFloat(arquivo, "PosX", X);
		DOF2_SetFloat(arquivo, "PosY", Y);
		DOF2_SetFloat(arquivo, "PosZ", Z);
		DOF2_SetFloat(arquivo, "PosR", R);
		for(new slotAcc = 0; slotAcc < MAX_ACC_SLOTS; slotAcc++)
		{
			format(chaveAcc, sizeof(chaveAcc), "AcessorioSlot%d", slotAcc);
			DOF2_SetInt(arquivo, chaveAcc, AccModeloEquipado[playerid][slotAcc]);
		}

		DOF2_SaveFile();
	}
	return 1;
}

stock CarregarTextdrawPlayer(playerid)
{
    TextdrawRegistro[0][playerid] = CreatePlayerTextDraw(playerid,402.000000, 119.000000, "_");
    PlayerTextDrawBackgroundColor(playerid,TextdrawRegistro[0][playerid], 255);
    PlayerTextDrawFont(playerid,TextdrawRegistro[0][playerid], 1);
    PlayerTextDrawLetterSize(playerid,TextdrawRegistro[0][playerid], 2.679999, 21.999996);
    PlayerTextDrawColor(playerid,TextdrawRegistro[0][playerid], -1);
    PlayerTextDrawSetOutline(playerid,TextdrawRegistro[0][playerid], 0);
    PlayerTextDrawSetProportional(playerid,TextdrawRegistro[0][playerid], 1);
    PlayerTextDrawSetShadow(playerid,TextdrawRegistro[0][playerid], 1);
    PlayerTextDrawUseBox(playerid,TextdrawRegistro[0][playerid], 1);
    PlayerTextDrawBoxColor(playerid,TextdrawRegistro[0][playerid], 471604479);
    PlayerTextDrawTextSize(playerid,TextdrawRegistro[0][playerid], 236.000000, 189.000000);
    PlayerTextDrawSetSelectable(playerid,TextdrawRegistro[0][playerid], 0);

    TextdrawRegistro[1][playerid] = CreatePlayerTextDraw(playerid,382.000000, 172.000000, "_");
    PlayerTextDrawBackgroundColor(playerid,TextdrawRegistro[1][playerid], 255);
    PlayerTextDrawFont(playerid,TextdrawRegistro[1][playerid], 1);
    PlayerTextDrawLetterSize(playerid,TextdrawRegistro[1][playerid], 0.480000, 1.800000);
    PlayerTextDrawColor(playerid,TextdrawRegistro[1][playerid], -1);
    PlayerTextDrawSetOutline(playerid,TextdrawRegistro[1][playerid], 0);
    PlayerTextDrawSetProportional(playerid,TextdrawRegistro[1][playerid], 1);
    PlayerTextDrawSetShadow(playerid,TextdrawRegistro[1][playerid], 1);
    PlayerTextDrawUseBox(playerid,TextdrawRegistro[1][playerid], 1);
    PlayerTextDrawBoxColor(playerid,TextdrawRegistro[1][playerid], -1061109590);
    PlayerTextDrawTextSize(playerid,TextdrawRegistro[1][playerid], 255.000000, -247.000000);
    PlayerTextDrawSetSelectable(playerid,TextdrawRegistro[1][playerid], 0);

    TextdrawRegistro[2][playerid] = CreatePlayerTextDraw(playerid,307.000000, 146.000000, "hud:ball");
    PlayerTextDrawBackgroundColor(playerid,TextdrawRegistro[2][playerid], 255);
    PlayerTextDrawFont(playerid,TextdrawRegistro[2][playerid], 4);
    PlayerTextDrawLetterSize(playerid,TextdrawRegistro[2][playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,TextdrawRegistro[2][playerid], -1061109590);
    PlayerTextDrawSetOutline(playerid,TextdrawRegistro[2][playerid], 0);
    PlayerTextDrawSetProportional(playerid,TextdrawRegistro[2][playerid], 1);
    PlayerTextDrawSetShadow(playerid,TextdrawRegistro[2][playerid], 1);
    PlayerTextDrawUseBox(playerid,TextdrawRegistro[2][playerid], 1);
    PlayerTextDrawBoxColor(playerid,TextdrawRegistro[2][playerid], -1061109590);
    PlayerTextDrawTextSize(playerid,TextdrawRegistro[2][playerid], 18.000000, -19.000000);
    PlayerTextDrawSetSelectable(playerid,TextdrawRegistro[2][playerid], 0);

    TextdrawRegistro[3][playerid] = CreatePlayerTextDraw(playerid,305.000000, 159.000000, "hud:ball");
    PlayerTextDrawBackgroundColor(playerid,TextdrawRegistro[3][playerid], 255);
    PlayerTextDrawFont(playerid,TextdrawRegistro[3][playerid], 4);
    PlayerTextDrawLetterSize(playerid,TextdrawRegistro[3][playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,TextdrawRegistro[3][playerid], -1061109590);
    PlayerTextDrawSetOutline(playerid,TextdrawRegistro[3][playerid], 0);
    PlayerTextDrawSetProportional(playerid,TextdrawRegistro[3][playerid], 1);
    PlayerTextDrawSetShadow(playerid,TextdrawRegistro[3][playerid], 1);
    PlayerTextDrawUseBox(playerid,TextdrawRegistro[3][playerid], 1);
    PlayerTextDrawBoxColor(playerid,TextdrawRegistro[3][playerid], -1061109590);
    PlayerTextDrawTextSize(playerid,TextdrawRegistro[3][playerid], 22.000000, -11.000000);
    PlayerTextDrawSetSelectable(playerid,TextdrawRegistro[3][playerid], 0);

    TextdrawRegistro[4][playerid] = CreatePlayerTextDraw(playerid,382.000000, 205.000000, "_");
    PlayerTextDrawBackgroundColor(playerid,TextdrawRegistro[4][playerid], 255);
    PlayerTextDrawFont(playerid,TextdrawRegistro[4][playerid], 1);
    PlayerTextDrawLetterSize(playerid,TextdrawRegistro[4][playerid], 0.480000, 1.800000);
    PlayerTextDrawColor(playerid,TextdrawRegistro[4][playerid], -1);
    PlayerTextDrawSetOutline(playerid,TextdrawRegistro[4][playerid], 0);
    PlayerTextDrawSetProportional(playerid,TextdrawRegistro[4][playerid], 1);
    PlayerTextDrawSetShadow(playerid,TextdrawRegistro[4][playerid], 1);
    PlayerTextDrawUseBox(playerid,TextdrawRegistro[4][playerid], 1);
    PlayerTextDrawBoxColor(playerid,TextdrawRegistro[4][playerid], -1061109590);
    PlayerTextDrawTextSize(playerid,TextdrawRegistro[4][playerid], 255.000000, -247.000000);
    PlayerTextDrawSetSelectable(playerid,TextdrawRegistro[4][playerid], 0);

    TextdrawRegistro[5][playerid] = CreatePlayerTextDraw(playerid,353.000000, 251.000000, "_");
    PlayerTextDrawBackgroundColor(playerid,TextdrawRegistro[5][playerid], 255);
    PlayerTextDrawFont(playerid,TextdrawRegistro[5][playerid], 1);
    PlayerTextDrawLetterSize(playerid,TextdrawRegistro[5][playerid], 0.529999, 2.299999);
    PlayerTextDrawColor(playerid,TextdrawRegistro[5][playerid], -1);
    PlayerTextDrawSetOutline(playerid,TextdrawRegistro[5][playerid], 0);
    PlayerTextDrawSetProportional(playerid,TextdrawRegistro[5][playerid], 1);
    PlayerTextDrawSetShadow(playerid,TextdrawRegistro[5][playerid], 1);
    PlayerTextDrawUseBox(playerid,TextdrawRegistro[5][playerid], 1);
    PlayerTextDrawBoxColor(playerid,TextdrawRegistro[5][playerid], -2147483393);
    PlayerTextDrawTextSize(playerid,TextdrawRegistro[5][playerid], 284.000000, -252.000000);
    PlayerTextDrawSetSelectable(playerid,TextdrawRegistro[5][playerid], 0);

    TextdrawRegistro[6][playerid] = CreatePlayerTextDraw(playerid,316.000000, 174.000000, "Nome_Sobrenome");
    PlayerTextDrawAlignment(playerid,TextdrawRegistro[6][playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,TextdrawRegistro[6][playerid], 255);
    PlayerTextDrawFont(playerid,TextdrawRegistro[6][playerid], 2);
    PlayerTextDrawLetterSize(playerid,TextdrawRegistro[6][playerid], 0.190000, 1.200000);
    PlayerTextDrawColor(playerid,TextdrawRegistro[6][playerid], -1);
    PlayerTextDrawSetOutline(playerid,TextdrawRegistro[6][playerid], 0);
    PlayerTextDrawSetProportional(playerid,TextdrawRegistro[6][playerid], 1);
    PlayerTextDrawSetShadow(playerid,TextdrawRegistro[6][playerid], 1);
    PlayerTextDrawSetSelectable(playerid,TextdrawRegistro[6][playerid], 0);

    TextdrawRegistro[7][playerid] = CreatePlayerTextDraw(playerid,317.000000, 207.000000, "Senha");
    PlayerTextDrawAlignment(playerid,TextdrawRegistro[7][playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,TextdrawRegistro[7][playerid], 255);
    PlayerTextDrawFont(playerid,TextdrawRegistro[7][playerid], 2);
    PlayerTextDrawLetterSize(playerid,TextdrawRegistro[7][playerid], 0.190000, 1.200000);
    PlayerTextDrawColor(playerid,TextdrawRegistro[7][playerid], -1);
    PlayerTextDrawSetOutline(playerid,TextdrawRegistro[7][playerid], 0);
    PlayerTextDrawSetProportional(playerid,TextdrawRegistro[7][playerid], 1);
    PlayerTextDrawSetShadow(playerid,TextdrawRegistro[7][playerid], 1);
    PlayerTextDrawSetSelectable(playerid,TextdrawRegistro[7][playerid], 1);
    PlayerTextDrawTextSize(playerid,TextdrawRegistro[7][playerid], 30.0, 30.0);

    TextdrawRegistro[8][playerid] = CreatePlayerTextDraw(playerid,318.000000, 255.000000, "Entrar");
    PlayerTextDrawAlignment(playerid,TextdrawRegistro[8][playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,TextdrawRegistro[8][playerid], 255);
    PlayerTextDrawFont(playerid,TextdrawRegistro[8][playerid], 2);
    PlayerTextDrawLetterSize(playerid,TextdrawRegistro[8][playerid], 0.190000, 1.200000);
    PlayerTextDrawColor(playerid,TextdrawRegistro[8][playerid], -1);
    PlayerTextDrawSetOutline(playerid,TextdrawRegistro[8][playerid], 0);
    PlayerTextDrawSetProportional(playerid,TextdrawRegistro[8][playerid], 1);
    PlayerTextDrawSetShadow(playerid,TextdrawRegistro[8][playerid], 1);
    PlayerTextDrawSetSelectable(playerid,TextdrawRegistro[8][playerid], 1);
    PlayerTextDrawTextSize(playerid,TextdrawRegistro[8][playerid], 30.0, 30.0);

    TextdrawRegistro[9][playerid] = CreatePlayerTextDraw(playerid,317.000000, 326.000000, "_"); // erro
    PlayerTextDrawAlignment(playerid,TextdrawRegistro[9][playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,TextdrawRegistro[9][playerid], 255);
    PlayerTextDrawFont(playerid,TextdrawRegistro[9][playerid], 1);
    PlayerTextDrawLetterSize(playerid,TextdrawRegistro[9][playerid], 0.250000, 1.300000);
    PlayerTextDrawColor(playerid,TextdrawRegistro[9][playerid], -1);
    PlayerTextDrawSetOutline(playerid,TextdrawRegistro[9][playerid], 0);
    PlayerTextDrawSetProportional(playerid,TextdrawRegistro[9][playerid], 1);
    PlayerTextDrawSetShadow(playerid,TextdrawRegistro[9][playerid], 1);
    PlayerTextDrawSetSelectable(playerid,TextdrawRegistro[9][playerid], 0);
    return 1;
}

stock MensagemText(playerid, const text[])
{
	PlayerTextDrawSetString(playerid, TextdrawRegistro[9][playerid], text);
	PlayerTextDrawShow(playerid, TextdrawRegistro[9][playerid]);
	PlayerPlaySound(playerid,1085,0.0,0.0,0.0);
	SelectTextDraw(playerid, 0xFFFFFFAA);
	return SetTimerEx("QuebrarText", 8000, false, "i", playerid);
}

stock LimparChat(playerid, linhas)
{
	for(new a = 0; a <= linhas; a++) SCM(playerid, -1, "");
}

stock PlayerName(playerid)
{
    new Nick[MAX_PLAYER_NAME];
    GetPlayerName(playerid, Nick, sizeof(Nick));
    return Nick;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// NICK NA CABECA + /inviz
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
CMD:inviz(playerid, params[])
{
    if(!AdminOk(playerid)) return 1;
    Inviz[playerid] = !Inviz[playerid];
    AplicarInviz(playerid);
    if(Inviz[playerid]) SCM(playerid, -1, "{2E8B57}INVIZ:{FFFFFF} Ativado. Seu nick fica oculto para os players (admins continuam te vendo). Use /inviz para voltar.");
    else SCM(playerid, -1, "{2E8B57}INVIZ:{FFFFFF} Desativado. Voce voltou a aparecer para os players.");
    return 1;
}

stock CorNick(playerid)
{
    if(FamiliaID[playerid] >= 0 && FamiliaID[playerid] < MAX_FAMILIAS && FamiliaAtiva[FamiliaID[playerid]]) return FamiliaCor[FamiliaID[playerid]];
    if(Trabalhando[playerid] == 1) return 0x2E8B57FF;
    if(info[playerid][Org] == 1) return 0x00FF00FF;
    if(info[playerid][Org] == 2) return 0x9B30FFFF;
    if(info[playerid][Org] == 3) return 0x1E90FFFF;
    return 0xFFFFFFFF;
}

stock FamiliaCorTexto(playerid, destino[], tamanho)
{
    new cor = FamiliaCor[FamiliaID[playerid]];
    format(destino, tamanho, "{%02X%02X%02X}", (cor >>> 24) & 0xFF, (cor >>> 16) & 0xFF, (cor >>> 8) & 0xFF);
    return 1;
}

// cria (ou atualiza) o nick escrito em cima da cabeca do player
stock AtualizarNick(playerid)
{
    if(!IsPlayerConnected(playerid) || !VerificarLogin[playerid]) return 0;
    new txt[96], corTag[12];
    if(FamiliaID[playerid] >= 0 && FamiliaID[playerid] < MAX_FAMILIAS && FamiliaAtiva[FamiliaID[playerid]])
    {
        FamiliaCorTexto(playerid, corTag, sizeof(corTag));
        if(Trabalhando[playerid] == 1) format(txt, sizeof(txt), "%s[%s]{FFFFFF}\n[ADM] %s (%d)", corTag, FamiliaNome[FamiliaID[playerid]], PlayerName(playerid), playerid);
        else format(txt, sizeof(txt), "%s[%s]{FFFFFF}\n%s (%d)", corTag, FamiliaNome[FamiliaID[playerid]], PlayerName(playerid), playerid);
    }
    else if(Trabalhando[playerid] == 1) format(txt, sizeof(txt), "{FFFFFF}[ADM] %s (%d)", PlayerName(playerid), playerid);
    else format(txt, sizeof(txt), "{FFFFFF}%s (%d)", PlayerName(playerid), playerid);
    if(IsValidDynamic3DTextLabel(NickLabel[playerid]))
    {
        UpdateDynamic3DTextLabelText(NickLabel[playerid], 0xFFFFFFFF, txt);
        return 1;
    }
    NickLabel[playerid] = CreateDynamic3DTextLabel(txt, 0xFFFFFFFF, 0.0, 0.0, NICK_OFFSET_Z, NICK_DISTANCIA, playerid, INVALID_VEHICLE_ID, 1);
    // o proprio player nao ve o nick em cima da propria cabeca
    Streamer_ToggleItem(playerid, STREAMER_TYPE_3D_TEXT_LABEL, NickLabel[playerid], 0);
    return 1;
}

// esconde/mostra o nick de um admin (playerid) para todos os outros
stock AplicarInviz(playerid)
{
    if(!IsValidDynamic3DTextLabel(NickLabel[playerid])) return 0;
    new t;
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || i == playerid) continue;
        t = 1;
        if(Inviz[playerid] && info[i][Admin] < 1) t = 0;
        Streamer_ToggleItem(i, STREAMER_TYPE_3D_TEXT_LABEL, NickLabel[playerid], t);
        ShowPlayerNameTagForPlayer(i, playerid, (!Inviz[playerid] || info[i][Admin] >= 1));
        SetPlayerMarkerForPlayer(i, playerid, (Inviz[playerid] && info[i][Admin] < 1) ? 0xFFFFFF00 : CorNick(playerid));
        Streamer_Update(i);
    }
    return 1;
}

// quando um player entra / vira admin: ajusta o que ele enxerga dos admins invisiveis
stock AplicarInvizViewer(viewer)
{
    if(!IsPlayerConnected(viewer)) return 0;
    new t = 1;
    if(info[viewer][Admin] < 1) t = 0;
    for(new j = 0; j < MAX_PLAYERS; j++)
    {
        if(j == viewer || !IsPlayerConnected(j) || !Inviz[j]) continue;
        if(!IsValidDynamic3DTextLabel(NickLabel[j])) continue;
        Streamer_ToggleItem(viewer, STREAMER_TYPE_3D_TEXT_LABEL, NickLabel[j], t);
        ShowPlayerNameTagForPlayer(viewer, j, t);
        SetPlayerMarkerForPlayer(viewer, j, t ? CorNick(j) : 0xFFFFFF00);
    }
    Streamer_Update(viewer);
    return 1;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// MATERIAL (admin)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
CMD:setmaterial(playerid, params[])
{
    new id, qtd, str[144];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "dd", id, qtd)) return SCM(playerid, -1, "{FF0000}Use: /setmaterial [ID] [QUANTIDADE].");
    if(!AlvoOk(playerid, id)) return 1;
    if(qtd < 0) return SCM(playerid, -1, "SERVER: Quantidade invalida.");
    info[id][Material] = qtd;
    SalvarDados(id);
    format(str, sizeof(str), "SERVER: Voce setou {2E8B57}%d{FFFFFF} de material para {2E8B57}%s(%d){FFFFFF}.", qtd, PlayerName(id), id);
    SCM(playerid, -1, str);
    format(str, sizeof(str), "SERVER: O Administrador {2E8B57}%s(%d){FFFFFF} setou seu material para {2E8B57}%d{FFFFFF}.", PlayerName(playerid), playerid, qtd);
    SCM(id, -1, str);
    return 1;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// COFRE DAS ORGANIZACOES (Verde / Roxo)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// ADMIN: cria o cofre na posicao onde voce esta (1 por organizacao)
CMD:criarcofre(playerid, params[])
{
    new org, str[128];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", org) || org < 1 || org > 3) return SCM(playerid, -1, "{FF0000}Use: /criarcofre [1 = Verde | 2 = Roxo | 3 = Policia Federal].");
    if(CofAtivo[org]) RemoverPickupCofre(org);
    GetPlayerPos(playerid, CofX[org], CofY[org], CofZ[org]);
    CofAtivo[org] = true;
    CofAberto[org] = false;
    CriarPickupCofre(org);
    SalvarCofre(org);
    format(str, sizeof(str), "{2E8B57}COFRE:{FFFFFF} Cofre da organizacao %s criado aqui (X %.2f | Y %.2f | Z %.2f). Ele comeca FECHADO.", NomeOrg(org), CofX[org], CofY[org], CofZ[org]);
    SCM(playerid, -1, str);
    return 1;
}

CMD:apagarcofre(playerid, params[])
{
    new org;
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "d", org) || org < 1 || org > 3) return SCM(playerid, -1, "{FF0000}Use: /apagarcofre [1 = Verde | 2 = Roxo | 3 = Policia Federal].");
    if(!CofAtivo[org]) return SCM(playerid, -1, "SERVER: Essa organizacao nao tem cofre criado.");
    RemoverPickupCofre(org);
    CofAtivo[org] = false;
    CofAberto[org] = false;
    SalvarCofre(org);
    SCM(playerid, -1, "{2E8B57}COFRE:{FFFFFF} Cofre apagado. O dinheiro e o material guardados continuam salvos na organizacao.");
    return 1;
}

CMD:cofre(playerid, params[])
{
    new org = CofreChecar(playerid, false);
    if(!org) return 1;
    return AbrirMenuCofre(playerid, org);
}

CMD:abrircofre(playerid, params[])
{
    return CofreAbrirFechar(playerid, 1);
}

CMD:fecharcofre(playerid, params[])
{
    return CofreAbrirFechar(playerid, 0);
}

CMD:depmaterial(playerid, params[])
{
    new qtd;
    if(sscanf(params, "d", qtd)) return SCM(playerid, -1, "{FF0000}Use: /depmaterial [QUANTIDADE] (no cofre da organizacao).");
    return CofreDepositarMaterial(playerid, qtd);
}

CMD:fabricar(playerid, params[])
{
    new n;
    if(sscanf(params, "d", n)) return MenuFabricar(playerid);
    return CofreFabricar(playerid, n - 1);
}

stock CriarPickupCofre(org)
{
    new txt[96];
    CofPickup[org] = CreatePickup(MODELO_PICKUP_COFRE, 1, CofX[org], CofY[org], CofZ[org], -1);
    TextoCofre(org, txt, sizeof(txt));
    CofLabel[org] = Create3DTextLabel(txt, -1, CofX[org], CofY[org], CofZ[org] + 0.7, 15.0, 0, 0);
    return 1;
}

stock RemoverPickupCofre(org)
{
    DestroyPickup(CofPickup[org]);
    Delete3DTextLabel(CofLabel[org]);
    return 1;
}

stock TextoCofre(org, dest[], len)
{
    if(CofAberto[org]) format(dest, len, "%sCofre %s\n{00FF00}ABERTO\n{FFFFFF}Pise aqui para usar", CorOrgTxt(org), NomeOrg(org));
    else format(dest, len, "%sCofre %s\n{FF0000}FECHADO\n{FFFFFF}Pise aqui para usar", CorOrgTxt(org), NomeOrg(org));
    return 1;
}

stock AtualizarLabelCofre(org)
{
    new txt[96];
    TextoCofre(org, txt, sizeof(txt));
    Update3DTextLabelText(CofLabel[org], -1, txt);
    return 1;
}

stock SalvarCofre(org)
{
    new key[32];
    if(!DOF2_FileExists(ARQ_COFRE)) DOF2_CreateFile(ARQ_COFRE);
    format(key, sizeof(key), "C%d_Ativo", org);
    DOF2_SetInt(ARQ_COFRE, key, CofAtivo[org] ? 1 : 0);
    format(key, sizeof(key), "C%d_Aberto", org);
    DOF2_SetInt(ARQ_COFRE, key, CofAberto[org] ? 1 : 0);
    format(key, sizeof(key), "C%d_X", org);
    DOF2_SetFloat(ARQ_COFRE, key, CofX[org]);
    format(key, sizeof(key), "C%d_Y", org);
    DOF2_SetFloat(ARQ_COFRE, key, CofY[org]);
    format(key, sizeof(key), "C%d_Z", org);
    DOF2_SetFloat(ARQ_COFRE, key, CofZ[org]);
    DOF2_SaveFile();
    return 1;
}

stock CarregarCofres()
{
    new key[32];
    if(!DOF2_FileExists(ARQ_COFRE))
    {
        DOF2_CreateFile(ARQ_COFRE);
        DOF2_SaveFile();
        return 1;
    }
    for(new o = 1; o <= 3; o++)
    {
        format(key, sizeof(key), "C%d_Ativo", o);
        if(DOF2_GetInt(ARQ_COFRE, key) != 1) continue;
        format(key, sizeof(key), "C%d_X", o);
        CofX[o] = DOF2_GetFloat(ARQ_COFRE, key);
        format(key, sizeof(key), "C%d_Y", o);
        CofY[o] = DOF2_GetFloat(ARQ_COFRE, key);
        format(key, sizeof(key), "C%d_Z", o);
        CofZ[o] = DOF2_GetFloat(ARQ_COFRE, key);
        format(key, sizeof(key), "C%d_Aberto", o);
        CofAberto[o] = (DOF2_GetInt(ARQ_COFRE, key) == 1);
        CofAtivo[o] = true;
        CriarPickupCofre(o);
    }
    return 1;
}

// valida: logado, tem org, o cofre existe, esta perto dele e (opcional) ele esta aberto. Retorna a org ou 0
stock CofreChecar(playerid, bool:exigeAberto)
{
    if(!LogadoOk(playerid)) return 0;
    new org = info[playerid][Org];
    if(org < 1) { SCM(playerid, -1, "SERVER: Voce nao faz parte de nenhuma organizacao."); return 0; }
    if(!CofAtivo[org]) { SCM(playerid, -1, "{FF8080}COFRE:{FFFFFF} O cofre da sua organizacao ainda nao foi criado."); return 0; }
    if(!IsPlayerInRangeOfPoint(playerid, 3.0, CofX[org], CofY[org], CofZ[org])) { SCM(playerid, -1, "{FF8080}COFRE:{FFFFFF} Voce precisa estar no cofre da sua organizacao."); return 0; }
    if(exigeAberto && !CofAberto[org]) { SCM(playerid, -1, "{FF8080}COFRE:{FFFFFF} O cofre esta fechado. Somente o lider pode abrir."); return 0; }
    return org;
}

stock AbrirMenuCofre(playerid, o)
{
    if(!VerificarLogin[playerid]) return 1;
    if(GetTickCount() - CofTick[playerid] < 2000) return 1;
    CofTick[playerid] = GetTickCount();
    if(info[playerid][Org] != o) return SCM(playerid, -1, "{FF8080}COFRE:{FFFFFF} Esse cofre pertence a outra organizacao.");
    new str[256], titulo[64];
    if(CofAberto[o]) format(titulo, sizeof(titulo), "Cofre %s - ABERTO", NomeOrg(o));
    else format(titulo, sizeof(titulo), "Cofre %s - FECHADO", NomeOrg(o));
    strcat(str, "Ver saldo\nDepositar dinheiro\nDepositar material\nFabricar arma\nSacar dinheiro (lider)\nAbrir / Fechar cofre (lider)", sizeof(str));
    ShowPlayerDialog(playerid, D_COFRE, DIALOG_STYLE_LIST, titulo, str, "Selecionar", "Fechar");
    return 1;
}

// modo: 0 = fechar | 1 = abrir | 2 = alternar. So o lider (cargo 6) consegue
stock CofreAbrirFechar(playerid, modo)
{
    new org = CofreChecar(playerid, false), str[128];
    if(!org) return 1;
    if(info[playerid][Cargo] != CARGO_LIDER_COFRE) return SCM(playerid, -1, "{FF8080}COFRE:{FFFFFF} Apenas o lider da organizacao pode abrir e fechar o cofre.");
    if(modo == 1 && CofAberto[org]) return SCM(playerid, -1, "SERVER: O cofre ja esta aberto.");
    if(modo == 0 && !CofAberto[org]) return SCM(playerid, -1, "SERVER: O cofre ja esta fechado.");
    CofAberto[org] = !CofAberto[org];
    AtualizarLabelCofre(org);
    SalvarCofre(org);
    if(CofAberto[org]) format(str, sizeof(str), "{2E8B57}COFRE:{FFFFFF} %s(%d) ABRIU o cofre.", PlayerName(playerid), playerid);
    else format(str, sizeof(str), "{2E8B57}COFRE:{FFFFFF} %s(%d) FECHOU o cofre.", PlayerName(playerid), playerid);
    MensagemOrg(org, str);
    return 1;
}

stock CofreSaldo(playerid)
{
    new org = CofreChecar(playerid, false), arq[32], str[144];
    if(!org) return 1;
    OrgArq(org, arq, sizeof(arq));
    format(str, sizeof(str), "{2E8B57}COFRE:{FFFFFF} Dinheiro: {2E8B57}$%d{FFFFFF} | Material: {2E8B57}%d{FFFFFF} | Seu material: {2E8B57}%d", DOF2_GetInt(arq, "Cofre"), DOF2_GetInt(arq, "Material"), info[playerid][Material]);
    SCM(playerid, -1, str);
    return 1;
}

stock CofreDepositarDinheiro(playerid, valor)
{
    new org = CofreChecar(playerid, true), arq[32], str[128];
    if(!org) return 1;
    if(valor < 1) return SCM(playerid, -1, "{FF0000}SERVER: Valor invalido.");
    if(GetPlayerMoney(playerid) < valor) return SCM(playerid, -1, "SERVER: Voce nao tem esse dinheiro.");
    OrgArq(org, arq, sizeof(arq));
    GivePlayerMoney(playerid, -valor);
    DOF2_SetInt(arq, "Cofre", DOF2_GetInt(arq, "Cofre") + valor);
    DOF2_SaveFile();
    SalvarDados(playerid);
    format(str, sizeof(str), "{2E8B57}COFRE:{FFFFFF} %s(%d) depositou $%d. Saldo: $%d.", PlayerName(playerid), playerid, valor, DOF2_GetInt(arq, "Cofre"));
    MensagemOrg(org, str);
    return 1;
}

stock CofreSacar(playerid, valor)
{
    new org = CofreChecar(playerid, true), arq[32], str[128];
    if(!org) return 1;
    if(info[playerid][Cargo] < 5) return SCM(playerid, -1, "SERVER: Apenas lideres podem sacar do cofre.");
    if(valor < 1) return SCM(playerid, -1, "{FF0000}SERVER: Valor invalido.");
    OrgArq(org, arq, sizeof(arq));
    if(DOF2_GetInt(arq, "Cofre") < valor) return SCM(playerid, -1, "SERVER: O cofre nao tem esse valor.");
    DOF2_SetInt(arq, "Cofre", DOF2_GetInt(arq, "Cofre") - valor);
    DOF2_SaveFile();
    GivePlayerMoney(playerid, valor);
    SalvarDados(playerid);
    format(str, sizeof(str), "{2E8B57}COFRE:{FFFFFF} %s(%d) sacou $%d. Saldo: $%d.", PlayerName(playerid), playerid, valor, DOF2_GetInt(arq, "Cofre"));
    MensagemOrg(org, str);
    return 1;
}

stock CofreDepositarMaterial(playerid, qtd)
{
    new org = CofreChecar(playerid, true), arq[32], str[128];
    if(!org) return 1;
    if(qtd < 1) return SCM(playerid, -1, "{FF0000}SERVER: Quantidade invalida.");
    if(info[playerid][Material] < qtd) return SCM(playerid, -1, "SERVER: Voce nao tem todo esse material.");
    OrgArq(org, arq, sizeof(arq));
    info[playerid][Material] -= qtd;
    DOF2_SetInt(arq, "Material", DOF2_GetInt(arq, "Material") + qtd);
    DOF2_SaveFile();
    SalvarDados(playerid);
    format(str, sizeof(str), "{2E8B57}COFRE:{FFFFFF} %s(%d) depositou %d de material. Total no cofre: %d.", PlayerName(playerid), playerid, qtd, DOF2_GetInt(arq, "Material"));
    MensagemOrg(org, str);
    return 1;
}

stock MenuFabricar(playerid)
{
    new org, arq[32], str[900], linha[80], titulo[64];
    if(info[playerid][Org] == ORG_EB)
    {
        if(!LogadoOk(playerid) || !CargaPontoAtivo[3] || !IsPlayerInRangeOfPoint(playerid, 3.5, CargaX[3], CargaY[3], CargaZ[3])) return SCM(playerid, -1, "EB: Va ao armazenamento configurado com /criararmazenamento para fabricar.");
        org = ORG_EB;
    }
    else org = CofreChecar(playerid, true);
    if(!org) return 1;
    OrgArq(org, arq, sizeof(arq));
    for(new i = 0; i < MAX_ARMAS; i++)
    {
        format(linha, sizeof(linha), "%s - %d material - %d balas\n", ArmaNome[i], ArmaMat[i], ArmaBala[i]);
        strcat(str, linha, sizeof(str));
    }
    if(org == ORG_EB) format(titulo, sizeof(titulo), "Fabrica EB - Material armazenado: %d", DOF2_GetInt(arq, "Material"));
    else format(titulo, sizeof(titulo), "Fabrica de armas - Material no cofre: %d", DOF2_GetInt(arq, "Material"));
    ShowPlayerDialog(playerid, D_COFRE_ARMA, DIALOG_STYLE_LIST, titulo, str, "Fabricar", "Cancelar");
    return 1;
}

// i = posicao na lista de armas (0 a MAX_ARMAS-1). Gasta o material que esta no cofre
stock CofreFabricar(playerid, i)
{
    new org, arq[32], str[144];
    if(info[playerid][Org] == ORG_EB)
    {
        if(!LogadoOk(playerid) || !CargaPontoAtivo[3] || !IsPlayerInRangeOfPoint(playerid, 3.5, CargaX[3], CargaY[3], CargaZ[3])) return SCM(playerid, -1, "EB: Va ao armazenamento configurado com /criararmazenamento para fabricar.");
        org = ORG_EB;
    }
    else org = CofreChecar(playerid, true);
    if(!org) return 1;
    if(info[playerid][Cargo] < CARGO_MIN_FABRICAR) return SCM(playerid, -1, "SERVER: Seu cargo nao pode fabricar armas.");
    if(i < 0 || i >= MAX_ARMAS) return SCM(playerid, -1, "{FF0000}SERVER: Arma invalida. Use /fabricar para ver a lista.");
    OrgArq(org, arq, sizeof(arq));
    if(DOF2_GetInt(arq, "Material") < ArmaMat[i])
    {
        format(str, sizeof(str), "{FF8080}COFRE:{FFFFFF} Material insuficiente no cofre. Precisa de %d e tem %d.", ArmaMat[i], DOF2_GetInt(arq, "Material"));
        return SCM(playerid, -1, str);
    }
    DOF2_SetInt(arq, "Material", DOF2_GetInt(arq, "Material") - ArmaMat[i]);
    DOF2_SaveFile();
    GivePlayerWeapon(playerid, ArmaID[i], ArmaBala[i]);
    format(str, sizeof(str), "{2E8B57}COFRE:{FFFFFF} %s(%d) fabricou 1x %s. Material restante: %d.", PlayerName(playerid), playerid, ArmaNome[i], DOF2_GetInt(arq, "Material"));
    MensagemOrg(org, str);
    return 1;
}

stock SalvarCasa(i)
{
    new k[32];
    if(!DOF2_FileExists(ARQ_CASAS)) DOF2_CreateFile(ARQ_CASAS);
    format(k, sizeof(k), "C%d_Ativa", i); DOF2_SetInt(ARQ_CASAS, k, CasaAtiva[i] ? 1 : 0);
    format(k, sizeof(k), "C%d_Interior", i); DOF2_SetInt(ARQ_CASAS, k, CasaInterior[i]);
    format(k, sizeof(k), "C%d_Preco", i); DOF2_SetInt(ARQ_CASAS, k, CasaPreco[i]);
    format(k, sizeof(k), "C%d_Dono", i); DOF2_SetString(ARQ_CASAS, k, CasaDono[i]);
    DOF2_SaveFile();
    return 1;
}
stock CriarVisualCasa(i)
{
    if(IsValidDynamicPickup(CasaPick[i])) DestroyDynamicPickup(CasaPick[i]);
    CasaPick[i] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    if(CasaAtiva[i] && !strlen(CasaDono[i]) && CasaInterior[i] >= 0 && CasaInterior[i] < MAX_INT)
        CasaPick[i] = CreateDynamicPickup(1273, 1, IntEX[CasaInterior[i]], IntEY[CasaInterior[i]], IntEZ[CasaInterior[i]], 0, 0);
    return 1;
}
stock CarregarCasas()
{
    new k[32];
    LeilaoPick = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    if(!DOF2_FileExists(ARQ_CASAS)) { DOF2_CreateFile(ARQ_CASAS); DOF2_SaveFile(); return 1; }
    for(new i = 0; i < MAX_CASAS; i++)
    {
        format(k, sizeof(k), "C%d_Ativa", i);
        if(DOF2_GetInt(ARQ_CASAS, k) != 1) continue;
        format(k, sizeof(k), "C%d_Interior", i); CasaInterior[i] = DOF2_GetInt(ARQ_CASAS, k);
        format(k, sizeof(k), "C%d_Preco", i); CasaPreco[i] = DOF2_GetInt(ARQ_CASAS, k);
        format(k, sizeof(k), "C%d_Dono", i); format(CasaDono[i], MAX_PLAYER_NAME, "%s", DOF2_GetString(ARQ_CASAS, k));
        CasaAtiva[i] = true;
        CriarVisualCasa(i);
    }
    return 1;
}
stock AbrirCasasLeilao(playerid)
{
    new str[1400], linha[112], n;
    if(TipoInteriorAtual(playerid) != 11) return SCM(playerid, -1, "LEILAO: Entre na casa de leilao para ver as casas disponiveis.");
    for(new i = 0; i < MAX_CASAS; i++) CasaMenu[playerid][i] = -1;
    for(new i = 0; i < MAX_CASAS; i++)
    {
        if(!CasaAtiva[i] || strlen(CasaDono[i]) || n >= MAX_CASAS) continue;
        CasaMenu[playerid][n] = i;
        format(linha, sizeof(linha), "Casa #%d - %s - $%d\n", i, IntNome[CasaInterior[i]], CasaPreco[i]);
        strcat(str, linha, sizeof(str));
        n++;
    }
    if(!n) strcat(str, "Nenhuma casa disponivel no momento.", sizeof(str));
    ShowPlayerDialog(playerid, D_CASAS_LEILAO, DIALOG_STYLE_LIST, "Leilao de Casas - Distrito Roleplay", str, "Selecionar", "Fechar");
    return 1;
}
CMD:casasleilao(playerid, params[]) return AbrirCasasLeilao(playerid);
CMD:anunciarcasa(playerid, params[])
{
    new preco, i = -1, str[144], config = IntConfigEm[playerid];
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "d", preco) || preco < 1) return SCM(playerid, -1, "{FF0000}Use: /anunciarcasa [preco]");
    if(config < 0 || config >= MAX_INT || !IntAtivo[config] || (IntTipo[config] != 8 && IntTipo[config] != 9)) return SCM(playerid, -1, "LEILAO: Crie uma casa media ou mansao e configure a saida primeiro.");
    for(new k = 0; k < MAX_CASAS; k++) if(CasaAtiva[k] && CasaInterior[k] == config) { i = k; break; }
    if(i == -1) for(new k = 0; k < MAX_CASAS; k++) if(!CasaAtiva[k]) { i = k; break; }
    if(i == -1) return SCM(playerid, -1, "LEILAO: Limite de casas atingido.");
    CasaAtiva[i] = true; CasaInterior[i] = config; CasaPreco[i] = preco; format(CasaDono[i], MAX_PLAYER_NAME, "");
    SalvarCasa(i); CriarVisualCasa(i);
    format(str, sizeof(str), "LEILAO: Casa #%d anunciada por $%d. Ela ja aparece no interior do leilao.", i, preco);
    return SCM(playerid, -1, str);
}
CMD:comprarcasa(playerid, params[])
{
    new i, str[160];
    if(TipoInteriorAtual(playerid) != 11) return SCM(playerid, -1, "LEILAO: Entre no leilao para comprar uma casa.");
    if(sscanf(params, "d", i) || i < 0 || i >= MAX_CASAS || !CasaAtiva[i] || strlen(CasaDono[i])) return SCM(playerid, -1, "{FF0000}Use: /comprarcasa [ID da casa disponivel]");
    if(GetPlayerMoney(playerid) < CasaPreco[i]) return SCM(playerid, -1, "LEILAO: Voce nao tem dinheiro suficiente.");
    GivePlayerMoney(playerid, -CasaPreco[i]);
    format(CasaDono[i], MAX_PLAYER_NAME, "%s", PlayerName(playerid));
    SalvarCasa(i); CriarVisualCasa(i);
    format(str, sizeof(str), "LEILAO: Voce comprou a casa #%d por $%d. Proprietario: %s.", i, CasaPreco[i], CasaDono[i]);
    return SCM(playerid, -1, str);
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// INTERIORES (entrar e sair de verdade)
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// INTERIORES NOMEADOS DO MAPA RIO RISE.
// Cria a entrada na posicao atual, leva o administrador ao interior do mapa
// e deixa o ponto de saida ser definido pelo comando especifico.
stock CriarInteriorEspecial(playerid, tipo, const nome[], Float:dx, Float:dy, Float:dz, dint)
{
    new i = -1, str[180];
    new Float:spawnx = dx, Float:spawny = dy;
    if(!AdminCriacaoOk(playerid)) return 1;
    for(new k = 0; k < MAX_INT; k++) if(!IntAtivo[k]) { i = k; break; }
    if(i == -1) return SCM(playerid, -1, "SERVER: Limite de interiores atingido. Use /apagarint.");
    GetPlayerPos(playerid, IntEX[i], IntEY[i], IntEZ[i]);
    GetPlayerFacingAngle(playerid, IntER[i]);
    IntTipo[i] = tipo;
    format(IntNome[i], 32, "%s", nome);
    IntAtivo[i] = true;
    IntEntradaAtiva[i] = true; IntSaidaAtiva[i] = false;
    IntPronto[i] = false;
    IntConfigEm[playerid] = i;
    SalvarInt(i);
    CriarVisuaisInt(i);
    SetPlayerInterior(playerid, dint);
    SetPlayerVirtualWorld(playerid, VW_INT(i));
    // O Z do IPL e o ponto de origem dos objetos; a margem evita o ped nascer dentro do piso.
    // A origem dos objetos da prefeitura e da loja de armas fica encostada na parede.
    // O pequeno deslocamento coloca o jogador no lado livre da porta.
    if(dint == 5 || dint == 17) spawny += 2.5;
    SetPlayerPos(playerid, spawnx, spawny, dz + 1.5);
    SetPlayerFacingAngle(playerid, 0.0);
    SetCameraBehindPlayer(playerid);
    format(str, sizeof(str), "{2E8B57}%s:{FFFFFF} Entrada criada. Voce foi levado ao interior %d. Agora fique no ponto da saida e use o comando de saida correspondente.", nome, dint);
    SCM(playerid, -1, str);
    return 1;
}
stock DefinirSaidaEspecial(playerid, tipo, const nome[])
{
    new i = IntConfigEm[playerid], str[180];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(i < 0 || i >= MAX_INT || !IntAtivo[i] || IntTipo[i] != tipo) return SCM(playerid, -1, "SERVER: Primeiro use o comando de criacao correspondente.");
    GetPlayerPos(playerid, IntDX[i], IntDY[i], IntDZ[i]);
    GetPlayerFacingAngle(playerid, IntDR[i]);
    IntDInt[i] = GetPlayerInterior(playerid);
    IntPronto[i] = true; IntSaidaAtiva[i] = true;
    CriarVisuaisInt(i);
    if(tipo == 11)
    {
        if(IsValidDynamicPickup(LeilaoPick)) DestroyDynamicPickup(LeilaoPick);
        LeilaoPick = CreateDynamicPickup(1273, 1, IntDX[i], IntDY[i], IntDZ[i], VW_INT(i), IntDInt[i]);
    }
    SalvarInt(i);
    format(str, sizeof(str), "{2E8B57}%s:{FFFFFF} Saida salva neste ponto. O pickup externo ja esta ativo.", nome);
    SCM(playerid, -1, str);
    return 1;
}
stock CriarPickupCompra(playerid, tipo, const nome[])
{
    new i = IntConfigEm[playerid], str[160];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(i < 0 || i >= MAX_INT || !IntAtivo[i] || IntTipo[i] != tipo) return SCM(playerid, -1, "SERVER: Primeiro crie/configure a loja correspondente.");
    if(IsValidDynamicPickup(IntBuyPick[i])) DestroyDynamicPickup(IntBuyPick[i]);
    GetPlayerPos(playerid, IntBuyX[i], IntBuyY[i], IntBuyZ[i]);
    IntBuyInt[i] = GetPlayerInterior(playerid);
    IntBuyVW[i] = GetPlayerVirtualWorld(playerid);
    IntBuyAtivo[i] = true;
    CriarVisuaisInt(i);
    SalvarInt(i);
    format(str, sizeof(str), "{2E8B57}%s:{FFFFFF} Pickup de atendimento criado. Players podem pisar nele ou usar /comprar.", nome);
    SCM(playerid, -1, str);
    return 1;
}
CMD:criarpickup247(playerid, params[]) return CriarPickupCompra(playerid, 6, "24/7");
CMD:apagarpickup247(playerid, params[])
{
    #pragma unused params
    if(!AdminCriacaoOk(playerid)) return 1;
    for(new i = 0; i < MAX_INT; i++)
    {
        if(!IntAtivo[i] || IntTipo[i] != 6 || !IntBuyAtivo[i]) continue;
        if(GetPlayerInterior(playerid) != IntBuyInt[i] || GetPlayerVirtualWorld(playerid) != IntBuyVW[i]) continue;
        if(!IsPlayerInRangeOfPoint(playerid, 3.0, IntBuyX[i], IntBuyY[i], IntBuyZ[i])) continue;
        if(IsValidDynamicPickup(IntBuyPick[i])) DestroyDynamicPickup(IntBuyPick[i]);
        IntBuyPick[i] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
        IntBuyAtivo[i] = false;
        SalvarInt(i);
        return SCM(playerid, -1, "24/7: Pickup de compra apagado; o interior foi mantido.");
    }
    return SCM(playerid, -1, "24/7: Fique perto do pickup da loja que deseja apagar.");
}
CMD:criarpickuplanchonete(playerid, params[]) return CriarPickupCompra(playerid, TIPO_LANCHONETE, "Lanchonete");
CMD:criarpickupcomidas(playerid, params[]) return CriarPickupCompra(playerid, TIPO_LANCHONETE, "Lanchonete");
CMD:criarlojacomida(playerid, params[]) return CriarPickupCompra(playerid, TIPO_LANCHONETE, "Loja de Comida");
CMD:criarpickuproupa(playerid, params[]) return CriarPickupCompra(playerid, 5, "Loja de Roupa");
CMD:criarpickuparmas(playerid, params[]) return CriarPickupCompra(playerid, 7, "Loja de Armas");
stock ApagarInteriorPorTipo(playerid, tipo, const nome[])
{
    new i = -1, str[128];
    if(!AdminOk(playerid)) return 1;
    for(new k = 0; k < MAX_INT; k++) if(IntAtivo[k] && IntTipo[k] == tipo) { i = k; break; }
    if(i == -1) return SCM(playerid, -1, "SERVER: Esse interior ainda nao foi criado.");
    for(new p = 0; p < MAX_PLAYERS; p++)
    {
        if(IsPlayerConnected(p) && GetPlayerVirtualWorld(p) == VW_INT(i))
        {
            SetPlayerInterior(p, 0); SetPlayerVirtualWorld(p, 0); SetPlayerPos(p, IntEX[i], IntEY[i], IntEZ[i]);
        }
    }
    DestruirVisuaisInt(i);
    IntAtivo[i] = false; IntPronto[i] = false; IntBuyAtivo[i] = false;
    SalvarInt(i);
    if(IntConfigEm[playerid] == i) IntConfigEm[playerid] = -1;
    format(str, sizeof(str), "{2E8B57}%s:{FFFFFF} interior apagado.", nome);
    return SCM(playerid, -1, str);
}
CMD:apagarprefeitura(playerid, params[]) return ApagarInteriorPorTipo(playerid, 10, "Prefeitura");
CMD:apagarlojadearmas(playerid, params[]) return ApagarInteriorPorTipo(playerid, 7, "Loja de Armas");
CMD:apagarlojaderoupa(playerid, params[]) return ApagarInteriorPorTipo(playerid, 5, "Loja de Roupa");
stock ApagarLanchoneteProxima(playerid)
{
    new str[128];
    if(!AdminOk(playerid)) return 1;
    for(new i = 0; i < MAX_INT; i++)
    {
        if(!IntAtivo[i] || IntTipo[i] != TIPO_LANCHONETE) continue;
        if((GetPlayerInterior(playerid) == 0 && GetPlayerVirtualWorld(playerid) == 0 && IsPlayerInRangeOfPoint(playerid, 5.0, IntEX[i], IntEY[i], IntEZ[i])) ||
           (IntBuyAtivo[i] && GetPlayerInterior(playerid) == IntBuyInt[i] && GetPlayerVirtualWorld(playerid) == IntBuyVW[i] && IsPlayerInRangeOfPoint(playerid, 5.0, IntBuyX[i], IntBuyY[i], IntBuyZ[i])) ||
           (IntPronto[i] && GetPlayerInterior(playerid) == IntDInt[i] && GetPlayerVirtualWorld(playerid) == VW_INT(i) && IsPlayerInRangeOfPoint(playerid, 5.0, IntDX[i], IntDY[i], IntDZ[i])))
        {
            for(new p = 0; p < MAX_PLAYERS; p++) if(IsPlayerConnected(p) && GetPlayerVirtualWorld(p) == VW_INT(i))
            {
                SetPlayerInterior(p, 0); SetPlayerVirtualWorld(p, 0); SetPlayerPos(p, IntEX[i], IntEY[i], IntEZ[i]);
            }
            DestruirVisuaisInt(i);
            IntAtivo[i] = false; IntPronto[i] = false; IntBuyAtivo[i] = false;
            SalvarInt(i);
            if(IntConfigEm[playerid] == i) IntConfigEm[playerid] = -1;
            format(str, sizeof(str), "{2E8B57}Lanchonete:{FFFFFF} a lanchonete proxima foi apagada.");
            return SCM(playerid, -1, str);
        }
    }
    return SCM(playerid, -1, "Lanchonete: chegue perto da entrada, saida ou pickup da lanchonete que deseja apagar.");
}
CMD:apagarlanchonete(playerid, params[])
{
    #pragma unused params
    return ApagarLanchoneteProxima(playerid);
}
CMD:apagarbanco(playerid, params[]) return ApagarInteriorPorTipo(playerid, 3, "Banco");
CMD:apagareleilao(playerid, params[]) return ApagarInteriorPorTipo(playerid, 11, "Leilao");
// Interiores Rio Rise: coordenadas/IDs retirados de generic/interiors.IPL.
// Use o comando de criar na porta externa; o admin é teleportado para o interior.
CMD:criareconomica(playerid, params[]) return CriarInteriorEspecial(playerid, 12, "Concessionaria Economica", -1072.99927, -1601.48486, 2011.54395, 34);
CMD:criarconcessionariaeconomica(playerid, params[]) return cmd_criareconomica(playerid, "");
CMD:saidaeconomica(playerid, params[]) return DefinirSaidaEspecial(playerid, 12, "Concessionaria Economica");
CMD:sairconcessionariaeconomica(playerid, params[]) return cmd_saidaeconomica(playerid, "");
CMD:apagareconomica(playerid, params[]) return ApagarInteriorPorTipo(playerid, 12, "Concessionaria Economica");

CMD:criarmedia(playerid, params[]) return CriarInteriorEspecial(playerid, 13, "Concessionaria Media", -647.62274, -2129.16357, 1958.11450, 32);
CMD:criarconcessionariamedia(playerid, params[]) return cmd_criarmedia(playerid, "");
CMD:saidamedia(playerid, params[]) return DefinirSaidaEspecial(playerid, 13, "Concessionaria Media");
CMD:sairconcessionariamedia(playerid, params[]) return cmd_saidamedia(playerid, "");
CMD:apagarmedia(playerid, params[]) return ApagarInteriorPorTipo(playerid, 13, "Concessionaria Media");

CMD:criarelite(playerid, params[]) return CriarInteriorEspecial(playerid, 14, "Concessionaria Elite", 235.45157, -1821.31641, 2004.62207, 22);
CMD:criarconcessionariaelite(playerid, params[]) return cmd_criarelite(playerid, "");
CMD:saidaelite(playerid, params[]) return DefinirSaidaEspecial(playerid, 14, "Concessionaria Elite");
CMD:sairconcessionariaelite(playerid, params[]) return cmd_saidaelite(playerid, "");
CMD:apagarelite(playerid, params[]) return ApagarInteriorPorTipo(playerid, 14, "Concessionaria Elite");

CMD:criarmina(playerid, params[]) return CriarInteriorEspecial(playerid, 15, "Mina", 832.0, 13.0, 1011.0, 9);
CMD:saidamina(playerid, params[]) return DefinirSaidaEspecial(playerid, 15, "Mina");
CMD:sairmina(playerid, params[]) return cmd_saidamina(playerid, "");
CMD:apagarmine(playerid, params[]) return ApagarInteriorPorTipo(playerid, 15, "Mina");

CMD:criarlojaderoupa(playerid, params[])
{
    return CriarInteriorEspecial(playerid, 5, "Loja de Roupa", 285.0, 745.0, 1011.0, 13);
}
CMD:saidalojaderoupa(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 5, "Loja de Roupa");
}
CMD:criarlanchonete(playerid, params[])
{
    return CriarInteriorEspecial(playerid, TIPO_LANCHONETE, "Lanchonete", 1593.64258, -897.70996, 2066.13721, 20);
}
CMD:saidalanchonete(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 6, "Lanchonete");
}
CMD:criarhospital(playerid, params[])
{
    return CriarInteriorEspecial(playerid, 4, "Hospital", 23.0, 892.0, 1011.0, 1);
}
CMD:saidahospital(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 4, "Hospital");
}
CMD:criardelegacia(playerid, params[])
{
    return CriarInteriorEspecial(playerid, 2, "Delegacia", 1368.05725, -1120.30176, 1394.03882, 16);
}
CMD:saidadelegacia(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 2, "Delegacia");
}
CMD:criar247(playerid, params[])
{
    return CriarInteriorEspecial(playerid, 6, "24/7", 892.0, 23.0, 1011.0, 1);
}
CMD:criarloja247(playerid, params[])
{
    return cmd_criar247(playerid, "");
}
CMD:saida247(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 6, "24/7");
}
CMD:saidaloja247(playerid, params[])
{
    return cmd_saida247(playerid, "");
}
CMD:criarbanco(playerid, params[])
{
    return CriarInteriorEspecial(playerid, 3, "Banco", 12.0, 2001.0, 1011.0, 7);
}
CMD:saidabanco(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 3, "Banco");
}

CMD:criarlojadearmas(playerid, params[])
{
    return CriarInteriorEspecial(playerid, 7, "Loja de Armas", -1543.76184, -362.63379, 1834.89648, 17);
}
CMD:saidalojadearmas(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 7, "Loja de Armas");
}
CMD:criarcasamedia(playerid, params[])
{
    return CriarInteriorEspecial(playerid, 8, "Casa Media", -1114.71313, 872.95654, 2007.98962, 30);
}
CMD:saidacasamedia(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 8, "Casa Media");
}
CMD:criarmansao(playerid, params[])
{
    return CriarInteriorEspecial(playerid, 9, "Mansao", 90.0, 1068.0, 1011.0, 11);
}
CMD:saidamansao(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 9, "Mansao");
}
CMD:criarprefeitura(playerid, params[])
{
    return CriarInteriorEspecial(playerid, 10, "Prefeitura", 469.0, 829.0, 1011.0, 5);
}
CMD:saidaprefeitura(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 10, "Prefeitura");
}
CMD:criarleilao(playerid, params[])
{
    return CriarInteriorEspecial(playerid, 11, "Leilao de Casas", -1169.0, -1097.0, 1006.0, 14);
}
CMD:saidaleilao(playerid, params[])
{
    return DefinirSaidaEspecial(playerid, 11, "Leilao de Casas");
}
stock TipoIntNome(tipo, n[], tamanho)
{
    switch(tipo)
    {
        case 1: format(n, tamanho, "24/7");
        case 2: format(n, tamanho, "Delegacia");
        case 3: format(n, tamanho, "Banco");
        case 4: format(n, tamanho, "Hospital");
        case 5: format(n, tamanho, "Loja de Roupa");
        case 6: format(n, tamanho, "24/7");
        case TIPO_LANCHONETE: format(n, tamanho, "Lanchonete");
        case 7: format(n, tamanho, "Loja de Armas");
        case 8: format(n, tamanho, "Casa Media");
        case 9: format(n, tamanho, "Mansao");
        case 10: format(n, tamanho, "Prefeitura");
        case 11: format(n, tamanho, "Leilao de Casas");
        case 12: format(n, tamanho, "Concessionaria Economica");
        case 13: format(n, tamanho, "Concessionaria Media");
        case 14: format(n, tamanho, "Concessionaria Elite");
        case 15: format(n, tamanho, "Mina");
        default: format(n, tamanho, "Outro");
    }
    return 1;
}

// /criarint [1=24/7 | 2=Delegacia | 3=Banco | 4=Hospital | 5=Outro] [nome]
// Fique parado em frente a porta (olhando pra ela) e use o comando.
CMD:criarint(playerid, params[])
{
    new tipo, nome[32], i = -1, str[160];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", tipo) || tipo < 1 || tipo > 5) return SCM(playerid, -1, "{FF0000}Use: /criarint [1=24/7 | 2=Delegacia | 3=Banco | 4=Hospital | 5=Outro] [nome]");
    if(sscanf(params, "ds[32]", tipo, nome))
    {
        new tipo_nome[32];
        TipoIntNome(tipo, tipo_nome, sizeof(tipo_nome));
        format(nome, sizeof(nome), "%s", tipo_nome);
    }
    for(new k = 0; k < MAX_INT; k++) if(!IntAtivo[k]) { i = k; break; }
    if(i == -1) return SCM(playerid, -1, "SERVER: Limite de interiores atingido. Use /apagarint.");
    GetPlayerPos(playerid, IntEX[i], IntEY[i], IntEZ[i]);
    GetPlayerFacingAngle(playerid, IntER[i]);
    IntTipo[i] = tipo;
    format(IntNome[i], 32, "%s", nome);
    IntAtivo[i] = true;
    IntEntradaAtiva[i] = true; IntSaidaAtiva[i] = false;
    IntPronto[i] = false;
    if(tipo == 1) AplicarPresetInt(i, 0);
    else if(tipo == 2) AplicarPresetInt(i, 1);
    else CriarVisuaisInt(i);
    SalvarInt(i);
    if(IntPronto[i]) format(str, sizeof(str), "{2E8B57}INTERIOR:{FFFFFF} #%d (%s) criado com o interior padrao do GTA. Teste pisando na seta. Pra trocar o interior use /intpreset %d [1-%d].", i, nome, i, MAX_PRESET);
    else format(str, sizeof(str), "{2E8B57}INTERIOR:{FFFFFF} #%d (%s) criado. Agora va ate o interior, fique na porta de dentro olhando pra dentro e use /intdestino %d (ou /intpreset %d [1-%d]).", i, nome, i, i, MAX_PRESET);
    SCM(playerid, -1, str);
    return 1;
}

// /intdestino [id] - defina o interior: fique do lado de dentro, na porta, olhando pra dentro
CMD:intdestino(playerid, params[])
{
    new i, str[128];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", i) || i < 0 || i >= MAX_INT || !IntAtivo[i]) return SCM(playerid, -1, "{FF0000}Use: /intdestino [ID do interior]. Veja os IDs em /listarint.");
    GetPlayerPos(playerid, IntDX[i], IntDY[i], IntDZ[i]);
    GetPlayerFacingAngle(playerid, IntDR[i]);
    IntDInt[i] = GetPlayerInterior(playerid);
    IntPronto[i] = true; IntSaidaAtiva[i] = true;
    CriarVisuaisInt(i);
    SalvarInt(i);
    format(str, sizeof(str), "{2E8B57}INTERIOR:{FFFFFF} Destino do #%d (%s) salvo (interior %d). Pise na seta la fora pra testar.", i, IntNome[i], IntDInt[i]);
    SCM(playerid, -1, str);
    return 1;
}

// /intpreset [id] [n] - usa um interior padrao do GTA SA como destino
CMD:intpreset(playerid, params[])
{
    new i, p, str[128];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "dd", i, p) || i < 0 || i >= MAX_INT || !IntAtivo[i] || p < 1 || p > MAX_PRESET)
    {
        SCM(playerid, -1, "{FF0000}Use: /intpreset [ID do interior] [numero]");
        SCM(playerid, -1, "{FFFFFF}1 = 24/7 | 2 = Delegacia | 3 = Prefeitura | 4 = Burger Shot | 5 = Cluckin Bell | 6 = Pizza");
        return 1;
    }
    AplicarPresetInt(i, p - 1);
    SalvarInt(i);
    format(str, sizeof(str), "{2E8B57}INTERIOR:{FFFFFF} #%d agora usa o interior: %s.", i, PresetNome[p - 1]);
    SCM(playerid, -1, str);
    return 1;
}

CMD:apagarint(playerid, params[])
{
    new i;
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "d", i) || i < 0 || i >= MAX_INT || !IntAtivo[i]) return SCM(playerid, -1, "{FF0000}Use: /apagarint [ID do interior].");
    for(new p = 0; p < MAX_PLAYERS; p++)
    {
        if(IsPlayerConnected(p) && GetPlayerVirtualWorld(p) == VW_INT(i))
        {
            SetPlayerInterior(p, 0);
            SetPlayerVirtualWorld(p, 0);
            SetPlayerPos(p, IntEX[i], IntEY[i], IntEZ[i]);
        }
    }
    DestruirVisuaisInt(i);
    IntAtivo[i] = false;
    IntPronto[i] = false;
    SalvarInt(i);
    SCM(playerid, -1, "{2E8B57}INTERIOR:{FFFFFF} Interior apagado.");
    return 1;
}

CMD:listarint(playerid, params[])
{
    new str[1500], linha[96], n;
    if(!AdminOk(playerid)) return 1;
    for(new i = 0; i < MAX_INT; i++)
    {
        if(!IntAtivo[i]) continue;
        new tipo_nome[32];
        TipoIntNome(IntTipo[i], tipo_nome, sizeof(tipo_nome));
        if(IntPronto[i]) format(linha, sizeof(linha), "{FFFFFF}#%d - %s - %s\n", i, tipo_nome, IntNome[i]);
        else format(linha, sizeof(linha), "{FF8080}#%d - %s - %s (SEM DESTINO)\n", i, tipo_nome, IntNome[i]);
        strcat(str, linha, sizeof(str));
        n++;
    }
    if(!n) strcat(str, "{FFFFFF}Nenhum interior criado.", sizeof(str));
    ShowPlayerDialog(playerid, D_PAINEL, DIALOG_STYLE_MSGBOX, "Interiores", str, "Fechar", "");
    return 1;
}

CMD:irint(playerid, params[])
{
    new i;
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "d", i) || i < 0 || i >= MAX_INT || !IntAtivo[i]) return SCM(playerid, -1, "{FF0000}Use: /irint [ID do interior].");
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, IntEX[i], IntEY[i], IntEZ[i]);
    return 1;
}

// /irxyz [x] [y] [z] [interior] - util pra procurar interiores do GTA
CMD:irxyz(playerid, params[])
{
    new Float:x, Float:y, Float:z, interior;
    if(!AdminOk(playerid)) return 1;
    if(sscanf(params, "fffd", x, y, z, interior))
    {
        interior = 0;
        if(sscanf(params, "fff", x, y, z)) return SCM(playerid, -1, "{FF0000}Use: /irxyz [X] [Y] [Z] [INTERIOR].");
    }
    SetPlayerInterior(playerid, interior);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, x, y, z);
    return 1;
}

stock AplicarPresetInt(i, p)
{
    IntDX[i] = PresetX[p];
    IntDY[i] = PresetY[p];
    IntDZ[i] = PresetZ[p];
    IntDR[i] = 0.0;
    IntDInt[i] = PresetInt[p];
    IntPronto[i] = true; IntSaidaAtiva[i] = true;
    CriarVisuaisInt(i);
    return 1;
}

stock DestruirVisuaisInt(i)
{
    if(IsValidDynamicPickup(IntPickE[i])) DestroyDynamicPickup(IntPickE[i]);
    if(IsValidDynamicPickup(IntPickS[i])) DestroyDynamicPickup(IntPickS[i]);
    if(IsValidDynamic3DTextLabel(IntLblE[i])) DestroyDynamic3DTextLabel(IntLblE[i]);
    if(IsValidDynamic3DTextLabel(IntLblS[i])) DestroyDynamic3DTextLabel(IntLblS[i]);
    if(IsValidDynamicPickup(IntBuyPick[i])) DestroyDynamicPickup(IntBuyPick[i]);
    IntPickE[i] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    IntPickS[i] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    IntLblE[i] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    IntLblS[i] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    IntBuyPick[i] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    return 1;
}

stock CriarVisuaisInt(i)
{
    new txt[96];
    DestruirVisuaisInt(i);
    if(IntEntradaAtiva[i])
    {
        IntPickE[i] = CreateDynamicPickup(1318, 1, IntEX[i], IntEY[i], IntEZ[i], 0, 0);
        format(txt, sizeof(txt), "{2E8B57}%s\n{FFFFFF}Pise aqui para entrar", IntNome[i]);
        IntLblE[i] = CreateDynamic3DTextLabel(txt, -1, IntEX[i], IntEY[i], IntEZ[i] + 0.7, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0);
    }
    if(IntPronto[i] && IntSaidaAtiva[i])
    {
        IntPickS[i] = CreateDynamicPickup(1318, 1, IntDX[i], IntDY[i], IntDZ[i], VW_INT(i), IntDInt[i]);
        IntLblS[i] = CreateDynamic3DTextLabel("{FF8080}Saida\n{FFFFFF}Pise aqui para sair", -1, IntDX[i], IntDY[i], IntDZ[i] + 0.7, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, VW_INT(i), IntDInt[i]);
    }
    if(IntBuyAtivo[i])
    {
        IntBuyPick[i] = CreateDynamicPickup(1274, 1, IntBuyX[i], IntBuyY[i], IntBuyZ[i], IntBuyVW[i], IntBuyInt[i]);
    }
    return 1;
}

// o player aparece em cima da seta; ate ele se afastar a seta nao dispara (evita entrar e sair em loop)
stock BloquearInt(playerid, Float:x, Float:y, Float:z)
{
    IntBloq[playerid] = true;
    IntBX[playerid] = x;
    IntBY[playerid] = y;
    IntBZ[playerid] = z;
    return 1;
}

public VerBloqInt()
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IntBloq[i]) continue;
        if(!IsPlayerConnected(i) || !IsPlayerInRangeOfPoint(i, 2.0, IntBX[i], IntBY[i], IntBZ[i])) IntBloq[i] = false;
    }
    return 1;
}

stock EntrarInt(playerid, i)
{
    if(IntBloq[playerid]) return 1;
    if(GetTickCount() - IntTick[playerid] < 1500) return 1;
    IntTick[playerid] = GetTickCount();
    if(!IntPronto[i]) return SCM(playerid, -1, "{FF8080}INTERIOR:{FFFFFF} Esse interior ainda nao foi configurado.");
    if(IntTipo[i] == 8 || IntTipo[i] == 9)
    {
        for(new c = 0; c < MAX_CASAS; c++)
        {
            if(CasaAtiva[c] && CasaInterior[c] == i && strlen(CasaDono[c]) && strcmp(CasaDono[c], PlayerName(playerid), true) != 0 && info[playerid][Admin] < 1)
                return SCM(playerid, -1, "CASA: Esta casa pertence a outro jogador.");
        }
    }
    if(IsPlayerInAnyVehicle(playerid)) return SCM(playerid, -1, "{FF8080}INTERIOR:{FFFFFF} Saia do veiculo para entrar.");
    IntConfigEm[playerid] = i;
    SetPlayerInterior(playerid, IntDInt[i]);
    SetPlayerVirtualWorld(playerid, VW_INT(i));
    SetPlayerPos(playerid, IntDX[i], IntDY[i], IntDZ[i]);
    SetPlayerFacingAngle(playerid, IntDR[i]);
    SetCameraBehindPlayer(playerid);
    BloquearInt(playerid, IntDX[i], IntDY[i], IntDZ[i]);
    return 1;
}

stock SairInt(playerid, i)
{
    if(IntBloq[playerid]) return 1;
    if(GetTickCount() - IntTick[playerid] < 1500) return 1;
    IntTick[playerid] = GetTickCount();
    new Float:ang = IntER[i] + 180.0;
    if(ang >= 360.0) ang -= 360.0;
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, IntEX[i], IntEY[i], IntEZ[i]);
    SetPlayerFacingAngle(playerid, ang);
    IntConfigEm[playerid] = -1;
    SetCameraBehindPlayer(playerid);
    BloquearInt(playerid, IntEX[i], IntEY[i], IntEZ[i]);
    return 1;
}

stock SalvarInt(i)
{
    new k[32];
    if(!DOF2_FileExists(ARQ_INT)) DOF2_CreateFile(ARQ_INT);
    format(k, sizeof(k), "I%d_Ativo", i);  DOF2_SetInt(ARQ_INT, k, IntAtivo[i] ? 1 : 0);
    format(k, sizeof(k), "I%d_Pronto", i); DOF2_SetInt(ARQ_INT, k, IntPronto[i] ? 1 : 0);
    format(k, sizeof(k), "I%d_EntradaAtiva", i); DOF2_SetInt(ARQ_INT, k, IntEntradaAtiva[i] ? 1 : 0);
    format(k, sizeof(k), "I%d_SaidaAtiva", i); DOF2_SetInt(ARQ_INT, k, IntSaidaAtiva[i] ? 1 : 0);
    format(k, sizeof(k), "I%d_Tipo", i);   DOF2_SetInt(ARQ_INT, k, IntTipo[i]);
    format(k, sizeof(k), "I%d_Nome", i);   DOF2_SetString(ARQ_INT, k, IntNome[i]);
    format(k, sizeof(k), "I%d_EX", i);     DOF2_SetFloat(ARQ_INT, k, IntEX[i]);
    format(k, sizeof(k), "I%d_EY", i);     DOF2_SetFloat(ARQ_INT, k, IntEY[i]);
    format(k, sizeof(k), "I%d_EZ", i);     DOF2_SetFloat(ARQ_INT, k, IntEZ[i]);
    format(k, sizeof(k), "I%d_ER", i);     DOF2_SetFloat(ARQ_INT, k, IntER[i]);
    format(k, sizeof(k), "I%d_DX", i);     DOF2_SetFloat(ARQ_INT, k, IntDX[i]);
    format(k, sizeof(k), "I%d_DY", i);     DOF2_SetFloat(ARQ_INT, k, IntDY[i]);
    format(k, sizeof(k), "I%d_DZ", i);     DOF2_SetFloat(ARQ_INT, k, IntDZ[i]);
    format(k, sizeof(k), "I%d_DR", i);     DOF2_SetFloat(ARQ_INT, k, IntDR[i]);
    format(k, sizeof(k), "I%d_DInt", i);   DOF2_SetInt(ARQ_INT, k, IntDInt[i]);
    format(k, sizeof(k), "I%d_BuyAtivo", i); DOF2_SetInt(ARQ_INT, k, IntBuyAtivo[i] ? 1 : 0);
    format(k, sizeof(k), "I%d_BuyInt", i); DOF2_SetInt(ARQ_INT, k, IntBuyInt[i]);
    format(k, sizeof(k), "I%d_BuyVW", i); DOF2_SetInt(ARQ_INT, k, IntBuyVW[i]);
    format(k, sizeof(k), "I%d_BuyX", i); DOF2_SetFloat(ARQ_INT, k, IntBuyX[i]);
    format(k, sizeof(k), "I%d_BuyY", i); DOF2_SetFloat(ARQ_INT, k, IntBuyY[i]);
    format(k, sizeof(k), "I%d_BuyZ", i); DOF2_SetFloat(ARQ_INT, k, IntBuyZ[i]);
    DOF2_SaveFile();
    return 1;
}

stock CarregarInteriores()
{
    new k[32];
    if(!DOF2_FileExists(ARQ_INT))
    {
        DOF2_CreateFile(ARQ_INT);
        DOF2_SaveFile();
        return 1;
    }
    for(new i = 0; i < MAX_INT; i++)
    {
        format(k, sizeof(k), "I%d_Ativo", i);
        if(DOF2_GetInt(ARQ_INT, k) != 1) continue;
        format(k, sizeof(k), "I%d_Pronto", i); IntPronto[i] = (DOF2_GetInt(ARQ_INT, k) == 1);
        format(k, sizeof(k), "I%d_EntradaAtiva", i); IntEntradaAtiva[i] = DOF2_IsSet(ARQ_INT, k) ? (DOF2_GetInt(ARQ_INT, k) == 1) : true;
        format(k, sizeof(k), "I%d_SaidaAtiva", i); IntSaidaAtiva[i] = DOF2_IsSet(ARQ_INT, k) ? (DOF2_GetInt(ARQ_INT, k) == 1) : IntPronto[i];
        format(k, sizeof(k), "I%d_Tipo", i);   IntTipo[i] = DOF2_GetInt(ARQ_INT, k);
        format(k, sizeof(k), "I%d_Nome", i);   format(IntNome[i], 32, "%s", DOF2_GetString(ARQ_INT, k));
        format(k, sizeof(k), "I%d_EX", i);     IntEX[i] = DOF2_GetFloat(ARQ_INT, k);
        format(k, sizeof(k), "I%d_EY", i);     IntEY[i] = DOF2_GetFloat(ARQ_INT, k);
        format(k, sizeof(k), "I%d_EZ", i);     IntEZ[i] = DOF2_GetFloat(ARQ_INT, k);
        format(k, sizeof(k), "I%d_ER", i);     IntER[i] = DOF2_GetFloat(ARQ_INT, k);
        format(k, sizeof(k), "I%d_DX", i);     IntDX[i] = DOF2_GetFloat(ARQ_INT, k);
        format(k, sizeof(k), "I%d_DY", i);     IntDY[i] = DOF2_GetFloat(ARQ_INT, k);
        format(k, sizeof(k), "I%d_DZ", i);     IntDZ[i] = DOF2_GetFloat(ARQ_INT, k);
        format(k, sizeof(k), "I%d_DR", i);     IntDR[i] = DOF2_GetFloat(ARQ_INT, k);
        format(k, sizeof(k), "I%d_DInt", i);   IntDInt[i] = DOF2_GetInt(ARQ_INT, k);
        format(k, sizeof(k), "I%d_BuyAtivo", i); IntBuyAtivo[i] = (DOF2_GetInt(ARQ_INT, k) == 1);
        format(k, sizeof(k), "I%d_BuyInt", i); IntBuyInt[i] = DOF2_GetInt(ARQ_INT, k);
        format(k, sizeof(k), "I%d_BuyVW", i); IntBuyVW[i] = DOF2_GetInt(ARQ_INT, k);
        format(k, sizeof(k), "I%d_BuyX", i); IntBuyX[i] = DOF2_GetFloat(ARQ_INT, k);
        format(k, sizeof(k), "I%d_BuyY", i); IntBuyY[i] = DOF2_GetFloat(ARQ_INT, k);
        format(k, sizeof(k), "I%d_BuyZ", i); IntBuyZ[i] = DOF2_GetFloat(ARQ_INT, k);
        IntAtivo[i] = true;
        CriarVisuaisInt(i);
        if(IntPronto[i] && IntSaidaAtiva[i] && IntTipo[i] == 11)
        {
            if(IsValidDynamicPickup(LeilaoPick)) DestroyDynamicPickup(LeilaoPick);
            LeilaoPick = CreateDynamicPickup(1273, 1, IntDX[i], IntDY[i], IntDZ[i], VW_INT(i), IntDInt[i]);
        }
    }
    return 1;
}

public OnPlayerEditAttachedObject(playerid, response, index, modelid, boneid,
    Float:fOffsetX, Float:fOffsetY, Float:fOffsetZ,
    Float:fRotX, Float:fRotY, Float:fRotZ,
    Float:fScaleX, Float:fScaleY, Float:fScaleZ)
{
    if(index < 0 || index >= MAX_ACC_SLOTS || AccModeloEquipado[playerid][index] != modelid) return 1;
    new ai = IndiceAcc(modelid);
    if(ai < 0) return 1;
    if(!response)
    {
        AplicarAcc(playerid, index, modelid, AccOssoEquipado[playerid][index]);
        return 1;
    }
    if(fScaleX < 0.1 || fScaleX > 5.0 || fScaleY < 0.1 || fScaleY > 5.0 || fScaleZ < 0.1 || fScaleZ > 5.0)
    {
        SCM(playerid, -1, "ACESSORIOS: Escala invalida. Ajuste entre 0.1 e 5.0.");
        AplicarAcc(playerid, index, modelid, AccOssoEquipado[playerid][index]);
        return 1;
    }
    AccTransform[ai][0] = fOffsetX; AccTransform[ai][1] = fOffsetY; AccTransform[ai][2] = fOffsetZ;
    AccTransform[ai][3] = fRotX; AccTransform[ai][4] = fRotY; AccTransform[ai][5] = fRotZ;
    AccTransform[ai][6] = fScaleX; AccTransform[ai][7] = fScaleY; AccTransform[ai][8] = fScaleZ;
    AccOssos[ai] = boneid;
    SalvarOffsetsAcc(ai);
    for(new p = 0; p < MAX_PLAYERS; p++)
    {
        if(!IsPlayerConnected(p)) continue;
        for(new slot = 0; slot < MAX_ACC_SLOTS; slot++)
        {
            if(AccModeloEquipado[p][slot] != modelid) continue;
            AccOssoEquipado[p][slot] = boneid;
            AplicarAcc(p, slot, modelid, boneid);
        }
    }
    SCM(playerid, -1, "ACESSORIOS: Posicao salva para esse modelo em todo o servidor.");
    return 1;
}

//================ EDITOR DE MAPA + CARREGAMENTO DO EB ================
stock MapObjSalvar(slot)
{
    new k[32];
    if(!DOF2_FileExists(ARQ_MAPOBJ)) DOF2_CreateFile(ARQ_MAPOBJ);
    format(k, sizeof(k), "O%d_Ativo", slot); DOF2_SetInt(ARQ_MAPOBJ, k, MapObjAtivo[slot] ? 1 : 0);
    format(k, sizeof(k), "O%d_Porta", slot); DOF2_SetInt(ARQ_MAPOBJ, k, MapObjPorta[slot] ? 1 : 0);
    format(k, sizeof(k), "O%d_Aberta", slot); DOF2_SetInt(ARQ_MAPOBJ, k, MapObjPortaAberta[slot] ? 1 : 0);
    format(k, sizeof(k), "O%d_Modelo", slot); DOF2_SetInt(ARQ_MAPOBJ, k, MapObjModelo[slot]);
    format(k, sizeof(k), "O%d_Int", slot); DOF2_SetInt(ARQ_MAPOBJ, k, MapObjInterior[slot]);
    format(k, sizeof(k), "O%d_Mundo", slot); DOF2_SetInt(ARQ_MAPOBJ, k, MapObjMundo[slot]);
    format(k, sizeof(k), "O%d_X", slot); DOF2_SetFloat(ARQ_MAPOBJ, k, MapObjX[slot]);
    format(k, sizeof(k), "O%d_Y", slot); DOF2_SetFloat(ARQ_MAPOBJ, k, MapObjY[slot]);
    format(k, sizeof(k), "O%d_Z", slot); DOF2_SetFloat(ARQ_MAPOBJ, k, MapObjZ[slot]);
    format(k, sizeof(k), "O%d_RX", slot); DOF2_SetFloat(ARQ_MAPOBJ, k, MapObjRX[slot]);
    format(k, sizeof(k), "O%d_RY", slot); DOF2_SetFloat(ARQ_MAPOBJ, k, MapObjRY[slot]);
    format(k, sizeof(k), "O%d_RZ", slot); DOF2_SetFloat(ARQ_MAPOBJ, k, MapObjRZ[slot]);
    DOF2_SaveFile();
    return 1;
}
stock MapObjSalvarTodos()
{
    for(new i = 0; i < MAX_MAPOBJ; i++)
    {
        if(MapObjAtivo[i]) MapObjSalvar(i);
    }
    return 1;
}
stock MapObjSalvarEdicaoAtual(playerid)
{
    new slot = MapObjEditando[playerid];
    new Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz;
    if(slot < 0 || slot >= MAX_MAPOBJ || !MapObjAtivo[slot]) return 1;
    if(MapObjHandle[slot] == STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) return 1;
    GetDynamicObjectPos(MapObjHandle[slot], x, y, z);
    GetDynamicObjectRot(MapObjHandle[slot], rx, ry, rz);
    MapObjX[slot] = x; MapObjY[slot] = y; MapObjZ[slot] = z;
    MapObjRX[slot] = rx; MapObjRY[slot] = ry; MapObjRZ[slot] = rz;
    MapObjSalvar(slot);
    return 1;
}
stock MapObjSalvarPosicaoAtual(slot)
{
    new Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz;
    if(slot < 0 || slot >= MAX_MAPOBJ || !MapObjAtivo[slot]) return 0;
    if(MapObjHandle[slot] == STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) return 0;
    GetDynamicObjectPos(MapObjHandle[slot], x, y, z);
    GetDynamicObjectRot(MapObjHandle[slot], rx, ry, rz);
    MapObjX[slot] = x; MapObjY[slot] = y; MapObjZ[slot] = z;
    MapObjRX[slot] = rx; MapObjRY[slot] = ry; MapObjRZ[slot] = rz;
    MapObjSalvar(slot);
    return 1;
}
stock MapObjCriarStream(slot)
{
    if(MapObjHandle[slot] != STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) DestroyDynamicObject(MapObjHandle[slot]);
    MapObjHandle[slot] = CreateDynamicObject(MapObjModelo[slot], MapObjX[slot], MapObjY[slot], MapObjZ[slot], MapObjRX[slot], MapObjRY[slot], MapObjRZ[slot], MapObjMundo[slot], MapObjInterior[slot]);
    if(MapObjPorta[slot] && MapObjPortaAberta[slot])
    {
        new Float:ox = MapObjX[slot] + floatsin(-MapObjRZ[slot] - 90.0, degrees) * 3.5;
        new Float:oy = MapObjY[slot] + floatcos(-MapObjRZ[slot] - 90.0, degrees) * 3.5;
        MoveDynamicObject(MapObjHandle[slot], ox, oy, MapObjZ[slot], 2.0, MapObjRX[slot], MapObjRY[slot], MapObjRZ[slot]);
    }
    return 1;
}
stock MapObjApagar(slot)
{
    if(slot < 0 || slot >= MAX_MAPOBJ || !MapObjAtivo[slot]) return 0;
    if(MapObjHandle[slot] != STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) DestroyDynamicObject(MapObjHandle[slot]);
    MapObjHandle[slot] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
    MapObjAtivo[slot] = false;
    MapObjSalvar(slot);
    return 1;
}
stock MapObjCarregar()
{
    new k[32];
    if(!DOF2_FileExists(ARQ_MAPOBJ)) return 1;
    for(new i = 0; i < MAX_MAPOBJ; i++)
    {
        MapObjHandle[i] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
        format(k, sizeof(k), "O%d_Ativo", i); if(DOF2_GetInt(ARQ_MAPOBJ, k) != 1) continue;
        format(k, sizeof(k), "O%d_Porta", i); MapObjPorta[i] = DOF2_GetInt(ARQ_MAPOBJ, k) == 1;
        format(k, sizeof(k), "O%d_Aberta", i); MapObjPortaAberta[i] = DOF2_GetInt(ARQ_MAPOBJ, k) == 1;
        format(k, sizeof(k), "O%d_Modelo", i); MapObjModelo[i] = DOF2_GetInt(ARQ_MAPOBJ, k);
        format(k, sizeof(k), "O%d_Int", i); MapObjInterior[i] = DOF2_GetInt(ARQ_MAPOBJ, k);
        format(k, sizeof(k), "O%d_Mundo", i); MapObjMundo[i] = DOF2_GetInt(ARQ_MAPOBJ, k);
        format(k, sizeof(k), "O%d_X", i); MapObjX[i] = DOF2_GetFloat(ARQ_MAPOBJ, k);
        format(k, sizeof(k), "O%d_Y", i); MapObjY[i] = DOF2_GetFloat(ARQ_MAPOBJ, k);
        format(k, sizeof(k), "O%d_Z", i); MapObjZ[i] = DOF2_GetFloat(ARQ_MAPOBJ, k);
        format(k, sizeof(k), "O%d_RX", i); MapObjRX[i] = DOF2_GetFloat(ARQ_MAPOBJ, k);
        format(k, sizeof(k), "O%d_RY", i); MapObjRY[i] = DOF2_GetFloat(ARQ_MAPOBJ, k);
        format(k, sizeof(k), "O%d_RZ", i); MapObjRZ[i] = DOF2_GetFloat(ARQ_MAPOBJ, k);
        MapObjAtivo[i] = true; MapObjCriarStream(i);
    }
    return 1;
}
stock CargaSalvarConfig()
{
    new k[32];
    if(!DOF2_FileExists(ARQ_CARGA)) DOF2_CreateFile(ARQ_CARGA);
    for(new i = 0; i < 4; i++)
    {
        format(k, sizeof(k), "P%d_Ativo", i); DOF2_SetInt(ARQ_CARGA, k, CargaPontoAtivo[i] ? 1 : 0);
        format(k, sizeof(k), "P%d_X", i); DOF2_SetFloat(ARQ_CARGA, k, CargaX[i]);
        format(k, sizeof(k), "P%d_Y", i); DOF2_SetFloat(ARQ_CARGA, k, CargaY[i]);
        format(k, sizeof(k), "P%d_Z", i); DOF2_SetFloat(ARQ_CARGA, k, CargaZ[i]);
        format(k, sizeof(k), "P%d_R", i); DOF2_SetFloat(ARQ_CARGA, k, CargaR[i]);
    }
    DOF2_SetInt(ARQ_CARGA, "Reservado", CargaQuantidade);
    DOF2_SaveFile();
    return 1;
}
stock CargaApagarPontosStream()
{
    for(new i = 0; i < 4; i++)
    {
        if(CargaPickup[i] != STREAMER_TAG_PICKUP:INVALID_STREAMER_ID) DestroyDynamicPickup(CargaPickup[i]);
        if(CargaLabel[i] != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID) DestroyDynamic3DTextLabel(CargaLabel[i]);
        CargaPickup[i] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
        CargaLabel[i] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    }
    return 1;
}
stock CargaCriarPontosStream()
{
    new texto[112];
    CargaApagarPontosStream();
    for(new i = 0; i < 4; i++)
    {
        if(!CargaPontoAtivo[i]) continue;
        if(i == 0) format(texto, sizeof(texto), "{4169E1}EB - Iniciar carregamento\n{FFFFFF}Somente o lider inicia | Caminhao 601");
        else if(i == 1) format(texto, sizeof(texto), "{00C853}Porto - caixas para carregar\n{FFFFFF}Cada caixa: 1.000\nCaminhao: %d / 20.000\nChegue perto para coletar", CargaQuantidade);
        else if(i == 2) format(texto, sizeof(texto), "{00C853}Destino do carregamento\n{FFFFFF}A caixa e carregada automaticamente");
        else format(texto, sizeof(texto), "{FFD700}Estoque de fabricacao EB\n{FFFFFF}Material: %d / 400.000\nUse /fabricar para produzir armas", DOF2_GetInt("Org_EB.ini", "Material"));
        CargaPickup[i] = CreateDynamicPickup(1274, 1, CargaX[i], CargaY[i], CargaZ[i], CargaMundo[i], CargaInterior[i]);
        CargaLabel[i] = CreateDynamic3DTextLabel(texto, 0xFFFFFFFF, CargaX[i], CargaY[i], CargaZ[i] + 0.5, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, CargaMundo[i], CargaInterior[i]);
    }
    return 1;
}
stock CargaCarregarConfig()
{
    new k[32];
    if(DOF2_FileExists(ARQ_CARGA))
    {
        for(new i = 0; i < 4; i++)
        {
            format(k, sizeof(k), "P%d_Ativo", i); CargaPontoAtivo[i] = (DOF2_GetInt(ARQ_CARGA, k) == 1);
            format(k, sizeof(k), "P%d_X", i); CargaX[i] = DOF2_GetFloat(ARQ_CARGA, k);
            format(k, sizeof(k), "P%d_Y", i); CargaY[i] = DOF2_GetFloat(ARQ_CARGA, k);
            format(k, sizeof(k), "P%d_Z", i); CargaZ[i] = DOF2_GetFloat(ARQ_CARGA, k);
            format(k, sizeof(k), "P%d_R", i); CargaR[i] = DOF2_GetFloat(ARQ_CARGA, k);
            CargaInterior[i] = 0; CargaMundo[i] = 0;
        }
        CargaQuantidade = DOF2_GetInt(ARQ_CARGA, "Reservado");
        // Uma carga em andamento nao sobrevive ao reinicio; limpa o progresso da viagem.
        if(CargaQuantidade > 0)
        {
            CargaQuantidade = 0;
            CargaSalvarConfig();
        }
    }
    CargaCriarPontosStream();
    return 1;
}
stock CargaNotificar(msg[])
{
    MensagemOrg(ORG_EB, msg); MensagemOrg(1, msg); MensagemOrg(2, msg);
    return 1;
}
stock CargaDefinirRota(org, Float:x, Float:y, Float:z)
{
    for(new p = 0; p < MAX_PLAYERS; p++)
    {
        if(!IsPlayerConnected(p) || !VerificarLogin[p]) continue;
        if(info[p][Org] == org) SetPlayerCheckpoint(p, x, y, z, 7.0);
        else if((org == ORG_EB && (info[p][Org] == 1 || info[p][Org] == 2)) || (org == 1 && info[p][Org] == 2) || (org == 2 && info[p][Org] == 1)) DisablePlayerCheckpoint(p);
    }
    return 1;
}
stock CargaApagarCaixasCaminhao()
{
    for(new i = 0; i < 20; i++)
    {
        if(CargaCaixasCarregadas[i] != STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) DestroyDynamicObject(CargaCaixasCarregadas[i]);
        CargaCaixasCarregadas[i] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
    }
    return 1;
}
stock CargaPosTraseira(&Float:x, &Float:y, &Float:z)
{
    new Float:ang;
    GetVehiclePos(CargaTruck, x, y, z);
    GetVehicleZAngle(CargaTruck, ang);
    x += floatsin(ang, degrees) * 4.0;
    y -= floatcos(ang, degrees) * 4.0;
    return 1;
}
stock CargaAtualizarMarcador()
{
    if(CargaTruckLabel != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID && IsValidDynamic3DTextLabel(CargaTruckLabel)) DestroyDynamic3DTextLabel(CargaTruckLabel);
    if(CargaTruckRearLabel != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID && IsValidDynamic3DTextLabel(CargaTruckRearLabel)) DestroyDynamic3DTextLabel(CargaTruckRearLabel);
    CargaTruckLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    CargaTruckRearLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    if(CargaEtapa < 1 || CargaTruck == INVALID_VEHICLE_ID || !IsValidVehicle(CargaTruck)) return 1;
    if(CargaEtapa >= 2) CargaTruckLabel = CreateDynamic3DTextLabel("{FF3030}▼\nCAMINHAO COM CARGA", 0xFFFF0000, 0.0, 0.0, 3.2, 100.0, INVALID_PLAYER_ID, CargaTruck, 0);
    else CargaTruckLabel = CreateDynamic3DTextLabel("{3399FF}▼\nCAMINHAO DO EB", 0xFF3399FF, 0.0, 0.0, 3.2, 100.0, INVALID_PLAYER_ID, CargaTruck, 0);
    if(CargaEtapa == 1) CargaTruckRearLabel = CreateDynamic3DTextLabel("{FF3030}● PONTO DE ENTREGA", 0xFFFF0000, 0.0, -3.0, 0.9, 45.0, INVALID_PLAYER_ID, CargaTruck, 0);
    return 1;
}
stock CargaPegarCaixa(playerid)
{
    new Float:x, Float:y, Float:z;
    if(CargaEtapa != 1 || CargaCarregador != INVALID_PLAYER_ID || CargaQuantidade >= CARGA_CAPACIDADE) return 0;
    if(info[playerid][Org] != ORG_EB || IsPlayerInAnyVehicle(playerid) || !IsPlayerInRangeOfPoint(playerid, 2.5, CargaX[1], CargaY[1], CargaZ[1])) return 0;
    if(GetVehicleDistanceFromPoint(CargaTruck, CargaX[1], CargaY[1], CargaZ[1]) > 18.0) return 0;
    GetPlayerPos(playerid, x, y, z);
    CargaCaixa = CreateDynamicObject(1220, x, y, z - 0.5, 0.0, 0.0, 0.0, 0, 0);
    if(CargaCaixa == STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) return 0;
    AttachDynamicObjectToPlayer(CargaCaixa, playerid, 0.0, 0.45, 0.25, 0.0, 0.0, 0.0);
    CargaCarregador = playerid;
    ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.1, 1, 1, 1, 1, 0, 1);
    CargaCriarPontosStream();
    SetPlayerCheckpoint(playerid, x, y, z, 4.0);
    SCM(playerid, -1, "CARGA EB: Caixa de 1.000 materiais coletada automaticamente. Leve-a para a traseira vermelha do caminhão.");
    return 1;
}
stock CargaZerar(bool:destruirVeiculo = true, bool:reembolsar = true)
{
    #pragma unused reembolsar
    if(CargaCaixa != STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) DestroyDynamicObject(CargaCaixa);
    if(CargaCarregador != INVALID_PLAYER_ID && IsPlayerConnected(CargaCarregador)) ClearAnimations(CargaCarregador);
    if(CargaResponsavel != INVALID_PLAYER_ID && IsPlayerConnected(CargaResponsavel) && (CargaEtapa == 5 || CargaEtapa == 7)) ClearAnimations(CargaResponsavel);
    CargaCaixa = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
    if(CargaTruckLabel != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID && IsValidDynamic3DTextLabel(CargaTruckLabel)) DestroyDynamic3DTextLabel(CargaTruckLabel);
    if(CargaTruckRearLabel != STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID && IsValidDynamic3DTextLabel(CargaTruckRearLabel)) DestroyDynamic3DTextLabel(CargaTruckRearLabel);
    CargaTruckLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID; CargaTruckRearLabel = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    CargaApagarCaixasCaminhao();
    if(destruirVeiculo && CargaTruck != INVALID_VEHICLE_ID && IsValidVehicle(CargaTruck)) DestroyVehicle(CargaTruck);
    CargaTruck = INVALID_VEHICLE_ID; CargaResponsavel = INVALID_PLAYER_ID; CargaCarregador = INVALID_PLAYER_ID;
    CargaEtapa = 0; CargaOrgDestino = 0; CargaQuantidade = 0; CargaCaminhaoNoPorto = false; CargaSaiuDoPorto = false; CargaJaFoiAoPorto = false;
    CargaSalvarConfig(); CargaCriarPontosStream();
    for(new p = 0; p < MAX_PLAYERS; p++)
    {
        if(IsPlayerConnected(p)) { RemovePlayerMapIcon(p, CARGA_MAPICON); if(info[p][Org] == 1 || info[p][Org] == 2 || info[p][Org] == ORG_EB) DisablePlayerCheckpoint(p); }
    }
    return 1;
}
stock CargaIniciar(playerid)
{
    if(info[playerid][Org] != ORG_EB || info[playerid][Cargo] != 6) return SCM(playerid, -1, "CARGA EB: Somente o lider do EB pode iniciar o carregamento.");
    if(CargaEtapa) return SCM(playerid, -1, "CARGA EB: Ja existe um carregamento em andamento.");
    if(!CargaPontoAtivo[0] || !CargaPontoAtivo[1] || !CargaPontoAtivo[2] || !CargaPontoAtivo[3]) return SCM(playerid, -1, "CARGA EB: Configure base, porto (/criarcarregamento2), destino e estoque EB.");
    if(!IsPlayerInRangeOfPoint(playerid, 5.0, CargaX[0], CargaY[0], CargaZ[0])) return SCM(playerid, -1, "CARGA EB: Va ao pickup da base para iniciar.");
    if(IsPlayerInAnyVehicle(playerid)) return SCM(playerid, -1, "CARGA EB: Saia do veiculo para iniciar.");
    return ShowPlayerDialog(playerid, D_CARGA_CONF, DIALOG_STYLE_MSGBOX, "Confirmar carregamento", "Tem certeza que deseja iniciar o carregamento de materiais?\nO caminhao 601 ira ao porto; a equipe carregara 20 caixas de 1.000 materiais.", "Sim", "Nao");
}
stock CargaIniciarConfirmado(playerid)
{
    if(info[playerid][Org] != ORG_EB || info[playerid][Cargo] != 6 || CargaEtapa) return SCM(playerid, -1, "CARGA EB: Voce nao pode iniciar este carregamento.");
    if(!CargaPontoAtivo[0] || !CargaPontoAtivo[1] || !CargaPontoAtivo[2] || !CargaPontoAtivo[3] || !IsPlayerInRangeOfPoint(playerid, 5.0, CargaX[0], CargaY[0], CargaZ[0])) return SCM(playerid, -1, "CARGA EB: A configuracao mudou ou voce saiu da base; tente novamente.");
    if(IsPlayerInAnyVehicle(playerid)) return SCM(playerid, -1, "CARGA EB: Saia do veiculo para iniciar.");
    new vehicleid = CreateVehicle(601, CargaX[0] + 3.0, CargaY[0], CargaZ[0] + 0.3, CargaR[0], 1, 1, -1);
    if(vehicleid == INVALID_VEHICLE_ID) return SCM(playerid, -1, "CARGA EB: Nao foi possivel criar o caminhao. Tente novamente.");
    CargaTruck = vehicleid; CargaEtapa = 1; CargaResponsavel = playerid; CargaCarregador = INVALID_PLAYER_ID;
    CargaQuantidade = 0; CargaCaminhaoNoPorto = false; CargaSaiuDoPorto = false; CargaJaFoiAoPorto = false;
    CargaAtualizarMarcador();
    PutPlayerInVehicle(playerid, vehicleid, 0);
    SetPlayerCheckpoint(playerid, CargaX[1], CargaY[1], CargaZ[1], 7.0);
    MensagemOrg(ORG_EB, "{4169E1}EB: Carregamento iniciado. Caminhao 601 a caminho do porto; a equipe coleta caixas automaticamente e leva-as ao veiculo.");
    new aviso[180];
    format(aviso, sizeof(aviso), "{FF3030}ALERTA: O EB iniciou carregamento. Caminhao a caminho do porto; acompanhe a localizacao atual no mapa.");
    CargaNotificar(aviso);
    return SCM(playerid, -1, "CARGA EB: Dirija ao porto. Ao chegar ao pickup, a caixa sera coletada automaticamente.");
}
stock CargaTentarRoubar(playerid)
{
    if(CargaEtapa != 2 || !IsValidVehicle(CargaTruck)) return SCM(playerid, -1, "CARGA: Nao ha uma carga pronta para roubar.");
    if(info[playerid][Org] != 1 && info[playerid][Org] != 2) return SCM(playerid, -1, "CARGA: Somente membros do Verde ou Roxo podem tomar a carga.");
    if(!CofAtivo[info[playerid][Org]]) return SCM(playerid, -1, "CARGA: Sua faccao precisa ter um cofre criado com /criarcofre antes de roubar.");
    if(GetPlayerVehicleID(playerid) != CargaTruck)
    {
        if(IsPlayerInAnyVehicle(playerid)) return SCM(playerid, -1, "CARGA: Saia do veiculo e entre no caminhao da carga.");
        new Float:x, Float:y, Float:z; GetVehiclePos(CargaTruck, x, y, z);
        if(!IsPlayerInRangeOfPoint(playerid, 4.0, x, y, z)) return SCM(playerid, -1, "CARGA: Chegue perto e entre no caminhao para toma-lo.");
    }
    for(new p = 0; p < MAX_PLAYERS; p++) if(IsPlayerConnected(p) && p != playerid && GetPlayerVehicleID(p) == CargaTruck && GetPlayerState(p) == PLAYER_STATE_DRIVER) RemovePlayerFromVehicle(p);
    CargaEtapa = 3; CargaOrgDestino = info[playerid][Org]; CargaResponsavel = playerid;
    if(GetPlayerVehicleID(playerid) == CargaTruck && GetPlayerState(playerid) != PLAYER_STATE_DRIVER) RemovePlayerFromVehicle(playerid);
    if(GetPlayerVehicleID(playerid) != CargaTruck || GetPlayerState(playerid) != PLAYER_STATE_DRIVER) PutPlayerInVehicle(playerid, CargaTruck, 0);
    if(CofAtivo[CargaOrgDestino]) CargaDefinirRota(CargaOrgDestino, CofX[CargaOrgDestino], CofY[CargaOrgDestino], CofZ[CargaOrgDestino]);
    new msg[144]; format(msg, sizeof(msg), "{FF3030}ALERTA: %s tomou a carga do EB. A faccao %s deve levar o caminhao ao proprio cofre.", PlayerName(playerid), CargaOrgDestino == 1 ? "Verde" : "Roxo");
    CargaNotificar(msg);
    return SCM(playerid, -1, "CARGA: Caminhao tomado automaticamente. Leve-o ao cofre da sua faccao.");
}
stock CargaInteragir(playerid)
{
    if(CargaEtapa < 1 || CargaEtapa > 7) return SCM(playerid, -1, "CARGA: Nao ha carga ativa para interagir.");
    new Float:cx, Float:cy, Float:cz, org, arq[32], total, msg[180];
    if(CargaEtapa == 1)
    {
        if(CargaCarregador == playerid)
        {
            if(IsPlayerInAnyVehicle(playerid)) return SCM(playerid, -1, "CARGA EB: Saia do veiculo para descarregar a caixa no caminhao.");
            CargaPosTraseira(cx, cy, cz);
            if(!IsPlayerInRangeOfPoint(playerid, 3.5, cx, cy, cz)) return SCM(playerid, -1, "CARGA EB: Leve a caixa ate o checkpoint vermelho na traseira do caminhao.");
            new slot = CargaQuantidade / 1000;
            if(slot < 0 || slot >= 20) return SCM(playerid, -1, "CARGA EB: A carroceria ja atingiu o limite de caixas.");
            new Float:offsetX = (float(slot % 4) - 1.5) * 0.45;
            new Float:offsetY = -0.6 - float(slot / 4) * 0.55;
            CargaCaixasCarregadas[slot] = CreateDynamicObject(1220, cx, cy, cz + 1.0, 0.0, 0.0, 0.0, 0, 0);
            if(CargaCaixasCarregadas[slot] == STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) return SCM(playerid, -1, "CARGA EB: Nao foi possivel colocar a caixa no caminhao; voce ainda esta carregando-a.");
            AttachDynamicObjectToVehicle(CargaCaixasCarregadas[slot], CargaTruck, offsetX, offsetY, 0.8, 0.0, 0.0, 0.0);
            if(CargaCaixa != STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) DestroyDynamicObject(CargaCaixa);
            CargaCaixa = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID; CargaCarregador = INVALID_PLAYER_ID;
            ClearAnimations(playerid); DisablePlayerCheckpoint(playerid);
            CargaQuantidade += 1000;
            format(msg, sizeof(msg), "CARGA EB: Caixa descarregada. Total no caminhao: %d / 20.000.", CargaQuantidade);
            MensagemOrg(ORG_EB, msg); CargaSalvarConfig(); CargaCriarPontosStream();
            if(CargaQuantidade >= CARGA_CAPACIDADE)
            {
                CargaQuantidade = CARGA_CAPACIDADE; CargaEtapa = 2; CargaCaminhaoNoPorto = false;
                CargaAtualizarMarcador();
                CargaCaixa = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
                CargaDefinirRota(ORG_EB, CargaX[2], CargaY[2], CargaZ[2]);
                CargaNotificar("{FF3030}Carregamento feito, indo para a base. O caminhão do EB está completo com 20.000 materiais e disponível para roubo; localização marcada.");
                SCM(playerid, -1, "CARGA EB: 20.000 materiais carregados. Caminhao liberado para a rota; Verde e Roxo foram alertados.");
            }
            else SCM(playerid, -1, "CARGA EB: Leve outra caixa do porto. Sao 20 caixas de 1.000 para completar o caminhao.");
            return 1;
        }
        return CargaPegarCaixa(playerid);
    }
    if(CargaEtapa >= 4 && CargaCaixa == STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) return SCM(playerid, -1, "CARGA: A carga desta entrega nao esta ativa.");
    if(CargaEtapa >= 4) GetDynamicObjectPos(CargaCaixa, cx, cy, cz);
    // Caminhao totalmente carregado chega ao destino ou ao cofre apos roubo.
    if(CargaEtapa == 2 || CargaEtapa == 3)
    {
        if(CargaResponsavel != playerid || GetPlayerState(playerid) != PLAYER_STATE_DRIVER || GetPlayerVehicleID(playerid) != CargaTruck) return 1;
        if(CargaEtapa == 2 && !IsPlayerInRangeOfPoint(playerid, 8.0, CargaX[2], CargaY[2], CargaZ[2])) return 1;
        if(CargaEtapa == 3 && (!CofAtivo[CargaOrgDestino] || !IsPlayerInRangeOfPoint(playerid, 8.0, CofX[CargaOrgDestino], CofY[CargaOrgDestino], CofZ[CargaOrgDestino]))) return 1;
        CargaPosTraseira(cx, cy, cz);
        if(CargaEtapa == 2)
        {
            CargaApagarCaixasCaminhao();
            CargaCaixa = CreateDynamicObject(1220, cx, cy, cz + 0.25, 0.0, 0.0, 0.0, 0, 0);
            if(CargaCaixa == STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) return SCM(playerid, -1, "CARGA: Nao foi possivel soltar a caixa no destino.");
            CargaEtapa = 4; CargaResponsavel = INVALID_PLAYER_ID; CargaDefinirRota(ORG_EB, CargaX[3], CargaY[3], CargaZ[3]);
            CargaNotificar("{4169E1}EB: O caminhao chegou ao destino. A carga ficou no chao; levem-na a pe ao armazenamento.");
            return SCM(playerid, -1, "CARGA EB: Carga no chao. Saia do caminhao, aperte Y perto dela e leve-a ao armazenamento.");
        }
        CargaCaixa = CreateDynamicObject(1220, cx, cy, cz + 0.25, 0.0, 0.0, 0.0, 0, 0);
        if(CargaCaixa == STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) return SCM(playerid, -1, "CARGA: Nao foi possivel soltar a caixa no destino.");
        CargaEtapa = 6; CargaResponsavel = INVALID_PLAYER_ID;
        GetDynamicObjectPos(CargaCaixa, cx, cy, cz); CargaDefinirRota(CargaOrgDestino, cx, cy, cz);
        format(msg, sizeof(msg), "{FF3030}CARGA: O caminhao roubado chegou ao cofre %s. Sigam o checkpoint até a traseira, levem uma caixa ao cofre e repitam até esvaziar.", CargaOrgDestino == 1 ? "Verde" : "Roxo");
        CargaNotificar(msg); return SCM(playerid, -1, "CARGA: Desca do caminhão e siga o checkpoint na traseira para pegar automaticamente uma caixa.");
    }
    // Recolher a carga no destino e transportar a pe ao estoque ou cofre.
    if(CargaEtapa == 4 || CargaEtapa == 6)
    {
        org = CargaEtapa == 4 ? ORG_EB : CargaOrgDestino;
        if(info[playerid][Org] != org) return SCM(playerid, -1, "CARGA: Somente a organizacao destinataria pode recolher esta carga.");
        if(IsPlayerInAnyVehicle(playerid) || !IsPlayerInRangeOfPoint(playerid, 3.5, cx, cy, cz)) return SCM(playerid, -1, "CARGA: Saia do veiculo e chegue perto da carga.");
        DestroyDynamicObject(CargaCaixa); CargaCaixa = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
        if(CargaEtapa == 6)
        {
            new slot = CargaQuantidade / 1000 - 1;
            if(slot >= 0 && slot < 20 && CargaCaixasCarregadas[slot] != STREAMER_TAG_OBJECT:INVALID_STREAMER_ID)
            {
                DestroyDynamicObject(CargaCaixasCarregadas[slot]);
                CargaCaixasCarregadas[slot] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
            }
        }
        GetPlayerPos(playerid, cx, cy, cz);
        CargaCaixa = CreateDynamicObject(1220, cx, cy, cz, 0.0, 0.0, 0.0, 0, 0);
        if(CargaCaixa == STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) return SCM(playerid, -1, "CARGA: Nao foi possivel criar a caixa carregada.");
        AttachDynamicObjectToPlayer(CargaCaixa, playerid, 0.0, 0.45, 0.25, 0.0, 0.0, 0.0);
        ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.1, 1, 1, 1, 1, 0, 1);
        CargaResponsavel = playerid; if(CargaEtapa == 4) CargaEtapa = 5; else CargaEtapa = 7;
        if(CargaEtapa == 7) CargaDefinirRota(CargaOrgDestino, CofX[CargaOrgDestino], CofY[CargaOrgDestino], CofZ[CargaOrgDestino]);
        return SCM(playerid, -1, "CARGA: Carga recolhida. Siga o checkpoint até o cofre; a entrega será automática.");
    }
    if(CargaEtapa == 5 || CargaEtapa == 7)
    {
        if(CargaResponsavel != playerid || IsPlayerInAnyVehicle(playerid)) return SCM(playerid, -1, "CARGA: Quem recolheu a carga deve leva-la a pe.");
        if(CargaEtapa == 5)
        {
            if(!IsPlayerInRangeOfPoint(playerid, 3.5, CargaX[3], CargaY[3], CargaZ[3])) return SCM(playerid, -1, "CARGA EB: Leve a carga ao armazenamento e aperte Y.");
            format(arq, sizeof(arq), "Org_EB.ini"); total = DOF2_GetInt(arq, "Material") + CargaQuantidade;
            if(total > CARGA_LIMITE) total = CARGA_LIMITE;
            DOF2_SetInt(arq, "Material", total); DOF2_SaveFile(); ClearAnimations(playerid); DisablePlayerCheckpoint(playerid);
            format(msg, sizeof(msg), "{4169E1}EB: %s guardou %d materiais no armazenamento. Saldo: %d.", PlayerName(playerid), CargaQuantidade, total);
            CargaNotificar(msg); CargaZerar(true, false); return SCM(playerid, -1, "CARGA EB: Materiais guardados no estoque de fabricacao.");
        }
        org = CargaOrgDestino;
        if(!CofAtivo[org] || !IsPlayerInRangeOfPoint(playerid, 3.5, CofX[org], CofY[org], CofZ[org])) return SCM(playerid, -1, "CARGA: Leve a carga ate o cofre e aperte Y.");
        OrgArq(org, arq, sizeof(arq)); total = DOF2_GetInt(arq, "Material") + 1000;
        DOF2_SetInt(arq, "Material", total); DOF2_SaveFile(); ClearAnimations(playerid); DisablePlayerCheckpoint(playerid);
        if(CargaCaixa != STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) DestroyDynamicObject(CargaCaixa);
        CargaCaixa = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID; CargaQuantidade -= 1000;
        if(CargaQuantidade <= 0)
        {
            format(msg, sizeof(msg), "{FF3030}CARGA: %s guardou a última caixa. Os 20.000 materiais roubados foram entregues ao cofre %s.", PlayerName(playerid), org == 1 ? "Verde" : "Roxo");
            CargaNotificar(msg); CargaZerar(true, false); return SCM(playerid, -1, "CARGA: Última caixa entregue. Caminhão esvaziado.");
        }
        CargaResponsavel = INVALID_PLAYER_ID; CargaEtapa = 6;
        new Float:rx, Float:ry, Float:rz; CargaPosTraseira(rx, ry, rz);
        CargaCaixa = CreateDynamicObject(1220, rx, ry, rz + 0.25, 0.0, 0.0, 0.0, 0, 0);
        if(CargaCaixa == STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) return SCM(playerid, -1, "CARGA: Caixa guardada. Houve falha ao criar a próxima caixa; peça suporte administrativo.");
        GetDynamicObjectPos(CargaCaixa, rx, ry, rz); CargaDefinirRota(org, rx, ry, rz);
        format(msg, sizeof(msg), "{FF3030}CARGA: %s entregou 1.000 materiais no cofre %s. Restam %d; checkpoint de volta ao caminhão marcado.", PlayerName(playerid), org == 1 ? "Verde" : "Roxo", CargaQuantidade);
        CargaNotificar(msg); return SCM(playerid, -1, "CARGA: Caixa entregue. Siga o checkpoint de volta ao caminhão para pegar a próxima.");
    }
    return 1;
}

public MapCargaInit()
{
    for(new i = 0; i < MAX_MAPOBJ; i++) MapObjHandle[i] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
    for(new i = 0; i < 4; i++) { CargaPickup[i] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; CargaLabel[i] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID; }
    for(new i = 0; i < 20; i++) CargaCaixasCarregadas[i] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
    MapObjCarregar(); CargaCarregarConfig();
    return 1;
}
public CarregamentoTick()
{
    if(CargaEtapa == 0) return 1;
    if(CargaTruck == INVALID_VEHICLE_ID || !IsValidVehicle(CargaTruck)) { CargaZerar(false); return 1; }
    new Float:x, Float:y, Float:z;
    GetVehiclePos(CargaTruck, x, y, z);
    if(!CargaSaiuDoPorto && CargaJaFoiAoPorto && !CargaCaminhaoNoPorto && GetVehicleDistanceFromPoint(CargaTruck, CargaX[1], CargaY[1], CargaZ[1]) > 24.0)
    {
        CargaSaiuDoPorto = true; CargaNotificar("{FF3030}ALERTA: O caminhão do EB saiu do porto. Acompanhe sua posição atual no mapa.");
    }
    if(CargaEtapa == 1)
    {
        if(!CargaCaminhaoNoPorto && GetVehicleDistanceFromPoint(CargaTruck, CargaX[1], CargaY[1], CargaZ[1]) <= 18.0)
        {
            CargaCaminhaoNoPorto = true; CargaJaFoiAoPorto = true;
            MensagemOrg(ORG_EB, "{4169E1}EB: O caminhao chegou ao porto. Membros do EB: aproximem-se do pickup para coletar uma caixa automaticamente.");
        }
        else if(CargaCaminhaoNoPorto && GetVehicleDistanceFromPoint(CargaTruck, CargaX[1], CargaY[1], CargaZ[1]) > 24.0) CargaCaminhaoNoPorto = false;
        if(!CargaCaminhaoNoPorto && CargaResponsavel != INVALID_PLAYER_ID && IsPlayerConnected(CargaResponsavel) && GetPlayerState(CargaResponsavel) == PLAYER_STATE_DRIVER)
            SetPlayerCheckpoint(CargaResponsavel, CargaX[1], CargaY[1], CargaZ[1], 7.0);
        if(CargaCarregador != INVALID_PLAYER_ID && IsPlayerConnected(CargaCarregador))
        {
            new Float:rx, Float:ry, Float:rz; CargaPosTraseira(rx, ry, rz);
            SetPlayerCheckpoint(CargaCarregador, rx, ry, rz, 3.5);
            if(IsPlayerInRangeOfPoint(CargaCarregador, 3.5, rx, ry, rz)) CargaInteragir(CargaCarregador);
        }
        else if(CargaCaminhaoNoPorto && CargaCarregador == INVALID_PLAYER_ID)
        {
            for(new p = 0; p < MAX_PLAYERS; p++)
                if(IsPlayerConnected(p) && VerificarLogin[p] && info[p][Org] == ORG_EB && IsPlayerInRangeOfPoint(p, 2.5, CargaX[1], CargaY[1], CargaZ[1])) { CargaPegarCaixa(p); break; }
        }
        for(new p = 0; p < MAX_PLAYERS; p++)
        {
            if(IsPlayerConnected(p) && VerificarLogin[p] && (info[p][Org] == 1 || info[p][Org] == 2)) SetPlayerMapIcon(p, CARGA_MAPICON, x, y, z, 51, 0x3399FFFF, MAPICON_GLOBAL);
        }
        return 1;
    }
    for(new p = 0; p < MAX_PLAYERS; p++)
    {
        if(!IsPlayerConnected(p) || !VerificarLogin[p]) continue;
        if((info[p][Org] == 1 || info[p][Org] == 2) && CargaEtapa >= 1) SetPlayerMapIcon(p, CARGA_MAPICON, x, y, z, 51, CargaEtapa >= 2 ? 0xFF0000FF : 0x3399FFFF, MAPICON_GLOBAL);
        else RemovePlayerMapIcon(p, CARGA_MAPICON);
    }
    if(CargaEtapa == 6 && CargaCaixa != STREAMER_TAG_OBJECT:INVALID_STREAMER_ID)
    {
        new Float:bx, Float:by, Float:bz; GetDynamicObjectPos(CargaCaixa, bx, by, bz);
        for(new p = 0; p < MAX_PLAYERS; p++)
        {
            if(!IsPlayerConnected(p) || !VerificarLogin[p] || info[p][Org] != CargaOrgDestino) continue;
            SetPlayerCheckpoint(p, bx, by, bz, 3.5);
            if(!IsPlayerInAnyVehicle(p) && IsPlayerInRangeOfPoint(p, 2.5, bx, by, bz)) { CargaInteragir(p); break; }
        }
        return 1;
    }
    if(CargaEtapa == 7 && CargaResponsavel != INVALID_PLAYER_ID && IsPlayerConnected(CargaResponsavel))
    {
        new p = CargaResponsavel;
        SetPlayerCheckpoint(p, CofX[CargaOrgDestino], CofY[CargaOrgDestino], CofZ[CargaOrgDestino], 4.0);
        if(!IsPlayerInAnyVehicle(p) && IsPlayerInRangeOfPoint(p, 3.5, CofX[CargaOrgDestino], CofY[CargaOrgDestino], CofZ[CargaOrgDestino])) CargaInteragir(p);
        return 1;
    }
    if(CargaResponsavel == INVALID_PLAYER_ID || !IsPlayerConnected(CargaResponsavel)) return 1;
    if(GetPlayerState(CargaResponsavel) != PLAYER_STATE_DRIVER || GetPlayerVehicleID(CargaResponsavel) != CargaTruck) return 1;
    if(CargaEtapa == 2 && IsPlayerInRangeOfPoint(CargaResponsavel, 8.0, CargaX[2], CargaY[2], CargaZ[2])) CargaInteragir(CargaResponsavel);
    else if(CargaEtapa == 3 && CargaOrgDestino >= 1 && CargaOrgDestino <= 2 && CofAtivo[CargaOrgDestino] && IsPlayerInRangeOfPoint(CargaResponsavel, 8.0, CofX[CargaOrgDestino], CofY[CargaOrgDestino], CofZ[CargaOrgDestino])) CargaInteragir(CargaResponsavel);
    return 1;
}
CMD:criararmazenamento(playerid, params[])
{
    #pragma unused params
    new Float:x, Float:y, Float:z;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(CargaEtapa) return SCM(playerid, -1, "CARGA: Nao altere o armazenamento com carga ativa.");
    if(GetPlayerInterior(playerid) != 0 || GetPlayerVirtualWorld(playerid) != 0) return SCM(playerid, -1, "CARGA: Configure o armazenamento no mundo externo (interior/mundo 0).");
    GetPlayerPos(playerid, x, y, z);
    CargaPontoAtivo[3] = true; CargaX[3] = x; CargaY[3] = y; CargaZ[3] = z; CargaR[3] = 0.0; CargaInterior[3] = 0; CargaMundo[3] = 0;
    CargaSalvarConfig(); CargaCriarPontosStream();
    return SCM(playerid, -1, "CARGA: Armazenamento do EB criado aqui. O material entregue fica disponivel para /fabricar.");
}
CMD:iniciarcarregamento(playerid, params[])
{
    #pragma unused params
    return CargaIniciar(playerid);
}
CMD:mapcriar(playerid, params[])
{
    new modelo, slot = -1; new Float:x, Float:y, Float:z, Float:r;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", modelo) || modelo < 1 || modelo > 20000) return SCM(playerid, -1, "Uso: /mapcriar [ID do objeto GTA 1-20000]. Cria e abre o editor para mover/girar.");
    for(new i = 0; i < MAX_MAPOBJ; i++) if(!MapObjAtivo[i]) { slot = i; break; }
    if(slot < 0) return SCM(playerid, -1, "MAPA: Limite de 200 objetos persistentes atingido.");
    GetPlayerPos(playerid, x, y, z); GetPlayerFacingAngle(playerid, r);
    x += floatsin(-r, degrees) * 2.0; y += floatcos(-r, degrees) * 2.0;
    MapObjAtivo[slot] = true; MapObjPorta[slot] = false; MapObjPortaAberta[slot] = false; MapObjModelo[slot] = modelo; MapObjInterior[slot] = GetPlayerInterior(playerid); MapObjMundo[slot] = GetPlayerVirtualWorld(playerid);
    MapObjX[slot] = x; MapObjY[slot] = y; MapObjZ[slot] = z; MapObjRX[slot] = 0.0; MapObjRY[slot] = 0.0; MapObjRZ[slot] = r;
    MapObjCriarStream(slot); MapObjSalvar(slot); MapObjEditando[playerid] = slot; EditDynamicObject(playerid, MapObjHandle[slot]);
    new msg[120]; format(msg, sizeof(msg), "MAPA: Objeto criado no ID %d. Edite posicao/rotacao e confirme para salvar; interior %d, mundo %d.", slot + 1, MapObjInterior[slot], MapObjMundo[slot]);
    return SCM(playerid, -1, msg);
}
CMD:portacriar(playerid, params[])
{
    new modelo, slot = -1; new Float:x, Float:y, Float:z, Float:r;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", modelo) || modelo < 1 || modelo > 20000) return SCM(playerid, -1, "Uso: /portacriar [ID do objeto]. A porta sera colocada a sua frente para edicao.");
    for(new i = 0; i < MAX_MAPOBJ; i++) if(!MapObjAtivo[i]) { slot = i; break; }
    if(slot < 0) return SCM(playerid, -1, "MAPA: Limite de objetos persistentes atingido.");
    GetPlayerPos(playerid, x, y, z); GetPlayerFacingAngle(playerid, r);
    x += floatsin(-r, degrees) * 2.0; y += floatcos(-r, degrees) * 2.0;
    MapObjAtivo[slot] = true; MapObjPorta[slot] = true; MapObjPortaAberta[slot] = false;
    MapObjModelo[slot] = modelo; MapObjInterior[slot] = GetPlayerInterior(playerid); MapObjMundo[slot] = GetPlayerVirtualWorld(playerid);
    MapObjX[slot] = x; MapObjY[slot] = y; MapObjZ[slot] = z; MapObjRX[slot] = 0.0; MapObjRY[slot] = 0.0; MapObjRZ[slot] = r;
    MapObjCriarStream(slot); MapObjSalvar(slot); MapObjEditando[playerid] = slot; EditDynamicObject(playerid, MapObjHandle[slot]);
    new msg[128]; format(msg, sizeof(msg), "PORTA: ID %d criada. Edite a posicao; use /porta perto dela para abrir/fechar.", slot + 1);
    return SCM(playerid, -1, msg);
}
CMD:porta(playerid, params[])
{
    #pragma unused params
    new Float:dist, Float:menor = 9999.0; new slot = -1;
    for(new i = 0; i < MAX_MAPOBJ; i++)
    {
        if(!MapObjAtivo[i] || !MapObjPorta[i]) continue;
        if(GetPlayerInterior(playerid) != MapObjInterior[i] || GetPlayerVirtualWorld(playerid) != MapObjMundo[i]) continue;
        dist = GetPlayerDistanceFromPoint(playerid, MapObjX[i], MapObjY[i], MapObjZ[i]);
        if(dist <= 4.0 && dist < menor) { menor = dist; slot = i; }
    }
    if(slot == -1) return SCM(playerid, -1, "PORTA: Chegue a ate 4 metros de uma porta para abrir ou fechar.");
    MapObjPortaAberta[slot] = !MapObjPortaAberta[slot];
    if(MapObjPortaAberta[slot])
    {
        new Float:ox = MapObjX[slot] + floatsin(-MapObjRZ[slot] - 90.0, degrees) * 3.5;
        new Float:oy = MapObjY[slot] + floatcos(-MapObjRZ[slot] - 90.0, degrees) * 3.5;
        MoveDynamicObject(MapObjHandle[slot], ox, oy, MapObjZ[slot], 2.0, MapObjRX[slot], MapObjRY[slot], MapObjRZ[slot]);
        MapObjSalvar(slot); return SCM(playerid, -1, "PORTA: Abrindo.");
    }
    MoveDynamicObject(MapObjHandle[slot], MapObjX[slot], MapObjY[slot], MapObjZ[slot], 2.0, MapObjRX[slot], MapObjRY[slot], MapObjRZ[slot]);
    MapObjSalvar(slot); return SCM(playerid, -1, "PORTA: Fechando.");
}
CMD:portaapagar(playerid, params[])
{
    #pragma unused params
    if(!AdminCriacaoOk(playerid)) return 1;
    new slot = -1; new Float:dist, Float:menor = 9999.0;
    for(new i = 0; i < MAX_MAPOBJ; i++)
    {
        if(!MapObjAtivo[i] || !MapObjPorta[i]) continue;
        if(GetPlayerInterior(playerid) != MapObjInterior[i] || GetPlayerVirtualWorld(playerid) != MapObjMundo[i]) continue;
        new Float:dx, Float:dy, Float:dz;
        if(MapObjHandle[i] == STREAMER_TAG_OBJECT:INVALID_STREAMER_ID) continue;
        GetDynamicObjectPos(MapObjHandle[i], dx, dy, dz);
        dist = GetPlayerDistanceFromPoint(playerid, dx, dy, dz);
        if(dist <= 7.0 && dist < menor) { menor = dist; slot = i; }
    }
    if(slot == -1) return SCM(playerid, -1, "PORTA: Nenhuma porta proxima para apagar (limite 7 metros).");
    MapObjApagar(slot);
    return SCM(playerid, -1, "PORTA: Porta mais proxima apagada e remocao salva.");
}
CMD:mapeditar(playerid, params[])
{
    new id;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", id) || id < 1 || id > MAX_MAPOBJ || !MapObjAtivo[id - 1]) return SCM(playerid, -1, "Uso: /mapeditar [ID existente]. Veja /maplistar.");
    MapObjEditando[playerid] = id - 1; EditDynamicObject(playerid, MapObjHandle[id - 1]); return 1;
}
CMD:mapapagar(playerid, params[])
{
    new id;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", id) || id < 1 || id > MAX_MAPOBJ || !MapObjApagar(id - 1)) return SCM(playerid, -1, "Uso: /mapapagar [ID existente]. Veja /maplistar.");
    return SCM(playerid, -1, "MAPA: Objeto removido e alteracao salva.");
}
CMD:maplistar(playerid, params[])
{
    #pragma unused params
    new texto[1800], linha[112], qtd;
    if(!AdminCriacaoOk(playerid)) return 1;
    for(new i = 0; i < MAX_MAPOBJ; i++) if(MapObjAtivo[i])
    {
        format(linha, sizeof(linha), "ID %d | modelo %d | int %d | mundo %d | %.1f, %.1f, %.1f\n", i + 1, MapObjModelo[i], MapObjInterior[i], MapObjMundo[i], MapObjX[i], MapObjY[i], MapObjZ[i]);
        if(strlen(texto) + strlen(linha) < sizeof(texto)) strcat(texto, linha, sizeof(texto));
        qtd++;
    }
    if(!qtd) format(texto, sizeof(texto), "Nenhum objeto de mapa cadastrado.");
    return ShowPlayerDialog(playerid, D_PAINEL, DIALOG_STYLE_MSGBOX, "Editor de mapa", texto, "Fechar", "");
}
CMD:mapsalvar(playerid, params[])
{
    new id, slot;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", id) || id < 1 || id > MAX_MAPOBJ || !MapObjAtivo[id - 1])
        return SCM(playerid, -1, "Uso: /mapsalvar [ID]. Veja os IDs em /maplistar.");
    slot = id - 1;
    if(!MapObjSalvarPosicaoAtual(slot)) return SCM(playerid, -1, "MAPA: Nao foi possivel ler a posicao atual desse objeto.");
    new msg[144];
    format(msg, sizeof(msg), "MAPA: Posicao atual do objeto ID %d salva em MapaObjetos.ini (%.2f, %.2f, %.2f).", id, MapObjX[slot], MapObjY[slot], MapObjZ[slot]);
    return SCM(playerid, -1, msg);
}
CMD:salvarpos(playerid, params[])
{
    new id, slot = -1, Float:dist, Float:menor = 999999.0;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", id))
    {
        for(new i = 0; i < MAX_MAPOBJ; i++)
        {
            if(!MapObjAtivo[i] || GetPlayerInterior(playerid) != MapObjInterior[i] || GetPlayerVirtualWorld(playerid) != MapObjMundo[i]) continue;
            dist = GetPlayerDistanceFromPoint(playerid, MapObjX[i], MapObjY[i], MapObjZ[i]);
            if(dist <= 8.0 && dist < menor) { menor = dist; slot = i; }
        }
        if(slot < 0) return SCM(playerid, -1, "MAPA: Nenhum objeto encontrado a ate 8 metros. Use /salvarpos [ID].");
    }
    else
    {
        if(id < 1 || id > MAX_MAPOBJ || !MapObjAtivo[id - 1]) return SCM(playerid, -1, "MAPA: ID de objeto invalido. Use /maplistar.");
        slot = id - 1;
    }
    if(!MapObjSalvarPosicaoAtual(slot)) return SCM(playerid, -1, "MAPA: Nao foi possivel ler a posicao atual desse objeto.");
    new msg[144];
    format(msg, sizeof(msg), "MAPA: Posicao atual salva no objeto ID %d. Relogue para confirmar a persistencia.", slot + 1);
    return SCM(playerid, -1, msg);
}
CMD:mapsalvartodos(playerid, params[])
{
    #pragma unused params
    new qtd;
    if(!AdminCriacaoOk(playerid)) return 1;
    for(new i = 0; i < MAX_MAPOBJ; i++) if(MapObjAtivo[i] && MapObjSalvarPosicaoAtual(i)) qtd++;
    new msg[96]; format(msg, sizeof(msg), "MAPA: Posicao atual salva de %d objeto(s).", qtd);
    return SCM(playerid, -1, msg);
}
CMD:map(playerid, params[])
{
    new acao[16], valor, arg[24];
    if(sscanf(params, "s[16]D(0)", acao, valor))
        return SCM(playerid, -1, "Uso: /map criar [modelo] | /map editar [ID] | /map apagar [ID] | /map listar");
    if(!strcmp(acao, "listar", true)) return cmd_maplistar(playerid, "");
    if((!strcmp(acao, "criar", true) || !strcmp(acao, "editar", true) || !strcmp(acao, "apagar", true)) && valor <= 0)
        return SCM(playerid, -1, "Uso: /map criar [modelo] | /map editar [ID] | /map apagar [ID] | /map listar");
    format(arg, sizeof(arg), "%d", valor);
    if(!strcmp(acao, "criar", true)) return cmd_mapcriar(playerid, arg);
    if(!strcmp(acao, "editar", true)) return cmd_mapeditar(playerid, arg);
    if(!strcmp(acao, "apagar", true)) return cmd_mapapagar(playerid, arg);
    return SCM(playerid, -1, "Uso: /map criar [modelo] | /map editar [ID] | /map apagar [ID] | /map listar");
}
public OnPlayerEditDynamicObject(playerid, STREAMER_TAG_OBJECT:objectid, response, Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz)
{
    for(new i = 0; i < MAX_MAPOBJ; i++)
    {
        if(!MapObjAtivo[i] || MapObjHandle[i] != objectid) continue;
        // FINAL e UPDATE carregam coordenadas validas. O UPDATE tambem e
        // persistido como backup, mas a edicao so e encerrada no FINAL/CANCEL.
        if(response == EDIT_RESPONSE_FINAL || response == EDIT_RESPONSE_UPDATE)
        {
            MapObjX[i] = x; MapObjY[i] = y; MapObjZ[i] = z;
            MapObjRX[i] = rx; MapObjRY[i] = ry; MapObjRZ[i] = rz;
            MapObjSalvar(i);
            if(response == EDIT_RESPONSE_FINAL) SCM(playerid, -1, "MAPA: Posicao e rotacao do objeto salvas.");
        }
        else if(response == EDIT_RESPONSE_CANCEL)
        {
            SetDynamicObjectPos(MapObjHandle[i], MapObjX[i], MapObjY[i], MapObjZ[i]);
            SetDynamicObjectRot(MapObjHandle[i], MapObjRX[i], MapObjRY[i], MapObjRZ[i]);
            SCM(playerid, -1, "MAPA: Edicao cancelada; objeto voltou a ultima posicao salva.");
        }
        if(response == EDIT_RESPONSE_FINAL || response == EDIT_RESPONSE_CANCEL) MapObjEditando[playerid] = -1;
        return 1;
    }
    return 0;
}
CMD:criarcarregamento(playerid, params[])
{
    #pragma unused params
    new Float:x, Float:y, Float:z, Float:r;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(CargaEtapa) return SCM(playerid, -1, "CARGA: Nao altere os pontos enquanto ha uma entrega ativa.");
    if(GetPlayerInterior(playerid) != 0 || GetPlayerVirtualWorld(playerid) != 0) return SCM(playerid, -1, "CARGA: Configure pontos no mundo externo (interior e mundo 0).");
    GetPlayerPos(playerid, x, y, z); GetPlayerFacingAngle(playerid, r);
    CargaPontoAtivo[0] = true; CargaX[0] = x; CargaY[0] = y; CargaZ[0] = z; CargaR[0] = r; CargaInterior[0] = 0; CargaMundo[0] = 0;
    CargaSalvarConfig(); CargaCriarPontosStream(); return SCM(playerid, -1, "CARGA: Pickup para iniciar criado aqui. O lider EB retira o caminhao 601 ao iniciar.");
}
CMD:criarmaterial(playerid, params[])
{
    #pragma unused params
    new Float:x, Float:y, Float:z, Float:r;
    new arq[32];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(CargaEtapa) return SCM(playerid, -1, "EB: Aguarde o fim da entrega para configurar o estoque de fabricacao.");
    if(GetPlayerInterior(playerid) != 0 || GetPlayerVirtualWorld(playerid) != 0) return SCM(playerid, -1, "EB: Configure o estoque de fabricacao no mundo externo (interior e mundo 0).");
    GetPlayerPos(playerid, x, y, z); GetPlayerFacingAngle(playerid, r);
    CargaPontoAtivo[3] = true; CargaX[3] = x; CargaY[3] = y; CargaZ[3] = z; CargaR[3] = r; CargaInterior[3] = 0; CargaMundo[3] = 0;
    format(arq, sizeof(arq), "Org_EB.ini");
    if(!DOF2_FileExists(arq)) DOF2_CreateFile(arq);
    DOF2_SetInt(arq, "Material", 200000); DOF2_SaveFile();
    CargaSalvarConfig(); CargaCriarPontosStream();
    return SCM(playerid, -1, "EB: Pickup de materiais modelo 1274 criado para o estoque de fabricacao. Org_EB.ini inicializado com 200.000 materiais (maximo 400.000). Use /fabricar aqui.");
}
stock CargaDefinirPontoPorto(playerid)
{
    new Float:x, Float:y, Float:z, Float:r;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(CargaEtapa) return SCM(playerid, -1, "CARGA: Nao altere o ponto durante uma entrega ativa.");
    if(GetPlayerInterior(playerid) != 0 || GetPlayerVirtualWorld(playerid) != 0) return SCM(playerid, -1, "CARGA: Configure o porto no mundo externo.");
    GetPlayerPos(playerid, x, y, z); GetPlayerFacingAngle(playerid, r);
    CargaPontoAtivo[1] = true; CargaX[1] = x; CargaY[1] = y; CargaZ[1] = z; CargaR[1] = r; CargaInterior[1] = 0; CargaMundo[1] = 0;
    CargaSalvarConfig(); CargaCriarPontosStream();
    return SCM(playerid, -1, "CARGA: Porto configurado com pickup 1274; caixas de 1.000 ilimitadas, sem estoque logistico.");
}
CMD:criarpontocarga(playerid, params[])
{
    #pragma unused params
    return CargaDefinirPontoPorto(playerid);
}
CMD:criarcarregamento2(playerid, params[])
{
    #pragma unused params
    return CargaDefinirPontoPorto(playerid);
}
CMD:criarterminarcarregamento(playerid, params[])
{
    #pragma unused params
    new Float:x, Float:y, Float:z, Float:r;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(CargaEtapa) return SCM(playerid, -1, "CARGA: Nao altere os pontos enquanto ha uma entrega ativa.");
    if(GetPlayerInterior(playerid) != 0 || GetPlayerVirtualWorld(playerid) != 0) return SCM(playerid, -1, "CARGA: Configure o destino no mundo externo (interior e mundo 0).");
    GetPlayerPos(playerid, x, y, z); GetPlayerFacingAngle(playerid, r);
    CargaPontoAtivo[2] = true; CargaX[2] = x; CargaY[2] = y; CargaZ[2] = z; CargaR[2] = r; CargaInterior[2] = 0; CargaMundo[2] = 0;
    CargaSalvarConfig(); CargaCriarPontosStream(); return SCM(playerid, -1, "CARGA: Destino final criado; apos completar 20 caixas no porto o caminhao seguira para ca.");
}
CMD:roubarcarga(playerid, params[])
{
    #pragma unused params
    return CargaTentarRoubar(playerid);
}
CMD:carregarcarga(playerid, params[])
{
    #pragma unused params
    return CargaInteragir(playerid);
}
CMD:entregarcarga(playerid, params[])
{
    #pragma unused params
    return CargaInteragir(playerid);
}
CMD:cancelarcarregamento(playerid, params[])
{
    #pragma unused params
    if(!AdminOk(playerid)) return 1;
    if(!CargaEtapa) return SCM(playerid, -1, "CARGA: Nao ha carregamento ativo.");
    CargaNotificar("{FF3030}CARGA: A administracao cancelou o carregamento em andamento.");
    CargaZerar(); return 1;
}
//=====================================================================

stock ApagarPickupInteriorPerto(playerid)
{
    if(!AdminCriacaoOk(playerid)) return 1;
    new Float:px, Float:py, Float:pz, Float:dist, Float:melhor = 3.0, alvo = -1, tipo = -1;
    new pint = GetPlayerInterior(playerid), pvw = GetPlayerVirtualWorld(playerid);
    GetPlayerPos(playerid, px, py, pz);
    for(new i = 0; i < MAX_INT; i++)
    {
        if(!IntAtivo[i]) continue;
        if(IntEntradaAtiva[i] && pint == 0 && pvw == 0)
        {
            dist = GetPlayerDistanceFromPoint(playerid, IntEX[i], IntEY[i], IntEZ[i]);
            if(dist < melhor) { melhor = dist; alvo = i; tipo = 0; }
        }
        if(IntSaidaAtiva[i] && IntPronto[i] && pint == IntDInt[i] && pvw == VW_INT(i))
        {
            dist = GetPlayerDistanceFromPoint(playerid, IntDX[i], IntDY[i], IntDZ[i]);
            if(dist < melhor) { melhor = dist; alvo = i; tipo = 1; }
        }
        if(IntBuyAtivo[i] && pint == IntBuyInt[i] && pvw == IntBuyVW[i])
        {
            dist = GetPlayerDistanceFromPoint(playerid, IntBuyX[i], IntBuyY[i], IntBuyZ[i]);
            if(dist < melhor) { melhor = dist; alvo = i; tipo = 2; }
        }
    }
    if(alvo == -1) return SCM(playerid, -1, "INTERIOR: Nenhum pickup de interior a ate 3 metros neste mundo/interior.");
    if(tipo == 0)
    {
        if(IsValidDynamicPickup(IntPickE[alvo])) DestroyDynamicPickup(IntPickE[alvo]);
        if(IsValidDynamic3DTextLabel(IntLblE[alvo])) DestroyDynamic3DTextLabel(IntLblE[alvo]);
        IntPickE[alvo] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; IntLblE[alvo] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID; IntEntradaAtiva[alvo] = false;
    }
    else if(tipo == 1)
    {
        if(IsValidDynamicPickup(IntPickS[alvo])) DestroyDynamicPickup(IntPickS[alvo]);
        if(IsValidDynamic3DTextLabel(IntLblS[alvo])) DestroyDynamic3DTextLabel(IntLblS[alvo]);
        IntPickS[alvo] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; IntLblS[alvo] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID; IntSaidaAtiva[alvo] = false;
        if(IntTipo[alvo] == 11 && IsValidDynamicPickup(LeilaoPick)) { DestroyDynamicPickup(LeilaoPick); LeilaoPick = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; }
    }
    else
    {
        if(IsValidDynamicPickup(IntBuyPick[alvo])) DestroyDynamicPickup(IntBuyPick[alvo]);
        IntBuyPick[alvo] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID; IntBuyAtivo[alvo] = false;
    }
    SalvarInt(alvo);
    return SCM(playerid, -1, "INTERIOR: Pickup mais proximo apagado. Use /criarint e configure novamente para recria-lo.");
}
CMD:apagarpickupinterior(playerid, params[])
{
    #pragma unused params
    return ApagarPickupInteriorPerto(playerid);
}
CMD:apagarpickupint(playerid, params[])
{
    #pragma unused params
    return ApagarPickupInteriorPerto(playerid);
}

public OnPlayerPickUpDynamicPickup(playerid, STREAMER_TAG_PICKUP:pickupid)
{
    if(!VerificarLogin[playerid]) return 1;
    if(FamiliaPickupAtivo && pickupid == FamiliaPickup) return AbrirCriacaoFamilia(playerid);
    if(CargaPontoAtivo[0] && pickupid == CargaPickup[0]) return CargaIniciar(playerid);
    if(CargaPontoAtivo[1] && pickupid == CargaPickup[1] && CargaEtapa == 1) CargaPegarCaixa(playerid);
    for(new vg = 0; vg < 5; vg++)
    {
        for(new vs = 0; vs < MAX_VEICULOS_ORG; vs++)
        {
            if(VOrgAtivo[vg][vs] && VOrgPickup[vg][vs] == pickupid)
            {
                if(GetPlayerInterior(playerid) != 0 || GetPlayerVirtualWorld(playerid) != 0) return 1;
                if(!IsPlayerInRangeOfPoint(playerid, 3.0, VOrgX[vg][vs], VOrgY[vg][vs], VOrgZ[vg][vs])) return 1;
                return RetirarVeiculoOrg(playerid, vg, vs);
            }
        }
    }
    for(new vi = 0; vi < MAX_INT; vi++)
    {
        if(VitrineAtiva[vi] && VitrinePickup[vi] == pickupid) return ConcAbrirVitrine(playerid, vi);
    }
    for(new po = 0; po < MAX_PORTAIS_ORG; po++)
    {
        if(PortalAtivo[po] && pickupid == PortalEntradaPickup[po])
        {
            if(GetPlayerInterior(playerid) != PortalEInt[po] || GetPlayerVirtualWorld(playerid) != PortalEVW[po]) return 1;
            if(!IsPlayerInRangeOfPoint(playerid, 3.0, PortalEX[po], PortalEY[po], PortalEZ[po])) return 1;
            if(po == 0 && info[playerid][Org] != ORG_EB && info[playerid][Admin] < 10) return SCM(playerid, -1, "EXERCITO: Somente membros do EB podem entrar.");
            if(po == 1 && info[playerid][Org] != ORG_MAFIA_MINA && info[playerid][Admin] < 10) return SCM(playerid, -1, "MAFIA DA MINA: Somente membros da organizacao podem entrar.");
            if(po == 2 && info[playerid][Org] != ORG_MAFIA_LITORAL && info[playerid][Admin] < 10) return SCM(playerid, -1, "MAFIA DO LITORAL: Somente membros da organizacao podem entrar.");
            if(IsPlayerInAnyVehicle(playerid)) return SCM(playerid, -1, "INTERIOR: Saia do veiculo para entrar.");
            SetPlayerInterior(playerid, PortalDestinoInt[po]); SetPlayerVirtualWorld(playerid, PortalDestinoVW[po]);
            SetPlayerPos(playerid, PortalDestinoX[po], PortalDestinoY[po], PortalDestinoZ[po]); SetPlayerFacingAngle(playerid, PortalDestinoR[po]); SetCameraBehindPlayer(playerid); return 1;
        }
        if(PortalSaidaAtiva[po] && pickupid == PortalSaidaPickup[po])
        {
            if(GetPlayerInterior(playerid) != PortalSInt[po] || GetPlayerVirtualWorld(playerid) != PortalSVW[po]) return 1;
            if(!IsPlayerInRangeOfPoint(playerid, 3.0, PortalSX[po], PortalSY[po], PortalSZ[po])) return 1;
            if(po == 0 && info[playerid][Org] != ORG_EB && info[playerid][Admin] < 10) return SCM(playerid, -1, "EXERCITO: Somente membros do EB podem sair por este portal.");
            if(po == 1 && info[playerid][Org] != ORG_MAFIA_MINA && info[playerid][Admin] < 10) return SCM(playerid, -1, "MAFIA DA MINA: Somente membros da organizacao podem sair.");
            if(po == 2 && info[playerid][Org] != ORG_MAFIA_LITORAL && info[playerid][Admin] < 10) return SCM(playerid, -1, "MAFIA DO LITORAL: Somente membros da organizacao podem sair.");
            if(IsPlayerInAnyVehicle(playerid)) RemovePlayerFromVehicle(playerid);
            SetPlayerInterior(playerid, PortalEInt[po]); SetPlayerVirtualWorld(playerid, PortalEVW[po]); SetPlayerPos(playerid, PortalEX[po], PortalEY[po], PortalEZ[po]);
            SetPlayerFacingAngle(playerid, PortalER[po]); SetCameraBehindPlayer(playerid); return 1;
        }
    }
    if(AccLojaAtiva && pickupid == AccLojaPickup)
    {
        if(GetPlayerInterior(playerid) != AccLojaInt || GetPlayerVirtualWorld(playerid) != AccLojaVW) return 1;
        return AbrirLojaAcc(playerid, 0);
    }
    for(new i = 0; i < MAX_INT; i++)
    {
        if(!IntAtivo[i]) continue;
        if(IntEntradaAtiva[i] && IntPickE[i] == pickupid) { EntrarInt(playerid, i); return 1; }
        if(IntPronto[i] && IntSaidaAtiva[i] && IntPickS[i] == pickupid) { SairInt(playerid, i); return 1; }
        if(IntBuyAtivo[i] && IntBuyPick[i] == pickupid)
        {
            new tipo = IntTipo[i], str[500], linha[80];
            if(tipo == 6) ShowPlayerDialog(playerid, D_LOJA_247, DIALOG_STYLE_LIST, "24/7 - Distrito Roleplay", "Kit medico - $150\nMascara - $100\nCelular - $500", "Comprar", "Fechar");
            else if(tipo == TIPO_LANCHONETE) ShowPlayerDialog(playerid, D_LOJA_247, DIALOG_STYLE_LIST, "Lanchonete - Distrito Roleplay", "Feijoada - $50\nPrato Aracaju - $50\nArroz - $50\nFeijao - $50\nCarne - $50\nSuco - $50", "Comprar", "Fechar");
            else if(tipo == 5)
            {
                str[0] = 0;
                for(new si = 0; si < MAX_SKINS_LOJA; si++) { format(linha, sizeof(linha), "Skin %d - $%d\n", SkinLoja[si], SkinPreco[si]); strcat(str, linha, sizeof(str)); }
                ShowPlayerDialog(playerid, D_LOJA_ROUPA, DIALOG_STYLE_LIST, "Loja de Roupa - Distrito Roleplay", str, "Comprar", "Fechar");
            }
            else if(tipo == 7)
            {
                str[0] = 0;
                for(new wi = 0; wi < MAX_ARMAS; wi++) { format(linha, sizeof(linha), "%s - $%d (%d balas)\n", ArmaNome[wi], ArmaPreco[wi], ArmaBala[wi]); strcat(str, linha, sizeof(str)); }
                strcat(str, "Colete - $300\n", sizeof(str));
                ShowPlayerDialog(playerid, D_LOJA_ARMAS, DIALOG_STYLE_LIST, "Loja de Armas - Distrito Roleplay", str, "Comprar", "Fechar");
            }
            return 1;
        }
    }
    if(ConcPickupAtivo && ConcPickup == pickupid && GetPlayerInterior(playerid) == ConcPickupInt && GetPlayerVirtualWorld(playerid) == ConcPickupVW)
    {
        CarroVitrineAtual[playerid] = -2; CarroIndiceAtual[playerid] = 0; return ConcAbrirDialogo(playerid);
    }
    if(LeilaoPick == pickupid) return AbrirCasasLeilao(playerid);
    for(new a = 0; a < MAX_ATM; a++)
    {
        if(AtmAtivo[a] && AtmPick[a] == pickupid) { AbrirAtm(playerid, a); return 1; }
    }
    return 1;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
stock CriarPontosArsenal()
{
    new arq[32] = "Pickups_Arsenal.ini";
    HPArsenalPickup = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    PFArsenalPickup = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    if(!DOF2_FileExists(arq)) return 1;
    if(DOF2_GetInt(arq, "HPAtivo") == 1)
    {
        HPArsenalAtivo = true; HPArsenalX = DOF2_GetFloat(arq, "HPX"); HPArsenalY = DOF2_GetFloat(arq, "HPY"); HPArsenalZ = DOF2_GetFloat(arq, "HPZ");
        HPArsenalInt = DOF2_GetInt(arq, "HPInt"); HPArsenalVW = DOF2_GetInt(arq, "HPVW"); HPMedicamentos = DOF2_GetInt(arq, "HPStock"); if(HPMedicamentos <= 0) HPMedicamentos = 300;
        HPArsenalPickup = CreateDynamicPickup(1241, 1, HPArsenalX, HPArsenalY, HPArsenalZ, HPArsenalVW, HPArsenalInt);
    }
    if(DOF2_GetInt(arq, "PFAtivo") == 1)
    {
        PFArsenalAtivo = true; PFArsenalX = DOF2_GetFloat(arq, "PFX"); PFArsenalY = DOF2_GetFloat(arq, "PFY"); PFArsenalZ = DOF2_GetFloat(arq, "PFZ");
        PFArsenalInt = DOF2_GetInt(arq, "PFInt"); PFArsenalVW = DOF2_GetInt(arq, "PFVW");
        PFArsenalPickup = CreateDynamicPickup(2061, 1, PFArsenalX, PFArsenalY, PFArsenalZ, PFArsenalVW, PFArsenalInt);
    }
    return 1;
}
stock SalvarPontoArsenal(tipo)
{
    new arq[32] = "Pickups_Arsenal.ini";
    if(!DOF2_FileExists(arq)) DOF2_CreateFile(arq);
    if(tipo == 1)
    {
        DOF2_SetInt(arq, "HPAtivo", 1); DOF2_SetFloat(arq, "HPX", HPArsenalX); DOF2_SetFloat(arq, "HPY", HPArsenalY); DOF2_SetFloat(arq, "HPZ", HPArsenalZ);
        DOF2_SetInt(arq, "HPInt", HPArsenalInt); DOF2_SetInt(arq, "HPVW", HPArsenalVW); DOF2_SetInt(arq, "HPStock", HPMedicamentos);
    }
    else
    {
        DOF2_SetInt(arq, "PFAtivo", 1); DOF2_SetFloat(arq, "PFX", PFArsenalX); DOF2_SetFloat(arq, "PFY", PFArsenalY); DOF2_SetFloat(arq, "PFZ", PFArsenalZ);
        DOF2_SetInt(arq, "PFInt", PFArsenalInt); DOF2_SetInt(arq, "PFVW", PFArsenalVW);
    }
    DOF2_SaveFile(); return 1;
}
CMD:criarpickuphp(playerid, params[])
{
    #pragma unused params
    if(!AdminCriacaoOk(playerid)) return 1;
    GetPlayerPos(playerid, HPArsenalX, HPArsenalY, HPArsenalZ); HPArsenalInt = GetPlayerInterior(playerid); HPArsenalVW = GetPlayerVirtualWorld(playerid);
    HPArsenalAtivo = true; HPMedicamentos = 300;
    if(IsValidDynamicPickup(HPArsenalPickup)) DestroyDynamicPickup(HPArsenalPickup);
    HPArsenalPickup = CreateDynamicPickup(1241, 1, HPArsenalX, HPArsenalY, HPArsenalZ, HPArsenalVW, HPArsenalInt); SalvarPontoArsenal(1);
    return SCM(playerid, -1, "HP: Pickup criado com 300 medicamentos. Cada coleta entrega 10 (limite pessoal 10).");
}
CMD:criarpickuppf(playerid, params[])
{
    #pragma unused params
    if(!AdminCriacaoOk(playerid)) return 1;
    GetPlayerPos(playerid, PFArsenalX, PFArsenalY, PFArsenalZ); PFArsenalInt = GetPlayerInterior(playerid); PFArsenalVW = GetPlayerVirtualWorld(playerid);
    PFArsenalAtivo = true;
    if(IsValidDynamicPickup(PFArsenalPickup)) DestroyDynamicPickup(PFArsenalPickup);
    PFArsenalPickup = CreateDynamicPickup(2061, 1, PFArsenalX, PFArsenalY, PFArsenalZ, PFArsenalVW, PFArsenalInt); SalvarPontoArsenal(2);
    return SCM(playerid, -1, "PF: Pickup do arsenal criado para policiais. Inclui armamento e colete.");
}
CMD:criarpickupnpc(playerid, params[])
{
    new skin, pickupmodelo, indice = -1, msg[128];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "dd", skin, pickupmodelo) || skin < 0 || skin > 311 || pickupmodelo < 1 || pickupmodelo > 2000) return SCM(playerid, -1, "Uso: /criarpickupnpc [skin 0-311] [modelo pickup]. Cria um ponto NPC persistente no seu local.");
    for(new i = 0; i < MAX_NPC_POINTS; i++) if(!NpcAtivo[i]) { indice = i; break; }
    if(indice == -1) return SCM(playerid, -1, "NPC: Limite de pontos atingido (30). Remova um ponto antes de criar outro.");
    GetPlayerPos(playerid, NpcX[indice], NpcY[indice], NpcZ[indice]);
    GetPlayerFacingAngle(playerid, NpcAngulo[indice]);
    NpcInterior[indice] = GetPlayerInterior(playerid); NpcMundo[indice] = GetPlayerVirtualWorld(playerid);
    NpcSkin[indice] = skin; NpcPickupModelo[indice] = pickupmodelo;
    format(NpcNome[indice], sizeof(NpcNome[]), "Atendente %d", indice + 1);
    format(NpcDialogo[indice], sizeof(NpcDialogo[]), "Ola! Seja bem-vindo ao Distrito Nobre.");
    if(!CriarAtorPickupNPC(indice)) return SCM(playerid, -1, "NPC: Nao foi possivel criar o ator; o ponto nao foi salvo.");
    NpcAtivo[indice] = true; SalvarPontoNPC(indice);
    format(msg, sizeof(msg), "NPC: Ponto %d criado e salvo. Use /confignpc %d para definir nome/dialogo.", indice + 1, indice + 1);
    return SCM(playerid, -1, msg);
}
CMD:confignpc(playerid, params[])
{
    new indice;
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", indice) || indice < 1 || indice > MAX_NPC_POINTS || !NpcAtivo[indice - 1]) return SCM(playerid, -1, "Uso: /confignpc [slot]. Informe o numero de um ponto NPC ativo.");
    NpcInteracao[playerid] = indice - 1;
    return ShowPlayerDialog(playerid, D_NPC_CONFIG, DIALOG_STYLE_INPUT, "Configurar NPC", "Digite Nome|Mensagem (exemplo: Dr.Nobre|Ola! Seja bem-vindo.)", "Salvar", "Cancelar");
}
CMD:apagarpickupnpc(playerid, params[])
{
    new indice, msg[96];
    if(!AdminCriacaoOk(playerid)) return 1;
    if(sscanf(params, "d", indice) || indice < 1 || indice > MAX_NPC_POINTS || !NpcAtivo[indice - 1]) return SCM(playerid, -1, "Uso: /apagarpickupnpc [slot ativo].");
    indice--;
    if(NpcAtor[indice] >= 0) DestroyActor(NpcAtor[indice]);
    if(IsValidDynamicPickup(NpcPickup[indice])) DestroyDynamicPickup(NpcPickup[indice]);
    NpcAtor[indice] = -1; NpcPickup[indice] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    NpcAtivo[indice] = false; SalvarPontoNPC(indice);
    format(msg, sizeof(msg), "NPC: Ponto %d removido e salvo.", indice + 1);
    return SCM(playerid, -1, msg);
}
// BANCO: caixa eletronico (ATM) e caixa do banco
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
CMD:criaratm(playerid, params[]) return CriarPontoBanco(playerid, 1);
CMD:criarcaixa(playerid, params[]) return CriarPontoBanco(playerid, 2);

stock CriarPontoBanco(playerid, tipo)
{
    new a = -1, str[96];
    if(!AdminCriacaoOk(playerid)) return 1;
    for(new k = 0; k < MAX_ATM; k++) if(!AtmAtivo[k]) { a = k; break; }
    if(a == -1) return SCM(playerid, -1, "SERVER: Limite de caixas atingido. Use /apagaratm.");
    GetPlayerPos(playerid, AtmX[a], AtmY[a], AtmZ[a]);
    AtmInt[a] = GetPlayerInterior(playerid);
    AtmVW[a] = GetPlayerVirtualWorld(playerid);
    AtmTipo[a] = tipo;
    AtmAtivo[a] = true;
    CriarVisualAtm(a);
    SalvarAtm(a);
    if(tipo == 1) format(str, sizeof(str), "{2E8B57}BANCO:{FFFFFF} Caixa eletronico #%d criado aqui.", a);
    else format(str, sizeof(str), "{2E8B57}BANCO:{FFFFFF} Caixa do banco #%d criado aqui.", a);
    SCM(playerid, -1, str);
    return 1;
}

CMD:apagaratm(playerid, params[])
{
    if(!AdminOk(playerid)) return 1;
    for(new a = 0; a < MAX_ATM; a++)
    {
        if(AtmAtivo[a] && GetPlayerVirtualWorld(playerid) == AtmVW[a] && IsPlayerInRangeOfPoint(playerid, 3.0, AtmX[a], AtmY[a], AtmZ[a]))
        {
            DestruirVisualAtm(a);
            AtmAtivo[a] = false;
            SalvarAtm(a);
            SCM(playerid, -1, "{2E8B57}BANCO:{FFFFFF} Caixa apagado.");
            return 1;
        }
    }
    return SCM(playerid, -1, "SERVER: Chegue perto (3m) do caixa que quer apagar.");
}

stock DestruirVisualAtm(a)
{
    if(IsValidDynamicPickup(AtmPick[a])) DestroyDynamicPickup(AtmPick[a]);
    if(IsValidDynamic3DTextLabel(AtmLbl[a])) DestroyDynamic3DTextLabel(AtmLbl[a]);
    AtmPick[a] = STREAMER_TAG_PICKUP:INVALID_STREAMER_ID;
    AtmLbl[a] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
    return 1;
}

stock CriarVisualAtm(a)
{
    DestruirVisualAtm(a);
    AtmPick[a] = CreateDynamicPickup(1274, 1, AtmX[a], AtmY[a], AtmZ[a], AtmVW[a], AtmInt[a]);
    if(AtmTipo[a] == 1) AtmLbl[a] = CreateDynamic3DTextLabel("{2E8B57}Caixa Eletronico\n{FFFFFF}Pise aqui para usar", -1, AtmX[a], AtmY[a], AtmZ[a] + 0.7, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, AtmVW[a], AtmInt[a]);
    else AtmLbl[a] = CreateDynamic3DTextLabel("{2E8B57}Caixa do Banco\n{FFFFFF}Pise aqui para usar", -1, AtmX[a], AtmY[a], AtmZ[a] + 0.7, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, AtmVW[a], AtmInt[a]);
    return 1;
}

stock SalvarAtm(a)
{
    new k[32];
    if(!DOF2_FileExists(ARQ_ATM)) DOF2_CreateFile(ARQ_ATM);
    format(k, sizeof(k), "A%d_Ativo", a); DOF2_SetInt(ARQ_ATM, k, AtmAtivo[a] ? 1 : 0);
    format(k, sizeof(k), "A%d_Tipo", a);  DOF2_SetInt(ARQ_ATM, k, AtmTipo[a]);
    format(k, sizeof(k), "A%d_Int", a);   DOF2_SetInt(ARQ_ATM, k, AtmInt[a]);
    format(k, sizeof(k), "A%d_VW", a);    DOF2_SetInt(ARQ_ATM, k, AtmVW[a]);
    format(k, sizeof(k), "A%d_X", a);     DOF2_SetFloat(ARQ_ATM, k, AtmX[a]);
    format(k, sizeof(k), "A%d_Y", a);     DOF2_SetFloat(ARQ_ATM, k, AtmY[a]);
    format(k, sizeof(k), "A%d_Z", a);     DOF2_SetFloat(ARQ_ATM, k, AtmZ[a]);
    DOF2_SaveFile();
    return 1;
}

stock CarregarAtms()
{
    new k[32];
    if(!DOF2_FileExists(ARQ_ATM))
    {
        DOF2_CreateFile(ARQ_ATM);
        DOF2_SaveFile();
        return 1;
    }
    for(new a = 0; a < MAX_ATM; a++)
    {
        format(k, sizeof(k), "A%d_Ativo", a);
        if(DOF2_GetInt(ARQ_ATM, k) != 1) continue;
        format(k, sizeof(k), "A%d_Tipo", a); AtmTipo[a] = DOF2_GetInt(ARQ_ATM, k);
        format(k, sizeof(k), "A%d_Int", a);  AtmInt[a] = DOF2_GetInt(ARQ_ATM, k);
        format(k, sizeof(k), "A%d_VW", a);   AtmVW[a] = DOF2_GetInt(ARQ_ATM, k);
        format(k, sizeof(k), "A%d_X", a);    AtmX[a] = DOF2_GetFloat(ARQ_ATM, k);
        format(k, sizeof(k), "A%d_Y", a);    AtmY[a] = DOF2_GetFloat(ARQ_ATM, k);
        format(k, sizeof(k), "A%d_Z", a);    AtmZ[a] = DOF2_GetFloat(ARQ_ATM, k);
        AtmAtivo[a] = true;
        CriarVisualAtm(a);
    }
    return 1;
}

stock TipoInteriorAtual(playerid)
{
    new vw = GetPlayerVirtualWorld(playerid), inter = GetPlayerInterior(playerid);
    for(new i = 0; i < MAX_INT; i++) if(IntAtivo[i] && IntPronto[i] && vw == VW_INT(i) && inter == IntDInt[i]) return IntTipo[i];
    return 0;
}
stock AbrirInventario(playerid)
{
    new str[900], linha[96];
    format(str, sizeof(str), "Comida (%d)\nKit medico (%d)\nMascara (%d)\nCelular (%s)\n", InvComida[playerid], InvKitMedico[playerid], InvMascara[playerid], InvCelular[playerid] ? "possui" : "nao possui");
    for(new si = 0; si < MAX_SKINS_LOJA; si++) {
        format(linha, sizeof(linha), "Skin %d - %s\n", SkinLoja[si], InvSkin[playerid][si] ? "comprada" : "nao comprada");
        strcat(str, linha, sizeof(str));
    }
    ShowPlayerDialog(playerid, D_INVENTARIO, DIALOG_STYLE_LIST, "Inventario - Distrito Roleplay", str, "Usar/vestir", "Fechar");
    return 1;
}
CMD:inventario(playerid, params[]) return AbrirInventario(playerid);
CMD:inv(playerid, params[]) return AbrirInventario(playerid);
CMD:comprar(playerid, params[])
{
    new tipo = TipoInteriorAtual(playerid), str[500], linha[80];
    if(tipo == 6) return ShowPlayerDialog(playerid, D_LOJA_247, DIALOG_STYLE_LIST, "24/7 - Distrito Roleplay", "Kit medico - $150\nMascara - $100\nCelular - $500", "Comprar", "Fechar");
    if(tipo == TIPO_LANCHONETE) return ShowPlayerDialog(playerid, D_LOJA_247, DIALOG_STYLE_LIST, "Lanchonete - Distrito Roleplay", "Feijoada - $50\nPrato Aracaju - $50\nArroz - $50\nFeijao - $50\nCarne - $50\nSuco - $50", "Comprar", "Fechar");
    if(tipo == 5)
    {
        str[0] = 0;
        for(new si = 0; si < MAX_SKINS_LOJA; si++) { format(linha, sizeof(linha), "Skin %d - $%d\n", SkinLoja[si], SkinPreco[si]); strcat(str, linha, sizeof(str)); }
        return ShowPlayerDialog(playerid, D_LOJA_ROUPA, DIALOG_STYLE_LIST, "Loja de Roupa - Distrito Roleplay", str, "Comprar", "Fechar");
    }
    if(tipo == 7)
    {
        str[0] = 0;
        for(new wi = 0; wi < MAX_ARMAS; wi++) { format(linha, sizeof(linha), "%s - $%d (%d balas)\n", ArmaNome[wi], ArmaPreco[wi], ArmaBala[wi]); strcat(str, linha, sizeof(str)); }
        strcat(str, "Colete - $300\n", sizeof(str));
        return ShowPlayerDialog(playerid, D_LOJA_ARMAS, DIALOG_STYLE_LIST, "Loja de Armas - Distrito Roleplay", str, "Comprar", "Fechar");
    }
    return SCM(playerid, -1, "LOJA: Entre primeiro na loja correta e use /comprar.");
}
CMD:banco(playerid, params[])
{
    if(TipoInteriorAtual(playerid) == 3)
    {
        AtmUso[playerid] = -2;
        return ShowPlayerDialog(playerid, D_BANCO, DIALOG_STYLE_LIST, "Banco - Distrito Roleplay", "Ver saldo\nDepositar\nSacar\nTransferir", "Selecionar", "Fechar");
    }
    for(new a = 0; a < MAX_ATM; a++) if(AtmAtivo[a] && GetPlayerVirtualWorld(playerid) == AtmVW[a] && IsPlayerInRangeOfPoint(playerid, 4.0, AtmX[a], AtmY[a], AtmZ[a])) return AbrirAtm(playerid, a);
    return SCM(playerid, -1, "BANCO: Va ate um ATM ou entre no interior do banco.");
}
stock AbrirAtm(playerid, a)
{
    if(!VerificarLogin[playerid]) return 1;
    if(GetTickCount() - AtmTick[playerid] < 2500) return 1;
    AtmTick[playerid] = GetTickCount();
    AtmUso[playerid] = a;
    if(a == -2) return ShowPlayerDialog(playerid, D_BANCO, DIALOG_STYLE_LIST, "Banco - Distrito Roleplay", "Ver saldo\nDepositar\nSacar\nTransferir", "Selecionar", "Fechar");
    if(AtmTipo[a] == 1) ShowPlayerDialog(playerid, D_BANCO, DIALOG_STYLE_LIST, "Caixa Eletronico", "Ver saldo\nDepositar\nSacar\nTransferir", "Selecionar", "Fechar");
    else ShowPlayerDialog(playerid, D_BANCO, DIALOG_STYLE_LIST, "Caixa do Banco", "Ver saldo\nDepositar\nSacar\nTransferir", "Selecionar", "Fechar");
    return 1;
}

// confere se o player ainda esta no caixa que abriu
stock AtmPerto(playerid)
{
    new a = AtmUso[playerid];
    if(a == -2) return (TipoInteriorAtual(playerid) == 3);
    if(a < 0 || a >= MAX_ATM || !AtmAtivo[a]) return 0;
    if(GetPlayerVirtualWorld(playerid) != AtmVW[a]) return 0;
    if(!IsPlayerInRangeOfPoint(playerid, 4.0, AtmX[a], AtmY[a], AtmZ[a])) return 0;
    return 1;
}

stock BancoSaldo(playerid)
{
    new str[128];
    if(!AtmPerto(playerid)) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Voce precisa estar no caixa.");
    format(str, sizeof(str), "{2E8B57}BANCO:{FFFFFF} Saldo no banco: {2E8B57}$%d{FFFFFF} | Dinheiro na mao: {2E8B57}$%d", info[playerid][Banco], GetPlayerMoney(playerid));
    SCM(playerid, -1, str);
    return 1;
}

stock BancoDepositar(playerid, valor)
{
    new str[128];
    if(!AtmPerto(playerid)) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Voce precisa estar no caixa.");
    if(valor < 1 || valor > 999999999) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Valor invalido.");
    if(GetPlayerMoney(playerid) < valor) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Voce nao tem esse dinheiro.");
    GivePlayerMoney(playerid, -valor);
    info[playerid][Banco] += valor;
    SalvarDados(playerid);
    format(str, sizeof(str), "{2E8B57}BANCO:{FFFFFF} Voce depositou $%d. Saldo no banco: $%d.", valor, info[playerid][Banco]);
    SCM(playerid, -1, str);
    return 1;
}

stock BancoSacar(playerid, valor)
{
    new str[128];
    if(!AtmPerto(playerid)) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Voce precisa estar no caixa.");
    if(valor < 1 || valor > 999999999) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Valor invalido.");
    if(info[playerid][Banco] < valor) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Saldo insuficiente.");
    info[playerid][Banco] -= valor;
    GivePlayerMoney(playerid, valor);
    SalvarDados(playerid);
    format(str, sizeof(str), "{2E8B57}BANCO:{FFFFFF} Voce sacou $%d. Saldo no banco: $%d.", valor, info[playerid][Banco]);
    SCM(playerid, -1, str);
    return 1;
}

stock BancoTransferir(playerid, id, valor)
{
    new str[144];
    if(!AtmPerto(playerid)) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Voce precisa estar no caixa.");
    if(id < 0 || id >= MAX_PLAYERS || !IsPlayerConnected(id) || !VerificarLogin[id]) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Esse player nao esta online.");
    if(id == playerid) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Voce nao pode transferir pra si mesmo.");
    if(valor < 1 || valor > 999999999) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Valor invalido.");
    if(info[playerid][Banco] < valor) return SCM(playerid, -1, "{FF8080}BANCO:{FFFFFF} Saldo insuficiente.");
    info[playerid][Banco] -= valor;
    info[id][Banco] += valor;
    SalvarDados(playerid);
    SalvarDados(id);
    format(str, sizeof(str), "{2E8B57}BANCO:{FFFFFF} Voce transferiu $%d para %s(%d). Saldo: $%d.", valor, PlayerName(id), id, info[playerid][Banco]);
    SCM(playerid, -1, str);
    format(str, sizeof(str), "{2E8B57}BANCO:{FFFFFF} %s(%d) transferiu $%d para a sua conta. Saldo: $%d.", PlayerName(playerid), playerid, valor, info[id][Banco]);
    SCM(id, -1, str);
    return 1;
}



//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// HOSPITAL / HP
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
stock MedicoServico(playerid)
{
    if(!VerificarLogin[playerid]) return 1;
    if(info[playerid][Org] != ORG_HP) return SCM(playerid, -1, "SERVER: Apenas membros do Hospital podem usar este comando.");
    if(MedTrab[playerid])
    {
        MedTrab[playerid] = false;
        if(SkinMedAntes[playerid] > 0) SetPlayerSkin(playerid, SkinMedAntes[playerid]);
        SCM(playerid, -1, "{FF69B4}HP:{FFFFFF} Voce saiu de servico.");
    }
    else
    {
        SkinMedAntes[playerid] = GetPlayerSkin(playerid);
        MedTrab[playerid] = true;
        AplicarSkinCargoOrg(playerid);
        SCM(playerid, -1, "{FF69B4}HP:{FFFFFF} Voce entrou em servico com a skin do cargo (273).");
    }
    return 1;
}

CMD:servicohp(playerid, params[])
{
    return MedicoServico(playerid);
}

stock MedicoOperacional(playerid)
{
    if(!VerificarLogin[playerid]) return 0;
    if(info[playerid][Org] != ORG_HP || !MedTrab[playerid]) return 0;
    return 1;
}

CMD:sos(playerid, params[])
{
    new str[180], achou, id = -1;
    if(!MedicoOperacional(playerid)) return SCM(playerid, -1, "SERVER: Voce precisa estar em servico no Hospital.");
    if(strlen(params) && sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /sos ou /sos [ID].");
    SCM(playerid, -1, "{FF69B4}SOS HP:{FFFFFF} Ocorrencias com ambulancia:");
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsPlayerConnected(i) && Morto[i] && AmbulanciaPedida[i])
        {
            if(id != -1 && id != i) continue;
            format(str, sizeof(str), "{FFFFFF}ID %d - %s | Interior %d | Mundo %d | Posicao %.1f, %.1f, %.1f", i, PlayerName(i), MorteInt[i], MorteVW[i], MorteX[i], MorteY[i], MorteZ[i]);
            SCM(playerid, -1, str);
            SetPlayerCheckpoint(playerid, MorteX[i], MorteY[i], MorteZ[i], 4.0);
            SetPlayerRaceCheckpoint(playerid, 1, MorteX[i], MorteY[i], MorteZ[i], MorteX[i], MorteY[i], MorteZ[i], 4.0);
            GPSAmbulancia[playerid] = true;
            achou = 1;
        }
    }
    if(!achou) SCM(playerid, -1, "{AAAAAA}Nenhuma ambulancia foi solicitada no momento.");
    return 1;
}

stock LiberarMorto(playerid, bool:teleportar)
{
    Morto[playerid] = false;
    AmbulanciaPedida[playerid] = false;
    HospitalPedido[playerid] = false;
    HospitalTick[playerid] = 0;
    TogglePlayerControllable(playerid, 1);
    SetPlayerHealth(playerid, 100.0);
    if(teleportar)
    {
        SetPlayerInterior(playerid, HP_INTERIOR);
        SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, HP_X, HP_Y, HP_Z);
        SetPlayerFacingAngle(playerid, HP_R);
        SetCameraBehindPlayer(playerid);
    }
    return 1;
}

stock SocorrerJogador(medico, id)
{
    new Float:x, Float:y, Float:z;
    if(!MedicoOperacional(medico)) return SCM(medico, -1, "SERVER: Voce precisa estar em servico no Hospital.");
    if(!AlvoOk(medico, id) || id == medico) return 1;
    if(!Morto[id]) return SCM(medico, -1, "SERVER: Esse jogador nao esta incapacitado.");
    GetPlayerPos(id, x, y, z);
    if(!IsPlayerInRangeOfPoint(medico, 5.0, x, y, z) || GetPlayerInterior(medico) != GetPlayerInterior(id) || GetPlayerVirtualWorld(medico) != GetPlayerVirtualWorld(id))
        return SCM(medico, -1, "SERVER: Fique proximo do paciente e no mesmo interior/mundo.");
    LiberarMorto(id, false);
    SCM(id, -1, "{FF69B4}HP:{FFFFFF} Voce foi socorrido e esta com a vida cheia.");
    SCM(medico, -1, "{FF69B4}HP:{FFFFFF} Paciente socorrido com sucesso.");
    return 1;
}

CMD:farol(playerid, params[])
{
    #pragma unused params
    new vehicleid = GetPlayerVehicleID(playerid);
    if(!vehicleid) return SCM(playerid, -1, "VEICULO: Entre em um veiculo primeiro.");
    new engine, lights, alarm, doors, bonnet, boot, objective;
    GetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);
    lights = (lights == VEHICLE_PARAMS_ON) ? VEHICLE_PARAMS_OFF : VEHICLE_PARAMS_ON;
    SetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);
    return SCM(playerid, -1, lights == VEHICLE_PARAMS_ON ? "VEICULO: Farol ligado." : "VEICULO: Farol desligado.");
}
CMD:trancar(playerid, params[])
{
    #pragma unused params
    new vehicleid = GetPlayerVehicleID(playerid);
    if(!vehicleid) return SCM(playerid, -1, "VEICULO: Entre no veiculo para trancar/destrancar.");
    new engine, lights, alarm, doors, bonnet, boot, objective;
    GetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);
    doors = (doors == VEHICLE_PARAMS_ON) ? VEHICLE_PARAMS_OFF : VEHICLE_PARAMS_ON;
    SetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);
    return SCM(playerid, -1, doors == VEHICLE_PARAMS_ON ? "VEICULO: Portas trancadas." : "VEICULO: Portas destrancadas.");
}
CMD:motor(playerid, params[])
{
    #pragma unused params
    new vehicleid = GetPlayerVehicleID(playerid);
    if(!vehicleid || GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SCM(playerid, -1, "VEICULO: Voce precisa estar dirigindo um carro ou moto.");
    new engine, lights, alarm, doors, bonnet, boot, objective;
    GetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);
    engine = (engine == VEHICLE_PARAMS_ON) ? VEHICLE_PARAMS_OFF : VEHICLE_PARAMS_ON;
    SetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);
    return SCM(playerid, -1, engine == VEHICLE_PARAMS_ON ? "VEICULO: Motor ligado." : "VEICULO: Motor desligado.");
}
CMD:socorrer(playerid, params[])
{
    new id;
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /socorrer [ID].");
    return SocorrerJogador(playerid, id);
}

CMD:medicar(playerid, params[])
{
    new id, Float:x, Float:y, Float:z;
    if(!MedicoOperacional(playerid)) return SCM(playerid, -1, "SERVER: Voce precisa estar em servico no Hospital.");
    if(sscanf(params, "d", id)) return SCM(playerid, -1, "{FF0000}Use: /medicar [ID].");
    if(!AlvoOk(playerid, id)) return 1;
    GetPlayerPos(id, x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z) || GetPlayerInterior(playerid) != GetPlayerInterior(id) || GetPlayerVirtualWorld(playerid) != GetPlayerVirtualWorld(id))
        return SCM(playerid, -1, "SERVER: Fique proximo do paciente e no mesmo interior/mundo.");
    SetPlayerHealth(id, 100.0);
    SCM(id, -1, "{FF69B4}HP:{FFFFFF} Voce recebeu medicacao e sua vida foi restaurada.");
    SCM(playerid, -1, "{FF69B4}HP:{FFFFFF} Medicacao aplicada.");
    return 1;
}

CMD:darremedio(playerid, params[])
{
    return cmd_medicar(playerid, params);
}

CMD:curar(playerid, params[])
{
    return cmd_medicar(playerid, params);
}

public VerificarMortos()
{
    new agora = gettime();
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(!IsPlayerConnected(i) || !Morto[i]) continue;
        if(HospitalPedido[i] && agora >= HospitalTick[i])
        {
            LiberarMorto(i, true);
            SCM(i, -1, "{FF69B4}HP:{FFFFFF} Voce foi encaminhado ao hospital.");
            continue;
        }
        if(agora - MorteTick[i] >= MORTE_TEMPO_SEG)
        {
            LiberarMorto(i, true);
            SCM(i, -1, "{FF69B4}HP:{FFFFFF} O tempo de espera acabou. Voce foi encaminhado ao hospital.");
        }
    }
    return 1;
}



//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// SISTEMA DE DUELO
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
stock PosicionarNoDuelo(playerid, Float:x, Float:y, Float:r)
{
    RemovePlayerFromVehicle(playerid);
    SetPlayerInterior(playerid, DUELO_INTERIOR);
    SetPlayerVirtualWorld(playerid, DUELO_VW);
    SetPlayerPos(playerid, x, y, DUELO_SPAWN_Z);
    SetPlayerFacingAngle(playerid, r);
    SetPlayerHealth(playerid, 100.0);
    SetPlayerArmour(playerid, 0.0);
    TogglePlayerControllable(playerid, 1);
    SetCameraBehindPlayer(playerid);
    return 1;
}

CMD:criarduelo(playerid, params[])
{
    if(!AdminCriacaoOk(playerid)) return 1;
    CriarPontoDuelo(playerid);
    SCM(playerid, -1, "{FFCC00}DUELO:{FFFFFF} Pickup e NPC de duelo criados. Aproxime-se do NPC para iniciar ou ver a classificacao.");
    return 1;
}

stock FinalizarDuelo(vencedor, derrotado)
{
    new str[180], premio;
    if(!DueloAtivo) return 1;
    premio = DueloValor * 2;
    DueloAtivo = false;
    if(IsPlayerConnected(vencedor) && VerificarLogin[vencedor])
    {
        DueloPontos[vencedor]++;
        GivePlayerMoney(vencedor, premio);
        SetPlayerInterior(vencedor, DueloOrigInt[vencedor]);
        SetPlayerVirtualWorld(vencedor, DueloOrigVW[vencedor]);
        SetPlayerPos(vencedor, DueloOrigX[vencedor], DueloOrigY[vencedor], DueloOrigZ[vencedor]);
        SetPlayerFacingAngle(vencedor, DueloOrigR[vencedor]);
        SetPlayerHealth(vencedor, 100.0);
        SetPlayerArmour(vencedor, 0.0);
        RestaurarArmasDuelo(vencedor);
        format(str, sizeof(str), "{FFCC00}DUELO:{FFFFFF} Voce venceu o duelo e recebeu $%d. Retornou ao local original.", premio);
        SCM(vencedor, -1, str);
        SalvarDados(vencedor);
    }
    if(IsPlayerConnected(derrotado) && VerificarLogin[derrotado])
    {
        DueloRetornando[derrotado] = true;
        SetSpawnInfo(derrotado, NO_TEAM, GetPlayerSkin(derrotado), DueloOrigX[derrotado], DueloOrigY[derrotado], DueloOrigZ[derrotado], DueloOrigR[derrotado], 0, 0, 0, 0, 0, 0);
        format(str, sizeof(str), "{FFCC00}DUELO:{FFFFFF} Voce perdeu o duelo. Retornara ao local original.");
        SCM(derrotado, -1, str);
    }
    DueloA = -1;
    DueloB = -1;
    DueloValor = 0;
    return 1;
}

stock CancelarDuelo(playerid)
{
    new outro = -1;
    if(!DueloAtivo) return 1;
    if(playerid == DueloA) outro = DueloB;
    else if(playerid == DueloB) outro = DueloA;
    if(outro >= 0 && IsPlayerConnected(outro))
    {
        SetPlayerInterior(outro, DueloOrigInt[outro]);
        SetPlayerVirtualWorld(outro, DueloOrigVW[outro]);
        SetPlayerPos(outro, DueloOrigX[outro], DueloOrigY[outro], DueloOrigZ[outro]);
        SetPlayerFacingAngle(outro, DueloOrigR[outro]);
        SetPlayerHealth(outro, 100.0);
        SetPlayerArmour(outro, 0.0);
        TogglePlayerControllable(outro, 1);
        SCM(outro, -1, "{FFCC00}DUELO:{FFFFFF} O duelo foi cancelado porque o oponente saiu.");
    }
    DueloAtivo = false;
    DueloA = -1;
    DueloB = -1;
    DueloValor = 0;
    return 1;
}

stock IniciarDuelo(desafiante, desafiado)
{
    new Float:x, Float:y, Float:z, Float:r, arma;
    if(DueloAtivo) return SCM(desafiante, -1, "SERVER: Ja existe um duelo em andamento.");
    if(!IsPlayerConnected(desafiado) || !VerificarLogin[desafiado]) return SCM(desafiante, -1, "SERVER: O jogador nao esta mais online.");
    if(GetPlayerMoney(desafiante) < DueloConviteValor[desafiado] || GetPlayerMoney(desafiado) < DueloConviteValor[desafiado])
        return SCM(desafiante, -1, "SERVER: Os dois jogadores precisam ter o valor da aposta.");
    DueloA = desafiante;
    DueloB = desafiado;
    DueloValor = DueloConviteValor[desafiado];
    arma = DueloConviteArma[desafiado];
    DueloArma = arma;
    DueloConviteDe[desafiado] = -1;
    DueloConviteValor[desafiado] = 0;
    DueloConviteArma[desafiado] = 25;
    GetPlayerPos(desafiante, DueloOrigX[desafiante], DueloOrigY[desafiante], DueloOrigZ[desafiante]);
    GetPlayerFacingAngle(desafiante, DueloOrigR[desafiante]);
    DueloOrigInt[desafiante] = GetPlayerInterior(desafiante);
    DueloOrigVW[desafiante] = GetPlayerVirtualWorld(desafiante);
    GetPlayerPos(desafiado, DueloOrigX[desafiado], DueloOrigY[desafiado], DueloOrigZ[desafiado]);
    GetPlayerFacingAngle(desafiado, DueloOrigR[desafiado]);
    DueloOrigInt[desafiado] = GetPlayerInterior(desafiado);
    DueloOrigVW[desafiado] = GetPlayerVirtualWorld(desafiado);
    GivePlayerMoney(desafiante, -DueloValor);
    GivePlayerMoney(desafiado, -DueloValor);
    DueloAtivo = true;
    x = DUELO_X - 4.0;
    y = DUELO_Y;
    z = DUELO_SPAWN_Z;
    r = 90.0;
    PosicionarNoDuelo(desafiante, x, y, r);
    PosicionarNoDuelo(desafiado, DUELO_X + 4.0, DUELO_Y, 270.0);
    ResetPlayerWeapons(desafiante);
    ResetPlayerWeapons(desafiado);
    GivePlayerWeapon(desafiante, DueloArma, 1000);
    GivePlayerWeapon(desafiado, DueloArma, 1000);
    SetPlayerArmedWeapon(desafiante, DueloArma);
    SetPlayerArmedWeapon(desafiado, DueloArma);
    SCM(desafiante, -1, "{FFCC00}DUELO:{FFFFFF} Duelo iniciado. Voce esta no lado esquerdo da arena.");
    SCM(desafiado, -1, "{FFCC00}DUELO:{FFFFFF} Duelo iniciado. Voce esta no lado direito da arena.");
    return 1;
}

stock AceitarDuelo(playerid)
{
    new desafiante = DueloConviteDe[playerid], str[160];
    if(desafiante < 0 || !IsPlayerConnected(desafiante))
    {
        DueloConviteDe[playerid] = -1;
        return SCM(playerid, -1, "SERVER: Esse convite de duelo expirou.");
    }
    format(str, sizeof(str), "{FFCC00}DUELO:{FFFFFF} %s(%d) aceitou seu desafio.", PlayerName(playerid), playerid);
    SCM(desafiante, -1, str);
    return IniciarDuelo(desafiante, playerid);
}

stock RecusarDuelo(playerid)
{
    new desafiante = DueloConviteDe[playerid];
    DueloConviteDe[playerid] = -1;
    DueloConviteValor[playerid] = 0;
    if(IsPlayerConnected(desafiante)) SCM(desafiante, -1, "{FFCC00}DUELO:{FFFFFF} O jogador recusou o desafio.");
    SCM(playerid, -1, "{FFCC00}DUELO:{FFFFFF} Convite recusado.");
    return 1;
}

CMD:duelo(playerid, params[])
{
    new id, valor, Float:x, Float:y, Float:z, str[180];
    if(!LogadoOk(playerid)) return 1;
    if(!DueloCriado) return SCM(playerid, -1, "SERVER: A arena de duelo ainda nao foi ativada pelo administrador.");
    if(DueloAtivo) return SCM(playerid, -1, "SERVER: Ja existe um duelo em andamento.");
    if(sscanf(params, "dd", id, valor))
    {
        SCM(playerid, -1, "{FFCC00}Jogadores proximos para duelo:");
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(i == playerid || !IsPlayerConnected(i) || !VerificarLogin[i]) continue;
            GetPlayerPos(i, x, y, z);
            if(IsPlayerInRangeOfPoint(playerid, 15.0, x, y, z) && GetPlayerInterior(playerid) == GetPlayerInterior(i) && GetPlayerVirtualWorld(playerid) == GetPlayerVirtualWorld(i))
            {
                format(str, sizeof(str), "ID %d - %s", i, PlayerName(i));
                SCM(playerid, -1, str);
            }
        }
        return SCM(playerid, -1, "Use: /duelo [ID] [VALOR].");
    }
    if(!AlvoOk(playerid, id) || id == playerid) return 1;
    if(valor < 1) return SCM(playerid, -1, "SERVER: A aposta precisa ser maior que zero.");
    if(DueloConviteDe[id] >= 0) return SCM(playerid, -1, "SERVER: Esse jogador ja possui um convite de duelo.");
    GetPlayerPos(id, x, y, z);
    if(!IsPlayerInRangeOfPoint(playerid, 15.0, x, y, z) || GetPlayerInterior(playerid) != GetPlayerInterior(id) || GetPlayerVirtualWorld(playerid) != GetPlayerVirtualWorld(id))
        return SCM(playerid, -1, "SERVER: O jogador precisa estar perto e no mesmo interior/mundo.");
    if(GetPlayerMoney(playerid) < valor || GetPlayerMoney(id) < valor) return SCM(playerid, -1, "SERVER: Os dois jogadores precisam ter o valor da aposta.");
    DueloConviteDe[id] = playerid;
    DueloConviteValor[id] = valor;
    DueloConviteArma[id] = 25;
    format(str, sizeof(str), "{FFCC00}DUELO:{FFFFFF} Voce desafiou %s(%d) por $%d. O jogador deve usar /aceitar.", PlayerName(id), id, valor);
    SCM(playerid, -1, str);
    format(str, sizeof(str), "{FFCC00}DUELO:{FFFFFF} %s(%d) te desafiou por $%d. Use /aceitar ou /recusar.", PlayerName(playerid), playerid, valor);
    SCM(id, -1, str);
    return 1;
}

CMD:iniciarduelo(playerid, params[])
{
    return cmd_duelo(playerid, params);
}


//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// PONTO INTERATIVO DO DUELO
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
stock DestruirPontoDuelo()
{
    if(DueloPickup != -1)
    {
        DestroyPickup(DueloPickup);
        DueloPickup = -1;
    }
    if(DueloActor != -1)
    {
        DestroyActor(DueloActor);
        DueloActor = -1;
    }
    if(DueloPontoAtivo)
    {
        Delete3DTextLabel(DueloLabel);
    }
    return 1;
}

stock SalvarDuelo()
{
    if(!DueloPontoAtivo) return 1;
    DOF2_CreateFile(ARQ_DUELO);
    DOF2_SetInt(ARQ_DUELO, "Ativo", 1);
    DOF2_SetFloat(ARQ_DUELO, "X", DueloPontoX);
    DOF2_SetFloat(ARQ_DUELO, "Y", DueloPontoY);
    DOF2_SetFloat(ARQ_DUELO, "Z", DueloPontoZ);
    DOF2_SetFloat(ARQ_DUELO, "R", DueloPontoR);
    DOF2_SetInt(ARQ_DUELO, "Interior", DueloPontoInt);
    DOF2_SetInt(ARQ_DUELO, "VirtualW", DueloPontoVW);
    DOF2_SaveFile();
    return 1;
}

stock CriarVisualPontoDuelo()
{
    DestruirPontoDuelo();
    DueloPickup = CreatePickup(1239, 1, DueloPontoX, DueloPontoY, DueloPontoZ, -1);
    DueloActor = CreateActor(11, DueloPontoX, DueloPontoY, DueloPontoZ, DueloPontoR + 180.0);
    if(DueloActor != -1)
    {
        SetActorVirtualWorld(DueloActor, DueloPontoVW);
        SetActorInvulnerable(DueloActor, true);
    }
    DueloLabel = Create3DTextLabel("{FFCC00}NPC DE DUELO\n{FFFFFF}Iniciar duelo\nClassificacao", 0xFFFFFFFF, DueloPontoX, DueloPontoY, DueloPontoZ + 1.0, 20.0, DueloPontoVW, 1);
    return 1;
}

stock CriarPontoDuelo(playerid)
{
    GetPlayerPos(playerid, DueloPontoX, DueloPontoY, DueloPontoZ);
    GetPlayerFacingAngle(playerid, DueloPontoR);
    DueloPontoInt = GetPlayerInterior(playerid);
    DueloPontoVW = GetPlayerVirtualWorld(playerid);
    DueloPontoAtivo = true;
    DueloCriado = true;
    CriarVisualPontoDuelo();
    SalvarDuelo();
    return 1;
}

stock CarregarDuelo()
{
    if(!DOF2_FileExists(ARQ_DUELO) || DOF2_GetInt(ARQ_DUELO, "Ativo") != 1) return 1;
    DueloPontoX = DOF2_GetFloat(ARQ_DUELO, "X");
    DueloPontoY = DOF2_GetFloat(ARQ_DUELO, "Y");
    DueloPontoZ = DOF2_GetFloat(ARQ_DUELO, "Z");
    DueloPontoR = DOF2_GetFloat(ARQ_DUELO, "R");
    DueloPontoInt = DOF2_GetInt(ARQ_DUELO, "Interior");
    DueloPontoVW = DOF2_GetInt(ARQ_DUELO, "VirtualW");
    DueloPontoAtivo = true;
    DueloCriado = true;
    CriarVisualPontoDuelo();
    return 1;
}

stock AbrirMenuDuelo(playerid)
{
    if(!DueloPontoAtivo) return SCM(playerid, -1, "SERVER: O ponto de duelo ainda nao foi criado.");
    ShowPlayerDialog(playerid, D_DUELO_MENU, DIALOG_STYLE_LIST, "NPC de Duelo", "Iniciar duelo\nClassificacao de duelo", "Selecionar", "Fechar");
    return 1;
}

stock MontarListaDuelo(playerid, valor)
{
    new texto[1024], linha[96], Float:x, Float:y, Float:z;
    DueloListaQtd[playerid] = 0;
    DueloUIValor[playerid] = valor;
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(i == playerid || !IsPlayerConnected(i) || !VerificarLogin[i] || Morto[i]) continue;
        if(DueloAtivo || DueloConviteDe[i] >= 0) continue;
        GetPlayerPos(i, x, y, z);
        if(!IsPlayerInRangeOfPoint(playerid, 15.0, x, y, z)) continue;
        if(GetPlayerInterior(playerid) != GetPlayerInterior(i) || GetPlayerVirtualWorld(playerid) != GetPlayerVirtualWorld(i)) continue;
        DueloListaID[playerid][DueloListaQtd[playerid]] = i;
        format(linha, sizeof(linha), "%s(%d)\n", PlayerName(i), i);
        strcat(texto, linha, sizeof(texto));
        DueloListaQtd[playerid]++;
        if(DueloListaQtd[playerid] >= MAX_PLAYERS) break;
    }
    if(DueloListaQtd[playerid] < 1)
    {
        SCM(playerid, -1, "SERVER: Nenhum jogador esta proximo do NPC de duelo.");
        return 0;
    }
    ShowPlayerDialog(playerid, D_DUELO_LISTA, DIALOG_STYLE_LIST, "Escolha o jogador", texto, "Escolher", "Voltar");
    return 1;
}

stock MostrarRankingDuelo(playerid)
{
    new texto[1400], linha[110], escolhido, melhor, bool:usado[MAX_PLAYERS];
    strcat(texto, "{FFCC00}Classificacao por vitorias\n\n", sizeof(texto));
    for(new pos = 0; pos < 10; pos++)
    {
        melhor = -1;
        for(new i = 0; i < MAX_PLAYERS; i++)
        {
            if(!IsPlayerConnected(i) || !VerificarLogin[i] || usado[i]) continue;
            if(melhor == -1 || DueloPontos[i] > DueloPontos[melhor]) melhor = i;
        }
        if(melhor == -1) break;
        escolhido = melhor;
        usado[escolhido] = true;
        format(linha, sizeof(linha), "{FFFFFF}%d. %s(%d) - {FFCC00}%d pontos\n", pos + 1, PlayerName(escolhido), escolhido, DueloPontos[escolhido]);
        strcat(texto, linha, sizeof(texto));
    }
    ShowPlayerDialog(playerid, D_DUELO_RANK, DIALOG_STYLE_MSGBOX, "Classificacao de Duelo", texto, "Fechar", "");
    return 1;
}

stock RestaurarArmasDuelo(playerid)
{
    ResetPlayerWeapons(playerid);
    for(new wi = 0; wi < MAX_ARMAS; wi++)
    {
        if(InvArma[playerid][wi] && InvMunicao[playerid][wi] > 0)
            GivePlayerWeapon(playerid, ArmaID[wi], InvMunicao[playerid][wi]);
    }
    return 1;
}


// ============================================================================
// LOJA DE ACESSORIOS - adicao nova; comandos e dados existentes preservados.
// /criaracc salva/recria o pickup na posicao atual do administrador.
CMD:criaracc(playerid, params[])
{
    if(!AdminCriacaoOk(playerid)) return 1;
    GetPlayerPos(playerid, AccLojaX, AccLojaY, AccLojaZ);
    AccLojaInt = GetPlayerInterior(playerid);
    AccLojaVW = GetPlayerVirtualWorld(playerid);
    AccLojaAtiva = true;
    SalvarLojaAcc();
    CriarVisualLojaAcc();
    SCM(playerid, -1, "{2E8B57}ACESSORIOS:{FFFFFF} Loja criada nesta posicao. Cada acessorio custa $1.000.");
    return 1;
}

stock CarregarLojaAcc()
{
    if(!DOF2_FileExists(ARQ_ACC_LOJA)) return 1;
    if(DOF2_GetInt(ARQ_ACC_LOJA, "Ativa") != 1) return 1;
    AccLojaX = DOF2_GetFloat(ARQ_ACC_LOJA, "X");
    AccLojaY = DOF2_GetFloat(ARQ_ACC_LOJA, "Y");
    AccLojaZ = DOF2_GetFloat(ARQ_ACC_LOJA, "Z");
    AccLojaInt = DOF2_GetInt(ARQ_ACC_LOJA, "Interior");
    AccLojaVW = DOF2_GetInt(ARQ_ACC_LOJA, "VirtualWorld");
    AccLojaAtiva = true;
    CriarVisualLojaAcc();
    return 1;
}

stock SalvarLojaAcc()
{
    if(!DOF2_FileExists(ARQ_ACC_LOJA)) DOF2_CreateFile(ARQ_ACC_LOJA);
    DOF2_SetInt(ARQ_ACC_LOJA, "Ativa", 1);
    DOF2_SetFloat(ARQ_ACC_LOJA, "X", AccLojaX);
    DOF2_SetFloat(ARQ_ACC_LOJA, "Y", AccLojaY);
    DOF2_SetFloat(ARQ_ACC_LOJA, "Z", AccLojaZ);
    DOF2_SetInt(ARQ_ACC_LOJA, "Interior", AccLojaInt);
    DOF2_SetInt(ARQ_ACC_LOJA, "VirtualWorld", AccLojaVW);
    DOF2_SaveFile();
    return 1;
}

stock CriarVisualLojaAcc()
{
    if(IsValidDynamicPickup(AccLojaPickup)) DestroyDynamicPickup(AccLojaPickup);
    if(IsValidDynamic3DTextLabel(AccLojaLabel)) DestroyDynamic3DTextLabel(AccLojaLabel);
    AccLojaPickup = CreateDynamicPickup(1274, 1, AccLojaX, AccLojaY, AccLojaZ, AccLojaVW, AccLojaInt);
    AccLojaLabel = CreateDynamic3DTextLabel("{FFCC00}Loja de Acessorios\n{FFFFFF}Pise para comprar", -1, AccLojaX, AccLojaY, AccLojaZ + 0.7, 12.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, AccLojaVW, AccLojaInt);
    return 1;
}

stock AbrirLojaAcc(playerid, pagina)
{
    new texto[1500], linha[120], inicio, fim, total;
    if(!VerificarLogin[playerid]) return SCM(playerid, -1, "ACESSORIOS: Faca login primeiro.");
    if(!AccLojaAtiva || GetPlayerInterior(playerid) != AccLojaInt || GetPlayerVirtualWorld(playerid) != AccLojaVW || !IsPlayerInRangeOfPoint(playerid, 5.0, AccLojaX, AccLojaY, AccLojaZ))
        return SCM(playerid, -1, "ACESSORIOS: Chegue perto do pickup da loja.");
    total = (MAX_ACC_MODELOS + ACC_PAGINA_ITENS - 1) / ACC_PAGINA_ITENS;
    if(pagina < 0) pagina = 0;
    if(pagina >= total) pagina = total - 1;
    AccLojaPagina[playerid] = pagina;
    inicio = pagina * ACC_PAGINA_ITENS;
    fim = inicio + ACC_PAGINA_ITENS;
    if(fim > MAX_ACC_MODELOS) fim = MAX_ACC_MODELOS;
    texto[0] = 0;
    for(new i = inicio; i < fim; i++)
    {
        if(AccModelos[i] == 3137) format(linha, sizeof(linha), "Cinturao variante Bulletbelt2 (ID 3137) - $%d\n", ACC_PRECO);
        else if(AccModelos[i] == 13740) format(linha, sizeof(linha), "Cinturao variante obj68_bulletbelt (ID 13740) - $%d\n", ACC_PRECO);
        else if(AccModelos[i] == 13896) format(linha, sizeof(linha), "Pochete rosa SM_acc_pinkstyle (ID 13896) - $%d\n", ACC_PRECO);
        else if(AccModelos[i] == 3235) format(linha, sizeof(linha), "Pochete CovertPouch (ID 3235) - $%d\n", ACC_PRECO);
        else if(AccModelos[i] == 13725) format(linha, sizeof(linha), "Cabeca Marshmallow (ID 13725) - $%d\n", ACC_PRECO);
        else if(AccModelos[i] == 13899) format(linha, sizeof(linha), "Aguia (ID 13899) - $%d\n", ACC_PRECO);
        else if(AccModelos[i] == 13976) format(linha, sizeof(linha), "Cabeca Caracol (ID 13976) - $%d\n", ACC_PRECO);
        else format(linha, sizeof(linha), "%d - %s - $%d\n", AccModelos[i], AccNomes[i], ACC_PRECO);
        strcat(texto, linha, sizeof(texto));
    }
    if(pagina > 0) strcat(texto, "<< Pagina anterior\n", sizeof(texto));
    if(pagina + 1 < total) strcat(texto, ">> Proxima pagina\n", sizeof(texto));
    new titulo[64];
    format(titulo, sizeof(titulo), "Acessorios (%d/%d) - $%d cada", pagina + 1, total, ACC_PRECO);
    ShowPlayerDialog(playerid, D_ACC_LOJA, DIALOG_STYLE_LIST, titulo, texto, "Comprar", "Fechar");
    return 1;
}

stock ResponderLojaAcc(playerid, response, listitem)
{
    if(!response) return 1;
    if(!AccLojaAtiva || GetPlayerInterior(playerid) != AccLojaInt || GetPlayerVirtualWorld(playerid) != AccLojaVW || !IsPlayerInRangeOfPoint(playerid, 5.0, AccLojaX, AccLojaY, AccLojaZ))
        return SCM(playerid, -1, "ACESSORIOS: Voce precisa estar perto da loja para comprar.");
    new pagina = AccLojaPagina[playerid];
    new inicio = pagina * ACC_PAGINA_ITENS;
    new fim = inicio + ACC_PAGINA_ITENS;
    if(fim > MAX_ACC_MODELOS) fim = MAX_ACC_MODELOS;
    new itens = fim - inicio;
    if(listitem < itens) return ComprarAcc(playerid, inicio + listitem);
    new nav = itens;
    if(pagina > 0)
    {
        if(listitem == nav) return AbrirLojaAcc(playerid, pagina - 1);
        nav++;
    }
    if(pagina + 1 < (MAX_ACC_MODELOS + ACC_PAGINA_ITENS - 1) / ACC_PAGINA_ITENS && listitem == nav)
        return AbrirLojaAcc(playerid, pagina + 1);
    return 1;
}

stock IndiceAcc(modelo)
{
    for(new i = 0; i < MAX_ACC_MODELOS; i++) if(AccModelos[i] == modelo) return i;
    return -1;
}

stock ConfigurarOffsetsPadraoAcc()
{
    for(new i = 0; i < MAX_ACC_MODELOS; i++)
    {
        AccTransform[i][0] = 0.0; AccTransform[i][1] = 0.0; AccTransform[i][2] = 0.0;
        AccTransform[i][3] = 0.0; AccTransform[i][4] = 0.0; AccTransform[i][5] = 0.0;
        AccTransform[i][6] = 1.0; AccTransform[i][7] = 1.0; AccTransform[i][8] = 1.0;
        if(AccOssos[i] == 2) continue;
        // A maioria dos objetos de corpo fica na frente e ligeiramente acima do centro do torso.
        AccTransform[i][1] = 0.10;
        AccTransform[i][2] = 0.06;
        // Mochilas, bolsas e armas de costas ficam atras do corpo.
        if(strfind(AccNomes[i], "back", true) != -1 || strfind(AccNomes[i], "bag", true) != -1 ||
            strfind(AccNomes[i], "backpack", true) != -1 || strfind(AccNomes[i], "wings", true) != -1 ||
            strfind(AccNomes[i], "bp", true) != -1 || strfind(AccNomes[i], "katana", true) != -1 ||
            strfind(AccNomes[i], "sword", true) != -1 || strfind(AccNomes[i], "rifle", true) != -1 ||
            strfind(AccNomes[i], "guitar", true) != -1 || strfind(AccNomes[i], "drone", true) != -1)
        {
            AccTransform[i][1] = -0.12;
            AccTransform[i][2] = 0.02;
        }
    }
    // Bandoleiras/cinturoes na frente do peito.
    new i = IndiceAcc(3137); if(i >= 0) { AccTransform[i][1] = 0.12; AccTransform[i][2] = 0.15; }
    i = IndiceAcc(13740); if(i >= 0) { AccTransform[i][1] = 0.12; AccTransform[i][2] = 0.15; }
    // Pochete rosa fica a frente, mais baixa, na linha da cintura.
    i = IndiceAcc(13896); if(i >= 0) { AccTransform[i][1] = 0.12; AccTransform[i][2] = -0.14; }
    // A outra pochete tambem recebe um ponto frontal de cintura.
    i = IndiceAcc(3235); if(i >= 0) { AccTransform[i][1] = 0.12; AccTransform[i][2] = -0.14; }
    return 1;
}

stock CarregarOffsetsAcc()
{
    if(!DOF2_FileExists(ARQ_ACC_LOJA)) return 1;
    new chave[32];
    for(new i = 0; i < MAX_ACC_MODELOS; i++)
    {
        format(chave, sizeof(chave), "M%d_Custom", AccModelos[i]);
        if(DOF2_GetInt(ARQ_ACC_LOJA, chave) != 1) continue;
        for(new campo = 0; campo < 9; campo++)
        {
            format(chave, sizeof(chave), "M%d_T%d", AccModelos[i], campo);
            AccTransform[i][campo] = DOF2_GetFloat(ARQ_ACC_LOJA, chave);
        }
        format(chave, sizeof(chave), "M%d_Bone", AccModelos[i]);
        AccOssos[i] = DOF2_GetInt(ARQ_ACC_LOJA, chave);
    }
    return 1;
}

stock SalvarOffsetsAcc(indice)
{
    if(indice < 0 || indice >= MAX_ACC_MODELOS) return 0;
    if(!DOF2_FileExists(ARQ_ACC_LOJA)) DOF2_CreateFile(ARQ_ACC_LOJA);
    new chave[32];
    format(chave, sizeof(chave), "M%d_Custom", AccModelos[indice]);
    DOF2_SetInt(ARQ_ACC_LOJA, chave, 1);
    for(new campo = 0; campo < 9; campo++)
    {
        format(chave, sizeof(chave), "M%d_T%d", AccModelos[indice], campo);
        DOF2_SetFloat(ARQ_ACC_LOJA, chave, AccTransform[indice][campo]);
    }
    format(chave, sizeof(chave), "M%d_Bone", AccModelos[indice]);
    DOF2_SetInt(ARQ_ACC_LOJA, chave, AccOssos[indice]);
    DOF2_SaveFile();
    return 1;
}

stock AplicarAcc(playerid, slot, modelo, osso)
{
    new ai = IndiceAcc(modelo);
    if(ai < 0) return 0;
    SetPlayerAttachedObject(playerid, slot, modelo, osso,
        AccTransform[ai][0], AccTransform[ai][1], AccTransform[ai][2],
        AccTransform[ai][3], AccTransform[ai][4], AccTransform[ai][5],
        AccTransform[ai][6], AccTransform[ai][7], AccTransform[ai][8]);
    return 1;
}

stock RemoverTodosAcc(playerid)
{
    new qtd;
    for(new slot = 0; slot < MAX_ACC_SLOTS; slot++)
    {
        if(AccModeloEquipado[playerid][slot] > 0)
        {
            RemovePlayerAttachedObject(playerid, slot);
            AccModeloEquipado[playerid][slot] = 0;
            AccOssoEquipado[playerid][slot] = 0;
            qtd++;
        }
    }
    if(VerificarLogin[playerid]) SalvarDados(playerid);
    new msg[120];
    format(msg, sizeof(msg), "ACESSORIOS: %d acessorio(s) removido(s). A compra nao e reembolsada.", qtd);
    SCM(playerid, -1, msg);
    return 1;
}
CMD:removeracc(playerid, params[]) return RemoverTodosAcc(playerid);
CMD:removertodosacc(playerid, params[]) return RemoverTodosAcc(playerid);

CMD:ajustaracc(playerid, params[])
{
    if(!AdminOk(playerid)) return 1;
    new slot;
    if(sscanf(params, "d", slot) || slot < 1 || slot > MAX_ACC_SLOTS)
        return SCM(playerid, -1, "Uso: /ajustaracc [slot 1-10]. Use somente em um acessorio que voce esteja usando.");
    slot--;
    if(AccModeloEquipado[playerid][slot] == 0 || !IsPlayerAttachedObjectSlotUsed(playerid, slot))
        return SCM(playerid, -1, "ACESSORIOS: Esse slot nao tem um acessorio da loja equipado.");
    if(!EditAttachedObject(playerid, slot)) return SCM(playerid, -1, "ACESSORIOS: Nao foi possivel abrir o editor desse slot.");
    SCM(playerid, -1, "ACESSORIOS: Ajuste no seu personagem e confirme em Salvar. A posicao sera aplicada a esse modelo para todos.");
    return 1;
}

stock ComprarAcc(playerid, indice)
{
    if(indice < 0 || indice >= MAX_ACC_MODELOS) return 1;
    if(GetPlayerMoney(playerid) < ACC_PRECO) return SCM(playerid, -1, "ACESSORIOS: Voce precisa de $1.000.");
    new modelo = AccModelos[indice], slot = -1;
    for(new i = 0; i < MAX_ACC_SLOTS; i++)
    {
        if(AccModeloEquipado[playerid][i] == modelo) return SCM(playerid, -1, "ACESSORIOS: Voce ja esta usando esse acessorio.");
        if(slot == -1 && AccModeloEquipado[playerid][i] == 0) slot = i;
    }
    if(slot == -1) return SCM(playerid, -1, "ACESSORIOS: Limite de 10 acessorios equipados atingido.");
    new osso = AccOssos[indice];
    if(!AplicarAcc(playerid, slot, modelo, osso)) return SCM(playerid, -1, "ACESSORIOS: Falha ao equipar esse modelo.");
    GivePlayerMoney(playerid, -ACC_PRECO);
    AccModeloEquipado[playerid][slot] = modelo;
    AccOssoEquipado[playerid][slot] = osso;
    SalvarDados(playerid);
    if(modelo == 3137) SCM(playerid, -1, "{2E8B57}ACESSORIOS:{FFFFFF} Cinturao Bulletbelt2 comprado e equipado agora.");
    else if(modelo == 13740) SCM(playerid, -1, "{2E8B57}ACESSORIOS:{FFFFFF} Cinturao obj68_bulletbelt comprado e equipado agora.");
    else if(modelo == 13896) SCM(playerid, -1, "{2E8B57}ACESSORIOS:{FFFFFF} Pochete rosa comprada e equipada agora.");
    else SCM(playerid, -1, "{2E8B57}ACESSORIOS:{FFFFFF} Acessorio comprado por $1.000 e equipado agora.");
    return 1;
}

stock ReequiparAccs(playerid)
{
    for(new i = 0; i < MAX_ACC_SLOTS; i++)
    {
        if(AccModeloEquipado[playerid][i] > 0)
            AplicarAcc(playerid, i, AccModeloEquipado[playerid][i], AccOssoEquipado[playerid][i]);
    }
    return 1;
}
// ============================================================================

// ================= EMPREGOS DE CONSTRUCAO E MINA =================
stock CriarPickupsServico()
{
    gServicoPickup[0] = CreatePickup(1239, 1, 23.5745, 911.1345, 1012.0000, -1); // HP
    gServicoPickup[1] = CreatePickup(1239, 1, 86.0235, 1044.7183, 1012.0000, -1); // EB
    gServicoPickup[2] = CreatePickup(1239, 1, 1358.0815, -1112.2188, 1395.0388, -1); // PF
    gServicoLabel[0] = Create3DTextLabel("{FF69B4}HP\n{FFFFFF}Pise para iniciar/sair de servico", -1, 23.5745, 911.1345, 1012.7000, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    gServicoLabel[1] = Create3DTextLabel("{4169E1}EB\n{FFFFFF}Pise para iniciar/sair de servico", -1, 86.0235, 1044.7183, 1012.7000, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    gServicoLabel[2] = Create3DTextLabel("{1E90FF}PF\n{FFFFFF}Pise para iniciar/sair de servico", -1, 1358.0815, -1112.2188, 1395.7000, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0);
    return 1;
}
stock ExercicioServicoEB(playerid)
{
    new str[144];
    if(!VerificarLogin[playerid]) return 1;
    if(info[playerid][Org] != ORG_EB) return SCM(playerid, -1, "SERVER: Apenas membros do EB podem usar este pickup.");
    if(EBTrab[playerid])
    {
        EBTrab[playerid] = false;
        if(SkinEBAntes[playerid] > 0) SetPlayerSkin(playerid, SkinEBAntes[playerid]);
        format(str, sizeof(str), "{4169E1}EB:{FFFFFF} %s(%d) saiu de servico.", PlayerName(playerid), playerid);
    }
    else
    {
        SkinEBAntes[playerid] = GetPlayerSkin(playerid);
        EBTrab[playerid] = true;
        AplicarSkinCargoOrg(playerid);
        format(str, sizeof(str), "{4169E1}EB:{FFFFFF} %s(%d) entrou em servico com a skin do cargo.", PlayerName(playerid), playerid);
    }
    MensagemOrg(ORG_EB, str);
    return 1;
}
stock ServicoTratarPickup(playerid, pickupid)
{
    if(pickupid == gServicoPickup[0])
    {
        return MedicoServico(playerid);
    }
    if(pickupid == gServicoPickup[1])
    {
        return ExercicioServicoEB(playerid);
    }
    if(pickupid == gServicoPickup[2])
    {
        return PolicialServico(playerid);
    }
    return 0;
}

stock EmpregosCriarPontos()
{
    new texto[96], limite;
    for(new e = 0; e < 2; e++)
    {
        gEmpregoPickup[e] = CreatePickup(1239, 1,
            gEmpregoPos[e][0][0], gEmpregoPos[e][0][1], gEmpregoPos[e][0][2], gEmpregoVW[e]);
        gEmpregoActor[e] = CreateActor(192,
            gEmpregoPos[e][0][0], gEmpregoPos[e][0][1], gEmpregoPos[e][0][2], 0.0);
        SetActorVirtualWorld(gEmpregoActor[e], gEmpregoVW[e]);
        SetActorInvulnerable(gEmpregoActor[e], true);

        limite = (e == 0) ? 3 : 4;
        for(new p = 0; p < limite; p++)
        {
            if(p == 0)
            {
                if(e == 0) format(texto, sizeof(texto), "EMPREGO DE CONSTRUCAO\nPise no pickup para conversar");
                else format(texto, sizeof(texto), "EMPREGO DE MINA\nPise no pickup para conversar");
            }
            else if(e == 0 && p == 1) format(texto, sizeof(texto), "CONSTRUCAO\nPonto de coleta");
            else if(e == 0 && p == 2) format(texto, sizeof(texto), "CONSTRUCAO\nPonto de entrega");
            else if(e == 1 && p == 1) format(texto, sizeof(texto), "MINA\nColeta 1");
            else if(e == 1 && p == 2) format(texto, sizeof(texto), "MINA\nColeta 2");
            else format(texto, sizeof(texto), "MINA\nPonto de entrega");

            gEmpregoLabel[e][p] = CreateDynamic3DTextLabel(texto, 0xFFFFFFFF,
                gEmpregoPos[e][p][0], gEmpregoPos[e][p][1], gEmpregoPos[e][p][2] + 0.7,
                18.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0,
                gEmpregoVW[e], gEmpregoInterior[e], -1);
        }
    }
    return 1;
}

stock EmpregoRemoverObjeto(playerid)
{
    new slot = gEmpregoObjetoSlot[playerid];
    if(slot >= 0 && slot < 10 && IsPlayerAttachedObjectSlotUsed(playerid, slot))
        RemovePlayerAttachedObject(playerid, slot);
    gEmpregoObjetoSlot[playerid] = -1;
    return 1;
}
stock EmpregoAnexarObjeto(playerid, modelo, bool:saco)
{
    EmpregoRemoverObjeto(playerid);
    for(new slot = 0; slot < 10; slot++)
    {
        if(IsPlayerAttachedObjectSlotUsed(playerid, slot)) continue;
        gEmpregoObjetoSlot[playerid] = slot;
        if(saco)
            SetPlayerAttachedObject(playerid, slot, modelo, 6, 0.16, 0.04, 0.02, -10.0, 90.0, 0.0, 0.45, 0.45, 0.45);
        else
            SetPlayerAttachedObject(playerid, slot, modelo, 6, 0.09, 0.03, -0.02, 180.0, 0.0, 90.0, 0.85, 0.85, 0.85);
        return 1;
    }
    SendClientMessage(playerid, -1, "Nao ha espaco livre para anexar o objeto do emprego; libere um slot de acessorio.");
    return 0;
}
stock EmpregoLimparAnimacao(playerid, bool:limparAnimacao = true)
{
    if(gEmpregoTimer[playerid] != 0)
    {
        KillTimer(gEmpregoTimer[playerid]);
        gEmpregoTimer[playerid] = 0;
    }
    EmpregoRemoverObjeto(playerid);
    if(limparAnimacao && IsPlayerConnected(playerid)) ClearAnimations(playerid, 1);
    return 1;
}
stock EmpregoMarcarCheckpoint(playerid, local)
{
    new e = gEmpregoAtual[playerid] - 1;
    if(e < 0 || e > 1) return 0;
    SetPlayerCheckpoint(playerid,
        gEmpregoPos[e][local][0], gEmpregoPos[e][local][1], gEmpregoPos[e][local][2], 3.5);
    return 1;
}
stock EmpregoTratarPickup(playerid, pickupid)
{
    for(new e = 0; e < 2; e++)
    {
        if(pickupid != gEmpregoPickup[e]) continue;
        if(GetPlayerInterior(playerid) != gEmpregoInterior[e] || GetPlayerVirtualWorld(playerid) != gEmpregoVW[e])
            return SendClientMessage(playerid, -1, "Esse emprego fica em outro interior/mundo.");
        if(gEmpregoAtual[playerid] != EMPREGO_NENHUM)
            return SendClientMessage(playerid, -1, "Voce ja esta trabalhando. Use /terminarturno antes de trocar de emprego.");
        gEmpregoPendente[playerid] = e + 1;
        if(e == 0)
            ShowPlayerDialog(playerid, DIALOG_EMPREGO_TRABALHO, DIALOG_STYLE_MSGBOX,
                "Emprego de construcao", "Quer trabalhar na construcao?", "Sim", "Nao");
        else
            ShowPlayerDialog(playerid, DIALOG_EMPREGO_TRABALHO, DIALOG_STYLE_MSGBOX,
                "Emprego de mina", "Quer trabalhar na mina?", "Sim", "Nao");
        return 1;
    }
    return 0;
}
stock EmpregoTratarDialog(playerid, dialogid, response)
{
    if(dialogid != DIALOG_EMPREGO_TRABALHO) return 0;
    if(!response)
    {
        gEmpregoPendente[playerid] = EMPREGO_NENHUM;
        return 1;
    }
    if(gEmpregoPendente[playerid] < EMPREGO_CONSTRUCAO || gEmpregoPendente[playerid] > EMPREGO_MINA)
        return 1;
    if(gEmpregoAtual[playerid] != EMPREGO_NENHUM)
    {
        gEmpregoPendente[playerid] = EMPREGO_NENHUM;
        SendClientMessage(playerid, -1, "Voce ja esta em um emprego.");
        return 1;
    }
    gEmpregoAtual[playerid] = gEmpregoPendente[playerid];
    gEmpregoPendente[playerid] = EMPREGO_NENHUM;
    if(gEmpregoAtual[playerid] == EMPREGO_CONSTRUCAO)
    {
        gEmpregoEtapa[playerid] = EMPREGO_CONSTR_COLETAR;
        EmpregoMarcarCheckpoint(playerid, 1);
        SendClientMessage(playerid, -1, "CONSTRUCAO: Va ao checkpoint para pegar o saco.");
    }
    else
    {
        gEmpregoEtapa[playerid] = EMPREGO_MINA_COLETAR1;
        EmpregoMarcarCheckpoint(playerid, 1);
        SendClientMessage(playerid, -1, "MINA: Va ao primeiro ponto para cavar e depois entregar.");
    }
    return 1;
}
public EmpregoFinalizarAnimacao(playerid)
{
    gEmpregoTimer[playerid] = 0;
    if(!IsPlayerConnected(playerid) || gEmpregoAtual[playerid] == EMPREGO_NENHUM) return 1;
    if(gEmpregoEtapa[playerid] == EMPREGO_CONSTR_DESCARREGANDO)
    {
        EmpregoRemoverObjeto(playerid);
        ClearAnimations(playerid, 1);
        GivePlayerMoney(playerid, 180);
        gEmpregoEtapa[playerid] = EMPREGO_CONSTR_COLETAR;
        EmpregoMarcarCheckpoint(playerid, 1);
        SendClientMessage(playerid, -1, "CONSTRUCAO: Saco entregue. Voce recebeu R$180. Volte para coletar.");
    }
    else if(gEmpregoEtapa[playerid] == EMPREGO_MINA_CAVANDO1 || gEmpregoEtapa[playerid] == EMPREGO_MINA_CAVANDO2)
    {
        new localEntrega = (gEmpregoEtapa[playerid] == EMPREGO_MINA_CAVANDO1) ? EMPREGO_MINA_ENTREGAR1 : EMPREGO_MINA_ENTREGAR2;
        EmpregoRemoverObjeto(playerid);
        ClearAnimations(playerid, 1);
        gEmpregoEtapa[playerid] = localEntrega;
        EmpregoMarcarCheckpoint(playerid, 3);
        SendClientMessage(playerid, -1, "MINA: Escavacao concluida. Leve o material ao ponto de entrega.");
    }
    return 1;
}
stock EmpregoTratarCheckpoint(playerid)
{
    if(gEmpregoAtual[playerid] == EMPREGO_NENHUM) return 0;
    if(gEmpregoEtapa[playerid] == EMPREGO_CONSTR_DESCARREGANDO ||
        gEmpregoEtapa[playerid] == EMPREGO_MINA_CAVANDO1 || gEmpregoEtapa[playerid] == EMPREGO_MINA_CAVANDO2)
        return 1;

    new e = gEmpregoAtual[playerid] - 1;
    new local = 1;
    if(gEmpregoAtual[playerid] == EMPREGO_CONSTRUCAO)
    {
        if(gEmpregoEtapa[playerid] == EMPREGO_CONSTR_ENTREGAR) local = 2;
    }
    else
    {
        if(gEmpregoEtapa[playerid] == EMPREGO_MINA_COLETAR2) local = 2;
        else if(gEmpregoEtapa[playerid] == EMPREGO_MINA_ENTREGAR1 || gEmpregoEtapa[playerid] == EMPREGO_MINA_ENTREGAR2) local = 3;
    }
    if(GetPlayerInterior(playerid) != gEmpregoInterior[e] || GetPlayerVirtualWorld(playerid) != gEmpregoVW[e] ||
        !IsPlayerInRangeOfPoint(playerid, 5.0,
            gEmpregoPos[e][local][0], gEmpregoPos[e][local][1], gEmpregoPos[e][local][2]))
    {
        EmpregoMarcarCheckpoint(playerid, local);
        return 1;
    }
    if(gEmpregoAtual[playerid] == EMPREGO_CONSTRUCAO)
    {
        if(gEmpregoEtapa[playerid] == EMPREGO_CONSTR_COLETAR)
        {
            gEmpregoEtapa[playerid] = EMPREGO_CONSTR_CARREGANDO;
            EmpregoAnexarObjeto(playerid, EMPREGO_MODELO_SACO, true);
            ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.1, true, false, false, false, 0, 1);
            gEmpregoEtapa[playerid] = EMPREGO_CONSTR_ENTREGAR;
            EmpregoMarcarCheckpoint(playerid, 2);
            SendClientMessage(playerid, -1, "CONSTRUCAO: Pegou o saco. Leve-o ao ponto de entrega.");
        }
        else if(gEmpregoEtapa[playerid] == EMPREGO_CONSTR_ENTREGAR)
        {
            DisablePlayerCheckpoint(playerid);
            gEmpregoEtapa[playerid] = EMPREGO_CONSTR_DESCARREGANDO;
            ApplyAnimation(playerid, "CARRY", "putdwn", 4.1, false, false, false, false, EMPREGO_DURACAO_DESCARGA, 1);
            gEmpregoTimer[playerid] = SetTimerEx("EmpregoFinalizarAnimacao", EMPREGO_DURACAO_DESCARGA, false, "i", playerid);
            SendClientMessage(playerid, -1, "CONSTRUCAO: Descarregando o saco...");
        }
        return 1;
    }
    if(gEmpregoEtapa[playerid] == EMPREGO_MINA_COLETAR1 || gEmpregoEtapa[playerid] == EMPREGO_MINA_COLETAR2)
    {
        new primeira = (gEmpregoEtapa[playerid] == EMPREGO_MINA_COLETAR1);
        DisablePlayerCheckpoint(playerid);
        gEmpregoEtapa[playerid] = primeira ? EMPREGO_MINA_CAVANDO1 : EMPREGO_MINA_CAVANDO2;
        EmpregoAnexarObjeto(playerid, EMPREGO_MODELO_FERRAMENTA, false);
        ApplyAnimation(playerid, "CHAINSAW", "CSAW_G", 4.1, true, false, false, false, 0, 1);
        gEmpregoTimer[playerid] = SetTimerEx("EmpregoFinalizarAnimacao", EMPREGO_DURACAO_CAVAR, false, "i", playerid);
        SendClientMessage(playerid, -1, "MINA: Cavando no ponto de coleta...");
    }
    else if(gEmpregoEtapa[playerid] == EMPREGO_MINA_ENTREGAR1 || gEmpregoEtapa[playerid] == EMPREGO_MINA_ENTREGAR2)
    {
        new primeiraEntrega = (gEmpregoEtapa[playerid] == EMPREGO_MINA_ENTREGAR1);
        GivePlayerMoney(playerid, 350);
        if(primeiraEntrega)
        {
            gEmpregoEtapa[playerid] = EMPREGO_MINA_COLETAR2;
            EmpregoMarcarCheckpoint(playerid, 2);
            SendClientMessage(playerid, -1, "MINA: Entrega concluida. Voce recebeu R$350. Siga para a segunda coleta.");
        }
        else
        {
            gEmpregoEtapa[playerid] = EMPREGO_MINA_COLETAR1;
            EmpregoMarcarCheckpoint(playerid, 1);
            SendClientMessage(playerid, -1, "MINA: Entrega concluida. Voce recebeu R$350. Volte para a primeira coleta.");
        }
    }
    return 1;
}
CMD:terminarturno(playerid, params[])
{
    #pragma unused params
    if(gEmpregoAtual[playerid] == EMPREGO_NENHUM)
        return SendClientMessage(playerid, -1, "Voce nao esta trabalhando.");
    EmpregoLimparAnimacao(playerid);
    gEmpregoAtual[playerid] = EMPREGO_NENHUM;
    gEmpregoEtapa[playerid] = EMPREGO_ETAPA_NENHUMA;
    gEmpregoPendente[playerid] = EMPREGO_NENHUM;
    DisablePlayerCheckpoint(playerid);
    return SendClientMessage(playerid, -1, "Voce encerrou o turno, removeu o checkpoint e liberou os objetos do emprego.");
}
