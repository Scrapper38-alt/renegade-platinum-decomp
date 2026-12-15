#include "macros/scrcmd.inc"
#include "res/text/bank/snowpoint_city.h"
#include "res/field/maps/locals/snowpoint_city.h"


    ScriptEntry SnowpointCity_OnTransition
    ScriptEntry SnowpointCity_TempleGuard
    ScriptEntry SnowpointCity_CoordEvent_TempleGuard
    ScriptEntry SnowpointCity_Candice
    ScriptEntry SnowpointCity_AceTrainerSnowF
    ScriptEntry SnowpointCity_SnowpointNPCF1
    ScriptEntry SnowpointCity_SnowpointNPCF2
    ScriptEntry SnowpointCity_SnowpointNPCM
    ScriptEntry SnowpointCity_Sailor
    ScriptEntry SnowpointCity_MapSignpost
    ScriptEntry SnowpointCity_GymSignpost
    ScriptEntry SnowpointCity_SailorSSSpiral
    ScriptEntry SnowpointCity_PalmerStateStart
    ScriptEntry SnowpointCity_TempleWelcome
    ScriptEntry SnowpointCity_Unused15
    ScriptEntry SnowpointCity_TempleStrengthChallenge
    ScriptEntry SnowpointCity_IceMaster
    ScriptEntry SnowpointCity_PalmerState2
    ScriptEntry SnowpointCity_PalmerState3
    ScriptEntry SnowpointCity_PalmerState4
    ScriptEntry SnowpointCity_PalmerEvent
    ScriptEntryEnd

SnowpointCity_OnTransition:
    GoToIfGe VAR_SNOWPOINT_CITY_STATE, 1, SnowpointCity_HideCandice
    End

SnowpointCity_CoordEvent_TempleGuard:
    LockAll
    ApplyMovement LOCALID_TEMPLE_GUARD, SnowpointCity_Movement_TempleGuardWalkOnSpotWest
    WaitMovement
    Message SnowpointCity_Text_OnlyChosenMayEnterTemple
    CloseMessage
    GetNationalDexEnabled VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, SnowpointCity_CheckAllowEnterTemple
    GoTo SnowpointCity_TempleGuardBlockPlayer

SnowpointCity_TempleGuard_PreEntry:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GetNationalDexEnabled VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, SnowpointCity_TempleGuardNationalDex
    GoTo SnowpointCity_MayNotEnterTemple

SnowpointCity_MayNotEnterTemple_PreEntry:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message SnowpointCity_Text_OnlyChosenMayEnterTemple2
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_TempleGuard:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GetNationalDexEnabled VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, SnowpointCity_TempleGuardNationalDex
    GoTo SnowpointCity_MayNotEnterTemple

SnowpointCity_MayNotEnterTemple:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message SnowpointCity_Text_OnlyChosenMayEnterTemple2
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_Candice:
    NPCMessage SnowpointCity_Text_EnjoyYourExploring
    End

SnowpointCity_AceTrainerSnowF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_UNK_0x0A0F
    CallIf 0, SnowpointCity_AceTrainerSnowF_Tremors
    CheckFlag FLAG_UNK_0x0A0F
    CallIf 1, SnowpointCity_AceTrainerSnowF_Normal
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_SnowpointNPCF1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_UNK_0x0A0F
    CallIf 0, SnowpointCity_SnowpointNPCF1_Tremors
    CheckFlag FLAG_UNK_0x0A0F
    CallIf 1, SnowpointCity_SnowpointNPCF1_Normal
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_SnowpointNPCF2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_UNK_0x0A0F
    CallIf 0, SnowpointCity_SnowpointNPCF2_Tremors
    CheckFlag FLAG_UNK_0x0A0F
    CallIf 1, SnowpointCity_SnowpointNPCF2_Normal
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_SnowpointNPCM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_UNK_0x0A0F
    CallIf 0, SnowpointCity_SnowpointNPCM_Tremors
    CheckFlag FLAG_UNK_0x0A0F
    CallIf 1, SnowpointCity_SnowpointNPCM_Normal
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_Sailor:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_UNK_0x0A0F
    CallIf 0, SnowpointCity_Sailor_Tremors
    CheckFlag FLAG_UNK_0x0A0F
    CallIf 1, SnowpointCity_Sailor_Normal
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_MapSignpost:
    ShowMapSign SnowpointCity_Text_MapSign
    End

SnowpointCity_GymSignpost:
    ShowScrollingSign SnowpointCity_Text_SignPokemonGym
    End

SnowpointCity_SailorSSSpiral:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfUnset FLAG_GAME_COMPLETED, SnowpointCity_ILookForwardToAGreatTrainer
    Message SnowpointCity_Text_SailToBattleZone
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, SnowpointCity_TakeShipToBattleZone
    GoToIfEq VAR_RESULT, MENU_NO, SnowpointCity_YouCantGoUsingSurf
    End

SnowpointCity_PalmerStateStart:
    LockAll
    ScrCmd_29F 1
    SetVar VAR_WIFI_FRONTIER_CLEARED, 1
    ReleaseAll
    End

SnowpointCity_TempleWelcome:
    NPCMessage SnowpointCity_Text_Imported_020
    End

SnowpointCity_Unused15:
    End

SnowpointCity_TempleStrengthChallenge:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message SnowpointCity_Text_Imported_036
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, SnowpointCity_TempleStrengthDeclined
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SnowpointCity_TempleStrengthNeedsTwoPokemon
    Message SnowpointCity_Text_Imported_037
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_0936_ARAN, TRAINER_RENEGADE_0937_NEPHENEE
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, SnowpointCity_TempleStrengthLost
    Message SnowpointCity_Text_Imported_038
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_ACE_TRAINER_SNOW_M_1
    RemoveObject LOCALID_ACE_TRAINER_SNOW_M_2
    SetFlag FLAG_UNK_0x0A17
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

SnowpointCity_IceMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag 0x08EC
    GoToIf 1, SnowpointCity_IceMasterRepeat
    Message SnowpointCity_Text_Imported_039
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SnowpointCity_IceMasterCheckType
    GoTo SnowpointCity_IceMasterInvalidParty

SnowpointCity_PalmerState2_PreEntry:
    LockAll
    ScrCmd_29F 1
    SetVar VAR_WIFI_FRONTIER_CLEARED, 2
    ReleaseAll
    End

SnowpointCity_PalmerState2:
    LockAll
    ScrCmd_29F 1
    SetVar VAR_WIFI_FRONTIER_CLEARED, 2
    ReleaseAll
    End

SnowpointCity_PalmerState3:
    LockAll
    ScrCmd_29F 1
    SetVar VAR_WIFI_FRONTIER_CLEARED, 3
    ReleaseAll
    End

SnowpointCity_PalmerState4:
    LockAll
    ScrCmd_29F 1
    SetVar VAR_WIFI_FRONTIER_CLEARED, 4
    ReleaseAll
    End

SnowpointCity_PalmerEvent:
    GoToIfNe VAR_WIFI_FRONTIER_CLEARED, 4, SnowpointCity_PalmerEventEnd
    LockAll
    SetObjectEventPos LOCALID_PALMER, 366, 202
    AddObject LOCALID_PALMER
    FacePlayer
    Message SnowpointCity_Text_Imported_021
    WaitButton
    Message SnowpointCity_Text_Imported_022
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    GoToIfEq VAR_RESULT, MENU_YES, SnowpointCity_PalmerEventReady
    Message SnowpointCity_Text_Imported_024
    GoTo SnowpointCity_PalmerEventBattle
SnowpointCity_PalmerEventReady:
    Message SnowpointCity_Text_Imported_023
SnowpointCity_PalmerEventBattle:
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_0971_PALMER
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, SnowpointCity_PalmerEventLost
    Message SnowpointCity_Text_Imported_026
    WaitButton
    Message SnowpointCity_Text_Imported_029
    WaitButton
    Message SnowpointCity_Text_Imported_030
    WaitButton
    SetVar VAR_WIFI_FRONTIER_CLEARED, 5
    SetFlag FLAG_UNK_0x0A0F
    RemoveObject LOCALID_PALMER
    CloseMessage
    ReleaseAll
    End
SnowpointCity_PalmerEventLost:
    Message SnowpointCity_Text_Imported_025
    WaitButton
    SetVar VAR_WIFI_FRONTIER_CLEARED, 5
    RemoveObject LOCALID_PALMER
    CloseMessage
    ReleaseAll
    End
SnowpointCity_PalmerEventEnd:
    End

    .balign 4, 0
SnowpointCity_TempleStrengthDeclined:
    CloseMessage
    ReleaseAll
    End

SnowpointCity_TempleStrengthLost:
    BlackOutFromBattle
    ReleaseAll
    End

SnowpointCity_TempleStrengthNeedsTwoPokemon:
    Message SnowpointCity_Text_Imported_047
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_IceMasterRepeat:
    Message SnowpointCity_Text_Imported_044
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_IceMasterCheckType:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_ICE, SnowpointCity_IceMasterReady
    GoToIfEq VAR_0x8005, TYPE_ICE, SnowpointCity_IceMasterReady
    GoTo SnowpointCity_IceMasterInvalidParty

SnowpointCity_IceMasterInvalidParty:
    Message SnowpointCity_Text_Imported_040
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_IceMasterReady:
    Message SnowpointCity_Text_Imported_041
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, SnowpointCity_IceMasterDeclined
    CloseMessage
    Message SnowpointCity_Text_Imported_042
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1049_HAZEL
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, SnowpointCity_IceMasterLost
    Message SnowpointCity_Text_Imported_043
    SetVar VAR_0x8004, ITEM_ICICLE_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08EC
    GoTo SnowpointCity_IceMasterRepeat

SnowpointCity_IceMasterDeclined:
    Message SnowpointCity_Text_Imported_046
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_IceMasterLost:
    ReturnToField
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message SnowpointCity_Text_Imported_045
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_ILookForwardToAGreatTrainer:
    Message SnowpointCity_Text_ILookForwardToAGreatTrainer
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_YouCantGoUsingSurf:
    Message SnowpointCity_Text_YouCantGoUsingSurf
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_TakeShipToBattleZone:
    CallIfUnset FLAG_SAILED_TO_BATTLE_ZONE, SnowpointCity_Cynthia
    Message SnowpointCity_Text_LetsSetSail
    CloseMessage
    Call SnowpointCity_SailorEnterShip
    Call SnowpointCity_PlayerEnterShip
    TakeShipFromSnowpoint DIR_EAST, MAP_HEADER_FIGHT_AREA, 623, 434
    ReleaseAll
    End

SnowpointCity_Cynthia:
    ClearFlag FLAG_HIDE_SNOWPOINT_CITY_CYNTHIA
    AddObject LOCALID_CYNTHIA
    LockObject LOCALID_CYNTHIA
    CloseMessage
    ApplyMovement LOCALID_CYNTHIA, SnowpointCity_Movement_CynthiaEnter
    WaitMovement
    Message SnowpointCity_Text_ImGladIWaited
    ApplyMovement LOCALID_PLAYER, SnowpointCity_Movement_PlayerNoticeCynthia
    WaitMovement
    CloseMessage
    ApplyMovement LOCALID_CYNTHIA, SnowpointCity_Movement_CynthiaWalkEast
    WaitMovement
    WaitTime 15, VAR_RESULT
    Message SnowpointCity_Text_GoodThatOurWorldChanges
    CloseMessage
    ApplyMovement LOCALID_CYNTHIA, SnowpointCity_Movement_CynthiaWalkWestOnSpotSouth
    WaitMovement
    Message SnowpointCity_Text_TravelToFarOffPlaces
    CloseMessage
    ApplyMovement LOCALID_CYNTHIA, SnowpointCity_Movement_CynthiaLeave
    WaitMovement
    RemoveObject LOCALID_CYNTHIA
    ApplyMovement LOCALID_PLAYER, SnowpointCity_Movement_PlayerWalkOnSpotSouth2
    WaitMovement
    SetFlag FLAG_SAILED_TO_BATTLE_ZONE
    Return

    .balign 4, 0
SnowpointCity_Movement_PlayerNoticeCynthia:
    EmoteExclamationMark
    WalkOnSpotNormalNorth
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_PlayerWalkOnSpotSouth2:
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_CynthiaEnter:
    WalkNormalWest 4
    WalkNormalSouth 2
    WalkNormalWest 6
    WalkNormalSouth 2
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_CynthiaWalkEast:
    WalkNormalEast
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_CynthiaWalkWestOnSpotSouth:
    WalkNormalWest
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_CynthiaLeave:
    WalkNormalNorth 2
    WalkNormalEast 3
    WalkNormalNorth 2
    WalkNormalEast 7
    EndMovement

SnowpointCity_SailorEnterShip:
    ApplyMovement LOCALID_SAILOR_SS_SPIRAL, SnowpointCity_Movement_SailorSSSpiralFaceSouth
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_SAILOR_SS_SPIRAL, SnowpointCity_Movement_SetInvisible
    WaitMovement
    Return

SnowpointCity_PlayerEnterShip:
    ApplyMovement LOCALID_PLAYER, SnowpointCity_Movement_PlayerWalkToShip
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, SnowpointCity_Movement_SetInvisible
    WaitMovement
    Return

    .balign 4, 0
SnowpointCity_Movement_SailorSSSpiralFaceSouth:
    FaceSouth
    Delay15
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_SetInvisible:
    SetInvisible
    EndMovement

SnowpointCity_Movement_PlayerWalkToShip:
    WalkNormalSouth
    Delay15
    EndMovement

SnowpointCity_HideCandice:
    SetFlag FLAG_HIDE_SNOWPOINT_CITY_CANDICE
    End

SnowpointCity_CheckAllowEnterTemple:
    GoToIfUnset FLAG_GAME_COMPLETED, SnowpointCity_TempleGuardBlockPlayer
    GoTo SnowpointCity_CallAllowEnterTemple

SnowpointCity_TempleGuardBlockPlayer:
    ApplyMovement LOCALID_TEMPLE_GUARD, SnowpointCity_Movement_TempleGuardWalkOnSpotSOuth
    ApplyMovement LOCALID_PLAYER, SnowpointCity_Movement_PlayerWalkSouth
    WaitMovement
    ReleaseAll
    End

SnowpointCity_TempleGuardNationalDex:
    GoToIfUnset FLAG_GAME_COMPLETED, SnowpointCity_MayNotEnterTemple
    GoToIfEq VAR_SNOWPOINT_CITY_STATE, 0, SnowpointCity_OnlyChosenMayEnterTemple
    Message SnowpointCity_Text_BuiltInAncientTimes
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCity_OnlyChosenMayEnterTemple:
    Message SnowpointCity_Text_OnlyChosenMayEnterTemple
    CloseMessage
    Call SnowpointCity_AllowEnterTemple
    ReleaseAll
    End

SnowpointCity_CallAllowEnterTemple:
    Call SnowpointCity_AllowEnterTemple
    ReleaseAll
    End

SnowpointCity_AllowEnterTemple:
    WaitTime 30, VAR_RESULT
    ClearFlag FLAG_HIDE_SNOWPOINT_CITY_CANDICE
    AddObject LOCALID_CANDICE
    ApplyMovement LOCALID_CANDICE, SnowpointCity_Movement_CandiceEnter
    WaitMovement
    Message SnowpointCity_Text_LetThatPersonIn
    CloseMessage
    ApplyMovement LOCALID_PLAYER, SnowpointCity_Movement_PlayerWalkOnSpotSouth
    ApplyMovement LOCALID_TEMPLE_GUARD, SnowpointCity_Movement_TempleGuardFaceSouth
    WaitMovement
    SetVar VAR_SNOWPOINT_CITY_STATE, 1
    Message SnowpointCity_Text_EnjoyYourExploring
    WaitButton
    CloseMessage
    Return

    .balign 4, 0
SnowpointCity_Movement_TempleGuardWalkOnSpotWest:
    WalkOnSpotNormalWest
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_TempleGuardWalkOnSpotSOuth:
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_PlayerWalkSouth:
    WalkNormalSouth
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_TempleGuardFaceSouth:
    FaceSouth
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_PlayerWalkOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
SnowpointCity_Movement_CandiceEnter:
    WalkNormalNorth 7
    EndMovement

SnowpointCity_PokemonDraggedCityHere:
    Message SnowpointCity_Text_PokemonDraggedCityHere
    WaitButton
    CloseMessage
    ReleaseAll
    End


SnowpointCity_AceTrainerSnowF_Tremors:
    Message SnowpointCity_Text_Imported_031
    Return

SnowpointCity_AceTrainerSnowF_Normal:
    Message SnowpointCity_Text_TownIsFreezingCold
    Return

SnowpointCity_SnowpointNPCF1_Tremors:
    Message SnowpointCity_Text_Imported_035
    Return

SnowpointCity_SnowpointNPCF1_Normal:
    Message SnowpointCity_Text_ScarfLooksWarm
    Return

SnowpointCity_SnowpointNPCF2_Tremors:
    Message SnowpointCity_Text_Imported_034
    Return

SnowpointCity_SnowpointNPCF2_Normal:
    Message SnowpointCity_Text_CandiceIsTeachingMe
    Return

SnowpointCity_SnowpointNPCM_Tremors:
    Message SnowpointCity_Text_Imported_033
    Return

SnowpointCity_SnowpointNPCM_Normal:
    Message SnowpointCity_Text_IWantToLookAroundTemple
    Return

SnowpointCity_Sailor_Tremors:
    Message SnowpointCity_Text_Imported_032
    Return

SnowpointCity_Sailor_Normal:
    Message SnowpointCity_Text_NothingExceptionalHere
    Return
