#include "macros/scrcmd.inc"
#include "res/text/bank/stark_mountain_room_3.h"
#include "res/field/maps/locals/stark_mountain_room_3.h"

    ScriptEntry StarkMountainRoom3_OnTransition
    ScriptEntry StarkMountainRoom3_OnLoad
    ScriptEntry StarkMountainRoom3_Buck_Unused
    ScriptEntry StarkMountainRoom3_Heatran
    ScriptEntry StarkMountainRoom3_OnFrame_Charon
    ScriptEntryEnd


StarkMountainRoom3_OnTransition:
    SetVarFromVar VAR_MAP_LOCAL_0x00, 0x409E
    CompareVarToValue VAR_STARK_MOUNTAIN_ROOM_3_STATE, 1
    CallIf 4, StarkMountainRoom3_Script_0495
    Call StarkMountainRoom3_Script_049B
    End

StarkMountainRoom3_OnLoad:
    GoToIfSet FLAG_MAP_LOCAL_REMOVE_OBJECT, StarkMountainRoom3_RemoveHeatran
    End

StarkMountainRoom3_Buck_Unused:
    BufferPlayerName 1
    NPCMessage StarkMountainRoom3_Text_ThatWasWicked
    End

StarkMountainRoom3_Heatran:
    LockAll
    PlaySE SE_CONFIRM_sseq_3
    WaitSE SE_CONFIRM_sseq_3
    CallIfUnset FLAG_BATTLED_STARK_MOUNTAIN_ROOM_3_HEATRAN, StarkMountainRoom3_Script_04F5
    SetVarFromValue VAR_STARK_MOUNTAIN_ROOM_3_STATE, 2
    PlayCry SPECIES_HEATRAN, 0
    Message StarkMountainRoom3_Text_HeatranCry
    CloseMessage
    SetFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    StartLegendaryBattle SPECIES_HEATRAN, 68
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, StarkMountainRoom3_LostBattle
    CheckLostBattle VAR_RESULT
    CallIfEq VAR_RESULT, 0, StarkMountainRoom3_Script_0507
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, 1, StarkMountainRoom3_Script_050D
    GoTo StarkMountainRoom3_Script_0518

    LockAll
    Message StarkMountainRoom3_Text_MagmaStoneWillBeMine
    CloseMessage
    WaitSE SE_CONFIRM_sseq_3
    PlaySE SEQ_SE_DP_FW089_sseq
    ScrCmd_29F 0
    StopSE SEQ_SE_DP_FW089_sseq
    ApplyMovement LOCALID_BUCK, StarkMountainRoom3_Movement_BuckWalkNorth
    ApplyMovement LOCALID_PLAYER, StarkMountainRoom3_Movement_PlayerWalkNorth
    WaitMovement
    ApplyMovement LOCALID_BUCK, StarkMountainRoom3_Movement_0584
    WaitMovement
    Message StarkMountainRoom3_Text_WhatsGoingOnHere
    CloseMessage
    ApplyMovement LOCALID_CHARON, StarkMountainRoom3_Movement_CharonGrabMagmaStone
    WaitMovement
    RemoveObject LOCALID_MAGMA_STONE
    Message StarkMountainRoom3_Text_BossOfRebornGalactic
    Message StarkMountainRoom3_Text_GoGoGo
    PlayCry SPECIES_CROAGUNK, 0
    WaitCry
    CloseMessage
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_CROAGUNK
    AddObject LOCALID_CROAGUNK
    ApplyMovement LOCALID_CROAGUNK, StarkMountainRoom3_Movement_CroagunkStealMagmaStone
    WaitMovement
    ApplyMovement LOCALID_CHARON, StarkMountainRoom3_Movement_CharonLookAround
    ApplyMovement LOCALID_GRUNT_M_1, StarkMountainRoom3_Movement_05CC
    ApplyMovement LOCALID_GRUNT_M_2, StarkMountainRoom3_Movement_05D4
    WaitMovement
    Message StarkMountainRoom3_Text_NoTheMagmaStone
    CloseMessage
    WaitTime 15, VAR_RESULT
    Message StarkMountainRoom3_Text_ExcellentWorkCroagunk
    CloseMessage
    RemoveObject LOCALID_CROAGUNK
    RemoveObject LOCALID_ROCK_SMASH_LOOKER
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_LOOKER
    AddObject LOCALID_LOOKER
    CallCommonScript CommonScript_SetLookerBGM
    Message StarkMountainRoom3_Text_DisguisingWasNotEasy
    CloseMessage
    ApplyMovement LOCALID_LOOKER, StarkMountainRoom3_Movement_LookerWalkToCharon
    ApplyMovement LOCALID_GRUNT_M_1, StarkMountainRoom3_Movement_GruntM1WatchLookerWalkToCharon
    ApplyMovement LOCALID_GRUNT_M_2, StarkMountainRoom3_Movement_GruntM2WatchLookerWalkToCharon
    WaitMovement
    Message StarkMountainRoom3_Text_RequestCooperation
    CloseMessage
    ApplyMovement LOCALID_GRUNT_M_1, StarkMountainRoom3_Movement_0614
    WaitMovement
    Message StarkMountainRoom3_Text_ItsThePolice
    ApplyMovement LOCALID_GRUNT_M_2, StarkMountainRoom3_Movement_GruntM2FaceGruntM1
    WaitMovement
    Message StarkMountainRoom3_Text_OneThingToBeDone
    CloseMessage
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_GRUNT_M_1, StarkMountainRoom3_Movement_GruntM1WalkOnSpotFastEast
    ApplyMovement LOCALID_GRUNT_M_2, StarkMountainRoom3_Movement_GruntM2WalkOnSpotFastWest
    WaitMovement
    Message StarkMountainRoom3_Text_RunAway
    CloseMessage
    ApplyMovement LOCALID_GRUNT_M_1, StarkMountainRoom3_Movement_GruntM1Leave
    ApplyMovement LOCALID_GRUNT_M_2, StarkMountainRoom3_Movement_GruntM2Leave
    ApplyMovement LOCALID_PLAYER, StarkMountainRoom3_Movement_PlayerWatchGruntsLeave
    WaitMovement
    ApplyMovement LOCALID_CHARON, StarkMountainRoom3_Movement_CharonWalkOnSpotSouth
    WaitMovement
    Message StarkMountainRoom3_Text_IKnowNothing
    Message StarkMountainRoom3_Text_NoResistingArrest
    CloseMessage
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_POLICEMEN
    AddObject LOCALID_POLICEMAN_1
    ApplyMovement LOCALID_POLICEMAN_1, StarkMountainRoom3_Movement_Policeman1Enter
    WaitMovement
    AddObject LOCALID_POLICEMAN_2
    ApplyMovement LOCALID_POLICEMAN_2, StarkMountainRoom3_Movement_Policeman2Enter
    WaitMovement
    Message StarkMountainRoom3_Text_TakeHimSomewhereCool
    CloseMessage
    ApplyMovement LOCALID_CHARON, StarkMountainRoom3_Movement_CharonWalkSouth
    ApplyMovement LOCALID_LOOKER, StarkMountainRoom3_Movement_LookerPushCharonSouth
    WaitMovement
    ApplyMovement LOCALID_CHARON, StarkMountainRoom3_Movement_CharonLeave
    ApplyMovement LOCALID_POLICEMAN_1, StarkMountainRoom3_Movement_Policeman1LeaveWithCharon
    ApplyMovement LOCALID_POLICEMAN_2, StarkMountainRoom3_Movement_Policeman2LeaveWithCharon
    WaitMovement
    RemoveObject LOCALID_CHARON
    RemoveObject LOCALID_POLICEMAN_1
    RemoveObject LOCALID_POLICEMAN_2
    BufferPlayerName 0
    Message StarkMountainRoom3_Text_ExitThisEnvironment
    CloseMessage
    SetVarFromValue VAR_STARK_MOUNTAIN_OUTSIDE_STATE, 2
    SetFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_BUCK
    SetFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_LOOKER
    SetVarFromValue VAR_STARK_MOUNTAIN_ROOM_3_STATE, 1
    SetFlag FLAG_ARRESTED_CHARON_STARK_MOUNTAIN
    ClearFlag FLAG_HIDE_GAME_CORNER_LOOKER
    ClearFlag FLAG_HIDE_SURVIVAL_AREA_RIVAL
    ClearFlag FLAG_HIDE_BATTLEGROUND_BUCK
    ClearFlag FLAG_HIDE_SURVIVAL_AREA_BUCK
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_OUTSIDE_BUCK
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_OUTSIDE_LOOKER
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    Warp 0x0106, 0x02EF, 233, 0
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    End

StarkMountainRoom3_OnFrame_Charon:
    LockAll
    Message StarkMountainRoom3_Text_MagmaStoneWillBeMine
    CloseMessage
    WaitSE SE_CONFIRM_sseq_3
    PlaySE SEQ_SE_DP_FW089_sseq
    ScrCmd_29F 0
    StopSE SEQ_SE_DP_FW089_sseq
    ApplyMovement LOCALID_BUCK, StarkMountainRoom3_Movement_BuckWalkNorth
    ApplyMovement LOCALID_PLAYER, StarkMountainRoom3_Movement_PlayerWalkNorth
    WaitMovement
    ApplyMovement LOCALID_BUCK, StarkMountainRoom3_Movement_0584
    WaitMovement
    Message StarkMountainRoom3_Text_WhatsGoingOnHere
    CloseMessage
    ApplyMovement LOCALID_CHARON, StarkMountainRoom3_Movement_CharonGrabMagmaStone
    WaitMovement
    RemoveObject LOCALID_MAGMA_STONE
    Message StarkMountainRoom3_Text_BossOfRebornGalactic
    Message StarkMountainRoom3_Text_GoGoGo
    PlayCry SPECIES_CROAGUNK, 0
    WaitCry
    CloseMessage
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_CROAGUNK
    AddObject LOCALID_CROAGUNK
    ApplyMovement LOCALID_CROAGUNK, StarkMountainRoom3_Movement_CroagunkStealMagmaStone
    WaitMovement
    ApplyMovement LOCALID_CHARON, StarkMountainRoom3_Movement_CharonLookAround
    ApplyMovement LOCALID_GRUNT_M_1, StarkMountainRoom3_Movement_05CC
    ApplyMovement LOCALID_GRUNT_M_2, StarkMountainRoom3_Movement_05D4
    WaitMovement
    Message StarkMountainRoom3_Text_NoTheMagmaStone
    CloseMessage
    WaitTime 15, VAR_RESULT
    Message StarkMountainRoom3_Text_ExcellentWorkCroagunk
    CloseMessage
    RemoveObject LOCALID_CROAGUNK
    RemoveObject LOCALID_ROCK_SMASH_LOOKER
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_LOOKER
    AddObject LOCALID_LOOKER
    CallCommonScript CommonScript_SetLookerBGM
    Message StarkMountainRoom3_Text_DisguisingWasNotEasy
    CloseMessage
    ApplyMovement LOCALID_LOOKER, StarkMountainRoom3_Movement_LookerWalkToCharon
    ApplyMovement LOCALID_GRUNT_M_1, StarkMountainRoom3_Movement_GruntM1WatchLookerWalkToCharon
    ApplyMovement LOCALID_GRUNT_M_2, StarkMountainRoom3_Movement_GruntM2WatchLookerWalkToCharon
    WaitMovement
    Message StarkMountainRoom3_Text_RequestCooperation
    CloseMessage
    ApplyMovement LOCALID_GRUNT_M_1, StarkMountainRoom3_Movement_0614
    WaitMovement
    Message StarkMountainRoom3_Text_ItsThePolice
    ApplyMovement LOCALID_GRUNT_M_2, StarkMountainRoom3_Movement_GruntM2FaceGruntM1
    WaitMovement
    Message StarkMountainRoom3_Text_OneThingToBeDone
    CloseMessage
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_GRUNT_M_1, StarkMountainRoom3_Movement_GruntM1WalkOnSpotFastEast
    ApplyMovement LOCALID_GRUNT_M_2, StarkMountainRoom3_Movement_GruntM2WalkOnSpotFastWest
    WaitMovement
    Message StarkMountainRoom3_Text_RunAway
    CloseMessage
    ApplyMovement LOCALID_GRUNT_M_1, StarkMountainRoom3_Movement_GruntM1Leave
    ApplyMovement LOCALID_GRUNT_M_2, StarkMountainRoom3_Movement_GruntM2Leave
    ApplyMovement LOCALID_PLAYER, StarkMountainRoom3_Movement_PlayerWatchGruntsLeave
    WaitMovement
    ApplyMovement LOCALID_CHARON, StarkMountainRoom3_Movement_CharonWalkOnSpotSouth
    WaitMovement
    Message StarkMountainRoom3_Text_IKnowNothing
    Message StarkMountainRoom3_Text_NoResistingArrest
    CloseMessage
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_POLICEMEN
    AddObject LOCALID_POLICEMAN_1
    ApplyMovement LOCALID_POLICEMAN_1, StarkMountainRoom3_Movement_Policeman1Enter
    WaitMovement
    AddObject LOCALID_POLICEMAN_2
    ApplyMovement LOCALID_POLICEMAN_2, StarkMountainRoom3_Movement_Policeman2Enter
    WaitMovement
    Message StarkMountainRoom3_Text_TakeHimSomewhereCool
    CloseMessage
    ApplyMovement LOCALID_CHARON, StarkMountainRoom3_Movement_CharonWalkSouth
    ApplyMovement LOCALID_LOOKER, StarkMountainRoom3_Movement_LookerPushCharonSouth
    WaitMovement
    ApplyMovement LOCALID_CHARON, StarkMountainRoom3_Movement_CharonLeave
    ApplyMovement LOCALID_POLICEMAN_1, StarkMountainRoom3_Movement_Policeman1LeaveWithCharon
    ApplyMovement LOCALID_POLICEMAN_2, StarkMountainRoom3_Movement_Policeman2LeaveWithCharon
    WaitMovement
    RemoveObject LOCALID_CHARON
    RemoveObject LOCALID_POLICEMAN_1
    RemoveObject LOCALID_POLICEMAN_2
    BufferPlayerName 0
    Message StarkMountainRoom3_Text_ExitThisEnvironment
    CloseMessage
    SetVarFromValue VAR_STARK_MOUNTAIN_OUTSIDE_STATE, 2
    SetFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_BUCK
    SetFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_LOOKER
    SetVarFromValue VAR_STARK_MOUNTAIN_ROOM_3_STATE, 1
    SetFlag FLAG_ARRESTED_CHARON_STARK_MOUNTAIN
    ClearFlag FLAG_HIDE_GAME_CORNER_LOOKER
    ClearFlag FLAG_HIDE_SURVIVAL_AREA_RIVAL
    ClearFlag FLAG_HIDE_BATTLEGROUND_BUCK
    ClearFlag FLAG_HIDE_SURVIVAL_AREA_BUCK
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_OUTSIDE_BUCK
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_OUTSIDE_LOOKER
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    Warp 0x0106, 0x02EF, 233, 0
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    End

StarkMountainRoom3_Script_0495:
    SetFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_BUCK
    Return

StarkMountainRoom3_Script_049B:
    GoToIfSet FLAG_CAUGHT_HEATRAN, StarkMountainRoom3_Script_0569
    CheckGameCompleted VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, StarkMountainRoom3_Script_0569
    GetSetNationalDexEnabled 2, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, StarkMountainRoom3_Script_0569
    GoToIfUnset FLAG_TALKED_TO_BATTLEGROUND_BUCK, StarkMountainRoom3_Script_0569
    CompareVarToValue VAR_STARK_MOUNTAIN_ROOM_3_STATE, 1
    GoToIf 5, StarkMountainRoom3_Script_0569
    ClearFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_HEATRAN
    Return

StarkMountainRoom3_RemoveHeatran:
    SetFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_HEATRAN
    RemoveObject LOCALID_HEATRAN
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    End

StarkMountainRoom3_Script_04F5:
    SetFlag FLAG_BATTLED_STARK_MOUNTAIN_ROOM_3_HEATRAN
    Return

StarkMountainRoom3_LostBattle:
    SetVarFromValue VAR_STARK_MOUNTAIN_ROOM_3_STATE, 1
    BlackOutFromBattle
    ReleaseAll
    End

StarkMountainRoom3_Script_0507:
    SetFlag FLAG_UNLOCKED_VS_SEEKER_LVL_5
    Return

StarkMountainRoom3_Script_050D:
    Message StarkMountainRoom3_Text_HeatranDisappeared
    WaitButton
    CloseMessage
    ReleaseAll
    End

StarkMountainRoom3_Script_0518:
    Message StarkMountainRoom3_Text_Imported_020
    CloseMessage
    FadeScreen 6, 3, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_OFF_MAP_BOULDER
    SetObjectEventPos LOCALID_UNUSED_OFF_MAP_BOULDER, 7, 6
    AddObject LOCALID_UNUSED_OFF_MAP_BOULDER
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    WaitTime 15, VAR_RESULT
    RemoveObject LOCALID_UNUSED_OFF_MAP_BOULDER
    SetVarFromValue VAR_0x8004, 0x01CA
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    CloseMessage
    SetFlag FLAG_CAUGHT_HEATRAN
    ReleaseAll
    End

StarkMountainRoom3_Script_0569:
    SetFlag FLAG_HIDE_STARK_MOUNTAIN_ROOM_3_HEATRAN
    Return

    .balign 4, 0


StarkMountainRoom3_Movement_BuckWalkNorth:
    Delay8
    WalkNormalNorth 2
    EndMovement

StarkMountainRoom3_Movement_PlayerWalkNorth:
    WalkNormalNorth 3
    EndMovement

StarkMountainRoom3_Movement_0584:
    WalkOnSpotNormalNorth
    EndMovement

StarkMountainRoom3_Movement_CharonGrabMagmaStone:
    WalkNormalNorth 2
    Delay8 2
    WalkOnSpotNormalSouth
    EndMovement

StarkMountainRoom3_Movement_CroagunkStealMagmaStone:
    WalkFastWest 2
    WalkFastNorth 3
    WalkOnSpotNormalNorth
    WalkFastSouth 3
    WalkFastEast 2
    EndMovement

StarkMountainRoom3_Movement_CharonLookAround:
    WalkOnSpotFastWest
    Delay8
    WalkOnSpotFastEast
    Delay8
    WalkOnSpotFastSouth
    EndMovement

StarkMountainRoom3_Movement_05CC:
    WalkOnSpotNormalEast
    EndMovement

StarkMountainRoom3_Movement_05D4:
    WalkOnSpotNormalEast
    EndMovement

StarkMountainRoom3_Movement_LookerWalkToCharon:
    WalkNormalWest 3
    WalkNormalNorth 3
    EndMovement

StarkMountainRoom3_Movement_GruntM1WatchLookerWalkToCharon:
    Delay8 3
    Delay4
    WalkOnSpotNormalNorth
    EndMovement

StarkMountainRoom3_Movement_GruntM2WatchLookerWalkToCharon:
    Delay8
    WalkOnSpotNormalSouth
    Delay8
    WalkOnSpotNormalWest
    Delay4
    WalkOnSpotNormalNorth
    EndMovement

StarkMountainRoom3_Movement_0614:
    WalkOnSpotNormalEast
    EndMovement

StarkMountainRoom3_Movement_GruntM2FaceGruntM1:
    WalkOnSpotNormalWest
    EndMovement

StarkMountainRoom3_Movement_GruntM1WalkOnSpotFastEast:
    WalkOnSpotFastEast 3
    EndMovement

StarkMountainRoom3_Movement_GruntM2WalkOnSpotFastWest:
    WalkOnSpotFastWest 3
    EndMovement

StarkMountainRoom3_Movement_GruntM1Leave:
    WalkFastEast 2
    WalkFastSouth 5
    WalkFastWest
    WalkFastSouth
    SetInvisible
    EndMovement

StarkMountainRoom3_Movement_GruntM2Leave:
    WalkFastSouth 5
    WalkFastWest
    WalkFastSouth
    SetInvisible
    EndMovement

StarkMountainRoom3_Movement_PlayerWatchGruntsLeave:
    Delay8 2
    WalkOnSpotNormalEast
    Delay8 2
    WalkOnSpotNormalNorth
    EndMovement

StarkMountainRoom3_Movement_CharonWalkOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

StarkMountainRoom3_Movement_Policeman1Enter:
    WalkNormalNorth 2
    WalkNormalEast
    WalkNormalNorth 3
    WalkNormalWest 2
    WalkOnSpotNormalNorth
    EndMovement

StarkMountainRoom3_Movement_Policeman2Enter:
    WalkNormalEast
    WalkNormalNorth 4
    WalkNormalWest
    WalkOnSpotNormalNorth
    EndMovement

StarkMountainRoom3_Movement_CharonWalkSouth:
    Delay8 2
    WalkNormalSouth 3
    EndMovement

StarkMountainRoom3_Movement_LookerPushCharonSouth:
    WalkNormalWest
    WalkNormalNorth
    WalkNormalEast
    WalkNormalSouth 2
    EndMovement

StarkMountainRoom3_Movement_CharonLeave:
    WalkNormalSouth
    WalkNormalEast
    WalkNormalSouth 3
    WalkNormalWest
    WalkNormalSouth
    SetInvisible
    EndMovement

StarkMountainRoom3_Movement_Policeman1LeaveWithCharon:
    WalkNormalEast
    WalkNormalSouth
    WalkNormalEast
    WalkNormalSouth 3
    WalkNormalWest
    WalkNormalSouth 2
    EndMovement

StarkMountainRoom3_Movement_Policeman2LeaveWithCharon:
    WalkNormalEast
    WalkNormalSouth 3
    WalkNormalWest
    WalkNormalSouth 2
    SetInvisible
    EndMovement
