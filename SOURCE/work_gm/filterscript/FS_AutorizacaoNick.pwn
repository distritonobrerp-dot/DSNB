#include <a_samp>

#define NICK_AUTORIZADO "Diniz_rpk"
#define TEMPO_ATE_KICK 1000

forward KickJogadorNaoAutorizado(playerid);

public OnFilterScriptInit()
{
    print("[FS_AutorizacaoNick] Ativo. Nick autorizado: Diniz_rpk");
    return 1;
}

public OnPlayerConnect(playerid)
{
    new nick[MAX_PLAYER_NAME + 1];
    GetPlayerName(playerid, nick, sizeof(nick));

    // Comparação exata, incluindo maiúsculas/minúsculas.
    if(strcmp(nick, NICK_AUTORIZADO, false) != 0)
    {
        SendClientMessage(playerid, 0xFF3333FF, "Você não é permitido entrar no servidor.");
        SetTimerEx("KickJogadorNaoAutorizado", TEMPO_ATE_KICK, false, "i", playerid);
    }
    return 1;
}

public KickJogadorNaoAutorizado(playerid)
{
    if(IsPlayerConnected(playerid)) Kick(playerid);
    return 1;
}
