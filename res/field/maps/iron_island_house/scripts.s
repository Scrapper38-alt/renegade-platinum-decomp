#include "macros/scrcmd.inc"
#include "res/text/bank/iron_island_house.h"
#include "res/field/maps/locals/iron_island_house.h"


    ScriptEntry IronIslandHouse_OnTransition
    ScriptEntry IronIslandHouse_MetalCoatGift
    ScriptEntry IronIslandHouse_Byron
    ScriptEntryEnd

IronIslandHouse_OnTransition:
    CheckFlag FLAG_RECEIVED_IRON_ISLAND_HOUSE_METAL_COAT
    GoToIf 1, IronIslandHouse_HideByron
    GetNationalDexEnabled VAR_MAP_LOCAL_0x00
    CallIfEq VAR_MAP_LOCAL_0x00, TRUE, IronIslandHouse_ShowByron
    End

// Renegade keeps the Metal Coat script in local slot 2; Byron's map object
// uses local slot 3 for the Iron Island progression dialogue below.
IronIslandHouse_MetalCoatGift:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message IronIslandHouse_Text_TakeApology
    SetVar VAR_0x8004, ITEM_METAL_COAT
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, IronIslandHouse_BagIsFull
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_IRON_ISLAND_HOUSE_METAL_COAT
    Message IronIslandHouse_Text_EvolveUsingMetalCoat
    CloseMessage
    GetPlayerDir VAR_0x8004
    GoToIfEq VAR_0x8004, DIR_WEST, IronIslandHouse_ByronLeaveNorthWest
    GoToIfEq VAR_0x8004, DIR_EAST, IronIslandHouse_ByronLeaveSouthEast
    GoToIfEq VAR_0x8004, DIR_NORTH, IronIslandHouse_ByronLeaveNorthWest
    GoToIfEq VAR_0x8004, DIR_SOUTH, IronIslandHouse_ByronLeaveSouthEast
    End

IronIslandHouse_Byron:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    // The target reuses the Aaron rematch flag as Byron's introduction flag.
    CheckFlag FLAG_DEFEATED_TRAINER_ELITE_FOUR_AARON_REMATCH
    GoToIf 1, IronIslandHouse_ByronCheckIslandProgress
    Message IronIslandHouse_Text_Imported_002
    SetFlag FLAG_DEFEATED_TRAINER_ELITE_FOUR_AARON_REMATCH
    GoTo IronIslandHouse_ByronCheckIslandProgress

IronIslandHouse_HideByronAfterStory:
    SetFlag FLAG_HIDE_IRON_ISLAND_HOUSE_BYRON
    End

IronIslandHouse_HideByron:
    SetFlag FLAG_HIDE_IRON_ISLAND_HOUSE_BYRON
    End

IronIslandHouse_ShowByron:
    ClearFlag FLAG_HIDE_IRON_ISLAND_HOUSE_BYRON
    Return

IronIslandHouse_BagIsFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll

    End

IronIslandHouse_ByronLeaveNorthWest:
    ApplyMovement LOCALID_BYRON, IronIslandHouse_Movement_ByronLeaveNorthWest
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_BYRON
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    StopSE SEQ_SE_DP_KAIDAN2_sseq

    Return

IronIslandHouse_ByronLeaveSouthEast:
    ApplyMovement LOCALID_BYRON, IronIslandHouse_Movement_ByronLeaveSouthEast
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_BYRON
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    StopSE SEQ_SE_DP_KAIDAN2_sseq
    Return

IronIslandHouse_ByronCheckIslandProgress:
    // Riley's Iron Island completion flow sets this target flag.
    CheckFlag FLAG_DEFEATED_TRAINER_ELITE_FOUR_BERTHA_REMATCH
    GoToIf 1, IronIslandHouse_ByronReadyToLeave
    Message IronIslandHouse_Text_Imported_003
    WaitButton
    CloseMessage
    ReleaseAll
    End

IronIslandHouse_ByronReadyToLeave:
    Message IronIslandHouse_Text_Imported_004
    CloseMessage
    GetPlayerDir VAR_0x8004
    CallIfEq VAR_0x8004, DIR_WEST, IronIslandHouse_ByronLeaveNorthWest
    CallIfEq VAR_0x8004, DIR_EAST, IronIslandHouse_ByronLeaveSouthEast
    CallIfEq VAR_0x8004, DIR_NORTH, IronIslandHouse_ByronLeaveNorthWest
    CallIfEq VAR_0x8004, DIR_SOUTH, IronIslandHouse_ByronLeaveSouthEast
    SetFlag FLAG_UNK_0x0A0D
    ReleaseAll
    End

    .balign 4, 0
IronIslandHouse_Movement_ByronLeaveNorthWest:
    WalkNormalWest
    WalkNormalSouth 3
    EndMovement

    .balign 4, 0
IronIslandHouse_Movement_ByronLeaveSouthEast:
    WalkNormalSouth 2
    WalkNormalWest
    WalkNormalSouth
    EndMovement
