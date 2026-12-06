#include "macros/scrcmd.inc"
#include "res/text/bank/route_208_gate_to_hearthome_city.h"
#include "res/field/maps/locals/route_208_gate_to_hearthome_city.h"


    ScriptEntry Route208GateToHearthomeCity_PokemonBreederM
    ScriptEntry Route208GateToHearthomeCity_MiddleAgedWoman
    ScriptEntry Route208GateToHearthomeCity_Clefairy
    ScriptEntry Route208GateToHearthomeCity_AaronCoordinate
    ScriptEntryEnd

Route208GateToHearthomeCity_PokemonBreederM:
    NPCMessage Route208GateToHearthomeCity_Text_HearthomeCityGreatPlace
    End

Route208GateToHearthomeCity_MiddleAgedWoman:
    NPCMessage Route208GateToHearthomeCity_Text_YouSayHearthomeISayContests
    End

Route208GateToHearthomeCity_Clefairy:
    PokemonCryAndMessage SPECIES_CLEFAIRY, Route208GateToHearthomeCity_Text_ClefairyCryPippii
    End

Route208GateToHearthomeCity_AaronCoordinate:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetObjectEventPos LOCALID_AARON, 1, 7
    ShowObject LOCALID_AARON
    Message Route208GateToHearthomeCity_Text_Imported_003
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    BufferPlayerName 0
    Message Route208GateToHearthomeCity_Text_Imported_009
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, Route208GateToHearthomeCity_AaronBattle
    Message Route208GateToHearthomeCity_Text_Imported_005
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, Route208GateToHearthomeCity_AaronBattle
    Message Route208GateToHearthomeCity_Text_Imported_010
    CloseMessage
    ReleaseAll
    End

Route208GateToHearthomeCity_AaronBattle:
    Message Route208GateToHearthomeCity_Text_Imported_004
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_0946_AARON
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, Route208GateToHearthomeCity_AaronWon
    Message Route208GateToHearthomeCity_Text_Imported_006
    GoTo Route208GateToHearthomeCity_AaronReward

Route208GateToHearthomeCity_AaronWon:
    Message Route208GateToHearthomeCity_Text_Imported_007

Route208GateToHearthomeCity_AaronReward:
    Message Route208GateToHearthomeCity_Text_Imported_008
    SetVar VAR_0x8004, ITEM_TM81
    SetVar VAR_0x8005, 99
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route208GateToHearthomeCity_AaronBagFull
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_UNUSED_0x40B3, 1
    RemoveObject LOCALID_AARON
    Message Route208GateToHearthomeCity_Text_Imported_010
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208GateToHearthomeCity_AaronBagFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
