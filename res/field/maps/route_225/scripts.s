#include "macros/scrcmd.inc"
#include "res/text/bank/route_225.h"


    ScriptEntry Route225_ArrowSignpostFightArea
    ScriptEntry Route225_ArrowSignpostSurvivalArea
    ScriptEntry Route225_Heather
    ScriptEntryEnd

Route225_ArrowSignpostFightArea:
    ShowArrowSign Route225_Text_SignFightArea
    End

Route225_ArrowSignpostSurvivalArea:
    ShowArrowSign Route225_Text_SignSurvivalArea
    End

Route225_Heather:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckTrainerFlag TRAINER_RENEGADE_0938_HEATHER
    GoToIfDefeated TRAINER_RENEGADE_0938_HEATHER, Route225_HeatherPostBattle
    Message Route225_Text_Imported_002
    WaitButton
    CloseMessage
    Message Route225_Text_Imported_003
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_0938_HEATHER
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route225_HeatherLostBattle
    SetTrainerFlag TRAINER_RENEGADE_0938_HEATHER
    Message Route225_Text_Imported_004
    WaitButton
    BufferPlayerName 0
    Message Route225_Text_Imported_005
    WaitButton
    Message Route225_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route225_HeatherPostBattle:
    Message Route225_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route225_HeatherLostBattle:
    BlackOutFromBattle
    ReleaseAll
    End
