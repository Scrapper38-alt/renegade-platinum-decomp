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
    GoToIfUnset FLAG_TRAVELED_WITH_MIRA, WaywardCave1F_ResetFollowerMiraState
    End

WaywardCave1F_Mira:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    SetPlayerBike FALSE
    GoToIfGe VAR_WAYWARD_CAVE_1F_FOLLOWER_MIRA_STATE, 1, WaywardCave1F_MiraMessage
    BufferPlayerName 0
    CallIfUnset FLAG_TALKED_TO_WAYWARD_CAVE_1F_MIRA, WaywardCave1F_MiraFirstBattle
    CallIfSet FLAG_TALKED_TO_WAYWARD_CAVE_1F_MIRA, WaywardCave1F_MiraTalkedBefore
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

WaywardCave1F_Dummy3:
    End

WaywardCave1F_GabiteEncounter:
    LockAll
    BufferPlayerName 0
    ClearHasPartner
    SetMovementType LOCALID_MIRA, MOVEMENT_TYPE_LOOK_WEST
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, DIR_WEST, WaywardCave1F_MiraBattleWest
    GoTo WaywardCave1F_MiraBattleSouth

WaywardCave1F_GabiteEncounterHelper:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    ApplyMovement LOCALID_PLAYER, WaywardCave1F_Movement_MiraFoundRibbon
    WaitMovement
    WaitSE SE_CONFIRM_sseq_3
    ScrCmd_29F 1
    PlayCry SPECIES_GABITE
    Message WaywardCave1F_Text_Imported_012
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_GABITE, 25
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, WaywardCave1F_MiraBattleBlackout
    SetVar VAR_UNUSED_0x40EB, 1
WaywardCave1F_GabiteEncounterEnd:
    ReleaseAll
    End

WaywardCave1F_GabiteEncounterAlternate:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    ApplyMovement LOCALID_PLAYER, WaywardCave1F_Movement_MiraFoundRibbon
    WaitMovement
    WaitSE SE_CONFIRM_sseq_3
    ScrCmd_29F 1
    PlayCry SPECIES_GABITE
    Message WaywardCave1F_Text_Imported_012
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_GABITE, 25
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, WaywardCave1F_MiraBattleBlackout
    SetVar VAR_UNUSED_0x40EB, 1
WaywardCave1F_GabiteEncounterAlternateEnd:
    ReleaseAll
    End

WaywardCave1F_MiraLeavesBeforeFindingRibbon:
    LockAll
    BufferPlayerName 0
    ClearHasPartner
    SetMovementType LOCALID_MIRA, MOVEMENT_TYPE_LOOK_WEST
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_PlayerWalkOnSpotEast
    WaitMovement
    BufferPlayerName 0
    Message WaywardCave1F_Text_Imported_014
    CloseMessage
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_PlayerWalkOnSpotNorth
    WaitMovement
    SetVar VAR_UNUSED_0x40EA, 0
    SetVar VAR_WAYWARD_CAVE_1F_FOLLOWER_MIRA_STATE, 0
    SetVar VAR_UNUSED_0x40D2, 1
    ReleaseAll
    End

WaywardCave1F_MiraReturnsToSearch:
    LockAll
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_PlayerWalkOnSpotEast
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

WaywardCave1F_LostRibbon:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    RemoveObject LOCALID_MIRAS_CRIMSON_RIBBON
    SetFlag FLAG_UNK_0x09F8
    PlayFanfare SEQ_FANFA4_sseq
    BufferPlayerName 0
    Message WaywardCave1F_Text_Imported_016
    WaitFanfare
    CloseMessage
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraFoundRibbon
    WaitMovement
    Message WaywardCave1F_Text_Imported_017
    WaitButton
    CloseMessage
    SetVar VAR_UNUSED_0x40EA, 2
    SetVar VAR_UNUSED_0x40D2, 2
    ReleaseAll
    End

WaywardCave1F_ResetFollowerMiraState:
    SetVar VAR_WAYWARD_CAVE_1F_FOLLOWER_MIRA_STATE, 0
    End

WaywardCave1F_MiraMessage:
    GoToIfGe VAR_FOLLOWER_MIRA_TIMES_TALKED, 2, WaywardCave1F_MiraWillTryLikeYou
    GoToIfEq VAR_FOLLOWER_MIRA_TIMES_TALKED, 1, WaywardCave1F_EasyToGetConfused
    BufferPlayerName 0
    Message WaywardCave1F_Text_ILikeHelpfulMoves
    GoTo WaywardCave1F_IncreaseFollowerMiraTimesTalked

WaywardCave1F_MiraFirstBattle:
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraFoundRibbon
    WaitMovement
    Message WaywardCave1F_Text_Imported_013
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1065_MIRA
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, WaywardCave1F_MiraBattleBlackout
    LockAll
    FacePlayer
    Message WaywardCave1F_Text_PleaseTakeMeToTheExit
    Return

WaywardCave1F_MiraTalkedBefore:
    Message WaywardCave1F_Text_Imported_015
    Return

WaywardCave1F_MiraBattleWest:
    ApplyMovement LOCALID_PLAYER, WaywardCave1F_Movement_PlayerWalkOnSpotEast
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraWalkOnSpotWestExclamationMark
    WaitMovement
    GoTo WaywardCave1F_MiraExitDialogue

WaywardCave1F_MiraBattleSouth:
    ApplyMovement LOCALID_PLAYER, WaywardCave1F_Movement_MiraWaitByExit
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraWalkOnSpotSouthExclamationMark
    WaitMovement
    GoTo WaywardCave1F_MiraExitDialogue

WaywardCave1F_MiraBattleBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

WaywardCave1F_MiraWillTryLikeYou:
    BufferPlayerName 0
    Message WaywardCave1F_Text_MiraWillTryLikeYou
    WaitButton
    CloseMessage
    ReleaseAll
    End

WaywardCave1F_EasyToGetConfused:
    Message WaywardCave1F_Text_EasyToGetConfused
    GoTo WaywardCave1F_IncreaseFollowerMiraTimesTalked

WaywardCave1F_IncreaseFollowerMiraTimesTalked:
    AddVar VAR_FOLLOWER_MIRA_TIMES_TALKED, 1
    WaitButton
    CloseMessage
    ReleaseAll
    End

WaywardCave1F_MiraExitDialogue:
    BufferPlayerName 0
    Message WaywardCave1F_Text_TheresTheExit
    SetVar VAR_0x8004, ITEM_TM85
    SetVar VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    Message WaywardCave1F_Text_Imported_018
    CloseMessage
    SetVar VAR_UNUSED_0x40C9, 1
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, DIR_EAST, WaywardCave1F_MiraLeaveWest
    GoTo WaywardCave1F_MiraLeaveSouth

WaywardCave1F_MiraLeaveWest:
    ApplyMovement LOCALID_PLAYER, WaywardCave1F_Movement_PlayerWalkNorthOnSpotSouth
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraWalkWestLeave
    WaitMovement
    GoTo WaywardCave1F_MiraLeaves

WaywardCave1F_MiraLeaveSouth:
    ApplyMovement LOCALID_PLAYER, WaywardCave1F_Movement_PlayerWalkEastOnSpotWest
    ApplyMovement LOCALID_MIRA, WaywardCave1F_Movement_MiraWalkSouthLeave
    WaitMovement
    GoTo WaywardCave1F_MiraLeaves

WaywardCave1F_MiraLeaves:
    RemoveObject LOCALID_MIRA
    SetFlag FLAG_TRAVELED_WITH_MIRA
    SetVar VAR_WAYWARD_CAVE_1F_FOLLOWER_MIRA_STATE, 2
    ReleaseAll
    End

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
    WalkNormalWest
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraWalkOnSpotWestExclamationMark:
    WalkOnSpotNormalWest
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraWaitByExit:
    WalkOnSpotNormalNorth
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraWalkOnSpotSouthExclamationMark:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_PlayerWalkNorthOnSpotSouth:
    WalkNormalNorth
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraWalkWestLeave:
    Delay8 3
    WalkNormalWest
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_PlayerWalkEastOnSpotWest:
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

    .balign 4, 0
WaywardCave1F_Movement_MiraWalkSouthLeave:
    Delay8 3
    WalkNormalSouth
    WalkOnSpotNormalSouth
    EndMovement
