#include "macros/scrcmd.inc"
#include "res/text/bank/route_225.h"
#include "res/field/maps/locals/route_225.h"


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
    CheckFlag FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL
    GoToIf 1, Route225_HeatherPostBattle
    Message Route225_Text_Imported_002
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route225_HeatherDeclinedBattle
    Message Route225_Text_Imported_003
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_0938_HEATHER
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route225_HeatherLostBattle
    LockObject LOCALID_HEATHER
    FacePlayer
    Message Route225_Text_Imported_006
    BufferPlayerName 0
    Message Route225_Text_Imported_005
    PlayFanfare SEQ_BADGE_sseq
    WaitFanfare
    Message Route225_Text_Imported_004
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL
    ReleaseAll
    End

Route225_HeatherDeclinedBattle:
    CloseMessage
    ReleaseAll
    End

Route225_HeatherLostBattle:
    BlackOutFromBattle
    ReleaseAll
    End

Route225_HeatherPostBattle:
    Message Route225_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End
