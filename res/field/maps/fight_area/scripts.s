#include "macros/scrcmd.inc"
#include "res/text/bank/fight_area.h"
#include "res/field/maps/locals/fight_area.h"

    ScriptEntry FightArea_OnFrame_Rival
    ScriptEntry FightArea_AceTrainerM1
    ScriptEntry FightArea_AceTrainerF1
    ScriptEntry FightArea_PokemonBreederM
    ScriptEntry FightArea_Twin
    ScriptEntry FightArea_BattleGirl1
    ScriptEntry FightArea_Sailor1
    ScriptEntry FightArea_Fisherman
    ScriptEntry FightArea_MapSignpost
    ScriptEntry FightArea_ArrowSignpostBattleFrontier
    ScriptEntry FightArea_ArrowSignpostRt225
    ScriptEntry FightArea_Sailor2
    ScriptEntry FightArea_BlackBelt1
    ScriptEntry FightArea_Rival
    ScriptEntry FightArea_OnTransition
    ScriptEntry FightArea_AceTrainerM2
    ScriptEntry FightArea_BlackBelt2
    ScriptEntry FightArea_Flint
    ScriptEntry FightArea_Volkner
    ScriptEntry FightArea_AceTrainerM3
    ScriptEntry FightArea_AceTrainerF2
    ScriptEntry FightArea_BlackBelt3
    ScriptEntry FightArea_BattleGirl2
    ScriptEntry FightArea_Sailor3
    ScriptEntry FightArea_Buck
    ScriptEntryEnd


FightArea_OnTransition:
    GoToIfEq VAR_FIGHT_AREA_STATE, 1, FightArea_SetRivalPositionBattleFrontierGate
    CompareVarToValue VAR_STARK_MOUNTAIN_ROOM_3_STATE, 1
    GoToIf 4, FightArea_Script_03B1
    End

FightArea_OnFrame_Rival:
    LockAll
    ScrCmd_32D
    ApplyMovement LOCALID_RIVAL, FightArea_Movement_RivalNoticePlayer
    WaitMovement
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerWalkToRival
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message FightArea_Text_ComeWithMe
    CloseMessage
    CallCommonScript CommonScript_SetFollowMeBGM
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerWalkToVolknerFlint
    ApplyMovement LOCALID_RIVAL, FightArea_Movement_RivalWalkToVolknerFlint
    WaitMovement
    CallCommonScript CommonScript_FadeToDefaultMusic_3
    SetVarFromValue VAR_FIGHT_AREA_STATE, 1
    ScrCmd_32E
    Message FightArea_Text_LetsTeamUp
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, FightArea_INeedYourHelp
    Call FightArea_Script_03CF
    GoToIfEq VAR_RESULT, 0, FightArea_Script_0419
    Call FightArea_Script_041F
    ReleaseAll
    End

FightArea_AceTrainerM1:
    NPCMessage FightArea_Text_BattleTowerLooms
    End

FightArea_AceTrainerF1:
    NPCMessage FightArea_Text_BattledManyTrainers
    End

FightArea_PokemonBreederM:
    NPCMessage FightArea_Text_LandIsCraggy
    End

FightArea_Twin:
    NPCMessage FightArea_Text_EliteFourComeSometimes
    End

FightArea_BattleGirl1:
    NPCMessage FightArea_Text_NotUsedToSinnohPokemon
    End

FightArea_BlackBelt1:
    NPCMessage FightArea_Text_NoEndToBecomingTough
    End

FightArea_Sailor1:
    NPCMessage FightArea_Text_ThrillWithNewDiscoveries
    End

FightArea_Fisherman:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferItemName 0, ITEM_SUPER_ROD
    GoToIfSet FLAG_RECEIVED_SUPER_ROD, FightArea_Script_0567
    Message FightArea_Text_SuperRoodReallyGood
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, FightArea_Script_0572
    Message FightArea_Text_TakeThisSuperRod
    SetVarFromValue VAR_0x8004, 0x01BF
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_SUPER_ROD
    Message FightArea_Text_TryLuckAtFishing
    WaitButton
    CloseMessage
    ReleaseAll
    End

FightArea_MapSignpost:
    DrawSignpostInstantMessage FightArea_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

FightArea_ArrowSignpostBattleFrontier:
    ShowArrowSign FightArea_Text_SignBattleFrontierAhead
    End

FightArea_ArrowSignpostRt225:
    ShowArrowSign FightArea_Text_SignRt225Ahead
    End

FightArea_Sailor2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    FacePlayer
    GetPlayerDir VAR_0x8004
    Message FightArea_Text_SailToSnowpointCity
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, FightArea_SailToSnowpointCity
    GoToIfEq VAR_RESULT, 1, FightArea_Script_05BD
    End

FightArea_Rival:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    ApplyMovement LOCALID_RIVAL, FightArea_Movement_06E8
    WaitMovement
    GetPlayerDir VAR_0x8004
    CallIfEq VAR_0x8004, 3, FightArea_Script_05C8
    CallIfEq VAR_0x8004, 2, FightArea_Script_05D4
    CallIfEq VAR_0x8004, 1, FightArea_Script_05E0
    CallIfEq VAR_0x8004, 0, FightArea_Script_05EC
    BufferRivalName 0
    Message FightArea_Text_LetsShowThem
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, FightArea_INeedYourHelp
    Call FightArea_Script_03CF
    GoToIfEq VAR_RESULT, 0, FightArea_Script_0419
    Call FightArea_Script_041F
    ReleaseAll
    End

FightArea_AceTrainerM2:
    NPCMessage FightArea_Text_YouHavePokedexDoYou
    End

FightArea_BlackBelt2:
    NPCMessage FightArea_Text_HaveYouBeenToFrontier
    End

FightArea_Flint:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message FightArea_Text_UpToTheChallenge
    WaitButton
    ApplyMovement LOCALID_FLINT, FightArea_Movement_06F0
    WaitMovement
    CloseMessage
    ReleaseAll
    End

FightArea_Volkner:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message FightArea_Text_SorryAboutMyFriend
    WaitButton
    ApplyMovement LOCALID_VOLKNER, FightArea_Movement_06F8
    WaitMovement
    CloseMessage
    ReleaseAll
    End

FightArea_Buck:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message FightArea_Text_WhoAreYouGuys
    WaitButton
    ApplyMovement LOCALID_BUCK, FightArea_Movement_0700
    WaitMovement
    CloseMessage
    ReleaseAll
    End

FightArea_AceTrainerM3:
    NPCMessage FightArea_Text_LearnALotByWatching
    End

FightArea_AceTrainerF2:
    NPCMessage FightArea_Text_IMustBeLucky
    End

FightArea_BlackBelt3:
    NPCMessage FightArea_Text_LotToThink
    End

FightArea_BattleGirl2:
    NPCMessage FightArea_Text_AreVolknerAndFlintFriends
    End

FightArea_Sailor3:
    NPCMessage FightArea_Text_ThatCombinationsIntriguing
    End

FightArea_SetRivalPositionBattleFrontierGate:
    SetObjectEventPos LOCALID_RIVAL, 0x028F, 0x01AA
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_NORTH
    SetObjectEventDir LOCALID_RIVAL, DIR_NORTH
    End

FightArea_Script_03B1:
    SetFlag FLAG_HIDE_FIGHT_AREA_RIVAL
    End

FightArea_INeedYourHelp:
    ApplyMovement LOCALID_RIVAL, FightArea_Movement_0708
    WaitMovement
    BufferRivalName 0
    Message FightArea_Text_INeedYourHelp
    WaitButton
    CloseMessage
    ReleaseAll
    End

FightArea_Script_03CF:
    BufferRivalName 0
    Message FightArea_Text_WeCanWhoopEm
    CloseMessage
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_0710
    ApplyMovement LOCALID_RIVAL, FightArea_Movement_0718
    WaitMovement
    ApplyMovement LOCALID_FLINT, FightArea_Movement_0720
    WaitMovement
    Message FightArea_Text_LetFlintSeeSpirit
    ApplyMovement LOCALID_VOLKNER, FightArea_Movement_0728
    WaitMovement
    Message FightArea_Text_ShowMeSkills
    CloseMessage
    Call FightArea_SetRivalPartnerTeam
    StartTagBattle 0x8004, 0x0399, 0x039A
    CheckWonBattle VAR_RESULT
    Return

FightArea_Script_0419:
    BlackOutFromBattle
    ReleaseAll
    End

FightArea_Script_041F:
    ApplyMovement LOCALID_VOLKNER, FightArea_Movement_0730
    WaitMovement
    Message FightArea_Text_FlintEllipses
    Message FightArea_Text_DontBurnOut
    ApplyMovement LOCALID_VOLKNER, FightArea_Movement_0738
    WaitMovement
    Message FightArea_Text_ThatWasABlast
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_FLINT
    RemoveObject LOCALID_VOLKNER
    RemoveObject LOCALID_ACE_TRAINER_M_3
    RemoveObject LOCALID_ACE_TRAINER_F_2
    RemoveObject LOCALID_BLACK_BELT_3
    RemoveObject LOCALID_BATTLE_GIRL_2
    RemoveObject LOCALID_SAILOR_3
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    ApplyMovement LOCALID_RIVAL, FightArea_Movement_0740
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerFaceRival
    WaitMovement
    BufferRivalName 0
    Message FightArea_Text_ImOffToTheFronti
    ClearFlag FLAG_HIDE_FIGHT_AREA_PALMER
    AddObject 26
    StopSE SE_CONFIRM_sseq_3
    PlaySE SEQ_SE_DP_WALL_HIT2_sseq
    MessageInstant FightArea_Text_BigThud
    ApplyMovement LOCALID_PALMER, FightArea_Movement_PalmerEnter
    ApplyMovement LOCALID_RIVAL, FightArea_Movement_RivalGetPushedBack
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerFaceRivalThenPalmer
    WaitMovement
    ApplyMovement LOCALID_PALMER, FightArea_Movement_PalmerLookAround
    WaitMovement
    Message FightArea_Text_WhatsThisAllAbout
    CloseMessage
    BufferRivalName 0
    Message FightArea_Text_WhatTheDaddy
    CloseMessage
    ApplyMovement LOCALID_RIVAL, FightArea_Movement_RivalWalkToPalmer
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message FightArea_Text_IfItIsntRival
    Message FightArea_Text_LookingForwardToChallenge
    CloseMessage
    ApplyMovement LOCALID_PALMER, FightArea_Movement_PalmerLeave
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_PALMER
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    BufferRivalName 0
    Message FightArea_Text_DadIsTowerTycoon
    Message FightArea_Text_WhatToDo
    Message FightArea_Text_GoingToGetStronger
    CloseMessage
    ApplyMovement LOCALID_RIVAL, FightArea_Movement_RivalLeave
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_07B0
    WaitMovement
    RemoveObject LOCALID_RIVAL
    ApplyMovement LOCALID_BUCK, FightArea_Movement_BuckWalkToPlayer
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerFaceBuck
    WaitMovement
    Message FightArea_Text_ComeToSurvivalArea
    CloseMessage
    ApplyMovement LOCALID_BUCK, FightArea_Movement_BuckLeave
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerWatchBuckLeave
    WaitMovement
    RemoveObject LOCALID_BUCK
    GetSetNationalDexEnabled 2, VAR_RESULT
    CallIfEq VAR_RESULT, 1, FightArea_RemoveBlockade
    SetVarFromValue VAR_FIGHT_AREA_STATE, 2
    Return

FightArea_Script_0567:
    Message FightArea_Text_AdviceForFishing
    WaitButton
    CloseMessage
    ReleaseAll
    End

FightArea_Script_0572:
    Message FightArea_Text_DontYouLikeToFish
    WaitButton
    CloseMessage
    ReleaseAll
    End

FightArea_SailToSnowpointCity:
    Message FightArea_Text_AnchorsAweigh
    CloseMessage
    Call FightArea_SailorEnterShip
    CallIfEq VAR_0x8004, 1, FightArea_Script_0652
    CallIfEq VAR_0x8004, 3, FightArea_Script_066C
    CallIfEq VAR_0x8004, 2, FightArea_Script_0686
    PlayBoatCutscene 1, 0, 165, 0x0164, 246
    ReleaseAll
    End

FightArea_Script_05BD:
    Message FightArea_Text_YoudRatherFly
    WaitButton
    CloseMessage
    ReleaseAll
    End

FightArea_Script_05C8:
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_07E4
    WaitMovement
    Return

FightArea_Script_05D4:
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerWalkToBattlePositionWest
    WaitMovement
    Return

FightArea_Script_05E0:
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerWalkToBattlePositionSouth
    WaitMovement
    Return

FightArea_Script_05EC:
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerWalkToBattlePositionNorth
    WaitMovement
    Return

FightArea_SetRivalPartnerTeam:
    GetPlayerStarterSpecies VAR_RESULT
    SetVarFromValue VAR_0x8004, 0x039D
    GoToIfEq VAR_RESULT, 0x0186, FightArea_Script_06A0
    SetVarFromValue VAR_0x8004, 0x039C
    GoToIfEq VAR_RESULT, 0x0183, FightArea_Script_06A0
    SetVarFromValue VAR_0x8004, 0x039B
    Return

FightArea_RemoveBlockade:
    RemoveObject LOCALID_ACE_TRAINER_M_2
    RemoveObject LOCALID_BLACK_BELT_2
    SetFlag FLAG_HIDE_FIGHT_AREA_BLOCKADE
    Return

FightArea_SailorEnterShip:
    ApplyMovement LOCALID_SAILOR_2, FightArea_Movement_Sailor2WalkToShip
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_SAILOR_2, FightArea_Movement_SetInvisible
    WaitMovement
    Return

FightArea_Script_0652:
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerWalkToShipSouth
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_SetInvisible
    WaitMovement
    Return

FightArea_Script_066C:
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerWalkToShipEast
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_SetInvisible
    WaitMovement
    Return

FightArea_Script_0686:
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_PlayerWalkToShipWest
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, FightArea_Movement_SetInvisible
    WaitMovement
    Return

FightArea_Script_06A0:
    Return

    .balign 4, 0


FightArea_Movement_RivalNoticePlayer:
    WalkOnSpotNormalWest
    EmoteExclamationMark
    EndMovement

FightArea_Movement_PlayerWalkToRival:
    WalkNormalEast 4
    EndMovement

FightArea_Movement_PlayerWalkToVolknerFlint:
    WalkNormalEast 18
    WalkNormalNorth 2
    WalkNormalEast 9
    WalkNormalNorth 6
    EndMovement

FightArea_Movement_RivalWalkToVolknerFlint:
    WalkNormalEast 17
    WalkNormalNorth 2
    WalkNormalEast 9
    WalkNormalNorth 6
    WalkNormalEast
    WalkOnSpotNormalNorth
    EndMovement

FightArea_Movement_06E8:
    WalkOnSpotNormalNorth
    EndMovement

FightArea_Movement_06F0:
    FaceSouth
    EndMovement

FightArea_Movement_06F8:
    FaceSouth
    EndMovement

FightArea_Movement_0700:
    WalkOnSpotNormalWest
    EndMovement

FightArea_Movement_0708:
    WalkOnSpotFastWest
    EndMovement

FightArea_Movement_0710:
    WalkNormalNorth
    EndMovement

FightArea_Movement_0718:
    WalkNormalNorth
    EndMovement

FightArea_Movement_0720:
    WalkOnSpotNormalSouth
    EndMovement

FightArea_Movement_0728:
    WalkOnSpotNormalSouth
    EndMovement

FightArea_Movement_0730:
    WalkOnSpotNormalWest
    EndMovement

FightArea_Movement_0738:
    WalkOnSpotNormalSouth
    EndMovement

FightArea_Movement_0740:
    WalkOnSpotFastWest
    EndMovement

FightArea_Movement_PlayerFaceRival:
    WalkOnSpotNormalEast
    EndMovement

FightArea_Movement_PalmerEnter:
    WalkFastSouth
    EndMovement

FightArea_Movement_RivalGetPushedBack:
    FaceNorth
    LockDir
    WalkFastSouth 2
    UnlockDir
    EndMovement

FightArea_Movement_PlayerFaceRivalThenPalmer:
    Delay8
    WalkOnSpotFastSouth
    Delay4
    WalkOnSpotFastNorth
    EndMovement

FightArea_Movement_PalmerLookAround:
    WalkOnSpotNormalWest
    Delay8
    WalkOnSpotNormalEast
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

FightArea_Movement_RivalWalkToPalmer:
    WalkFastNorth 2
    EndMovement

FightArea_Movement_PalmerLeave:
    WalkFastNorth
    EndMovement

FightArea_Movement_RivalLeave:
    WalkFastSouth 8
    EndMovement

FightArea_Movement_07B0:
    WalkOnSpotNormalSouth
    EndMovement

FightArea_Movement_BuckWalkToPlayer:
    WalkNormalNorth
    WalkNormalWest 2
    EndMovement

FightArea_Movement_PlayerFaceBuck:
    Delay8 2
    WalkOnSpotNormalEast
    EndMovement

FightArea_Movement_BuckLeave:
    WalkNormalSouth 8
    EndMovement

FightArea_Movement_PlayerWatchBuckLeave:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

FightArea_Movement_07E4:
    WalkOnSpotNormalNorth
    EndMovement

FightArea_Movement_PlayerWalkToBattlePositionWest:
    WalkNormalSouth
    WalkNormalWest 2
    WalkNormalNorth
    EndMovement

FightArea_Movement_PlayerWalkToBattlePositionSouth:
    WalkNormalWest
    WalkNormalSouth
    WalkOnSpotNormalNorth
    EndMovement

FightArea_Movement_PlayerWalkToBattlePositionNorth:
    WalkNormalWest
    WalkNormalNorth
    EndMovement

FightArea_Movement_Sailor2WalkToShip:
    FaceSouth
    Delay15
    EndMovement

FightArea_Movement_SetInvisible:
    SetInvisible
    EndMovement

FightArea_Movement_PlayerWalkToShipSouth:
    WalkNormalSouth
    Delay15
    EndMovement

FightArea_Movement_PlayerWalkToShipEast:
    WalkNormalEast
    FaceSouth
    Delay15
    EndMovement

FightArea_Movement_PlayerWalkToShipWest:
    WalkNormalWest
    FaceSouth
    Delay15
    EndMovement
