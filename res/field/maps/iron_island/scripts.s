#include "macros/scrcmd.inc"
#include "res/text/bank/iron_island.h"
#include "res/field/maps/locals/iron_island.h"


    ScriptEntry IronIsland_OnTransition
    ScriptEntry IronIsland_Sailor
    ScriptEntry IronIsland_Riley
    ScriptEntry IronIsland_SteelMaster
    ScriptEntryEnd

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

IronIsland_TakeShipToCanalave:
    Message IronIsland_Text_AnchorsAweigh
    CloseMessage
    Call IronIsland_SailorEnterShip
    CallIfEq VAR_0x8004, DIR_SOUTH, IronIsland_PlayerEnterShipSouth
    CallIfEq VAR_0x8004, DIR_WEST, IronIsland_PlayerEnterShipWest
    TakeShipToCanalave
    ReleaseAll
    End

IronIsland_TellWheneverSetSail:
    Message IronIsland_Text_TellWheneverSetSail
    WaitButton
    CloseMessage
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

IronIsland_Riley:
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
    GoTo IronIsland_RileyEnterIronIsland

IronIsland_RileyBattleLost:
    BlackOutFromBattle
    ReleaseAll
    End

IronIsland_RileyEnterIronIsland:
    CloseMessage
    ApplyMovement LOCALID_RILEY, IronIsland_Movement_RileyWalkOnSpotNorth
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_RILEY
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    ReleaseAll
    End

IronIsland_SteelMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckTrainerFlag TRAINER_RENEGADE_1043_JULIAN
    GoToIfDefeated TRAINER_RENEGADE_1043_JULIAN, IronIsland_SteelMasterRepeat
    Message IronIsland_Text_Imported_009
    WaitButton
    Message IronIsland_Text_Imported_010
    CloseMessage
    GetPartyCount VAR_RESULT
    GoToIfNe VAR_RESULT, 1, IronIsland_SteelMasterInvalidParty
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_STEEL, IronIsland_SteelMasterReady
    GoToIfEq VAR_0x8005, TYPE_STEEL, IronIsland_SteelMasterReady

IronIsland_SteelMasterInvalidParty:
    Message IronIsland_Text_Imported_016
    WaitButton
    CloseMessage
    ReleaseAll
    End

IronIsland_SteelMasterReady:
    Message IronIsland_Text_Imported_011
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, IronIsland_SteelMasterDeclined
    CloseMessage
    Message IronIsland_Text_Imported_012
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1043_JULIAN
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, IronIsland_SteelMasterLost
    Message IronIsland_Text_Imported_013
    WaitButton
    SetVar VAR_0x8004, ITEM_IRON_PLATE
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, IronIsland_SteelMasterBagFull
    CallCommonScript CommonScript_AddItemQuantity
    SetTrainerFlag TRAINER_RENEGADE_1043_JULIAN
    Message IronIsland_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

IronIsland_SteelMasterBagFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

IronIsland_SteelMasterDeclined:
    Message IronIsland_Text_Imported_016
    WaitButton
    CloseMessage
    ReleaseAll
    End

IronIsland_SteelMasterRepeat:
    Message IronIsland_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

IronIsland_SteelMasterLost:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
IronIsland_Movement_RileyWalkOnSpotNorth:
    WalkOnSpotNormalNorth
    EndMovement
