#include "macros/scrcmd.inc"
#include "res/text/bank/route_203.h"
#include "res/field/maps/locals/route_203.h"


    ScriptEntry Route203_Lass
    ScriptEntry Route203_ArrowSignpostJubilifeCity
    ScriptEntry Route203_ArrowSignpostOreburghCity
    ScriptEntry Route203_TrainerTipsSignpostEast
    ScriptEntry Route203_TrainerTipsSignpostWest
    ScriptEntry Route203_CoordEvent_Rival
    ScriptEntry Route203_MewShroomish
    ScriptEntryEnd

Route203_Lass:
    NPCMessage Route203_Text_FavoritePokemonAtTheTop
    End

Route203_ArrowSignpostJubilifeCity:
    ShowArrowSign Route203_Text_SignJubilifeCity
    End

Route203_ArrowSignpostOreburghCity:
    ShowArrowSign Route203_Text_SignOreburghCity
    End

Route203_TrainerTipsSignpostEast:
    ShowScrollingSign Route203_Text_TrainerTipsEvolveCanBeStopped
    End

Route203_TrainerTipsSignpostWest:
    ShowScrollingSign Route203_Text_TrainerTipsMovesUsePowerPoints
    End

Route203_CoordEvent_Rival:
    LockAll
    ApplyMovement LOCALID_RIVAL, Route203_Movement_RivalNoticePlayer
    WaitMovement
    CallCommonScript CommonScript_SetRivalBGM
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    GoToIfEq VAR_0x8005, 757, Route203_RivalWalkToPlayerZ757
    GoToIfEq VAR_0x8005, 758, Route203_RivalWalkToPlayerZ758
    GoToIfEq VAR_0x8005, 759, Route203_RivalWalkToPlayerZ759
    GoToIfEq VAR_0x8005, 760, Route203_RivalWalkToPlayerZ760
    End

Route203_MewShroomish:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayCry SPECIES_SHROOMISH
    Message Route203_Text_Imported_009
    WaitCry
    Message Route203_Text_Imported_010
    CheckItem ITEM_ORAN_BERRY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route203_MewShroomish_NoBerry
    Message Route203_Text_Imported_015
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route203_MewShroomish_Declined
    RemoveItem ITEM_ORAN_BERRY, 1, VAR_RESULT
    PlayCry SPECIES_SHROOMISH
    Message Route203_Text_Imported_011
    WaitCry
    Message Route203_Text_Imported_012
    CloseMessage
    Call Route203_MewShroomish_FacePlayer
    ApplyMovement LOCALID_PLAYER, Route203_Movement_PlayerWalkOnSpotSouth
    WaitMovement
    WaitTime 5, VAR_0x800C
    FadeScreen FADE_SCREEN_CMD_STEPS, FADE_SCREEN_SPEED_FAST, FADE_TYPE_BRIGHTNESS_OUT, COLOR_WHITE
    WaitFadeScreen
    RemoveObject LOCALID_MEW_SHROOMISH
    SetFlag 0x0A1A
    RemoveObject LOCALID_MEW_ROUTE_203
    SetObjectEventPos LOCALID_MEW_ROUTE_203, 212, 749
    AddObject LOCALID_MEW_ROUTE_203
    FadeScreen FADE_SCREEN_CMD_STEPS, FADE_SCREEN_SPEED_FAST, FADE_TYPE_BRIGHTNESS_IN, COLOR_WHITE
    WaitFadeScreen
    ApplyMovement LOCALID_PLAYER, Route203_Movement_PlayerEmoteExclamationMark
    PlayCry SPECIES_MEW
    Message Route203_Text_Imported_013
    WaitCry
    WaitMovement
    CloseMessage
    FadeScreen FADE_SCREEN_CMD_STEPS, FADE_SCREEN_SPEED_FAST, FADE_TYPE_BRIGHTNESS_OUT, COLOR_WHITE
    WaitFadeScreen
    RemoveObject LOCALID_MEW_ROUTE_203
    FadeScreen FADE_SCREEN_CMD_STEPS, FADE_SCREEN_SPEED_FAST, FADE_TYPE_BRIGHTNESS_IN, COLOR_WHITE
    WaitTime 15, VAR_0x800C
    Message Route203_Text_Imported_014
    WaitButton
    CloseMessage
    ClearFlag 0x0A1B
    ReleaseAll
    End

Route203_RivalWalkToPlayerZ757:
    ApplyMovement LOCALID_RIVAL, Route203_Movement_RivalWalkToPlayerZ757
    WaitMovement
    GoTo Route203_RivalIntro

Route203_RivalWalkToPlayerZ758:
    ApplyMovement LOCALID_RIVAL, Route203_Movement_RivalWalkToPlayerZ758
    WaitMovement
    GoTo Route203_RivalIntro

Route203_RivalWalkToPlayerZ759:
    ApplyMovement LOCALID_RIVAL, Route203_Movement_RivalWalkToPlayerZ759
    WaitMovement
    GoTo Route203_RivalIntro

Route203_RivalWalkToPlayerZ760:
    ApplyMovement LOCALID_RIVAL, Route203_Movement_RivalWalkToPlayerZ760
    WaitMovement
    GoTo Route203_RivalIntro

Route203_MewShroomish_NoBerry:
Route203_MewShroomish_Declined:
    CloseMessage
    ReleaseAll
    End

Route203_MewShroomish_FacePlayer:
    GetPlayerDir VAR_RESULT
    CallIfEq VAR_RESULT, DIR_NORTH, Route203_MewShroomish_FaceNorth
    CallIfEq VAR_RESULT, DIR_SOUTH, Route203_MewShroomish_FaceOther
    CallIfEq VAR_RESULT, DIR_WEST, Route203_MewShroomish_FaceOther
    CallIfEq VAR_RESULT, DIR_EAST, Route203_MewShroomish_FaceOther
    Return

Route203_RivalIntro:
    BufferRivalName 0
    BufferPlayerName 1
    Message Route203_Text_IGotTougher
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, SPECIES_TURTWIG, Route203_StartRivalBattleTurtwig
    GoToIfEq VAR_RESULT, SPECIES_CHIMCHAR, Route203_StartRivalBattleChimchar
    GoTo Route203_StartRivalBattlePiplup

Route203_MewShroomish_FaceNorth:
    ApplyMovement LOCALID_MEW_SHROOMISH, Route203_Movement_MewShroomish_FaceNorth
    WaitMovement
    Return

Route203_MewShroomish_FaceOther:
    ApplyMovement LOCALID_MEW_SHROOMISH, Route203_Movement_MewShroomish_FaceOther
    WaitMovement
    Return

Route203_StartRivalBattleTurtwig:
    StartTrainerBattle TRAINER_RIVAL_ROUTE_203_TURTWIG
    GoTo Route203_RivalBattleEnd

Route203_StartRivalBattleChimchar:
    StartTrainerBattle TRAINER_RIVAL_ROUTE_203_CHIMCHAR
    GoTo Route203_RivalBattleEnd

Route203_StartRivalBattlePiplup:
    StartTrainerBattle TRAINER_RIVAL_ROUTE_203_PIPLUP
    GoTo Route203_RivalBattleEnd

Route203_RivalBattleEnd:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route203_BlackOutRivalBattle
    BufferRivalName 0
    Message Route203_Text_WhatDoYouMeanILost
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route203_Movement_RivalNoticePlayer
    WaitMovement
    BufferPlayerName 1
    BufferRivalName 0
    Message Route203_Text_Imported_007
    SetVar VAR_0x8004, ITEM_EXP_SHARE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    BufferRivalName 0
    Message Route203_Text_Imported_008
    CloseMessage
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    GoToIfEq VAR_0x8005, 757, Route203_RivalLeaveZ757
    GoToIfEq VAR_0x8005, 758, Route203_RivalLeaveZ758
    GoToIfEq VAR_0x8005, 759, Route203_RivalLeaveZ759
    GoToIfEq VAR_0x8005, 760, Route203_RivalLeaveZ760
    End

Route203_BlackOutRivalBattle:
    BlackOutFromBattle
    ReleaseAll
    End

Route203_RivalLeaveZ757:
    ApplyMovement LOCALID_RIVAL, Route203_Movement_RivalLeaveZ757
    WaitMovement
    GoTo Route203_RemoveRival

Route203_RivalLeaveZ758:
    ApplyMovement LOCALID_RIVAL, Route203_Movement_RivalLeaveZ758
    WaitMovement
    GoTo Route203_RemoveRival

Route203_RivalLeaveZ759:
    ApplyMovement LOCALID_RIVAL, Route203_Movement_RivalLeaveZ759
    WaitMovement
    GoTo Route203_RemoveRival

Route203_RivalLeaveZ760:
    ApplyMovement LOCALID_RIVAL, Route203_Movement_RivalLeaveZ760
    WaitMovement
    GoTo Route203_RemoveRival

Route203_RemoveRival:
    RemoveObject LOCALID_RIVAL
    SetVar VAR_ROUTE_203_RIVAL_STATE, 1
    ReleaseAll
    End

    .balign 4, 0
Route203_Movement_RivalNoticePlayer:
    Delay8
    EmoteExclamationMark
    Delay8
    EndMovement

    .balign 4, 0
Route203_Movement_PlayerWalkOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
Route203_Movement_PlayerEmoteExclamationMark:
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
Route203_Movement_RivalWalkToPlayerZ757:
    WalkFastWest 4
    EndMovement

    .balign 4, 0
Route203_Movement_RivalWalkToPlayerZ758:
    WalkFastWest 2
    WalkFastSouth
    WalkFastWest 2
    EndMovement

    .balign 4, 0
Route203_Movement_RivalWalkToPlayerZ759:
    WalkFastWest 2
    WalkFastSouth 2
    WalkFastWest 2
    EndMovement

    .balign 4, 0
Route203_Movement_RivalWalkToPlayerZ760:
    WalkFastWest 2
    WalkFastSouth 3
    WalkFastWest 2
    EndMovement

    .balign 4, 0
Route203_Movement_MewShroomish_FaceNorth:
    WalkFastWest
    WalkFastSouth 2
    WalkFastEast
    WalkFastSouth
    EndMovement

    .balign 4, 0
Route203_Movement_MewShroomish_FaceOther:
    WalkFastSouth 3
    EndMovement

    .balign 4, 0
Route203_Movement_RivalLeaveZ757:
    WalkFastEast 10
    EndMovement

    .balign 4, 0
Route203_Movement_RivalLeaveZ758:
    WalkFastEast 10
    EndMovement

    .balign 4, 0
Route203_Movement_RivalLeaveZ759:
    WalkFastEast 10
    EndMovement

    .balign 4, 0
Route203_Movement_RivalLeaveZ760:
    WalkFastEast 10
    EndMovement
