#include "macros/scrcmd.inc"
#include "res/text/bank/route_226.h"


    ScriptEntry Route226_ArrowSignpostSurvivalArea
    ScriptEntry Route226_ArrowSignpostRt227Rt228
    ScriptEntry Route226_Wyver
    ScriptEntry Route226_FireMaster
    ScriptEntryEnd

Route226_ArrowSignpostSurvivalArea:
    ShowArrowSign Route226_Text_SignSurvivalArea
    End

Route226_ArrowSignpostRt227Rt228:
    ShowArrowSign Route226_Text_SignRt227Rt228
    End

Route226_Wyver:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckTrainerFlag TRAINER_RENEGADE_1024_WYVER
    GoToIfDefeated TRAINER_RENEGADE_1024_WYVER, Route226_WyverPostBattle
    Message Route226_Text_Imported_002
    WaitButton
    CloseMessage
    Message Route226_Text_Imported_003
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1024_WYVER
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route226_WyverLostBattle
    SetTrainerFlag TRAINER_RENEGADE_1024_WYVER
    Message Route226_Text_Imported_004
    WaitButton
    BufferPlayerName 0
    Message Route226_Text_Imported_005
    WaitButton
    Message Route226_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route226_WyverPostBattle:
    Message Route226_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route226_WyverLostBattle:
    BlackOutFromBattle
    ReleaseAll
    End

Route226_FireMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckTrainerFlag TRAINER_RENEGADE_1044_EDMUND
    GoToIfDefeated TRAINER_RENEGADE_1044_EDMUND, Route226_FireMasterPostBattle
    Message Route226_Text_Imported_008
    WaitButton
    Message Route226_Text_Imported_009
    CloseMessage
    GetPartyCount VAR_RESULT
    GoToIfNe VAR_RESULT, 1, Route226_FireMasterInvalidTeam
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_FIRE, Route226_FireMasterReady
    GoToIfEq VAR_0x8005, TYPE_FIRE, Route226_FireMasterReady
Route226_FireMasterInvalidTeam:
    Message Route226_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route226_FireMasterReady:
    Message Route226_Text_Imported_010
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route226_FireMasterDecline
    CloseMessage
    Message Route226_Text_Imported_011
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1044_EDMUND
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route226_FireMasterLostBattle
    SetTrainerFlag TRAINER_RENEGADE_1044_EDMUND
    Message Route226_Text_Imported_012
    WaitButton
    SetVar VAR_0x8004, ITEM_FIRE_STONE
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route226_FireMasterBagFull
    CallCommonScript CommonScript_AddItemQuantity
    Message Route226_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route226_FireMasterBagFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

Route226_FireMasterDecline:
    Message Route226_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route226_FireMasterPostBattle:
    Message Route226_Text_Imported_013
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route226_FireMasterLostBattle:
    BlackOutFromBattle
    ReleaseAll
    End
