#include "macros/scrcmd.inc"
#include "constants/npc_trades.h"
#include "res/text/bank/floaroma_town_middle_house.h"


    ScriptEntry FloaromaTownMiddleHouse_ExpertM
    ScriptEntry FloaromaTownMiddleHouse_Trade
    ScriptEntry FloaromaTownMiddleHouse_Empty0
    ScriptEntry FloaromaTownMiddleHouse_Empty1
    ScriptEntry FloaromaTownMiddleHouse_Empty2
    ScriptEntry FloaromaTownMiddleHouse_Empty3
    ScriptEntry FloaromaTownMiddleHouse_Empty4
    ScriptEntry FloaromaTownMiddleHouse_Empty5
    ScriptEntryEnd


FloaromaTownMiddleHouse_ExpertM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08B6, FloaromaTownMiddleHouse_ExpertMAlreadyGaveTM
    Message FloaromaTownMiddleHouse_Text_AerialAceTM
    SetVar VAR_0x8004, ITEM_TM40
    SetVar VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    Message FloaromaTownMiddleHouse_Text_AerialAceDescription
    WaitButton
    CloseMessage
    SetFlag 0x08B6
    ReleaseAll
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

FloaromaTownMiddleHouse_Empty0:
    End

FloaromaTownMiddleHouse_Empty1:
    End

FloaromaTownMiddleHouse_Empty2:
    End

FloaromaTownMiddleHouse_Empty3:
    End

FloaromaTownMiddleHouse_Empty4:
    End

FloaromaTownMiddleHouse_Empty5:
    End

FloaromaTownMiddleHouse_ExpertMAlreadyGaveTM:
    Message FloaromaTownMiddleHouse_Text_ExpertMRepeat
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

FloaromaTownMiddleHouse_DeclineTrade:
    Message FloaromaTownMiddleHouse_Text_DeclineTrade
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
