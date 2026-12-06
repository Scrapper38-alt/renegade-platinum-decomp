#include "macros/scrcmd.inc"
#include "res/text/bank/route_214.h"
#include "res/field/maps/locals/route_214.h"


    ScriptEntry Route214_ArrowSignpostVeilstoneCity
    ScriptEntry Route214_ArrowSignpostLakeValor
    ScriptEntry Route214_OnTransition
    ScriptEntry Route214_OnLoad
    ScriptEntry RenegadeHoneyTree_route_214
    ScriptEntryEnd

Route214_OnLoad:
    GetUnownFormsSeenCount VAR_MAP_LOCAL_0x00
    GoToIfGe VAR_MAP_LOCAL_0x00, 26, Route214_RemoveWarpsManiacCaveShortAndLong
    GoToIfGe VAR_MAP_LOCAL_0x00, 10, Route214_RemoveWarpsManiacCaveShortAndTunnel
    GoToIfLt VAR_MAP_LOCAL_0x00, 10, Route214_RemoveWarpsManiacCaveLongAndTunnel
    End

Route214_RemoveWarpsManiacCaveShortAndLong:
    SetWarpEventPos WARP_RUIN_MANIAC_CAVE_SHORT, 710, 670
    SetWarpEventPos WARP_RUIN_MANIAC_CAVE_LONG, 710, 670
    End

Route214_RemoveWarpsManiacCaveShortAndTunnel:
    SetWarpEventPos WARP_RUIN_MANIAC_CAVE_SHORT, 710, 670
    SetWarpEventPos WARP_MANIAC_TUNNEL, 710, 670
    End

Route214_RemoveWarpsManiacCaveLongAndTunnel:
    SetWarpEventPos WARP_RUIN_MANIAC_CAVE_LONG, 710, 670
    SetWarpEventPos WARP_MANIAC_TUNNEL, 710, 670
    End

Route214_OnTransition:
    GetUnownFormsSeenCount VAR_MAP_LOCAL_0x00
    GoToIfGe VAR_MAP_LOCAL_0x00, 26, Route214_RemoveWarpsManiacCaveShortAndLong
    GoToIfGe VAR_MAP_LOCAL_0x00, 10, Route214_RemoveWarpsManiacCaveShortAndTunnel
    GoToIfLt VAR_MAP_LOCAL_0x00, 10, Route214_RemoveWarpsManiacCaveLongAndTunnel
    End

Route214_ArrowSignpostVeilstoneCity:
    ShowArrowSign Route214_Text_SignVeilstoneCity
    End

Route214_ArrowSignpostLakeValor:
    ShowArrowSign Route214_Text_SignLakeValor
    End

RenegadeHoneyTree_route_214:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_214_NoHoney
    Message Route214_Text_Imported_002
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_214_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route214_Text_Imported_003
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_214_Battle
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_214_Battle
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_214_Battle
    SetVar VAR_0x8004, SPECIES_VIGOROTH
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_214_Battle
    SetVar VAR_0x8004, SPECIES_VIGOROTH
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_214_Battle
    SetVar VAR_0x8004, SPECIES_BUTTERFREE
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_214_Battle
    SetVar VAR_0x8004, SPECIES_BUTTERFREE
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_214_Battle
    SetVar VAR_0x8004, SPECIES_BEEDRILL
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_214_Battle
    SetVar VAR_0x8004, SPECIES_BEEDRILL
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_214_Battle
    SetVar VAR_0x8004, SPECIES_MUNCHLAX
RenegadeHoneyTree_route_214_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 30
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_214_Blackout
    ReleaseAll
    End
RenegadeHoneyTree_route_214_NoHoney:
    Message Route214_Text_Imported_004
    WaitButton
RenegadeHoneyTree_route_214_Cancel:
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_214_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
