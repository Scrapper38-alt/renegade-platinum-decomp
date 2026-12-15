#include "macros/scrcmd.inc"
#include "res/text/bank/lake_verity.h"
#include "res/field/maps/locals/lake_verity.h"


    ScriptEntry LakeVerity_OnTransition
    ScriptEntry LakeVerity_OnLoad
    ScriptEntry LakeVerity_ProfRowan
    ScriptEntry LakeVerity_Counterpart
    ScriptEntry LakeVerity_OnFrame_ProfRowanNoticePlayer
    ScriptEntry LakeVerity_Mars
    ScriptEntry LakeVerity_GruntM
    ScriptEntryEnd

// The target archive preserves repeated, unreferenced scene fragments.
// Macros keep these copies synchronized with the live scripts below.
.macro LakeVerity_CounterpartHeader
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_TEAM_GALACTIC_LEFT_LAKE_VERITY, LakeVerity_CounterpartWhatsGalacticUpTo
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, GENDER_MALE, LakeVerity_DawnICouldntBeatThisPerson
    GoTo LakeVerity_LucasILostToHerButJustBarely
.endm

.macro LakeVerity_ProfRowanNoticeHeader movement
    LockAll
    ApplyMovement LOCALID_PROF_ROWAN, \movement
    WaitMovement
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, GENDER_MALE, LakeVerity_YouveGotToHelpDawn
    GoTo LakeVerity_YouveGotToHelpLucas
.endm

.macro LakeVerity_MarsScene movement
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    ApplyMovement LOCALID_COUNTERPART, \movement
    WaitMovement
    Message LakeVerity_Text_MarsIntro
    CloseMessage
    StartTrainerBattle TRAINER_COMMANDER_MARS_LAKE_VERITY
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, LakeVerity_BlackOut
    Message LakeVerity_Text_MarsDefeat
    Message LakeVerity_Text_WerePullingOut
    Message LakeVerity_Text_NowWeveGotAllLakePokemon
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    RemoveObject LOCALID_MARS
    RemoveObject LOCALID_GRUNT_M
    RemoveObject LOCALID_GALACTIC_GRUNT_1
    RemoveObject LOCALID_GALACTIC_GRUNT_3
    RemoveObject LOCALID_GALACTIC_GRUNT_2
    RemoveObject LOCALID_GALACTIC_GRUNT_4
    SetFlag FLAG_ALT_MUSIC_LAKE_VERITY
    ApplyMovement LOCALID_COUNTERPART, LakeVerity_Movement_CounterpartFaceSouth
    ApplyMovement LOCALID_PLAYER, LakeVerity_Movement_PlayerFaceWest
    WaitMovement
    SetPosition LOCALID_PROF_ROWAN, 53, 1, 39, DIR_EAST
    FadeScreenIn
    WaitFadeScreen
    SetFlag FLAG_HIDE_MT_CORONET_1F_NORTH_ROOM_1_GRUNTS_M
    SetFlag FLAG_TEAM_GALACTIC_LEFT_LAKE_VERITY
    SetFlag FLAG_UNK_0x0A0E
    ClearFlag FLAG_HIDE_LAKE_ACUITY_JUPITER
    SetVar VAR_LAKE_ACUITY_STATE, 1
    BufferRivalName 0
    Message LakeVerity_Text_WhatIsHappeningAtLakeAcuity
    WaitButton
    CloseMessage
    ReleaseAll
    End
.endm

LakeVerity_OnTransition:
    CallIfSet FLAG_TEAM_GALACTIC_LEFT_LAKE_VERITY, LakeVerity_SetPositionsAfterTeamGalactic
    CallIfUnset FLAG_TEAM_GALACTIC_LEFT_LAKE_VERITY, LakeVerity_SetPositionsDuringTeamGalactic
    CallIfEq VAR_LAKE_VERITY_PROF_ROWAN_STATE, 0, LakeVerity_SetProfRowanStartPosition
    GetPlayerGender VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, GENDER_MALE, LakeVerity_SetCounterpartGraphicsDawn
    GoToIfEq VAR_MAP_LOCAL_0x00, GENDER_FEMALE, LakeVerity_SetCounterpartGraphicsLucas
    End

LakeVerity_OnLoad:
    End

LakeVerity_ProfRowan:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet FLAG_TEAM_GALACTIC_LEFT_LAKE_VERITY, LakeVerity_GoToLakeAcuity
    ApplyMovement LOCALID_PROF_ROWAN, LakeVerity_Movement_RowanWalkOnSpotEast
    WaitMovement
    Message LakeVerity_Text_HowDareYou
    FacePlayer
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, GENDER_MALE, LakeVerity_DawnNeedsYourHelp
    GoTo LakeVerity_LucasNeedsYourHelp

    LakeVerity_CounterpartHeader
    LakeVerity_ProfRowanNoticeHeader LakeVerity_Movement_RowanNoticePlayer
    LakeVerity_MarsScene LakeVerity_Movement_CounterpartWalkOnSpotEast

LakeVerity_Counterpart:
    LakeVerity_CounterpartHeader
    LakeVerity_ProfRowanNoticeHeader LakeVerity_Movement_RowanNoticePlayer
    LakeVerity_MarsScene LakeVerity_Movement_CounterpartWalkOnSpotEast

LakeVerity_OnFrame_ProfRowanNoticePlayer:
    LakeVerity_ProfRowanNoticeHeader LakeVerity_Movement_RowanNoticePlayer
    LakeVerity_MarsScene LakeVerity_Movement_CounterpartWalkOnSpotEast

LakeVerity_Mars:
    LakeVerity_MarsScene LakeVerity_Movement_CounterpartWalkOnSpotEast

LakeVerity_GruntM:
    EventMessage LakeVerity_Text_WhatsWithThisOldTimer
    End

LakeVerity_SetPositionsAfterTeamGalactic:
    SetObjectEventPos LOCALID_PROF_ROWAN, 50, 37
    SetObjectEventMovementType LOCALID_PROF_ROWAN, MOVEMENT_TYPE_LOOK_WEST
    SetObjectEventDir LOCALID_PROF_ROWAN, DIR_WEST
    SetObjectEventPos LOCALID_COUNTERPART, 50, 39
    SetObjectEventMovementType LOCALID_COUNTERPART, MOVEMENT_TYPE_LOOK_WEST
    SetObjectEventDir LOCALID_COUNTERPART, DIR_WEST
    Return

LakeVerity_SetPositionsDuringTeamGalactic:
    SetObjectEventPos LOCALID_PROF_ROWAN, 46, 51
    SetObjectEventMovementType LOCALID_PROF_ROWAN, MOVEMENT_TYPE_LOOK_SOUTH
    SetObjectEventDir LOCALID_PROF_ROWAN, DIR_SOUTH
    Return

LakeVerity_SetProfRowanStartPosition:
    SetObjectEventPos LOCALID_PROF_ROWAN, 46, 50
    SetObjectEventMovementType LOCALID_PROF_ROWAN, MOVEMENT_TYPE_LOOK_NORTH
    SetObjectEventDir LOCALID_PROF_ROWAN, DIR_NORTH
    Return

LakeVerity_SetCounterpartGraphicsDawn:
    SetVar VAR_OBJ_GFX_ID_0, OBJ_EVENT_GFX_PLAYER_F
    End

LakeVerity_SetCounterpartGraphicsLucas:
    SetVar VAR_OBJ_GFX_ID_0, OBJ_EVENT_GFX_PLAYER_M
    End

LakeVerity_GoToLakeAcuity:
    FacePlayer
    BufferPlayerName 0
    BufferRivalName 1
    Message LakeVerity_Text_GoToLakeAcuity
    WaitButton
    CloseMessage
    ReleaseAll
    End

LakeVerity_DawnNeedsYourHelp:
    BufferPlayerName 0
    Message LakeVerity_Text_DawnNeedsYourHelp
    GoTo LakeVerity_CounterpartNeedsYourHelpEnd

LakeVerity_LucasNeedsYourHelp:
    BufferPlayerName 0
    Message LakeVerity_Text_LucasNeedsYourHelp
    GoTo LakeVerity_CounterpartNeedsYourHelpEnd

LakeVerity_CounterpartWhatsGalacticUpTo:
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, GENDER_MALE, LakeVerity_DawnWhatIsTeamGalacticUpTo
    GoTo LakeVerity_LucasWhatsGalacticUpTo

LakeVerity_DawnICouldntBeatThisPerson:
    BufferPlayerName 0
    Message LakeVerity_Text_DawnICouldntBeatThisPerson
    GoTo LakeVerity_CounterpartLostToMarsEnd

LakeVerity_LucasILostToHerButJustBarely:
    BufferPlayerName 0
    Message LakeVerity_Text_LucasILostToHerButJustBarely
    GoTo LakeVerity_CounterpartLostToMarsEnd

LakeVerity_YouveGotToHelpDawn:
    BufferPlayerName 0
    Message LakeVerity_Text_YouveGotToHelpDawn
    GoTo LakeVerity_YouveGotToHelpCounterpartEnd

LakeVerity_YouveGotToHelpLucas:
    BufferPlayerName 0
    Message LakeVerity_Text_YouveGotToHelpLucas
    GoTo LakeVerity_YouveGotToHelpCounterpartEnd

LakeVerity_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

LakeVerity_CounterpartNeedsYourHelpEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

LakeVerity_DawnWhatIsTeamGalacticUpTo:
    BufferPlayerName 0
    Message LakeVerity_Text_DawnWhatIsTeamGalacticUpTo
    GoTo LakeVerity_CounterpartWhatsGalacticUpToEnd

LakeVerity_LucasWhatsGalacticUpTo:
    BufferPlayerName 0
    Message LakeVerity_Text_LucasWhatsGalacticUpTo
    GoTo LakeVerity_CounterpartWhatsGalacticUpToEnd

LakeVerity_CounterpartLostToMarsEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

LakeVerity_YouveGotToHelpCounterpartEnd:
    SetVar VAR_LAKE_VERITY_PROF_ROWAN_STATE, 1
    WaitButton
    CloseMessage
    ReleaseAll
    End

LakeVerity_CounterpartWhatsGalacticUpToEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
LakeVerity_Movement_RowanWalkOnSpotEast:
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
LakeVerity_Movement_RowanNoticePlayer:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    WalkNormalSouth
    EndMovement

    .balign 4, 0
LakeVerity_Movement_CounterpartWalkOnSpotEast:
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
LakeVerity_Movement_CounterpartFaceSouth:
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
LakeVerity_Movement_PlayerFaceWest:
    WalkOnSpotNormalWest
    EndMovement
