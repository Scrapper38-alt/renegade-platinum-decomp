#include "macros/scrcmd.inc"
#include "res/text/bank/route_208_gate_to_hearthome_city.h"
#include "res/field/maps/locals/route_208_gate_to_hearthome_city.h"


    ScriptEntry Route208GateToHearthomeCity_PokemonBreederM
    ScriptEntry Route208GateToHearthomeCity_MiddleAgedWoman
    ScriptEntry Route208GateToHearthomeCity_Clefairy
    ScriptEntry Route208GateToHearthomeCity_AaronCoordinate
    ScriptEntryEnd

Route208GateToHearthomeCity_PokemonBreederM:
    NPCMessage Route208GateToHearthomeCity_Text_HearthomeCityGreatPlace
    End

Route208GateToHearthomeCity_MiddleAgedWoman:
    NPCMessage Route208GateToHearthomeCity_Text_YouSayHearthomeISayContests
    End

Route208GateToHearthomeCity_Clefairy:
    PokemonCryAndMessage SPECIES_CLEFAIRY, Route208GateToHearthomeCity_Text_ClefairyCryPippii
    End

Route208GateToHearthomeCity_AaronCoordinate:
    LockAll
    BufferPlayerName 0
    RemoveObject LOCALID_AARON
    SetObjectEventPos LOCALID_AARON, 1, 7
    PlaySE 0x0603
    AddObject LOCALID_AARON
    WaitSE 0x0603
    LockObject LOCALID_AARON
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    GoToIfEq VAR_0x8005, 5, Route208GateToHearthomeCity_AaronApproachFromWest
    GoToIfEq VAR_0x8005, 6, Route208GateToHearthomeCity_AaronApproachFromMiddleWest
    GoToIfEq VAR_0x8005, 8, Route208GateToHearthomeCity_AaronApproachFromMiddleEast
    GoToIfEq VAR_0x8005, 9, Route208GateToHearthomeCity_AaronApproachFromEast
    GoTo Route208GateToHearthomeCity_AaronApproachStraight

// The target retains this earlier Aaron flow before the live handlers below.
// The coordinate dispatcher above jumps over it to the live approach paths.
Route208GateToHearthomeCity_AaronLegacyApproachFromWest:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronApproachFromWest
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronApproachComplete

Route208GateToHearthomeCity_AaronLegacyApproachFromMiddleWest:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronApproachFromMiddleWest
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronApproachComplete

Route208GateToHearthomeCity_AaronLegacyApproachFromMiddleEast:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronApproachFromMiddleEast
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronApproachComplete

Route208GateToHearthomeCity_AaronLegacyApproachFromEast:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronApproachFromEast
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronApproachComplete

Route208GateToHearthomeCity_AaronLegacyApproachStraight:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronApproachStraight
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronApproachComplete

Route208GateToHearthomeCity_AaronLegacyPlayerFaceWest:
    ApplyMovement LOCALID_PLAYER, Route208GateToHearthomeCity_Movement_PlayerFaceWest
    WaitMovement
    Message Route208GateToHearthomeCity_Text_Imported_003
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    BufferPlayerName 0
    Message Route208GateToHearthomeCity_Text_Imported_009
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route208GateToHearthomeCity_AaronAskAgain
    GoTo Route208GateToHearthomeCity_AaronBattle
    Message Route208GateToHearthomeCity_Text_Imported_005
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route208GateToHearthomeCity_AaronAskAgain
    GoTo Route208GateToHearthomeCity_AaronBattle
    Message Route208GateToHearthomeCity_Text_Imported_004
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_0946_AARON
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route208GateToHearthomeCity_AaronLost
    LockAll
    Message Route208GateToHearthomeCity_Text_Imported_007
    GoTo Route208GateToHearthomeCity_AaronReward
    ReturnToField
    LockAll
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message Route208GateToHearthomeCity_Text_Imported_006
    GoTo Route208GateToHearthomeCity_AaronReward

Route208GateToHearthomeCity_AaronLegacyReward:
    Message Route208GateToHearthomeCity_Text_Imported_008
    SetVar VAR_0x8004, ITEM_TM81
    SetVar VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    Message Route208GateToHearthomeCity_Text_Imported_010
    CloseMessage
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    GoToIfEq VAR_0x8005, 5, Route208GateToHearthomeCity_AaronLeaveWest
    GoToIfEq VAR_0x8005, 6, Route208GateToHearthomeCity_AaronLeaveMiddleWest
    GoToIfEq VAR_0x8005, 8, Route208GateToHearthomeCity_AaronLeaveMiddleEast
    GoToIfEq VAR_0x8005, 9, Route208GateToHearthomeCity_AaronLeaveEast
    GoTo Route208GateToHearthomeCity_AaronLeaveStraight

Route208GateToHearthomeCity_AaronLegacyLeaveFromWest:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronLeaveFromWest
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronLeaveComplete

Route208GateToHearthomeCity_AaronLegacyLeaveFromMiddleWest:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronLeaveFromMiddleWest
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronLeaveComplete

Route208GateToHearthomeCity_AaronLegacyLeaveFromMiddleEast:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronLeaveFromMiddleEast
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronLeaveComplete

Route208GateToHearthomeCity_AaronLegacyLeaveFromEast:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronLeaveFromEast
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronLeaveComplete

Route208GateToHearthomeCity_AaronLegacyLeaveStraight:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronLeaveStraight
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronLeaveComplete

Route208GateToHearthomeCity_AaronLegacyLeaveComplete:
    PlaySE 0x0603
    RemoveObject LOCALID_AARON
    WaitSE 0x0603
    SetVar 0x4038, 1
    ReleaseAll
    End

Route208GateToHearthomeCity_AaronApproachFromWest:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronApproachFromWest
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronApproachComplete

Route208GateToHearthomeCity_AaronApproachFromMiddleWest:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronApproachFromMiddleWest
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronApproachComplete

Route208GateToHearthomeCity_AaronApproachFromMiddleEast:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronApproachFromMiddleEast
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronApproachComplete

Route208GateToHearthomeCity_AaronApproachFromEast:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronApproachFromEast
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronApproachComplete

Route208GateToHearthomeCity_AaronApproachStraight:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronApproachStraight
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronApproachComplete

Route208GateToHearthomeCity_AaronApproachComplete:
    ApplyMovement LOCALID_PLAYER, Route208GateToHearthomeCity_Movement_PlayerFaceWest
    WaitMovement
    Message Route208GateToHearthomeCity_Text_Imported_003
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    BufferPlayerName 0
    Message Route208GateToHearthomeCity_Text_Imported_009
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route208GateToHearthomeCity_AaronAskAgain
    GoTo Route208GateToHearthomeCity_AaronBattle

Route208GateToHearthomeCity_AaronAskAgain:
    Message Route208GateToHearthomeCity_Text_Imported_005
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route208GateToHearthomeCity_AaronAskAgain
    GoTo Route208GateToHearthomeCity_AaronBattle

Route208GateToHearthomeCity_AaronBattle:
    Message Route208GateToHearthomeCity_Text_Imported_004
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_0946_AARON
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route208GateToHearthomeCity_AaronLost
    LockAll
    Message Route208GateToHearthomeCity_Text_Imported_007
    GoTo Route208GateToHearthomeCity_AaronReward

Route208GateToHearthomeCity_AaronLost:
    ReturnToField
    LockAll
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message Route208GateToHearthomeCity_Text_Imported_006
    GoTo Route208GateToHearthomeCity_AaronReward

Route208GateToHearthomeCity_AaronReward:
    Message Route208GateToHearthomeCity_Text_Imported_008
    SetVar VAR_0x8004, ITEM_TM81
    SetVar VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    Message Route208GateToHearthomeCity_Text_Imported_010
    CloseMessage
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    GoToIfEq VAR_0x8005, 5, Route208GateToHearthomeCity_AaronLeaveWest
    GoToIfEq VAR_0x8005, 6, Route208GateToHearthomeCity_AaronLeaveMiddleWest
    GoToIfEq VAR_0x8005, 8, Route208GateToHearthomeCity_AaronLeaveMiddleEast
    GoToIfEq VAR_0x8005, 9, Route208GateToHearthomeCity_AaronLeaveEast
    GoTo Route208GateToHearthomeCity_AaronLeaveStraight

Route208GateToHearthomeCity_AaronLeaveWest:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronLeaveFromWest
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronLeaveComplete

Route208GateToHearthomeCity_AaronLeaveMiddleWest:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronLeaveFromMiddleWest
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronLeaveComplete

Route208GateToHearthomeCity_AaronLeaveMiddleEast:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronLeaveFromMiddleEast
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronLeaveComplete

Route208GateToHearthomeCity_AaronLeaveEast:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronLeaveFromEast
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronLeaveComplete

Route208GateToHearthomeCity_AaronLeaveStraight:
    ApplyMovement LOCALID_AARON, Route208GateToHearthomeCity_Movement_AaronLeaveStraight
    WaitMovement
    GoTo Route208GateToHearthomeCity_AaronLeaveComplete

Route208GateToHearthomeCity_AaronLeaveComplete:
    PlaySE 0x0603
    RemoveObject LOCALID_AARON
    WaitSE 0x0603
    SetVar VAR_UNUSED_0x40B3, 1
    ReleaseAll
    End

Route208GateToHearthomeCity_Movement_AaronApproachFromWest:
    WalkNormalEast 1
    WalkNormalNorth 2
    WalkNormalEast 3
    .short MOVEMENT_ACTION_END

    .balign 4, 0
Route208GateToHearthomeCity_Movement_AaronApproachFromMiddleWest:
    WalkNormalEast 1
    WalkNormalNorth 1
    WalkNormalEast 3
    .short MOVEMENT_ACTION_END

    .balign 4, 0
Route208GateToHearthomeCity_Movement_AaronApproachFromMiddleEast:
    WalkNormalEast 1
    WalkNormalSouth 1
    WalkNormalEast 3
    .short MOVEMENT_ACTION_END

    .balign 4, 0
Route208GateToHearthomeCity_Movement_AaronApproachFromEast:
    WalkNormalEast 1
    WalkNormalSouth 2
    WalkNormalEast 3
    .short MOVEMENT_ACTION_END

    .balign 4, 0
Route208GateToHearthomeCity_Movement_AaronApproachStraight:
    WalkNormalEast 4
    .short MOVEMENT_ACTION_END

    .balign 4, 0
Route208GateToHearthomeCity_Movement_PlayerFaceWest:
    WalkOnSpotNormalWest
    .short MOVEMENT_ACTION_END

    .balign 4, 0
Route208GateToHearthomeCity_Movement_AaronLeaveFromWest:
    WalkNormalWest 1
    WalkNormalSouth 2
    WalkNormalWest 3
    .short MOVEMENT_ACTION_END

    .balign 4, 0
Route208GateToHearthomeCity_Movement_AaronLeaveFromMiddleWest:
    WalkNormalWest 1
    WalkNormalSouth 1
    WalkNormalWest 3
    .short MOVEMENT_ACTION_END

    .balign 4, 0
Route208GateToHearthomeCity_Movement_AaronLeaveFromMiddleEast:
    WalkNormalWest 1
    WalkNormalNorth 1
    WalkNormalWest 3
    .short MOVEMENT_ACTION_END

    .balign 4, 0
Route208GateToHearthomeCity_Movement_AaronLeaveFromEast:
    WalkNormalWest 1
    WalkNormalNorth 2
    WalkNormalWest 3
    .short MOVEMENT_ACTION_END

    .balign 4, 0
Route208GateToHearthomeCity_Movement_AaronLeaveStraight:
    WalkNormalWest 4
    .short MOVEMENT_ACTION_END

    .balign 4, 0
