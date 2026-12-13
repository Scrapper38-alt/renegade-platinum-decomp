#include "macros/scrcmd.inc"
#include "res/text/bank/route_218_gate_to_canalave_city.h"
#include "res/field/maps/locals/route_218_gate_to_canalave_city.h"


    ScriptEntry Route218GateToCanalaveCity_CoordEvent_Guard
    ScriptEntry Route218GateToCanalaveCity_CoordEvent_ScientistM
    ScriptEntry Route218GateToCanalaveCity_Policeman
    ScriptEntryEnd

Route218GateToCanalaveCity_CoordEvent_ScientistM:
    LockAll
    Call Route218GateToCanalaveCity_ScientistMWalkToPlayer
    BufferPlayerName 0
    BufferCounterpartName 1
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, GENDER_MALE, Route218GateToCanalaveCity_UpgradeYourPokedexMale
    GoTo Route218GateToCanalaveCity_UpgradeYourPokedexFemale

Route218GateToCanalaveCity_CoordEvent_GuardRetained:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq 0x406C, 1, Route218GateToCanalaveCity_GateAlreadyOpen
    Message Route218GateToCanalaveCity_Text_ISureAmThirsty
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route218GateToCanalaveCity_CoordEvent_Guard:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq 0x406C, 1, Route218GateToCanalaveCity_GateAlreadyOpen
    Message Route218GateToCanalaveCity_Text_ISureAmThirsty
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route218GateToCanalaveCity_Policeman:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    ApplyMovement LOCALID_POLICEMAN, Route218GateToCanalaveCity_Movement_PolicemanFacePlayer
    WaitMovement
    ApplyMovement LOCALID_PLAYER, Route218GateToCanalaveCity_Movement_PlayerFaceNorth
    WaitMovement
    CheckItem ITEM_S_S_TICKET, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route218GateToCanalaveCity_TicketAccepted
    Message Route218GateToCanalaveCity_Text_Imported_005
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route218GateToCanalaveCity_Movement_PlayerWalkEast
    WaitMovement
    ReleaseAll
    End

Route218GateToCanalaveCity_ScientistMWalkToPlayer:
    GetPlayerMapPos VAR_0x8005, VAR_0x8006
    GoToIfEq VAR_0x8006, 5, Route218GateToCanalaveCity_ScientistMWalkToPlayerZ5
    GoToIfEq VAR_0x8006, 6, Route218GateToCanalaveCity_ScientistMWalkToPlayerZ6
    GoToIfEq VAR_0x8006, 7, Route218GateToCanalaveCity_ScientistMWalkToPlayerZ7
    GoToIfEq VAR_0x8006, 8, Route218GateToCanalaveCity_ScientistMWalkToPlayerZ8
    GoTo Route218GateToCanalaveCity_ScientistMWalkToPlayerZ9

Route218GateToCanalaveCity_UpgradeYourPokedexMale:
    Message Route218GateToCanalaveCity_Text_UpgradeYourPokedexMale
    GoTo Route218GateToCanalaveCity_UpgradePokdex

Route218GateToCanalaveCity_UpgradeYourPokedexFemale:
    Message Route218GateToCanalaveCity_Text_UpgradeYourPokedexFemale
    GoTo Route218GateToCanalaveCity_UpgradePokdex

Route218GateToCanalaveCity_ScientistMWalkToPlayerZ5:
    ApplyMovement 1, Route218GateToCanalaveCity_Movement_ScientistMWalkToPlayerZ5
    WaitMovement
    Return

Route218GateToCanalaveCity_ScientistMWalkToPlayerZ6:
    ApplyMovement 1, Route218GateToCanalaveCity_Movement_ScientistMWalkToPlayerZ6
    WaitMovement
    Return

Route218GateToCanalaveCity_ScientistMWalkToPlayerZ7:
    ApplyMovement 1, Route218GateToCanalaveCity_Movement_ScientistMWalkToPlayerZ7
    WaitMovement
    Return

Route218GateToCanalaveCity_ScientistMWalkToPlayerZ8:
    ApplyMovement 1, Route218GateToCanalaveCity_Movement_ScientistMWalkToPlayerZ8
    WaitMovement
    Return

Route218GateToCanalaveCity_ScientistMWalkToPlayerZ9:
    ApplyMovement 1, Route218GateToCanalaveCity_Movement_ScientistMWalkToPlayerZ9
    WaitMovement
    Return

Route218GateToCanalaveCity_UpgradePokdex:
    Message Route218GateToCanalaveCity_Text_DisplayMaleAndFemale
    CloseMessage
    TurnOnPokedexFormDetection
    Call Route218GateToCanalaveCity_ScientistMLeave
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    SetFlag FLAG_HIDE_ROUTE_218_GATE_TO_CANALAVE_CITY_SCIENTIST_M
    RemoveObject 1
    SetVar VAR_ROUTE_218_GATE_TO_CANALAVE_CITY_STATE, 1
    ReleaseAll
    End

Route218GateToCanalaveCity_ScientistMLeave:
    GetPlayerMapPos VAR_0x8005, VAR_0x8006
    GoToIfEq VAR_0x8006, 5, Route218GateToCanalaveCity_ScientistMLeaveZ5
    GoToIfEq VAR_0x8006, 6, Route218GateToCanalaveCity_ScientistMLeaveZ6
    GoToIfEq VAR_0x8006, 7, Route218GateToCanalaveCity_ScientistMLeaveZ7
    GoToIfEq VAR_0x8006, 8, Route218GateToCanalaveCity_ScientistMLeaveZ8
    GoTo Route218GateToCanalaveCity_ScientistMLeaveZ9

Route218GateToCanalaveCity_ScientistMLeaveZ5:
    ApplyMovement 1, Route218GateToCanalaveCity_Movement_ScientistMLeaveZ5
    WaitMovement
    Return

Route218GateToCanalaveCity_ScientistMLeaveZ6:
    ApplyMovement 1, Route218GateToCanalaveCity_Movement_ScientistMLeaveZ6
    WaitMovement
    Return

Route218GateToCanalaveCity_ScientistMLeaveZ7:
    ApplyMovement 1, Route218GateToCanalaveCity_Movement_ScientistMLeaveZ7
    WaitMovement
    Return

Route218GateToCanalaveCity_ScientistMLeaveZ8:
    ApplyMovement 1, Route218GateToCanalaveCity_Movement_ScientistMLeaveZ8
    WaitMovement
    Return

Route218GateToCanalaveCity_ScientistMLeaveZ9:
    ApplyMovement 1, Route218GateToCanalaveCity_Movement_ScientistMLeaveZ9
    WaitMovement
    Return

Route218GateToCanalaveCity_TicketAccepted:
    Message Route218GateToCanalaveCity_Text_Imported_006
    WaitButton
    CloseMessage
    RemoveItem ITEM_S_S_TICKET, 1, VAR_RESULT
    SetVar 0x406C, 1
    ReleaseAll
    End

Route218GateToCanalaveCity_GateAlreadyOpen:
    Message Route218GateToCanalaveCity_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
Route218GateToCanalaveCity_Movement_PolicemanFacePlayer:
    FaceSouth
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_PlayerFaceNorth:
    FaceNorth
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_PlayerWalkEast:
    WalkNormalEast
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_ScientistMWalkToPlayerZ5:
    EmoteExclamationMark
    WalkNormalEast
    WalkNormalNorth 2
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_ScientistMWalkToPlayerZ6:
    EmoteExclamationMark
    WalkNormalEast
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_ScientistMWalkToPlayerZ7:
    EmoteExclamationMark
    WalkNormalEast
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_ScientistMWalkToPlayerZ8:
    EmoteExclamationMark
    WalkNormalEast
    WalkNormalSouth
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_ScientistMWalkToPlayerZ9:
    EmoteExclamationMark
    WalkNormalEast
    WalkNormalSouth 2
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_ScientistMLeaveZ5:
    WalkNormalSouth 2
    WalkNormalEast 4
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_ScientistMLeaveZ6:
    WalkNormalSouth
    WalkNormalEast 4
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_ScientistMLeaveZ7:
    WalkNormalNorth
    WalkNormalEast 3
    WalkNormalSouth
    WalkNormalEast
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_ScientistMLeaveZ8:
    WalkNormalNorth
    WalkNormalEast 4
    EndMovement

    .balign 4, 0
Route218GateToCanalaveCity_Movement_ScientistMLeaveZ9:
    WalkNormalNorth 2
    WalkNormalEast 4
    EndMovement
