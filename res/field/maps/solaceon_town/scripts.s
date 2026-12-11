#include "macros/scrcmd.inc"
#include "res/text/bank/solaceon_town.h"
#include "res/field/maps/locals/solaceon_town.h"


    ScriptEntry SolaceonTown_Rancher1
    ScriptEntry SolaceonTown_Cowgirl1
    ScriptEntry SolaceonTown_Twin
    ScriptEntry SolaceonTown_Cowgirl2
    ScriptEntry SolaceonTown_Rancher2
    ScriptEntry SolaceonTown_RuinManiac
    ScriptEntry SolaceonTown_MapSignpost
    ScriptEntry SolaceonTown_SignboardPokemonDayCare
    ScriptEntry SolaceonTown_SignboardPokemonNewsPress
    ScriptEntry SolaceonTown_OnTransition
    ScriptEntry SolaceonTown_OnResume
    ScriptEntry SolaceonTown_CoordEvent_Rival
    ScriptEntry SolaceonTown_CoordEvent_Lucian
    ScriptEntryEnd

SolaceonTown_OnResume:
    End

SolaceonTown_OnTransition:
    CheckDaycareHasEgg VAR_MAP_LOCAL_0x00
    GoToIfNe VAR_MAP_LOCAL_0x00, FALSE, SolaceonTown_SetDayCareManDirEast
    End

SolaceonTown_Rancher1:
    NPCMessage SolaceonTown_Text_BreathingInRefreshingAir
    End

SolaceonTown_Cowgirl1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfBadgeAcquired BADGE_ID_RELIC, SolaceonTown_TakeATour
    Message SolaceonTown_Text_TakeItEasy
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonTown_TakeATour:
    Message SolaceonTown_Text_TakeATour
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonTown_Twin:
    NPCMessage SolaceonTown_Text_ImTooLittle
    End

SolaceonTown_Cowgirl2:
    NPCMessage SolaceonTown_Text_IVisitTheLostTower
    End

SolaceonTown_Rancher2:
    NPCMessage SolaceonTown_Text_UsedToBeNothing
    End

SolaceonTown_RuinManiac:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckPoketchAppRegistered POKETCH_APPID_POKEMONHISTORY, VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, SolaceonTown_EachPokemonOwnHistory
    GetLocalDexSeenCount VAR_RESULT
    GoToIfLt VAR_RESULT, 50, SolaceonTown_IfCompetentMetFiftyPokemon
    Message SolaceonTown_Text_PoketchAppPokemonHistory
    SetVar VAR_0x8004, POKETCH_APPID_POKEMONHISTORY
    CallCommonScript CommonScript_ObtainPoketchApp
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonTown_IfCompetentMetFiftyPokemon:
    Message SolaceonTown_Text_IfCompetentMetFiftyPokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonTown_EachPokemonOwnHistory:
    Message SolaceonTown_Text_EachPokemonOwnHistory
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonTown_MapSignpost:
    ShowMapSign SolaceonTown_Text_MapSign
    End

SolaceonTown_SignboardPokemonDayCare:
    ShowLandmarkSign SolaceonTown_Text_SignPokemonDayCare
    End

SolaceonTown_SignboardPokemonNewsPress:
    ShowLandmarkSign SolaceonTown_Text_SignPokemonNewsPress
    End

SolaceonTown_CoordEvent_Rival:
    LockAll
    ApplyMovement LOCALID_PLAYER, SolaceonTown_Movement_PlayerNoticeRival
    WaitMovement
    CallCommonScript CommonScript_SetRivalBGM
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    SetObjectEventPos LOCALID_RIVAL, VAR_0x8004, 661
    ClearFlag FLAG_HIDE_SOLACEON_TOWN_RIVAL
    AddObject LOCALID_RIVAL
    LockObject LOCALID_RIVAL
    ApplyMovement LOCALID_PLAYER, SolaceonTown_Movement_PlayerFaceNorth
    ApplyMovement LOCALID_RIVAL, SolaceonTown_Movement_RivalWalkSouth
    WaitMovement
    Message SolaceonTown_Text_Yahoo
    CloseMessage
    ApplyMovement LOCALID_RIVAL, SolaceonTown_Movement_RivalLookAround
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message SolaceonTown_Text_IGotSomethingCool
    ApplyMovement LOCALID_RIVAL, SolaceonTown_Movement_RivalExclamationMark
    WaitMovement
    Message SolaceonTown_Text_CheckOutTheRuins
    CloseMessage
    ApplyMovement LOCALID_RIVAL, SolaceonTown_Movement_RivalLeave
    WaitMovement
    RemoveObject LOCALID_RIVAL
    CallCommonScript CommonScript_FadeToDefaultMusic_2
    SetVar VAR_SOLACEON_TOWN_STATE, 1
    ReleaseAll
    End

    .balign 4, 0
SolaceonTown_Movement_RivalWalkSouth:
    WalkFastSouth 7
    EndMovement

    .balign 4, 0
SolaceonTown_Movement_RivalLookAround:
    WalkOnSpotFastWest
    Delay8
    WalkOnSpotFastEast
    Delay8
    WalkOnSpotFastSouth
    EndMovement

    .balign 4, 0
SolaceonTown_Movement_RivalExclamationMark:
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
SolaceonTown_Movement_RivalLeave:
    WalkFastNorth 7
    EndMovement

    .balign 4, 0
SolaceonTown_Movement_PlayerNoticeRival:
    Delay8
    EmoteExclamationMark
    Delay8 3
    EndMovement

    .balign 4, 0
SolaceonTown_Movement_PlayerFaceNorth:
    FaceNorth
    EndMovement

SolaceonTown_SetDayCareManDirEast:
    SetObjectEventDir LOCALID_DAY_CARE_MAN, DIR_EAST
    End

SolaceonTown_CoordEvent_Lucian:
    LockAll
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_LUCIAN
    SetObjectEventPos LOCALID_LUCIAN, 595, 656
    AddObject LOCALID_LUCIAN
    LockObject LOCALID_LUCIAN
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_LUCIAN, SolaceonTown_Movement_LucianNoticePlayer
    WaitMovement
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8005, 660, SolaceonTown_LucianWalkSouth4
    CallIfEq VAR_0x8005, 661, SolaceonTown_LucianWalkSouth5
    Message SolaceonTown_Text_Imported_015
    SetVar VAR_0x8004, ITEM_TM29
    SetVar VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    Message SolaceonTown_Text_Imported_016
    CloseMessage
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8005, 660, SolaceonTown_LucianWalkNorth4
    CallIfEq VAR_0x8005, 661, SolaceonTown_LucianWalkNorth5
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_LUCIAN
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    SetVar VAR_UNUSED_0x406F, 1
    ReleaseAll
    End

SolaceonTown_LucianWalkSouth4:
    ApplyMovement LOCALID_LUCIAN, SolaceonTown_Movement_LucianWalkSouth4
    WaitMovement
    Return

SolaceonTown_LucianWalkSouth5:
    ApplyMovement LOCALID_LUCIAN, SolaceonTown_Movement_LucianWalkSouth5
    WaitMovement
    Return

SolaceonTown_LucianWalkNorth4:
    ApplyMovement LOCALID_LUCIAN, SolaceonTown_Movement_LucianWalkNorth4
    WaitMovement
    Return

SolaceonTown_LucianWalkNorth5:
    ApplyMovement LOCALID_LUCIAN, SolaceonTown_Movement_LucianWalkNorth5
    WaitMovement
    Return

    .balign 4, 0
SolaceonTown_Movement_LucianNoticePlayer:
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
SolaceonTown_Movement_LucianWalkSouth4:
    WalkNormalSouth 4
    WalkOnSpotNormalWest
    EndMovement

    .balign 4, 0
SolaceonTown_Movement_LucianWalkSouth5:
    WalkNormalSouth 5
    WalkOnSpotNormalWest
    EndMovement

    .balign 4, 0
SolaceonTown_Movement_LucianWalkNorth4:
    WalkNormalNorth 4
    EndMovement

    .balign 4, 0
SolaceonTown_Movement_LucianWalkNorth5:
    WalkNormalNorth 5
    EndMovement
