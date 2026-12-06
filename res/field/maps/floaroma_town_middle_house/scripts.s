#include "macros/scrcmd.inc"
#include "constants/npc_trades.h"
#include "res/text/bank/floaroma_town_middle_house.h"


    ScriptEntry FloaromaTownMiddleHouse_ExpertM
    ScriptEntry FloaromaTownMiddleHouse_Trade
    ScriptEntryEnd

FloaromaTownMiddleHouse_ExpertM:
    NPCMessage FloaromaTownMiddleHouse_Text_ExpertMIntro
    End

FloaromaTownMiddleHouse_Trade:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_TRADED_FOR_GASPAR_HAUNTER, FloaromaTownMiddleHouse_WeGotToBeFriends
    Message FloaromaTownMiddleHouse_Text_AskTradeCherubiForSkorupi
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, FloaromaTownMiddleHouse_TryTrade
    GoTo FloaromaTownMiddleHouse_DeclineTrade
    End

FloaromaTownMiddleHouse_TryTrade:
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    SelectPokemonToTrade
    FadeScreenIn
    WaitFadeScreen
    GoToIfEq VAR_RESULT, PARTY_SLOT_NONE, FloaromaTownMiddleHouse_DeclineTrade
    InitNPCTrade NPC_TRADE_GASPAR_HAUNTER
    SetVar VAR_0x8004, VAR_RESULT
    GetPartyMonSpecies VAR_0x8004, VAR_0x8005
    GetNPCTradeRequestedSpecies VAR_RESULT
    GoToIfNe VAR_0x8005, VAR_RESULT, FloaromaTownMiddleHouse_AskedForCherubi
    StartNPCTrade VAR_0x8004
    FinishNPCTrade
    SetFlag FLAG_TRADED_FOR_GASPAR_HAUNTER
    Message FloaromaTownMiddleHouse_Text_TradeSkorupi
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownMiddleHouse_AskedForCherubi:
    FinishNPCTrade
    Message FloaromaTownMiddleHouse_Text_AskedForCherubi
    WaitButton
    CloseMessage
    ReleaseAll
    End
FloaromaTownMiddleHouse_DeclineTrade:
    Message FloaromaTownMiddleHouse_Text_DeclineTrade
    WaitButton
    CloseMessage
    ReleaseAll
    End
FloaromaTownMiddleHouse_WeGotToBeFriends:
    Message FloaromaTownMiddleHouse_Text_WeGotToBeFriends
    WaitButton
    CloseMessage
    ReleaseAll
    End
