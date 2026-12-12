#include "macros/scrcmd.inc"
#include "res/text/bank/route_215.h"


    ScriptEntry Route215_Dummy1
    ScriptEntry Route215_BlackBelt
    ScriptEntry Route215_ArrowSignpostWest
    ScriptEntry Route215_ArrowSignpostVeilstoneCity
    ScriptEntry Route215_JoggerScott
    ScriptEntry Route215_JoggerCraig
    ScriptEntry Route215_OnTransition
    ScriptEntry Route215_TrainerTipsSignpost
    ScriptEntry RenegadeHoneyTree_route_215
    ScriptEntryEnd

Route215_OnTransition:
    GetTimeOfDay VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, TIMEOFDAY_MORNING, Route215_SetJoggersBattle
    GoToIfInRange VAR_MAP_LOCAL_0x00, TIMEOFDAY_DAY, TIMEOFDAY_LATE_NIGHT, Route215_SetJoggersNoBattle
    End

Route215_Dummy1:
    NPCMessage Route215_Text_Dummy0
    End

Route215_BlackBelt:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_ROUTE_215_TM66, Route215_PaybackIsHarsh
    Message Route215_Text_YupItsPayback
    SetVar VAR_0x8004, ITEM_TM66
    SetVar VAR_0x8005, 99
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route215_BagIsFull
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_ROUTE_215_TM66
    GoTo Route215_PaybackIsHarsh

Route215_ArrowSignpostWest_Duplicate:
    ShowArrowSign Route215_Text_SignCelesticTownSolaceonTown
    End

Route215_ArrowSignpostWest:
    ShowArrowSign Route215_Text_SignCelesticTownSolaceonTown
    End

Route215_ArrowSignpostVeilstoneCity:
    ShowArrowSign Route215_Text_SignVeilstoneCity
    End

Route215_TrainerTipsSignpost:
    ShowScrollingSign Route215_Text_TrainerTipsPhysicalSpecial
    End

Route215_JoggerScott:
    NPCMessage Route215_Text_DontOverdoIt
    End

Route215_JoggerCraig:
    NPCMessage Route215_Text_ImOnlyHuman
    End

RenegadeHoneyTree_route_215:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_215_NoHoney
    Message Route215_Text_Imported_008
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_215_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route215_Text_Imported_009
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call Route215_HoneyTreeSpecies
RenegadeHoneyTree_route_215_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 28
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_215_Blackout
    ReleaseAll
    End

Route215_SetJoggersBattle:
    ClearFlag FLAG_HIDE_ROUTE_215_JOGGER_SCOTT
    ClearFlag FLAG_HIDE_ROUTE_215_JOGGER_CRAIG
    SetFlag FLAG_HIDE_ROUTE_215_JOGGER_SCOTT_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_215_JOGGER_CRAIG_NO_BATTLE
    End

Route215_SetJoggersNoBattle:
    ClearFlag FLAG_HIDE_ROUTE_215_JOGGER_SCOTT_NO_BATTLE
    ClearFlag FLAG_HIDE_ROUTE_215_JOGGER_CRAIG_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_215_JOGGER_SCOTT
    SetFlag FLAG_HIDE_ROUTE_215_JOGGER_CRAIG
    End

Route215_PaybackIsHarsh:
    Message Route215_Text_PaybackIsHarsh
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route215_BagIsFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_215_NoHoney:
    Message Route215_Text_Imported_010
    WaitButton
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_215_Cancel:
    CloseMessage
    ReleaseAll
    End

Route215_HoneyTreeSpecies:
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 0, Route215_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 1, Route215_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 2, Route215_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_VIGOROTH
    GoToIfEq VAR_RESULT, 3, Route215_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_VIGOROTH
    GoToIfEq VAR_RESULT, 4, Route215_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_METAPOD
    GoToIfEq VAR_RESULT, 5, Route215_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_METAPOD
    GoToIfEq VAR_RESULT, 6, Route215_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_KAKUNA
    GoToIfEq VAR_RESULT, 7, Route215_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_KAKUNA
    GoToIfEq VAR_RESULT, 8, Route215_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_MUNCHLAX
    Return
Route215_HoneyTreeSpecies_Return:
    Return

RenegadeHoneyTree_route_215_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
