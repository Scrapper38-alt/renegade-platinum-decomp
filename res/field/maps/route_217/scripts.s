#include "macros/scrcmd.inc"
#include "res/text/bank/route_217.h"
#include "res/field/maps/locals/route_217.h"


    ScriptEntry Route217_IceRock
    ScriptEntry Route217_ArrowSignpostLakeAcuity
    ScriptEntry Route217_SnowpointNPCF
    ScriptEntry Route217_CoordEvent_Maylene
    ScriptEntryEnd

Route217_IceRock:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckFlag 0x090C
    GoToIf 1, Route217_IceRockRepeat
    Message Route217_Text_Imported_007
    SetVarFromValue VAR_0x8004, ITEM_ICE_STONE
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    SetFlag 0x090C
    ReleaseAll
    End

Route217_ArrowSignpostLakeAcuity:
    ShowArrowSign Route217_Text_SignLakeAcuity
    End

Route217_SnowpointNPCF:
    NPCMessage Route217_Text_ImUsingDowsingMachine
    End

Route217_CoordEvent_Maylene:
    LockAll
    ClearFlag FLAG_HIDE_ROUTE_217_MAYLENE
    AddObject LOCALID_MAYLENE
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8004, 302, Route217_MayleneEnterX302
    CallIfEq VAR_0x8004, 303, Route217_MayleneEnterX303
    BufferPlayerName 0
    Message Route217_Text_OhPlayer
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route217_Movement_PlayerWalkOnSpotSouth
    WaitMovement
    ApplyMovement LOCALID_MAYLENE, Route217_Movement_MayleneWalkNorth
    WaitMovement
    Message Route217_Text_Imported_005
    SetVarFromValue VAR_0x8004, ITEM_TM52
    SetVarFromValue VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    Message Route217_Text_Imported_006
    CloseMessage
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8004, 302, Route217_MayleneLeaveX302
    CallIfEq VAR_0x8004, 303, Route217_MayleneLeaveX303
    RemoveObject LOCALID_MAYLENE
    SetVar VAR_ROUTE_217_STATE, 1
    SetFlag FLAG_HIDE_VEILSTONE_CITY_GYM_MAYLENE
    ReleaseAll
    End

Route217_MayleneEnterX302:
    ApplyMovement LOCALID_MAYLENE, Route217_Movement_MayleneEnterX302
    WaitMovement
    Return

Route217_MayleneEnterX303:
    ApplyMovement LOCALID_MAYLENE, Route217_Movement_MayleneEnterX303
    WaitMovement
    Return

Route217_MayleneLeaveX302:
    ApplyMovement LOCALID_PLAYER, Route217_Movement_PlayerWatchMayleneLeave
    ApplyMovement LOCALID_MAYLENE, Route217_Movement_MayleneLeaveX302
    WaitMovement
    Return

Route217_MayleneLeaveX303:
    ApplyMovement LOCALID_PLAYER, Route217_Movement_PlayerWatchMayleneLeave
    ApplyMovement LOCALID_MAYLENE, Route217_Movement_MayleneLeaveX303
    WaitMovement
    Return

Route217_IceRockRepeat:
    Message Route217_Text_BoulderEncrustedWithIce
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
Route217_Movement_PlayerWalkOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
Route217_Movement_MayleneWalkNorth:
    WalkNormalNorth
    EndMovement

    .balign 4, 0
Route217_Movement_MayleneEnterX302:
    WalkNormalNorth 4
    WalkNormalWest 3
    WalkNormalNorth
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
Route217_Movement_MayleneEnterX303:
    WalkNormalNorth 4
    WalkNormalWest 2
    WalkNormalNorth
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
Route217_Movement_PlayerWatchMayleneLeave:
    Delay8 2
    Delay4
    WalkOnSpotNormalNorth
    EndMovement

    .balign 4, 0
Route217_Movement_MayleneLeaveX302:
    WalkNormalEast
    WalkNormalNorth 3
    WalkNormalEast 2
    WalkNormalNorth 9
    EndMovement

    .balign 4, 0
Route217_Movement_MayleneLeaveX303:
    WalkNormalWest
    WalkNormalNorth 3
    WalkNormalEast 3
    WalkNormalNorth 9
    EndMovement
