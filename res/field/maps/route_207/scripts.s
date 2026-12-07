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
    ScriptEntry RenegadeHoneyTree_route_207
    ScriptEntry Route207_Unused9
    ScriptEntry Route207_Unused10
    ScriptEntry Route207_RockMaster
    ScriptEntryEnd

Route207_OnTransition:
    GetPlayerGender VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, GENDER_MALE, Route207_SetCounterpartGraphicsDawn
    GoToIfEq VAR_MAP_LOCAL_0x00, GENDER_FEMALE, Route207_SetCounterpartGraphicsLucas
    End

Route207_SetCounterpartGraphicsDawn:
    SetVar VAR_OBJ_GFX_ID_0, OBJ_EVENT_GFX_PLAYER_F
    End

Route207_SetCounterpartGraphicsLucas:
    SetVar VAR_OBJ_GFX_ID_0, OBJ_EVENT_GFX_PLAYER_M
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

Route207_Dawn:
    BufferPlayerName 0
    Message Route207_Text_DawnChooseWhichHand
    InitGlobalTextListMenu 30, 13, 0, VAR_RESULT, NO_EXIT_ON_B
    SetMenuXOriginToRight
    AddListMenuEntry MenuEntries_Text_CounterpartHand_Right, 0
    AddListMenuEntry MenuEntries_Text_CounterpartHand_Left, 1
    ShowListMenu
    Message Route207_Text_DawnYouWantTheVsSeeker
    Call Route207_GiveVsSeeker
    Message Route207_Text_DawnHaveThisTooThen
    Call Route207_GivePoketchAppDowsingMachine
    Message Route207_Text_DawnUseDowsingMachineOften
    GoTo Route207_CounterpartLeave

Route207_Lucas:
    BufferPlayerName 0
    Message Route207_Text_LucasChooseAHand
    InitGlobalTextListMenu 30, 13, 0, VAR_RESULT, NO_EXIT_ON_B
    SetMenuXOriginToRight
    AddListMenuEntry MenuEntries_Text_CounterpartHand_Right, 0
    AddListMenuEntry MenuEntries_Text_CounterpartHand_Left, 1
    ShowListMenu
    Message Route207_Text_LucasYouWantTheVsSeeker
    Call Route207_GiveVsSeeker
    Message Route207_Text_LucasHaveThisTooThen
    Call Route207_GivePoketchAppDowsingMachine
    Message Route207_Text_LucasTryTouchingDowsingMachine
    GoTo Route207_CounterpartLeave

Route207_GiveVsSeeker:
    SetFlag FLAG_UNLOCKED_VS_SEEKER_LVL_1
    SetVar VAR_0x8004, ITEM_VS_SEEKER
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Return

Route207_GivePoketchAppDowsingMachine:
    SetVar VAR_0x8004, POKETCH_APPID_DOWSINGMACHINE
    CallCommonScript CommonScript_ObtainPoketchApp
    BufferPoketchAppName 1, POKETCH_APPID_DOWSINGMACHINE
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

    .balign 4, 0
Route207_Movement_CounterpartNoticePlayer:
    WalkNormalEast 3
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
Route207_Movement_CounterpartWalkToPlayer:
    WalkNormalEast 5
    EndMovement

    .balign 4, 0
Route207_Movement_CounterpartLeave:
    WalkNormalWest 8
    EndMovement

Route207_Dummy3:
    NPCMessage Route207_Text_Dummy8
    End

Route207_CyclistM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_BICYCLE, Route207_ChangeGearTakeARun
    Message Route207_Text_ThatSlopesTooSlippery
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_ChangeGearTakeARun:
    Message Route207_Text_ChangeGearTakeARun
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

Route207_Unused9:
    End

Route207_Unused10:
    End

Route207_RockMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckTrainerFlag TRAINER_RENEGADE_1042_HISATO
    GoToIfDefeated TRAINER_RENEGADE_1042_HISATO, Route207_RockMasterRepeat
    Message Route207_Text_Imported_023
    WaitButton
    Message Route207_Text_Imported_024
    CloseMessage
    GetPartyCount VAR_RESULT
    GoToIfNe VAR_RESULT, 1, Route207_RockMasterInvalidParty
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_ROCK, Route207_RockMasterReady
    GoToIfEq VAR_0x8005, TYPE_ROCK, Route207_RockMasterReady

Route207_RockMasterInvalidParty:
    Message Route207_Text_Imported_030
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_RockMasterReady:
    Message Route207_Text_Imported_025
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route207_RockMasterDeclined
    CloseMessage
    Message Route207_Text_Imported_026
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1042_HISATO
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route207_RockMasterLost
    Message Route207_Text_Imported_027
    WaitButton
    SetVar VAR_0x8004, ITEM_STONE_PLATE
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route207_RockMasterBagFull
    CallCommonScript CommonScript_AddItemQuantity
    SetTrainerFlag TRAINER_RENEGADE_1042_HISATO
    Message Route207_Text_Imported_029
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_RockMasterBagFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

Route207_RockMasterDeclined:
    Message Route207_Text_Imported_030
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_RockMasterRepeat:
    Message Route207_Text_Imported_028
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route207_RockMasterLost:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0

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
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_207_Battle
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_207_Battle
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_207_Battle
    SetVar VAR_0x8004, SPECIES_SLAKOTH
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_207_Battle
    SetVar VAR_0x8004, SPECIES_SLAKOTH
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_207_Battle
    SetVar VAR_0x8004, SPECIES_METAPOD
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_207_Battle
    SetVar VAR_0x8004, SPECIES_METAPOD
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_207_Battle
    SetVar VAR_0x8004, SPECIES_KAKUNA
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_207_Battle
    SetVar VAR_0x8004, SPECIES_KAKUNA
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_207_Battle
    SetVar VAR_0x8004, SPECIES_MUNCHLAX
RenegadeHoneyTree_route_207_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 21
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_207_Blackout
    ReleaseAll
    End
RenegadeHoneyTree_route_207_NoHoney:
    Message Route207_Text_Imported_022
    WaitButton
RenegadeHoneyTree_route_207_Cancel:
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_207_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
