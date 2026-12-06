#include "macros/scrcmd.inc"
#include "res/text/bank/route_210_north.h"


    ScriptEntry Route210North_BlackBelt
    ScriptEntry Route210North_ArrowSignpostCelesticTown
    ScriptEntry Route210North_SignboardGrandmaWilmasHouse
    ScriptEntry RenegadeHoneyTree_route_210_north
    ScriptEntryEnd

Route210North_BlackBelt:
    NPCMessage Route210North_Text_HowDoesDefogWork
    End

Route210North_ArrowSignpostCelesticTown:
    ShowArrowSign Route210North_Text_SignCelesticTown
    End

Route210North_SignboardGrandmaWilmasHouse:
    ShowLandmarkSign Route210North_Text_SignGrandmaWilmasHouse
    End

    .balign 4, 0

RenegadeHoneyTree_route_210_north:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_210_north_NoHoney
    Message Route210North_Text_Imported_011
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_210_north_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route210North_Text_Imported_012
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_PIDGEOTTO
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_PIDGEOTTO
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_NOCTOWL
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_NOCTOWL
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_SWELLOW
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_SWELLOW
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_FARFETCHD
RenegadeHoneyTree_route_210_north_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 37
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_210_north_Blackout
    ReleaseAll
    End
RenegadeHoneyTree_route_210_north_NoHoney:
    Message Route210North_Text_Imported_013
    WaitButton
RenegadeHoneyTree_route_210_north_Cancel:
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_210_north_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
