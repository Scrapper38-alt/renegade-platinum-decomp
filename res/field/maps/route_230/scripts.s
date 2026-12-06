#include "macros/scrcmd.inc"
#include "res/text/bank/route_230.h"


    ScriptEntry Route230_ArrowSignpostFightArea
    ScriptEntry Route230_Fisherman
    ScriptEntry Route230_RichBoy
    ScriptEntry Route230_Luna
    ScriptEntryEnd

Route230_ArrowSignpostFightArea:
    ShowArrowSign Route230_Text_SignFightArea
    End

Route230_Fisherman:
    NPCMessage Route230_Text_VisitBattleFrontier
    End

Route230_RichBoy:
    NPCMessage Route230_Text_ChallengeOtherTrainers
    End

Route230_Luna:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckTrainerFlag TRAINER_RENEGADE_1028_LUNA
    GoToIfDefeated TRAINER_RENEGADE_1028_LUNA, Route230_LunaPostBattle
    Message Route230_Text_Imported_003
    WaitButton
    CloseMessage
    Message Route230_Text_Imported_004
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1028_LUNA
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route230_LunaLostBattle
    SetTrainerFlag TRAINER_RENEGADE_1028_LUNA
    Message Route230_Text_Imported_005
    WaitButton
    BufferPlayerName 0
    Message Route230_Text_Imported_006
    WaitButton
    Message Route230_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route230_LunaPostBattle:
    Message Route230_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route230_LunaLostBattle:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
