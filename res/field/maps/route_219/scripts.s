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
    CheckTrainerFlag TRAINER_RENEGADE_1045_TESSA
    GoToIfDefeated TRAINER_RENEGADE_1045_TESSA, Route219_WaterMasterPostBattle
    Message Route219_Text_Imported_001
    WaitButton
    Message Route219_Text_Imported_002
    CloseMessage
    GetPartyCount VAR_RESULT
    GoToIfNe VAR_RESULT, 1, Route219_WaterMasterInvalidTeam
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_WATER, Route219_WaterMasterReady
    GoToIfEq VAR_0x8005, TYPE_WATER, Route219_WaterMasterReady
Route219_WaterMasterInvalidTeam:
    Message Route219_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route219_WaterMasterReady:
    Message Route219_Text_Imported_003
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route219_WaterMasterDecline
    CloseMessage
    Message Route219_Text_Imported_004
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1045_TESSA
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route219_WaterMasterLostBattle
    Message Route219_Text_Imported_005
    WaitButton
    SetVar VAR_0x8004, ITEM_SPLASH_PLATE
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route219_WaterMasterBagFull
    CallCommonScript CommonScript_AddItemQuantity
    SetTrainerFlag TRAINER_RENEGADE_1045_TESSA
    Message Route219_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route219_WaterMasterBagFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

Route219_WaterMasterDecline:
    Message Route219_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route219_WaterMasterPostBattle:
    Message Route219_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route219_WaterMasterLostBattle:
    ReturnToField
    FadeScreenOut 3, COLOR_BLACK
    WaitFadeScreen
    HealParty
    Message Route219_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
