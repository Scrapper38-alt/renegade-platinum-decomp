#include "macros/scrcmd.inc"
#include "res/text/bank/hall_of_origin.h"
#include "res/field/maps/locals/hall_of_origin.h"


    ScriptEntry HallOfOrigin_OnLoad
    ScriptEntry HallOfOrigin_CoordEvent_Arceus
    ScriptEntry HallOfOrigin_OnTransition
    ScriptEntry HallOfOrigin_CoordEvent_Arceus_2
    ScriptEntryEnd

HallOfOrigin_OnTransition:
    GoToIfSet FLAG_CAUGHT_ARCEUS, HallOfOrigin_HideArceus
    ClearFlag FLAG_HIDE_HALL_OF_ORIGIN_ARCEUS
    End

HallOfOrigin_OnLoad:
    GoToIfSet FLAG_MAP_LOCAL_REMOVE_OBJECT, HallOfOrigin_RemoveArceus
    End

HallOfOrigin_CoordEvent_Arceus:
HallOfOrigin_CoordEvent_Arceus_2:
    LockAll
    SetVar VAR_HALL_OF_ORIGIN_STATE, 0
    Call HallOfOrigin_PlayerNoticeArceus
    Call HallOfOrigin_PlayerWalkToArceus
    PlayCry SPECIES_ARCEUS
    WaitCry
    Call HallOfOrigin_PlayerWalkNorth
    PlayCry SPECIES_ARCEUS
    Message HallOfOrigin_Text_ArceusCry
    CloseMessage
    SetFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    StartLegendaryBattle SPECIES_ARCEUS, 80
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, HallOfOrigin_BlackOut
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, HallOfOrigin_DefeatedArceus
    CallIfEq VAR_ARCEUS_EVENT_STATE, 0, HallOfOrigin_IncreaseArceusEventState
    SetFlag FLAG_CAUGHT_ARCEUS
    ReleaseAll
    End

HallOfOrigin_HideArceus:
    SetFlag FLAG_HIDE_HALL_OF_ORIGIN_ARCEUS
    End

HallOfOrigin_RemoveArceus:
    SetFlag FLAG_HIDE_HALL_OF_ORIGIN_ARCEUS
    RemoveObject LOCALID_ARCEUS
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    End

HallOfOrigin_PlayerNoticeArceus:
    ApplyMovement LOCALID_PLAYER, HallOfOrigin_Movement_PlayerExclamationMark
    WaitMovement
    Return

HallOfOrigin_PlayerWalkToArceus:
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    SetVar VAR_0x8008, VAR_0x8004
    GoToIfEq VAR_0x8008, 30, HallOfOrigin_PlayerWalkToArceusX30
    GoToIfEq VAR_0x8008, 31, HallOfOrigin_PlayerWalkToArceusX31
    GoToIfEq VAR_0x8008, 32, HallOfOrigin_PlayerWalkToArceusX32
    Return

HallOfOrigin_PlayerWalkNorth:
    ApplyMovement LOCALID_PLAYER, HallOfOrigin_Movement_PlayerWalkNorth
    WaitMovement
    Return

HallOfOrigin_BlackOut:
    ClearFlag FLAG_HIDE_HALL_OF_ORIGIN_ARCEUS
    BlackOutFromBattle
    ReleaseAll
    End

HallOfOrigin_DefeatedArceus:
    Message HallOfOrigin_Text_ArceusDisappeared
    WaitButton
    CloseMessage
    ClearFlag FLAG_HIDE_HALL_OF_ORIGIN_ARCEUS
    ReleaseAll
    End

HallOfOrigin_IncreaseArceusEventState:
    SetVar VAR_ARCEUS_EVENT_STATE, 1
    Return

HallOfOrigin_PlayerWalkToArceusX30:
    ApplyMovement LOCALID_PLAYER, HallOfOrigin_Movement_PlayerWalkToArceusX30
    WaitMovement
    GoTo HallOfOrigin_PlayerWalkToArceusReturn

HallOfOrigin_PlayerWalkToArceusX31:
    ApplyMovement LOCALID_PLAYER, HallOfOrigin_Movement_PlayerWalkToArceusX31
    WaitMovement
    GoTo HallOfOrigin_PlayerWalkToArceusReturn

HallOfOrigin_PlayerWalkToArceusX32:
    ApplyMovement LOCALID_PLAYER, HallOfOrigin_Movement_PlayerWalkToArceusX32
    WaitMovement
    GoTo HallOfOrigin_PlayerWalkToArceusReturn

HallOfOrigin_PlayerWalkToArceusReturn:
    Return

    .balign 4, 0
HallOfOrigin_Movement_PlayerExclamationMark:
    EmoteExclamationMark
    Delay16
    EndMovement

    .balign 4, 0
HallOfOrigin_Movement_PlayerWalkNorth:
    WalkNormalNorth 2
    EndMovement

    .balign 4, 0
HallOfOrigin_Movement_PlayerWalkToArceusX30:
    WalkNormalNorth 4
    WalkNormalEast
    FaceNorth
    EndMovement

    .balign 4, 0
HallOfOrigin_Movement_PlayerWalkToArceusX31:
    WalkNormalNorth 4
    EndMovement

    .balign 4, 0
HallOfOrigin_Movement_PlayerWalkToArceusX32:
    WalkNormalNorth 4
    WalkNormalWest
    FaceNorth
    EndMovement
