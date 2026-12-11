#include "macros/scrcmd.inc"
#include "res/text/bank/route_219.h"


    ScriptEntry Route219_ArrowSignpostSandgemBeach
    ScriptEntry Route219_WaterMaster
    ScriptEntryEnd

Route219_ArrowSignpostSandgemBeach:
    ShowArrowSign Route219_Text_SignSandgemBeach
    End

Route219_WaterMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08E8, Route219_WaterMasterPostBattle
    Message Route219_Text_Imported_001
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route219_WaterMasterCheckType
    GoTo Route219_WaterMasterInvalidTeam

Route219_WaterMasterPostBattleDuplicate:
    Message Route219_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route219_WaterMasterPostBattle:
    Message Route219_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route219_WaterMasterCheckType:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_WATER, Route219_WaterMasterReady
    GoToIfEq VAR_0x8005, TYPE_WATER, Route219_WaterMasterReady
    GoTo Route219_WaterMasterInvalidTeam

Route219_WaterMasterInvalidTeam:
    Message Route219_Text_Imported_002
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route219_WaterMasterReady:
    Message Route219_Text_Imported_003
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route219_WaterMasterDecline
    Message Route219_Text_Imported_004
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1045_TESSA
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route219_WaterMasterLostBattle
    Message Route219_Text_Imported_005
    SetVar VAR_0x8004, ITEM_SPLASH_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08E8
    GoTo Route219_WaterMasterPostBattle

Route219_WaterMasterDecline:
    Message Route219_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route219_WaterMasterLostBattle:
    ReturnToField
    FadeScreen FADE_SCREEN_CMD_STEPS, 3, FADE_TYPE_BRIGHTNESS_IN, COLOR_BLACK
    WaitFadeScreen
    HealParty
    Message Route219_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End
