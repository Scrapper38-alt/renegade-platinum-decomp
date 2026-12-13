#include "macros/scrcmd.inc"
#include "res/text/bank/route_228.h"
#include "res/field/maps/locals/route_228.h"

// Renegade Platinum stores Shade's completion in the save-compatible flag at
// 0x0908 instead of the native trainer-flag sequence.
#define FLAG_ROUTE_228_SHADE_DEFEATED 0x0908

    ScriptEntry Route228_ArrowSignpostRt226
    ScriptEntry Route228_ArrowSignpostRt229
    ScriptEntry Route228_OnTransition
    ScriptEntry Route228_OnLoad
    ScriptEntry Route228_Shade
    ScriptEntryEnd

Route228_OnTransition:
    CallIfNe VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_CAUGHT_REGI, Route228_ResetRockPeakRuinsState
    CheckPartyHasSpecies VAR_MAP_LOCAL_0x01, SPECIES_RELICANTH
    CheckPartyHasSpecies VAR_MAP_LOCAL_0x02, SPECIES_WAILORD
    CheckFlag FLAG_GALACTIC_LEFT_LAKE_VALOR
    GoToIf 0, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoToIfEq VAR_MAP_LOCAL_0x01, FALSE, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoToIfEq VAR_MAP_LOCAL_0x02, FALSE, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoTo Route228_RemoveWarpRockPeakRuinsWithoutRegirock

// The target retains this second copy of the old entrance check and sign text.
Route228_RetainedEntranceCheck:
    CheckPartyHasSpecies VAR_MAP_LOCAL_0x01, SPECIES_RELICANTH
    CheckPartyHasSpecies VAR_MAP_LOCAL_0x02, SPECIES_WAILORD
    CheckFlag FLAG_GALACTIC_LEFT_LAKE_VALOR
    GoToIf 0, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoToIfEq VAR_MAP_LOCAL_0x01, FALSE, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoToIfEq VAR_MAP_LOCAL_0x02, FALSE, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoTo Route228_RemoveWarpRockPeakRuinsWithoutRegirock

Route228_RetainedEntranceSign:
    ShowArrowSign Route228_Text_SignRt226
    End

Route228_OnLoad:
    CheckPartyHasSpecies VAR_MAP_LOCAL_0x01, SPECIES_RELICANTH
    CheckPartyHasSpecies VAR_MAP_LOCAL_0x02, SPECIES_WAILORD
    CheckFlag FLAG_GALACTIC_LEFT_LAKE_VALOR
    GoToIf 0, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoToIfEq VAR_MAP_LOCAL_0x01, FALSE, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoToIfEq VAR_MAP_LOCAL_0x02, FALSE, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoTo Route228_RemoveWarpRockPeakRuinsWithoutRegirock

Route228_RetainedOnLoadSign:
    ShowArrowSign Route228_Text_SignRt226
    End

Route228_ArrowSignpostRt226:
    ShowArrowSign Route228_Text_SignRt226
    End

Route228_ArrowSignpostRt229:
    ShowArrowSign Route228_Text_SignRt229
    End

Route228_Shade:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_ROUTE_228_SHADE_DEFEATED
    GoToIf 1, Route228_ShadePostBattle
    Message Route228_Text_Imported_002
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route228_ShadeDeclined
    Message Route228_Text_Imported_003
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1026_SHADE
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route228_ShadeLostBattle
    LockObject LOCALID_SHADE
    FacePlayer
    Message Route228_Text_Imported_006
    BufferPlayerName 0
    Message Route228_Text_Imported_005
    PlayFanfare SEQ_BADGE_sseq
    WaitFanfare
    Message Route228_Text_Imported_004
    WaitButton
    CloseMessage
    SetFlag FLAG_ROUTE_228_SHADE_DEFEATED
    ReleaseAll
    End

Route228_ResetRockPeakRuinsState:
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    Return

Route228_RemoveWarpRockPeakRuinsWithRegirock:
    SetWarpEventPos WARP_ROCK_PEAK_RUINS, 783, 339
    End

Route228_RemoveWarpRockPeakRuinsWithoutRegirock:
    SetWarpEventPos WARP_ROUTE_228_ROCK_PEAK_RUINS, 783, 339
    End

Route228_ShadePostBattle:
    Message Route228_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route228_ShadeDeclined:
    CloseMessage
    ReleaseAll
    End

Route228_ShadeLostBattle:
    BlackOutFromBattle
    ReleaseAll
    End
