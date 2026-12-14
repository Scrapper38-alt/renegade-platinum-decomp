#include "macros/scrcmd.inc"
#include "res/text/bank/menu_entries.h"
#include "res/text/bank/route_207.h"
#include "res/field/maps/locals/route_207.h"


    ScriptEntry Route207_OnTransition
    ScriptEntry Route207_CoordEvent_Counterpart
    ScriptEntry Route207_Dummy3
    ScriptEntry Route207_CyclistM
    ScriptEntry Route207_ArrowSignpostMtCoronet
    ScriptEntry Route207_ArrowSignpostOreburghCity
    ScriptEntry Route207_TrainerTipsSignpost
    ScriptEntry Route207_Psychic
    ScriptEntry Route207_PsychicDistress
    ScriptEntry RenegadeHoneyTree_route_207
    ScriptEntry Route207_RockMaster
    ScriptEntryEnd

Route207_OnTransition:
    GetPlayerGender VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, GENDER_MALE, Route207_SetCounterpartGraphicsDawn
    GoToIfEq VAR_MAP_LOCAL_0x00, GENDER_FEMALE, Route207_SetCounterpartGraphicsLucas
    End

Route207_CoordEvent_Counterpart:
    LockAll
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    SetObjectEventPos LOCALID_COUNTERPART, 331, VAR_0x8005
    Call Route207_ShowCounterpart
    ApplyMovement LOCALID_COUNTERPART, Route207_Movement_CounterpartNoticePlayer
    WaitMovement
    CallCommonScript CommonScript_SetCounterpartBGM
    ApplyMovement LOCALID_COUNTERPART, Route207_Movement_CounterpartWalkToPlayer
    WaitMovement
    ApplyMovement LOCALID_PLAYER, Route207_Movement_PlayerFaceCounterpart
    WaitMovement
    GoTo Route207_Counterpart

Route207_UnusedDummyScript:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route207_Text_Dummy8
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_Dummy3:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route207_Text_Dummy8
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_CyclistM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route207_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_ArrowSignpostMtCoronet:
    ShowArrowSign Route207_Text_SignMtCoronet
    End

Route207_ArrowSignpostOreburghCity:
    ShowArrowSign Route207_Text_SignOreburghCity
    End

Route207_TrainerTipsSignpost:
    ShowScrollingSign Route207_Text_TrainerTipsImmobilizedIfAsleepOrParalyzed
    End

Route207_Psychic:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x00E4, Route207_PsychicDistressResolved
    Message Route207_Text_Imported_017
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_PsychicDistress:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    ApplyMovement LOCALID_PSYCHIC, Route207_Movement_PsychicDistress
    WaitMovement
    Message Route207_Text_Imported_015
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route207_Movement_PsychicDistressPlayer
    WaitMovement
    ReleaseAll
    End

RenegadeHoneyTree_route_207:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_207_NoHoney
    Message Route207_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_207_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route207_Text_Imported_021
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call RenegadeHoneyTree_route_207_SelectSpecies
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 21
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_207_Blackout
    ReleaseAll
    End

Route207_RockMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08E5, Route207_RockMasterRepeat
    Message Route207_Text_Imported_023
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route207_RockMasterCheckType
    GoTo Route207_RockMasterInvalidParty

Route207_UnusedCounterpartGfx:
    SetVar VAR_OBJ_GFX_ID_0, 0x61
    End

Route207_SetCounterpartGraphicsDawn:
    SetVar VAR_OBJ_GFX_ID_0, OBJ_EVENT_GFX_PLAYER_F
    End

Route207_SetCounterpartGraphicsLucas:
    SetVar VAR_OBJ_GFX_ID_0, OBJ_EVENT_GFX_PLAYER_M
    End

Route207_ShowCounterpart:
    ClearFlag FLAG_HIDE_ROUTE_207_COUNTERPART
    AddObject LOCALID_COUNTERPART
    LockObject LOCALID_COUNTERPART
    Return

Route207_Counterpart:
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, GENDER_MALE, Route207_Dawn
    GoTo Route207_Lucas

Route207_PsychicDistressResolved:
    Message Route207_Text_Imported_016
    WaitButton
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_207_NoHoney:
    Message Route207_Text_Imported_022
    WaitButton
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_207_Cancel:
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_207_SelectSpecies:
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 0, Route207_SharedReturn
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 1, Route207_SharedReturn
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 2, Route207_SharedReturn
    SetVar VAR_0x8004, SPECIES_SLAKOTH
    GoToIfEq VAR_RESULT, 3, Route207_SharedReturn
    SetVar VAR_0x8004, SPECIES_SLAKOTH
    GoToIfEq VAR_RESULT, 4, Route207_SharedReturn
    SetVar VAR_0x8004, SPECIES_METAPOD
    GoToIfEq VAR_RESULT, 5, Route207_SharedReturn
    SetVar VAR_0x8004, SPECIES_METAPOD
    GoToIfEq VAR_RESULT, 6, Route207_SharedReturn
    SetVar VAR_0x8004, SPECIES_KAKUNA
    GoToIfEq VAR_RESULT, 7, Route207_SharedReturn
    SetVar VAR_0x8004, SPECIES_KAKUNA
    GoToIfEq VAR_RESULT, 8, Route207_SharedReturn
    SetVar VAR_0x8004, SPECIES_MUNCHLAX
    Return

RenegadeHoneyTree_route_207_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End

Route207_Dawn:
    BufferPlayerName 0
    Message Route207_Text_DawnChooseWhichHand
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, SPECIES_TURTWIG, Route207_DawnTurtwig
    GoToIfEq VAR_RESULT, SPECIES_CHIMCHAR, Route207_DawnChimchar
    GoTo Route207_DawnPiplup

Route207_Lucas:
    BufferPlayerName 0
    Message Route207_Text_LucasChooseAHand
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, SPECIES_TURTWIG, Route207_LucasTurtwig
    GoToIfEq VAR_RESULT, SPECIES_CHIMCHAR, Route207_LucasChimchar
    GoTo Route207_LucasPiplup

Route207_SharedReturn:
    Return

Route207_DawnTurtwig:
    StartTrainerBattle TRAINER_RENEGADE_0942_DAWN
    GoTo Route207_DawnCheckWon

Route207_DawnChimchar:
    StartTrainerBattle TRAINER_RENEGADE_0940_DAWN
    GoTo Route207_DawnCheckWon

Route207_DawnPiplup:
    StartTrainerBattle TRAINER_RENEGADE_0941_DAWN
    GoTo Route207_DawnCheckWon

Route207_LucasTurtwig:
    StartTrainerBattle TRAINER_RENEGADE_0945_LUCAS
    GoTo Route207_LucasCheckWon

Route207_LucasChimchar:
    StartTrainerBattle TRAINER_RENEGADE_0943_LUCAS
    GoTo Route207_LucasCheckWon

Route207_LucasPiplup:
    StartTrainerBattle TRAINER_RENEGADE_0944_LUCAS
    GoTo Route207_LucasCheckWon

Route207_DawnCheckWon:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route207_CounterpartBattleLost
    LockAll
    CallCommonScript CommonScript_SetCounterpartBGM
    BufferPlayerName 0
    Message Route207_Text_Imported_018
    Call Route207_GiveVsSeeker
    Message Route207_Text_DawnHaveThisTooThen
    GoTo Route207_CounterpartLeave

Route207_LucasCheckWon:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route207_CounterpartBattleLost
    LockAll
    CallCommonScript CommonScript_SetCounterpartBGM
    BufferPlayerName 0
    Message Route207_Text_Imported_019
    Call Route207_GiveVsSeeker
    Message Route207_Text_LucasHaveThisTooThen
    GoTo Route207_CounterpartLeave

Route207_CounterpartBattleLost:
    RemoveObject LOCALID_COUNTERPART
    BlackOutFromBattle
    ReleaseAll
    End

Route207_GiveVsSeeker:
    SetFlag FLAG_UNLOCKED_VS_SEEKER_LVL_1
    SetVar VAR_0x8004, ITEM_VS_SEEKER
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Return

Route207_CounterpartLeave:
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, Route207_Movement_CounterpartLeave
    WaitMovement
    RemoveObject LOCALID_COUNTERPART
    CallCommonScript CommonScript_FadeToDefaultMusic
    SetVar VAR_ROUTE_207_COUNTERPART_TRIGGER_STATE, 1
    ReleaseAll
    End

Route207_RockMasterRepeat:
    Message Route207_Text_Imported_029
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_RockMasterCheckType:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_ROCK, Route207_RockMasterReady
    GoToIfEq VAR_0x8005, TYPE_ROCK, Route207_RockMasterReady
    GoTo Route207_RockMasterInvalidParty

Route207_RockMasterInvalidParty:
    Message Route207_Text_Imported_024
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_RockMasterReady:
    Message Route207_Text_Imported_025
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route207_RockMasterDeclined
    Message Route207_Text_Imported_026
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1042_HISATO
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route207_RockMasterLost
    Message Route207_Text_Imported_027
    SetVar VAR_0x8004, ITEM_STONE_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08E5
    GoTo Route207_RockMasterRepeat

Route207_RockMasterDeclined:
    Message Route207_Text_Imported_030
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_RockMasterLost:
    ReturnToField
    FadeScreen FADE_SCREEN_CMD_STEPS, 3, FADE_TYPE_BRIGHTNESS_IN, COLOR_BLACK
    WaitFadeScreen
    HealParty
    Message Route207_Text_Imported_028
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
Route207_Movement_PlayerFaceCounterpart:
    WalkOnSpotNormalWest
    EndMovement

Route207_Movement_Unused:
    Delay8 8
    WalkOnSpotNormalWest
    EndMovement

Route207_Movement_Unused2:
    Delay8 1
    WalkOnSpotNormalNorth
    EndMovement

Route207_Movement_CounterpartNoticePlayer:
    WalkNormalEast 3
    EmoteExclamationMark
    EndMovement

Route207_Movement_CounterpartWalkToPlayer:
    WalkNormalEast 5
    EndMovement

Route207_Movement_CounterpartLeave:
    WalkNormalWest 8
    EndMovement

Route207_Movement_PsychicDistress:
    WalkOnSpotNormalSouth
    EndMovement

Route207_Movement_PsychicDistressPlayer:
    WalkOnSpotNormalNorth
    EndMovement
