#include "macros/scrcmd.inc"
#include "res/text/bank/wayward_cave_1f.h"
#include "res/field/maps/locals/wayward_cave_1f.h"


    ScriptEntry WaywardCave1F_OnTransition
    ScriptEntry WaywardCave1F_Mira
    ScriptEntry WaywardCave1F_Dummy3
    ScriptEntry WaywardCave1F_GabiteEncounter
    ScriptEntry WaywardCave1F_GabiteEncounterAlternate
    ScriptEntry WaywardCave1F_MiraLeavesBeforeFindingRibbon
    ScriptEntry WaywardCave1F_MiraReturnsToSearch
    ScriptEntry WaywardCave1F_LostRibbon
    ScriptEntryEnd

WaywardCave1F_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_WAYWARD_CAVE
    GoToIfSet FLAG_TRAVELED_WITH_MIRA, WaywardCave1F_ResetFollowerMiraState
    End

WaywardCave1F_ResetFollowerMiraState:
    SetVar VAR_WAYWARD_CAVE_1F_FOLLOWER_MIRA_STATE, 0
    End

WaywardCave1F_Mira:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    SetPlayerBike FALSE
    GoToIfGe VAR_WAYWARD_CAVE_1F_FOLLOWER_MIRA_STATE, 1, WaywardCave1F_MiraMessage
    BufferPlayerName 0
    CallIfUnset FLAG_TALKED_TO_WAYWARD_CAVE_1F_MIRA, WaywardCave1F_PleaseTakeMeToTheExit
    CallIfSet FLAG_TALKED_TO_WAYWARD_CAVE_1F_MIRA, WaywardCave1F_ILikeYourName
    BufferPlayerName 0
    PlayFanfare SEQ_GONIN_sseq
    Message WaywardCave1F_Text_PlayerDecidedToGoWithMira
    WaitFanfare
    SetFlag FLAG_TALKED_TO_WAYWARD_CAVE_1F_MIRA
    SetVar VAR_WAYWARD_CAVE_1F_FOLLOWER_MIRA_STATE, 1
    Message WaywardCave1F_Text_IllKeepYourPokemonHealthy
    WaitButton
    CloseMessage
    SetVar VAR_PARTNER_TRAINER_ID, TRAINER_MIRA_WAYWARD_CAVE
    SetHasPartner
    SetMovementType LOCALID_MIRA, MOVEMENT_TYPE_FOLLOW_PLAYER
    SetVar VAR_UNUSED_0x40EA, 1
    HealParty
    ReleaseAll
    End

WaywardCave1F_PleaseTakeMeToTheExit:
    Message WaywardCave1F_Text_PleaseTakeMeToTheExit
    Return

WaywardCave1F_ILikeYourName:
    Message WaywardCave1F_Text_ILikeYourName
    Return

WaywardCave1F_MiraMessage:
    GoToIfGe VAR_FOLLOWER_MIRA_TIMES_TALKED, 2, WaywardCave1F_MiraWillTryLikeYou
    GoToIfEq VAR_FOLLOWER_MIRA_TIMES_TALKED, 1, WaywardCave1F_EasyToGetConfused
    BufferPlayerName 0
    Message WaywardCave1F_Text_ILikeHelpfulMoves
    GoTo WaywardCave1F_IncreaseFollowerMiraTimesTalked

WaywardCave1F_EasyToGetConfused:
    Message WaywardCave1F_Text_EasyToGetConfused
    GoTo WaywardCave1F_IncreaseFollowerMiraTimesTalked

WaywardCave1F_MiraWillTryLikeYou:
    BufferPlayerName 0
    Message WaywardCave1F_Text_MiraWillTryLikeYou
    WaitButton
    CloseMessage
    ReleaseAll
    End

WaywardCave1F_IncreaseFollowerMiraTimesTalked:
    AddVar VAR_FOLLOWER_MIRA_TIMES_TALKED, 1
    WaitButton
    CloseMessage
    ReleaseAll
    End

WaywardCave1F_Dummy3:
    End

WaywardCave1F_GabiteEncounter:
    LockAll
    ClearHasPartner
    SetMovementType LOCALID_MIRA, MOVEMENT_TYPE_LOOK_WEST
    PlaySE SE_CONFIRM_sseq_3
    PlayCry SPECIES_GABITE
    Message WaywardCave1F_Text_Imported_012
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_GABITE, 25
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, WaywardCave1F_GabiteEncounterEnd
    SetVar VAR_UNUSED_0x40EB, 1
WaywardCave1F_GabiteEncounterEnd:
    ReleaseAll
    End

WaywardCave1F_GabiteEncounterAlternate:
    LockAll
    ClearHasPartner
    SetMovementType LOCALID_MIRA, MOVEMENT_TYPE_LOOK_WEST
    PlaySE SE_CONFIRM_sseq_3
    PlayCry SPECIES_GABITE
    Message WaywardCave1F_Text_Imported_012
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_GABITE, 25
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, WaywardCave1F_GabiteEncounterAlternateEnd
    SetVar VAR_UNUSED_0x40EB, 1
WaywardCave1F_GabiteEncounterAlternateEnd:
    ReleaseAll
    End

WaywardCave1F_MiraLeavesBeforeFindingRibbon:
    LockAll
    BufferPlayerName 0
    ClearHasPartner
    SetMovementType LOCALID_MIRA, MOVEMENT_TYPE_LOOK_WEST
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraWaitByExit
    WaitMovement
    BufferPlayerName 0
    Message WaywardCave1F_Text_Imported_014
    CloseMessage
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraFacePlayer
    WaitMovement
    SetVar VAR_UNUSED_0x40EA, 0
    SetVar VAR_WAYWARD_CAVE_1F_FOLLOWER_MIRA_STATE, 0
    SetVar VAR_UNUSED_0x40D2, 1
    ReleaseAll
    End

WaywardCave1F_MiraReturnsToSearch:
    LockAll
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraFacePlayer
    WaitMovement
    BufferPlayerName 0
    Message WaywardCave1F_Text_Imported_015
    PlayFanfare SEQ_GONIN_sseq
    Message WaywardCave1F_Text_PlayerDecidedToGoWithMira
    WaitFanfare
    WaitButton
    CloseMessage
    SetFlag FLAG_TALKED_TO_WAYWARD_CAVE_1F_MIRA
    SetVar VAR_WAYWARD_CAVE_1F_FOLLOWER_MIRA_STATE, 1
    SetVar VAR_PARTNER_TRAINER_ID, TRAINER_MIRA_WAYWARD_CAVE
    SetHasPartner
    SetMovementType LOCALID_MIRA, MOVEMENT_TYPE_FOLLOW_PLAYER
    SetVar VAR_UNUSED_0x40EA, 1
    SetVar VAR_UNUSED_0x40D2, 0
    ReleaseAll
    End

WaywardCave1F_NoticeExitWest:
    ApplyMovement LOCALID_PLAYER, WaywardCave1F_Movement_PlayerWalkOnSpotEast
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraWalkOnSpotWestExclamationMark
    WaitMovement
    GoTo WaywardCave1F_OhTheresTheExitThankYou

WaywardCave1F_NoticeExitSouth:
    ApplyMovement LOCALID_PLAYER, WaywardCave1F_Movement_PlayerWalkOnSpotNorth
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraWalkOnSpotSouthExclamationMark
    WaitMovement
    GoTo WaywardCave1F_OhTheresTheExitThankYou

WaywardCave1F_OhTheresTheExitThankYou:
    BufferPlayerName 0
    Message WaywardCave1F_Text_TheresTheExit
    CloseMessage
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, DIR_EAST, WaywardCave1F_MiraWalkWestLeave
    GoTo WaywardCave1F_MiraWalkSouthLeave

WaywardCave1F_MiraWalkWestLeave:
    ApplyMovement LOCALID_PLAYER, WaywardCave1F_Movement_PlayerWalkNorthOnSpotSouth
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraWalkWestLeave
    WaitMovement
    GoTo WaywardCave1F_RemoveMira

WaywardCave1F_MiraWalkSouthLeave:
    ApplyMovement LOCALID_PLAYER, WaywardCave1F_Movement_PlayerWalkEastOnSpotWest
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraWalkSouthLeave
    WaitMovement
    GoTo WaywardCave1F_RemoveMira

WaywardCave1F_RemoveMira:
    RemoveObject LOCALID_MIRA
    SetFlag FLAG_TRAVELED_WITH_MIRA
    SetVar VAR_WAYWARD_CAVE_1F_FOLLOWER_MIRA_STATE, 2
    ReleaseAll
    End

WaywardCave1F_LostRibbon:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfCannotFitItem ITEM_TM85, 1, VAR_RESULT, WaywardCave1F_LostRibbonBagFull
    RemoveObject LOCALID_MIRAS_CRIMSON_RIBBON
    SetFlag FLAG_UNK_0x09F8
    PlayFanfare SEQ_FANFA4_sseq
    BufferPlayerName 0
    Message WaywardCave1F_Text_Imported_016
    WaitFanfare
    CloseMessage
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraFoundRibbon
    WaitMovement
    BufferPlayerName 0
    Message WaywardCave1F_Text_Imported_017
    WaitButton
    CloseMessage
    Message WaywardCave1F_Text_Imported_018
    SetVar VAR_0x8004, ITEM_TM85
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    SetFlag FLAG_TRAVELED_WITH_MIRA
    SetVar VAR_UNUSED_0x40EA, 2
    SetVar VAR_UNUSED_0x40D2, 2
    ReleaseAll
    End

WaywardCave1F_LostRibbonBagFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
WaywardCave1F_Movement_MiraWaitByExit:
    FaceWest
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraFacePlayer:
    FaceSouth
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraFoundRibbon:
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_PlayerWalkOnSpotEast:
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_PlayerWalkOnSpotNorth:
    WalkOnSpotNormalNorth
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_PlayerWalkNorthOnSpotSouth:
    WalkNormalNorth
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_PlayerWalkEastOnSpotWest:
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

WaywardCave1F_Movement_Unused:
    Delay8 5
    WalkNormalWest
    EndMovement

WaywardCave1F_Movement_Unused2:
    Delay8 5
    WalkNormalNorth
    WalkOnSpotNormalWest
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraWalkOnSpotWestExclamationMark:
    WalkOnSpotNormalWest
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraWalkOnSpotSouthExclamationMark:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraWalkWestLeave:
    Delay8 3
    WalkNormalWest
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraWalkSouthLeave:
    Delay8 3
    WalkNormalSouth
    WalkOnSpotNormalSouth
    EndMovement
