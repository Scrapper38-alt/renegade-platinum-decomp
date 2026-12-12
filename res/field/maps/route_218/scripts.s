#include "macros/scrcmd.inc"
#include "res/text/bank/route_218.h"


    ScriptEntry Route218_ArrowSignpostCanalaveCity
    ScriptEntry Route218_ArrowSignpostJubilifeCity
    ScriptEntry Route218_Guitarist
    ScriptEntry Route218_Fisherman
    ScriptEntry Route218_ClefairySouth
    ScriptEntry Route218_ClefairyNorth
    ScriptEntry Route218_Pikachu
    ScriptEntry RenegadeHoneyTree_route_218
    ScriptEntryEnd

Route218_ArrowSignpostCanalaveCity:
    ShowArrowSign Route218_Text_SignCanalaveCity
    End

Route218_ArrowSignpostJubilifeCity:
    ShowArrowSign Route218_Text_SignJubilifeCity
    End

Route218_Guitarist:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetFlag 0x2532
    Message Route218_Text_ClefairyCuterNow
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route218_Fisherman:
    EventMessage Route218_Text_PikachuDazzle
    End

Route218_ClefairySouth:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    WaitSE SE_CONFIRM_sseq_3
    PlayCry SPECIES_CLEFAIRY
    Message Route218_Text_ClefairyCryPippiih
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route218_ClefairyNorth:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    WaitSE SE_CONFIRM_sseq_3
    PlayCry SPECIES_CLEFAIRY
    Message Route218_Text_ClefairyCryPippippiih
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route218_Pikachu:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    WaitSE SE_CONFIRM_sseq_3
    PlayCry SPECIES_PIKACHU
    Message Route218_Text_PikachuCry
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_218:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_218_NoHoney
    Message Route218_Text_Imported_007
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_218_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route218_Text_Imported_008
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call Route218_HoneyTreeSpecies
RenegadeHoneyTree_route_218_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 39
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_218_Blackout
    ReleaseAll
    End

RenegadeHoneyTree_route_218_NoHoney:
    Message Route218_Text_Imported_009
    WaitButton
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_218_Cancel:
    CloseMessage
    ReleaseAll
    End

Route218_HoneyTreeSpecies:
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_COMBEE
    GoToIfEq VAR_RESULT, 0, Route218_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_COMBEE
    GoToIfEq VAR_RESULT, 1, Route218_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_VESPIQUEN
    GoToIfEq VAR_RESULT, 2, Route218_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_BEAUTIFLY
    GoToIfEq VAR_RESULT, 3, Route218_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_DUSTOX
    GoToIfEq VAR_RESULT, 4, Route218_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_WORMADAM
    GoToIfEq VAR_RESULT, 5, Route218_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_MOTHIM
    GoToIfEq VAR_RESULT, 6, Route218_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_FORRETRESS
    GoToIfEq VAR_RESULT, 7, Route218_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_FORRETRESS
    GoToIfEq VAR_RESULT, 8, Route218_HoneyTreeSpecies_Return
    SetVar VAR_0x8004, SPECIES_HERACROSS
    Return
Route218_HoneyTreeSpecies_Return:
    Return

RenegadeHoneyTree_route_218_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
