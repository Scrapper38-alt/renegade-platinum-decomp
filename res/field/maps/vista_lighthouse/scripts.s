#include "macros/scrcmd.inc"
#include "res/text/bank/vista_lighthouse.h"
#include "res/field/maps/locals/vista_lighthouse.h"


    ScriptEntry VistaLighthouse_Sailor
    ScriptEntry VistaLighthouse_Youngster
    ScriptEntry VistaLighthouse_Binoculars
    ScriptEntry VistaLighthouse_Volkner
    ScriptEntry VistaLighthouse_Guitarist
    ScriptEntryEnd

VistaLighthouse_Sailor:
    NPCMessage VistaLighthouse_Text_LighthouseRepresentsSafety
    End

VistaLighthouse_Youngster:
    NPCMessage VistaLighthouse_Text_GoingFarAwayOneDay
    End

VistaLighthouse_Binoculars:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message VistaLighthouse_Text_PlayerLookedThroughBinoculars
    CloseMessage
    UseVistaLighthouseBinoculars
    ReleaseAll
    End

VistaLighthouse_Volkner:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message VistaLighthouse_Text_YoureTheLatestChallenger
    Message VistaLighthouse_Text_IWantThrillAgain
    Message VistaLighthouse_Text_UnleashArsenalAtYou
    CloseMessage
    WaitTime 15, VAR_RESULT
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, DIR_NORTH, VistaLighthouse_VolknerWalkToDoorNorth
    GoToIfEq VAR_RESULT, DIR_WEST, VistaLighthouse_VolknerWalkToDoorWest
    GoToIfEq VAR_RESULT, DIR_EAST, VistaLighthouse_VolknerWalkToDoorEast
    End

VistaLighthouse_Guitarist:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08EA, VistaLighthouse_ElectricMasterRepeat
    Message VistaLighthouse_Text_Imported_014
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, VistaLighthouse_ElectricMasterCheckType
    GoTo VistaLighthouse_ElectricMasterInvalidTeam

VistaLighthouse_VolknerWalkToDoorNorth_Retained:
    ApplyMovement LOCALID_VOLKNER, VistaLighthouse_Movement_VolknerWalkToDoorNorth
    ApplyMovement LOCALID_PLAYER, VistaLighthouse_Movement_PlayerWatchVolknerWalkToDoorNorth
    WaitMovement
    GoTo VistaLighthouse_VolknerLeave

VistaLighthouse_VolknerWalkToDoorWest_Retained:
    ApplyMovement LOCALID_VOLKNER, VistaLighthouse_Movement_VolknerWalkToDoorWestEast
    ApplyMovement LOCALID_PLAYER, VistaLighthouse_Movement_PlayerWatchVolknerWalkToDoorWest
    WaitMovement
    GoTo VistaLighthouse_VolknerLeave

VistaLighthouse_VolknerWalkToDoorEast_Retained:
    ApplyMovement LOCALID_VOLKNER, VistaLighthouse_Movement_VolknerWalkToDoorWestEast
    WaitMovement
    GoTo VistaLighthouse_VolknerLeave

VistaLighthouse_VolknerLeave_Retained:
    LoadDoorAnimation 0, 0, 6, 9, ANIMATION_TAG_DOOR_1
    PlayDoorOpenAnimation ANIMATION_TAG_DOOR_1
    WaitForAnimation ANIMATION_TAG_DOOR_1
    ApplyMovement LOCALID_VOLKNER, VistaLighthouse_Movement_VolknerLeave
    WaitMovement
    PlayDoorCloseAnimation ANIMATION_TAG_DOOR_1
    WaitForAnimation ANIMATION_TAG_DOOR_1
    UnloadAnimation ANIMATION_TAG_DOOR_1
    RemoveObject LOCALID_VOLKNER
    SetFlag FLAG_VOLKNER_RETURNED_TO_GYM
    ReleaseAll
    End

VistaLighthouse_VolknerWalkToDoorNorth:
    ApplyMovement LOCALID_VOLKNER, VistaLighthouse_Movement_VolknerWalkToDoorNorth
    ApplyMovement LOCALID_PLAYER, VistaLighthouse_Movement_PlayerWatchVolknerWalkToDoorNorth
    WaitMovement
    GoTo VistaLighthouse_VolknerLeave

VistaLighthouse_VolknerWalkToDoorWest:
    ApplyMovement LOCALID_VOLKNER, VistaLighthouse_Movement_VolknerWalkToDoorWestEast
    ApplyMovement LOCALID_PLAYER, VistaLighthouse_Movement_PlayerWatchVolknerWalkToDoorWest
    WaitMovement
    GoTo VistaLighthouse_VolknerLeave

VistaLighthouse_VolknerWalkToDoorEast:
    ApplyMovement LOCALID_VOLKNER, VistaLighthouse_Movement_VolknerWalkToDoorWestEast
    WaitMovement
    GoTo VistaLighthouse_VolknerLeave

VistaLighthouse_VolknerLeave:
    LoadDoorAnimation 0, 0, 6, 9, ANIMATION_TAG_DOOR_1
    PlayDoorOpenAnimation ANIMATION_TAG_DOOR_1
    WaitForAnimation ANIMATION_TAG_DOOR_1
    ApplyMovement LOCALID_VOLKNER, VistaLighthouse_Movement_VolknerLeave
    WaitMovement
    PlayDoorCloseAnimation ANIMATION_TAG_DOOR_1
    WaitForAnimation ANIMATION_TAG_DOOR_1
    UnloadAnimation ANIMATION_TAG_DOOR_1
    RemoveObject LOCALID_VOLKNER
    SetFlag FLAG_VOLKNER_RETURNED_TO_GYM
    ReleaseAll
    End

VistaLighthouse_ElectricMasterRepeat:
    Message VistaLighthouse_Text_Imported_020
    WaitButton
    CloseMessage
    ReleaseAll
    End

VistaLighthouse_ElectricMasterCheckType:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_ELECTRIC, VistaLighthouse_ElectricMasterReady
    GoToIfEq VAR_0x8005, TYPE_ELECTRIC, VistaLighthouse_ElectricMasterReady
    GoTo VistaLighthouse_ElectricMasterInvalidTeam

VistaLighthouse_ElectricMasterInvalidTeam:
    Message VistaLighthouse_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

VistaLighthouse_ElectricMasterReady:
    Message VistaLighthouse_Text_Imported_016
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, VistaLighthouse_ElectricMasterDecline
    Message VistaLighthouse_Text_Imported_017
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1047_ELTON
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, VistaLighthouse_ElectricMasterLostBattle
    Message VistaLighthouse_Text_Imported_018
    SetVar VAR_0x8004, ITEM_ZAP_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08EA
    GoTo VistaLighthouse_ElectricMasterRepeat

VistaLighthouse_ElectricMasterDecline:
    Message VistaLighthouse_Text_Imported_021
    WaitButton
    CloseMessage
    ReleaseAll
    End

VistaLighthouse_ElectricMasterLostBattle:
    ReturnToField
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message VistaLighthouse_Text_Imported_019
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
VistaLighthouse_Movement_VolknerWalkToDoorNorth:
    WalkNormalEast 3
    WalkNormalSouth 6
    WalkNormalWest 3
    WalkOnSpotNormalNorth
    EndMovement

    .balign 4, 0
VistaLighthouse_Movement_PlayerWatchVolknerWalkToDoorNorth:
    Delay8
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
VistaLighthouse_Movement_VolknerWalkToDoorWestEast:
    WalkNormalSouth
    WalkNormalEast 3
    WalkNormalSouth 5
    WalkNormalWest 3
    WalkOnSpotNormalNorth
    EndMovement

    .balign 4, 0
VistaLighthouse_Movement_PlayerWatchVolknerWalkToDoorWest:
    Delay8
    WalkOnSpotNormalSouth
    Delay8
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
VistaLighthouse_Movement_VolknerLeave:
    WalkNormalNorth
    SetInvisible
    EndMovement
