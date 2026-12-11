#include "macros/scrcmd.inc"
#include "res/text/bank/route_221.h"


    ScriptEntry Route221_WorkerWest
    ScriptEntry Route221_WorkerEast
    ScriptEntry Route221_SignboardPalPark
    ScriptEntry Route221_OnTransition
    ScriptEntry Route221_Nurse
    ScriptEntry RenegadeHoneyTree_route_221
    ScriptEntryEnd

Route221_OnTransition:
    GetNationalDexEnabled VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, FALSE, Route221_OnTransitionEnd
    SetFlag FLAG_HIDE_ROUTE_221_WORKER_WEST
    SetFlag FLAG_HIDE_ROUTE_221_WORKER_EAST
Route221_OnTransitionEnd:
    End

Route221_WorkerWest:
    NPCMessage Route221_Text_PalParkIsntOpenYet
    End

Route221_WorkerEast:
    NPCMessage Route221_Text_GettingPalParkReady
    End

Route221_SignboardPalPark:
    ShowLandmarkSign Route221_Text_SignPalPark
    End

Route221_Nurse:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route221_Text_Imported_003
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn
    WaitFadeScreen
    Message Route221_Text_Imported_004
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0

RenegadeHoneyTree_route_221:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_221_NoHoney
    Message Route221_Text_Imported_005
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_221_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route221_Text_Imported_006
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_CHERRIM
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_221_Battle
    SetVar VAR_0x8004, SPECIES_CHERRIM
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_221_Battle
    SetVar VAR_0x8004, SPECIES_CHERRIM
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_221_Battle
    SetVar VAR_0x8004, SPECIES_SHROOMISH
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_221_Battle
    SetVar VAR_0x8004, SPECIES_SHROOMISH
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_221_Battle
    SetVar VAR_0x8004, SPECIES_EXEGGCUTE
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_221_Battle
    SetVar VAR_0x8004, SPECIES_EXEGGCUTE
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_221_Battle
    SetVar VAR_0x8004, SPECIES_NUZLEAF
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_221_Battle
    SetVar VAR_0x8004, SPECIES_NUZLEAF
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_221_Battle
    SetVar VAR_0x8004, SPECIES_TANGELA
RenegadeHoneyTree_route_221_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 39
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_221_Blackout
    ReleaseAll
    End
RenegadeHoneyTree_route_221_NoHoney:
    Message Route221_Text_Imported_007
    WaitButton
RenegadeHoneyTree_route_221_Cancel:
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_221_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
