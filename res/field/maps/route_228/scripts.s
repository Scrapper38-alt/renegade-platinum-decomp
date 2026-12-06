#include "macros/scrcmd.inc"
#include "res/text/bank/route_228.h"
#include "res/field/maps/locals/route_228.h"


    ScriptEntry Route228_ArrowSignpostRt226
    ScriptEntry Route228_ArrowSignpostRt229
    ScriptEntry Route228_OnTransition
    ScriptEntry Route228_OnLoad
    ScriptEntry Route228_Shade
    ScriptEntryEnd

Route228_OnTransition:
    CallIfNe VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_CAUGHT_REGI, Route228_ResetRockPeakRuinsState
    CheckPartyHasFatefulEncounterRegigigas VAR_MAP_LOCAL_0x01
    GoToIfEq VAR_MAP_LOCAL_0x01, FALSE, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoToIfEq VAR_MAP_LOCAL_0x01, TRUE, Route228_RemoveWarpRockPeakRuinsWithoutRegirock
    End

Route228_ResetRockPeakRuinsState:
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    Return

Route228_OnLoad:
    CheckPartyHasFatefulEncounterRegigigas VAR_MAP_LOCAL_0x01
    GoToIfEq VAR_MAP_LOCAL_0x01, FALSE, Route228_RemoveWarpRockPeakRuinsWithRegirock
    GoToIfEq VAR_MAP_LOCAL_0x01, TRUE, Route228_RemoveWarpRockPeakRuinsWithoutRegirock
    End

Route228_RemoveWarpRockPeakRuinsWithRegirock:
    SetWarpEventPos WARP_ROCK_PEAK_RUINS, 783, 339
    End

Route228_RemoveWarpRockPeakRuinsWithoutRegirock:
    SetWarpEventPos WARP_ROUTE_228_ROCK_PEAK_RUINS, 783, 339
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
    CheckTrainerFlag TRAINER_RENEGADE_1026_SHADE
    GoToIfDefeated TRAINER_RENEGADE_1026_SHADE, Route228_ShadePostBattle
    Message Route228_Text_Imported_002
    WaitButton
    CloseMessage
    Message Route228_Text_Imported_003
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1026_SHADE
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route228_ShadeLostBattle
    SetTrainerFlag TRAINER_RENEGADE_1026_SHADE
    Message Route228_Text_Imported_004
    WaitButton
    BufferPlayerName 0
    Message Route228_Text_Imported_005
    WaitButton
    Message Route228_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route228_ShadePostBattle:
    Message Route228_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route228_ShadeLostBattle:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
