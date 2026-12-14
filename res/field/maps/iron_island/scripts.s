#include "macros/scrcmd.inc"
#include "res/text/bank/iron_island.h"
#include "res/field/maps/locals/iron_island.h"


    ScriptEntry IronIsland_OnTransition
    ScriptEntry IronIsland_Sailor
    ScriptEntry IronIsland_Riley
    ScriptEntry IronIsland_SteelMaster
    ScriptEntryEnd

    .macro IronIsland_RileyScene
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message IronIsland_Text_Imported_006
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_0970_RILEY
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, IronIsland_RileyBattleLost
    Message IronIsland_Text_Imported_007
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_BLACK
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_BLACK
    WaitFadeScreen
    Message IronIsland_Text_Imported_008
    CloseMessage
    ApplyMovement LOCALID_RILEY, IronIsland_Movement_RileyWalkOnSpotNorth
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_RILEY
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    ReleaseAll
    End
    .endm

    .macro IronIsland_SailorShipScene
    Message IronIsland_Text_AnchorsAweigh
    CloseMessage
    Call IronIsland_SailorEnterShip
    CallIfEq VAR_0x8004, DIR_SOUTH, IronIsland_PlayerEnterShipSouth
    CallIfEq VAR_0x8004, DIR_WEST, IronIsland_PlayerEnterShipWest
    TakeShipToCanalave
    ReleaseAll
    End
    .endm

IronIsland_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_IRON_ISLAND_EXTERIOR
    End

IronIsland_Sailor:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GetPlayerDir VAR_0x8004
    FacePlayer
    Message IronIsland_Text_WantToSailSomewhere
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    GoToIfEq VAR_RESULT, MENU_YES, IronIsland_TakeShipToCanalave
    GoTo IronIsland_TellWheneverSetSail

// The original script archive keeps an unreferenced Riley copy here.
    IronIsland_RileyScene
IronIsland_Riley:
    IronIsland_RileyScene

IronIsland_SteelMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08E6, IronIsland_SteelMasterThankYou
    Message IronIsland_Text_Imported_009
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, IronIsland_SteelMasterCheckType
    GoTo IronIsland_SteelMasterInvalidParty

// The target retains a second, unreferenced ship routine before the live one.
    IronIsland_SailorShipScene
IronIsland_TakeShipToCanalave:
    IronIsland_SailorShipScene

IronIsland_TellWheneverSetSail:
    Message IronIsland_Text_TellWheneverSetSail
    WaitButton
    CloseMessage
    ReleaseAll
    End

IronIsland_RileyBattleLost:
    BlackOutFromBattle
    ReleaseAll
    End

IronIsland_SailorEnterShip:
    ApplyMovement LOCALID_SAILOR, IronIsland_Movement_SailorFaceWest
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_SAILOR, IronIsland_Movement_SetInvisible
    WaitMovement
    Return

IronIsland_PlayerEnterShipSouth:
    ApplyMovement LOCALID_PLAYER, IronIsland_Movement_PlayerWalkToShipSouth
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, IronIsland_Movement_SetInvisible
    WaitMovement
    Return

IronIsland_PlayerEnterShipWest:
    ApplyMovement LOCALID_PLAYER, IronIsland_Movement_PlayerWalkToShipWest
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, IronIsland_Movement_SetInvisible
    WaitMovement
    Return

IronIsland_SteelMasterThankYou:
    Message IronIsland_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

IronIsland_SteelMasterCheckType:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_STEEL, IronIsland_SteelMasterReady
    GoToIfEq VAR_0x8005, TYPE_STEEL, IronIsland_SteelMasterReady
    GoTo IronIsland_SteelMasterInvalidParty

IronIsland_SteelMasterInvalidParty:
    Message IronIsland_Text_Imported_010
    WaitButton
    CloseMessage
    ReleaseAll
    End

IronIsland_SteelMasterReady:
    Message IronIsland_Text_Imported_011
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, IronIsland_SteelMasterDeclined
    Message IronIsland_Text_Imported_012
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1043_JULIAN
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, IronIsland_SteelMasterLost
    Message IronIsland_Text_Imported_013
    SetVar VAR_0x8004, ITEM_IRON_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08E6
    GoTo IronIsland_SteelMasterThankYou

IronIsland_SteelMasterDeclined:
    Message IronIsland_Text_Imported_016
    WaitButton
    CloseMessage
    ReleaseAll
    End

IronIsland_SteelMasterLost:
    ReturnToField
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message IronIsland_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
IronIsland_Movement_RileyWalkOnSpotNorth:
    WalkOnSpotNormalNorth
    EndMovement

    .balign 4, 0
IronIsland_Movement_SailorFaceWest:
    FaceWest
    Delay15
    EndMovement

    .balign 4, 0
IronIsland_Movement_SetInvisible:
    SetInvisible
    EndMovement

    .balign 4, 0
IronIsland_Movement_PlayerWalkToShipSouth:
    WalkNormalSouth
    FaceWest
    Delay15
    EndMovement

    .balign 4, 0
IronIsland_Movement_PlayerWalkToShipWest:
    WalkNormalWest
    Delay15
    EndMovement
