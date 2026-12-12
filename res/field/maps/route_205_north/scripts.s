#include "macros/scrcmd.inc"
#include "res/text/bank/route_205_north.h"


    ScriptEntry Route205North_Fisherman
    ScriptEntry Route205North_ArrowSignpostEternaForest
    ScriptEntry Route205North_ArrowSignpostEternaCity
    ScriptEntry RenegadeHoneyTree_route_205_north
    ScriptEntryEnd

Route205North_Fisherman:
    NPCMessage Route205North_Text_FishCasually
    End

Route205North_ArrowSignpostEternaForest:
    ShowArrowSign Route205North_Text_SignEternaForest
    End

Route205North_ArrowSignpostEternaCity:
    ShowArrowSign Route205North_Text_SignEternaCity
    End

RenegadeHoneyTree_route_205_north:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_205_north_NoHoney
    Message Route205North_Text_Imported_003
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_205_north_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route205North_Text_Imported_004
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call RenegadeHoneyTree_route_205_north_Species
RenegadeHoneyTree_route_205_north_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 16
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_205_north_Blackout
    ReleaseAll
    End

RenegadeHoneyTree_route_205_north_NoHoney:
    Message Route205North_Text_Imported_005
    WaitButton
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_205_north_Cancel:
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_205_north_Species:
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_STARLY
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_205_north_Species_Return + 8
    SetVar VAR_0x8004, SPECIES_STARLY
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_205_north_Species_Return + 8
    SetVar VAR_0x8004, SPECIES_STARLY
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_205_north_Species_Return + 8
    SetVar VAR_0x8004, SPECIES_PIDGEY
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_205_north_Species_Return + 8
    SetVar VAR_0x8004, SPECIES_PIDGEY
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_205_north_Species_Return + 8
    SetVar VAR_0x8004, SPECIES_HOOTHOOT
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_205_north_Species_Return + 8
    SetVar VAR_0x8004, SPECIES_HOOTHOOT
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_205_north_Species_Return + 8
    SetVar VAR_0x8004, SPECIES_TAILLOW
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_205_north_Species_Return + 8
    SetVar VAR_0x8004, SPECIES_TAILLOW
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_205_north_Species_Return + 8
    SetVar VAR_0x8004, SPECIES_FARFETCHD
RenegadeHoneyTree_route_205_north_Species_Return:
    Return

RenegadeHoneyTree_route_205_north_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
    Return
