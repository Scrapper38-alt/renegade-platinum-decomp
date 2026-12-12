#include "macros/scrcmd.inc"
#include "res/text/bank/victory_road_1f.h"
#include "res/field/maps/locals/victory_road_1f.h"


    ScriptEntry VictoryRoad_OnTransition
    ScriptEntry VictoryRoad_Collector
    ScriptEntry VictoryRoad_Route224Collector
    ScriptEntry VictoryRoad_Route224CoordEvent
    ScriptEntry VictoryRoad_Nurse
    ScriptEntryEnd

VictoryRoad_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_VICTORY_ROAD
    GoToIfUnset FLAG_GAME_COMPLETED, VictoryRoad_DontHideCollector
    GetNationalDexEnabled VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, FALSE, VictoryRoad_DontHideCollector
    SetFlag FLAG_HIDE_VICTORY_ROAD_1F_COLLECTOR
    End

VictoryRoad_Collector:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_GAME_COMPLETED, VictoryRoad1F_YoullMeetManyPokemonEnd
    Message VictoryRoad1F_Text_AimForPokemonLeague
    GoTo VictoryRoad1F_CollectorEnd

VictoryRoad1F_YoullMeetManyPokemon:
    NPCMessage VictoryRoad1F_Text_Imported_013
    End

VictoryRoad_Route224Collector:
    NPCMessage VictoryRoad1F_Text_Imported_013
    End

VictoryRoad_Route224CoordEvent:
    LockAll
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8004, 37, VictoryRoad_Route224CollectorFaceWest
    CallIfEq VAR_0x8004, 39, VictoryRoad_Route224CollectorFaceEast
    Message VictoryRoad1F_Text_Imported_014
    CloseMessage
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8004, 37, VictoryRoad_Route224PlayerWalkOnSpotEast
    CallIfEq VAR_0x8004, 39, VictoryRoad_Route224PlayerWalkOnSpotWest
    Message VictoryRoad1F_Text_Imported_015
    CloseMessage
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    ApplyMovement LOCALID_PLAYER, VictoryRoad_Movement_PlayerWalkSouth
    ApplyMovement LOCALID_ROUTE_224_COLLECTOR, VictoryRoad_Movement_CollectorFaceSouth
    WaitMovement
    ReleaseAll
    End

VictoryRoad_Nurse:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message VictoryRoad1F_Text_Imported_016
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_BLACK
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_BLACK
    WaitFadeScreen
    Message VictoryRoad1F_Text_Imported_017
    WaitButton
    CloseMessage
    ReleaseAll
    End

VictoryRoad_DontHideCollector:
    End

VictoryRoad1F_YoullMeetManyPokemonEnd:
    Message VictoryRoad1F_Text_YoullMeetManyPokemon
    GoTo VictoryRoad1F_CollectorEnd

VictoryRoad1F_CollectorEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

VictoryRoad_Route224CollectorFaceWest:
    ApplyMovement LOCALID_ROUTE_224_COLLECTOR, VictoryRoad_Movement_CollectorFaceWest
    WaitMovement
    Return

VictoryRoad_Route224CollectorFaceEast:
    ApplyMovement LOCALID_ROUTE_224_COLLECTOR, VictoryRoad_Movement_CollectorFaceEast
    WaitMovement
    Return

VictoryRoad_Route224PlayerWalkOnSpotEast:
    ApplyMovement LOCALID_PLAYER, VictoryRoad_Movement_PlayerWalkOnSpotEast
    WaitMovement
    Return

VictoryRoad_Route224PlayerWalkOnSpotWest:
    ApplyMovement LOCALID_PLAYER, VictoryRoad_Movement_PlayerWalkOnSpotWest
    WaitMovement
    Return

    .balign 4, 0
VictoryRoad_Movement_PlayerWalkSouth:
    WalkNormalSouth
    EndMovement

    .balign 4, 0
VictoryRoad_Movement_CollectorFaceSouth:
    FaceSouth
    EndMovement

    .balign 4, 0
VictoryRoad_Movement_CollectorFaceWest:
    FaceWest
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
VictoryRoad_Movement_CollectorFaceEast:
    FaceEast
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
VictoryRoad_Movement_PlayerWalkOnSpotEast:
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
VictoryRoad_Movement_PlayerWalkOnSpotWest:
    WalkOnSpotNormalWest
    EndMovement

    .balign 4, 0
