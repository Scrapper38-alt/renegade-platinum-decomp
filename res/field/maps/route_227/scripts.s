#include "macros/scrcmd.inc"
#include "res/text/bank/route_227.h"
#include "res/field/maps/locals/route_227.h"

    ScriptEntry Route227_CoordEvent_WakeRival
    ScriptEntry Route227_ArrowSignpostStarkMountain
    ScriptEntry Route227_Reserved
    ScriptEntry Route227_Buck
    ScriptEntry Route227_CoordEvent_Buck
    ScriptEntry Route227_Slythe
    ScriptEntryEnd


Route227_CoordEvent_WakeRival:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 0x02E3, Route227_PlayerWalkWestOnSpotNorth
    ApplyMovement LOCALID_CRASHER_WAKE, Route227_Movement_056C
    ApplyMovement LOCALID_RIVAL, Route227_Movement_0578
    ApplyMovement LOCALID_PLAYER, Route227_Movement_0584
    WaitMovement
    BufferPlayerName 0
    Message Route227_Text_IfItIsntPlayer
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route227_Movement_RivalWalkOnSpotWest
    WaitMovement
    WaitTime 15, VAR_RESULT
    BufferRivalName 1
    Message Route227_Text_ThatsMyMaster
    CloseMessage
    ApplyMovement LOCALID_CRASHER_WAKE, Route227_Movement_WakeWalkOnSpotEast
    WaitMovement
    Message Route227_Text_StillTroubleUnderstanding
    BufferRivalName 1
    Message Route227_Text_DontBeThatWay
    ApplyMovement LOCALID_CRASHER_WAKE, Route227_Movement_059C
    WaitMovement
    BufferPlayerName 0
    Message Route227_Text_BetterBeFullyPrepared
    CloseMessage
    ApplyMovement LOCALID_CRASHER_WAKE, Route227_Movement_WakeLeave
    ApplyMovement LOCALID_PLAYER, Route227_Movement_PlayerWalkWestWatchWakeLeave
    ApplyMovement LOCALID_RIVAL, Route227_Movement_05C4
    WaitMovement
    RemoveObject LOCALID_CRASHER_WAKE
    ApplyMovement LOCALID_RIVAL, Route227_Movement_05CC
    ApplyMovement LOCALID_PLAYER, Route227_Movement_PlayerWalkToRival
    WaitMovement
    WaitTime 5, VAR_RESULT
    BufferRivalName 1
    Message Route227_Text_OffToBattleFrontier
    Message Route227_Text_WaitForMe
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route227_Movement_05E4
    ApplyMovement LOCALID_PLAYER, Route227_Movement_PlayerWatchRivalLeave
    WaitMovement
    RemoveObject LOCALID_RIVAL
    SetVarFromValue VAR_ROUTE_227_WAKE_RIVAL_STATE, 1
    ReleaseAll
    End

Route227_ArrowSignpostStarkMountain:
    ShowArrowSign Route227_Text_SignStarkMountain
    End

Route227_Buck:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Route227_Text_Imported_013
    Call Route227_Script_03CE
    GoTo Route227_Script_0412

    LockAll
    ApplyMovement LOCALID_BUCK, Route227_Movement_05F8
    ApplyMovement LOCALID_PLAYER, Route227_Movement_0604
    WaitMovement
    GoTo Route227_AskPatrolStarkMountain

    LockAll
    ApplyMovement LOCALID_BUCK, Route227_Movement_05F8
    ApplyMovement LOCALID_PLAYER, Route227_Movement_0604
    WaitMovement
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8005, 0x0103, Route227_Script_04A8
    CallIfEq VAR_0x8005, 0x0104, Route227_Script_04B4
    BufferPlayerName 0
    Message Route227_Text_Imported_013
    Call Route227_Script_04C0
    GoTo Route227_Script_0412

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_2, Route227_Script_0504
    Message Route227_Text_Imported_018
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route227_Script_050F
    Message Route227_Text_Imported_019
    CloseMessage
    StartTrainerBattle 0x0401, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route227_Script_0515
    LockObject LOCALID_SLYTHE
    FacePlayer
    Message Route227_Text_Imported_022
    BufferPlayerName 0
    Message Route227_Text_Imported_021
    PlayFanfare SEQ_BADGE_sseq
    WaitFanfare
    Message Route227_Text_Imported_020
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_2
    ReleaseAll
    End

Route227_Reserved:
    LockAll
    ApplyMovement LOCALID_BUCK, Route227_Movement_05F8
    ApplyMovement LOCALID_PLAYER, Route227_Movement_0604
    WaitMovement
    GoTo Route227_AskPatrolStarkMountain

    LockAll
    ApplyMovement LOCALID_BUCK, Route227_Movement_05F8
    ApplyMovement LOCALID_PLAYER, Route227_Movement_0604
    WaitMovement
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8005, 0x0103, Route227_Script_04A8
    CallIfEq VAR_0x8005, 0x0104, Route227_Script_04B4
    BufferPlayerName 0
    Message Route227_Text_Imported_013
    Call Route227_Script_04C0
    GoTo Route227_Script_0412

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_2, Route227_Script_0504
    Message Route227_Text_Imported_018
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route227_Script_050F
    Message Route227_Text_Imported_019
    CloseMessage
    StartTrainerBattle 0x0401, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route227_Script_0515
    LockObject LOCALID_SLYTHE
    FacePlayer
    Message Route227_Text_Imported_022
    BufferPlayerName 0
    Message Route227_Text_Imported_021
    PlayFanfare SEQ_BADGE_sseq
    WaitFanfare
    Message Route227_Text_Imported_020
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_2
    ReleaseAll
    End

Route227_CoordEvent_Buck:
    LockAll
    ApplyMovement LOCALID_BUCK, Route227_Movement_05F8
    ApplyMovement LOCALID_PLAYER, Route227_Movement_0604
    WaitMovement
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8005, 0x0103, Route227_Script_04A8
    CallIfEq VAR_0x8005, 0x0104, Route227_Script_04B4
    BufferPlayerName 0
    Message Route227_Text_Imported_013
    Call Route227_Script_04C0
    GoTo Route227_Script_0412

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_2, Route227_Script_0504
    Message Route227_Text_Imported_018
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route227_Script_050F
    Message Route227_Text_Imported_019
    CloseMessage
    StartTrainerBattle 0x0401, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route227_Script_0515
    LockObject LOCALID_SLYTHE
    FacePlayer
    Message Route227_Text_Imported_022
    BufferPlayerName 0
    Message Route227_Text_Imported_021
    PlayFanfare SEQ_BADGE_sseq
    WaitFanfare
    Message Route227_Text_Imported_020
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_2
    ReleaseAll
    End

Route227_Slythe:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_2, Route227_Script_0504
    Message Route227_Text_Imported_018
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route227_Script_050F
    Message Route227_Text_Imported_019
    CloseMessage
    StartTrainerBattle 0x0401, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route227_Script_0515
    LockObject LOCALID_SLYTHE
    FacePlayer
    Message Route227_Text_Imported_022
    BufferPlayerName 0
    Message Route227_Text_Imported_021
    PlayFanfare SEQ_BADGE_sseq
    WaitFanfare
    Message Route227_Text_Imported_020
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_2
    ReleaseAll
    End

Route227_PlayerWalkWestOnSpotNorth:
    ApplyMovement LOCALID_PLAYER, Route227_Movement_PlayerWalkWestOnSpotNorth
    WaitMovement
    Return

Route227_Script_03CE:
    GoToIfUnset FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL, Route227_Script_051B
    GoToIfUnset FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_1, Route227_Script_051B
    GoToIfUnset FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_2, Route227_Script_051B
    GoToIfUnset FLAG_DEFEATED_TRAINER_RENEGADE_0973_DAHLIA, Route227_Script_051B
    GoToIfUnset FLAG_DEFEATED_TRAINER_RENEGADE_0976_DAWN, Route227_Script_051B
    GoToIfUnset FLAG_DEFEATED_TRAINER_REPORTER_KINSEY, Route227_Script_051B
    Return

Route227_Script_0412:
    Message Route227_Text_Imported_015
    CloseMessage
    StartTrainerBattle 0x03FF, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route227_Script_0524
    Message Route227_Text_Imported_016
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    Message Route227_Text_Imported_017
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_BUCK
    SetFlag FLAG_UNK_0x0A18
    SetVarFromValue VAR_LOTTERY_TRAINER_ID_HIGH_HALF, 1
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

Route227_AskPatrolStarkMountain:
    BufferPlayerName 0
    Message Route227_Text_PatrolStarkMountain
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route227_GoonsCausingTrouble
    GoToIfEq VAR_RESULT, 1, Route227_Script_0550
    End

Route227_Script_04A8:
    ApplyMovement LOCALID_PLAYER, Route227_Movement_0618
    WaitMovement
    Return

Route227_Script_04B4:
    ApplyMovement LOCALID_PLAYER, Route227_Movement_0620
    WaitMovement
    Return

Route227_Script_04C0:
    GoToIfUnset FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL, Route227_Script_0559
    GoToIfUnset FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_1, Route227_Script_0559
    GoToIfUnset FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_2, Route227_Script_0559
    GoToIfUnset FLAG_DEFEATED_TRAINER_RENEGADE_0973_DAHLIA, Route227_Script_0559
    GoToIfUnset FLAG_DEFEATED_TRAINER_RENEGADE_0976_DAWN, Route227_Script_0559
    GoToIfUnset FLAG_DEFEATED_TRAINER_REPORTER_KINSEY, Route227_Script_0559
    Return

Route227_Script_0504:
    Message Route227_Text_Imported_023
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route227_Script_050F:
    CloseMessage
    ReleaseAll
    End

Route227_Script_0515:
    BlackOutFromBattle
    ReleaseAll
    End

Route227_Script_051B:
    Message Route227_Text_Imported_014
    CloseMessage
    ReleaseAll
    End

Route227_Script_0524:
    BlackOutFromBattle
    ReleaseAll
    End

Route227_GoonsCausingTrouble:
    ApplyMovement LOCALID_BUCK, Route227_Movement_0628
    WaitMovement
    Message Route227_Text_GoonsCausingTrouble
    ApplyMovement LOCALID_BUCK, Route227_Movement_0630
    WaitMovement
    Message Route227_Text_WhatMe
    CloseMessage
    SetVarFromValue VAR_ROUTE_227_BUCK_STATE, 1
    ReleaseAll
    End

Route227_Script_0550:
    Message Route227_Text_IllKeepAsking
    GoTo Route227_AskPatrolStarkMountain

Route227_Script_0559:
    Message Route227_Text_Imported_014
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route227_Movement_0638
    WaitMovement
    ReleaseAll
    End

    .balign 4, 0


Route227_Movement_056C:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement

Route227_Movement_0578:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement

Route227_Movement_0584:
    FaceNorth
    EndMovement

Route227_Movement_RivalWalkOnSpotWest:
    WalkOnSpotNormalWest
    EndMovement

Route227_Movement_WakeWalkOnSpotEast:
    WalkOnSpotNormalEast
    EndMovement

Route227_Movement_059C:
    WalkOnSpotNormalSouth
    EndMovement

Route227_Movement_WakeLeave:
    Delay8 2
    WalkNormalSouth 9
    EndMovement

Route227_Movement_PlayerWalkWestWatchWakeLeave:
    WalkNormalWest
    WalkOnSpotNormalEast
    Delay4
    WalkOnSpotNormalSouth
    EndMovement

Route227_Movement_05C4:
    WalkOnSpotNormalSouth
    EndMovement

Route227_Movement_05CC:
    WalkOnSpotNormalSouth
    EndMovement

Route227_Movement_PlayerWalkToRival:
    WalkNormalEast
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

Route227_Movement_05E4:
    WalkFastSouth 9
    EndMovement

Route227_Movement_PlayerWatchRivalLeave:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

Route227_Movement_05F8:
    FaceSouth
    EmoteExclamationMark
    EndMovement

Route227_Movement_0604:
    FaceNorth
    EndMovement

Route227_Movement_PlayerWalkWestOnSpotNorth:
    WalkNormalWest
    WalkOnSpotNormalNorth
    EndMovement

Route227_Movement_0618:
    WalkNormalNorth
    EndMovement

Route227_Movement_0620:
    WalkNormalNorth 2
    EndMovement

Route227_Movement_0628:
    WalkOnSpotNormalNorth
    EndMovement

Route227_Movement_0630:
    WalkOnSpotNormalSouth
    EndMovement

Route227_Movement_0638:
    WalkNormalWest
    EndMovement
