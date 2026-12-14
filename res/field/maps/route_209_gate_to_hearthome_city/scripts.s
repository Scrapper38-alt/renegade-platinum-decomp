#include "macros/scrcmd.inc"
#include "res/text/bank/route_209_gate_to_hearthome_city.h"
#include "res/field/maps/locals/route_209_gate_to_hearthome_city.h"


    ScriptEntry Route209GateToHearthomeCity_BattleGirl
    ScriptEntry Route209GateToHearthomeCity_CoordEvent_Rival
    ScriptEntry Route209GateToHearthomeCity_RivalWalkToPlayerZ6
    ScriptEntryEnd

Route209GateToHearthomeCity_BattleGirl:
    NPCMessage Route209GateToHearthomeCity_Text_WreckedStonePillar
    End

Route209GateToHearthomeCity_CoordEvent_Rival:
    LockAll
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalNoticePlayer
    WaitMovement
    CallCommonScript CommonScript_SetRivalBGM
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8005, 5, Route209GateToHearthomeCity_RivalWalkToPlayerZ5
    CallIfEq VAR_0x8005, 6, Route209GateToHearthomeCity_RivalWalkToPlayerZ6Live
    CallIfEq VAR_0x8005, 7, Route209GateToHearthomeCity_RivalWalkToPlayerZ7
    CallIfEq VAR_0x8005, 8, Route209GateToHearthomeCity_RivalWalkToPlayerZ8
    CallIfEq VAR_0x8005, 9, Route209GateToHearthomeCity_RivalWalkToPlayerZ9
    BufferRivalName 0
    BufferPlayerName 1
    Message Route209GateToHearthomeCity_Text_LetsGetTheShowStarted
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, SPECIES_TURTWIG, Route209GateToHearthomeCity_StartRivalBattleTurtwig
    GoToIfEq VAR_RESULT, SPECIES_CHIMCHAR, Route209GateToHearthomeCity_StartRivalBattleChimchar
    GoTo Route209GateToHearthomeCity_StartRivalBattlePiplup

// The target archive retains two movement helpers before the live z-specific handlers.
Route209GateToHearthomeCity_RivalWalkToPlayerUnused:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ5
    WaitMovement
    Return

Route209GateToHearthomeCity_RivalWalkToPlayerZ6:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ5
    WaitMovement
    Return

Route209GateToHearthomeCity_RivalWalkToPlayerZ5:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ5
    WaitMovement
    Return

Route209GateToHearthomeCity_RivalWalkToPlayerZ6Live:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ6
    WaitMovement
    Return

Route209GateToHearthomeCity_RivalWalkToPlayerZ7:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ7
    WaitMovement
    Return

Route209GateToHearthomeCity_RivalWalkToPlayerZ8:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ8
    WaitMovement
    Return

Route209GateToHearthomeCity_RivalWalkToPlayerZ9:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ9
    WaitMovement
    Return

Route209GateToHearthomeCity_StartRivalBattleTurtwig:
    StartTrainerBattle TRAINER_RIVAL_ROUTE_209_TURTWIG
    GoTo Route209GateToHearthomeCity_PostRivalBattle

Route209GateToHearthomeCity_StartRivalBattleChimchar:
    StartTrainerBattle TRAINER_RIVAL_ROUTE_209_CHIMCHAR
    GoTo Route209GateToHearthomeCity_PostRivalBattle

Route209GateToHearthomeCity_StartRivalBattlePiplup:
    StartTrainerBattle TRAINER_RIVAL_ROUTE_209_PIPLUP
    GoTo Route209GateToHearthomeCity_PostRivalBattle

Route209GateToHearthomeCity_PostRivalBattle:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209GateToHearthomeCity_BlackOut
    BufferRivalName 0
    BufferPlayerName 1
    Message Route209GateToHearthomeCity_Text_MyStrategyDoesntWork
    CloseMessage
    GoTo Route209GateToHearthomeCity_MaidCutscene

Route209GateToHearthomeCity_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

Route209GateToHearthomeCity_MaidCutscene:
    LockAll
    RemoveObject LOCALID_MAID
    SetObjectEventPos LOCALID_MAID, 1, 7
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    AddObject LOCALID_MAID
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    LockObject LOCALID_MAID
    Message Route209GateToHearthomeCity_Text_Imported_003
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route209GateToHearthomeCity_Movement_LockDir
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_LockDir
    WaitMovement
    ApplyMovement LOCALID_PLAYER, Route209GateToHearthomeCity_Movement_PlayerReact
    WaitMovement
    Message Route209GateToHearthomeCity_Text_Imported_006
    CloseMessage
    ApplyMovement LOCALID_MAID, Route209GateToHearthomeCity_Movement_PlayerReact
    WaitMovement
    Message Route209GateToHearthomeCity_Text_Imported_004
    CloseMessage
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_MAID
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, Route209GateToHearthomeCity_Movement_PlayerLookAtRival
    WaitMovement
    BufferRivalName 0
    Message Route209GateToHearthomeCity_Text_Imported_005
    CloseMessage
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8005, 5, Route209GateToHearthomeCity_RivalLeaveZ5
    CallIfEq VAR_0x8005, 6, Route209GateToHearthomeCity_RivalLeaveZ6
    CallIfEq VAR_0x8005, 7, Route209GateToHearthomeCity_RivalLeaveZ7
    CallIfEq VAR_0x8005, 8, Route209GateToHearthomeCity_RivalLeaveZ8
    CallIfEq VAR_0x8005, 9, Route209GateToHearthomeCity_RivalLeaveZ9
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_RIVAL
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    SetVar VAR_ROUTE_209_GATE_TO_HEARTHOME_CITY_STATE, 2
    SetFlag FLAG_UNK_0x09F9
    SetFlag FLAG_UNK_0x09FC
    SetFlag FLAG_UNK_0x09FD
    SetFlag FLAG_UNK_0x09FE
    SetFlag FLAG_UNK_0x09FF
    SetFlag FLAG_UNK_0x0A00
    SetFlag FLAG_UNK_0x0A07
    ReleaseAll
    End

Route209GateToHearthomeCity_RivalLeaveZ5:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalLeaveZ5
    WaitMovement
    Return

Route209GateToHearthomeCity_RivalLeaveZ6:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalLeaveZ6
    WaitMovement
    Return

Route209GateToHearthomeCity_RivalLeaveZ7:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalLeaveZ7
    WaitMovement
    Return

Route209GateToHearthomeCity_RivalLeaveZ8:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalLeaveZ8
    WaitMovement
    Return

Route209GateToHearthomeCity_RivalLeaveZ9:
    ApplyMovement LOCALID_RIVAL, Route209GateToHearthomeCity_Movement_RivalLeaveZ9
    WaitMovement
    Return

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalNoticePlayer:
    .short 0x003F, 1, 0x004B, 1, 0x003F, 1, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ5:
    .short 0x0012, 2, 0x0010, 2, 0x0026, 1, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ6:
    .short 0x0012, 2, 0x0010, 1, 0x0026, 1, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ7:
    .short 0x0012, 2, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ8:
    .short 0x0012, 2, 0x0011, 1, 0x0026, 1, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalWalkToPlayerZ9:
    .short 0x0012, 2, 0x0011, 2, 0x0026, 1, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_LockDir:
    .short 0x004B, 1, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_PlayerReact:
    .short 0x0022, 1, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_PlayerLookAtRival:
    .short 0x0023, 1, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalLeaveZ5:
    .short 0x0011, 2, 0x0012, 5, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalLeaveZ6:
    .short 0x0011, 1, 0x0012, 5, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalLeaveZ7:
    .short 0x0010, 1, 0x0012, 2, 0x0011, 1, 0x0012, 3, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalLeaveZ8:
    .short 0x0010, 1, 0x0012, 5, MOVEMENT_ACTION_END

    .balign 4, 0
Route209GateToHearthomeCity_Movement_RivalLeaveZ9:
    .short 0x0010, 2, 0x0012, 5, MOVEMENT_ACTION_END
