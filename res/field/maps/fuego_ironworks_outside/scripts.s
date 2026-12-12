#include "macros/scrcmd.inc"
#include "res/text/bank/fuego_ironworks_outside.h"


    ScriptEntry FuegoIronworksOutside_Signboard
    ScriptEntry RenegadeHoneyTree_fuego_ironworks_outside
    ScriptEntryEnd

FuegoIronworksOutside_Signboard:
    ShowLandmarkSign FuegoIronworksOutside_Text_SignFuegoIronworks
    End

RenegadeHoneyTree_fuego_ironworks_outside:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_fuego_ironworks_outside_NoHoney
    Message FuegoIronworksOutside_Text_Imported_001
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_fuego_ironworks_outside_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message FuegoIronworksOutside_Text_Imported_002
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call FuegoIronworksOutside_HoneyTreeSpecies
RenegadeHoneyTree_fuego_ironworks_outside_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 40
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_fuego_ironworks_outside_Blackout
    ReleaseAll
    End

RenegadeHoneyTree_fuego_ironworks_outside_NoHoney:
    Message FuegoIronworksOutside_Text_Imported_003
    WaitButton
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_fuego_ironworks_outside_Cancel:
    CloseMessage
    ReleaseAll
    End

FuegoIronworksOutside_HoneyTreeSpecies:
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_COMBEE
    GoToIfEq VAR_RESULT, 0, FuegoIronworksOutside_HoneyTreeSpecies_Return + 8
    SetVar VAR_0x8004, SPECIES_COMBEE
    GoToIfEq VAR_RESULT, 1, FuegoIronworksOutside_HoneyTreeSpecies_Return + 8
    SetVar VAR_0x8004, SPECIES_VESPIQUEN
    GoToIfEq VAR_RESULT, 2, FuegoIronworksOutside_HoneyTreeSpecies_Return + 8
    SetVar VAR_0x8004, SPECIES_BEAUTIFLY
    GoToIfEq VAR_RESULT, 3, FuegoIronworksOutside_HoneyTreeSpecies_Return + 8
    SetVar VAR_0x8004, SPECIES_DUSTOX
    GoToIfEq VAR_RESULT, 4, FuegoIronworksOutside_HoneyTreeSpecies_Return + 8
    SetVar VAR_0x8004, SPECIES_WORMADAM
    GoToIfEq VAR_RESULT, 5, FuegoIronworksOutside_HoneyTreeSpecies_Return + 8
    SetVar VAR_0x8004, SPECIES_MOTHIM
    GoToIfEq VAR_RESULT, 6, FuegoIronworksOutside_HoneyTreeSpecies_Return + 8
    SetVar VAR_0x8004, SPECIES_COMBEE
    GoToIfEq VAR_RESULT, 7, FuegoIronworksOutside_HoneyTreeSpecies_Return + 8
    SetVar VAR_0x8004, SPECIES_FORRETRESS
    GoToIfEq VAR_RESULT, 8, FuegoIronworksOutside_HoneyTreeSpecies_Return + 8
    SetVar VAR_0x8004, SPECIES_HERACROSS
FuegoIronworksOutside_HoneyTreeSpecies_Return:
    Return

RenegadeHoneyTree_fuego_ironworks_outside_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
    Return
