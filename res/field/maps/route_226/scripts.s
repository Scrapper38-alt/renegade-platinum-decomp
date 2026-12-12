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
    CheckFlag 0x08CA
    GoToIf 1, Route226_WyverPostBattle
    Message Route226_Text_Imported_002
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route226_WyverDecline
    Message Route226_Text_Imported_003
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1024_WYVER
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route226_WyverLostBattle
    LockObject 0x10
    FacePlayer
    Message Route226_Text_Imported_006
    BufferPlayerName 0
    Message Route226_Text_Imported_005
    PlayFanfare 0x0489
    WaitFanfare
    Message Route226_Text_Imported_004
    WaitButton
    CloseMessage
    SetFlag 0x08CA
    ReleaseAll
    End

Route226_FireMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag 0x08E7
    GoToIf 1, Route226_FireMasterPostBattle
    Message Route226_Text_Imported_008
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route226_FireMasterCheckType
    GoTo Route226_FireMasterInvalidTeam

Route226_FireMasterRepeat:
    Message Route226_Text_Imported_007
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

Route226_WyverDecline:
    CloseMessage
    ReleaseAll
    End

Route226_WyverLostBattle:
    BlackOutFromBattle
    ReleaseAll
    End

Route226_FireMasterPostBattle:
    Message Route226_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route226_FireMasterCheckType:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_FIRE, Route226_FireMasterReady
    GoToIfEq VAR_0x8005, TYPE_FIRE, Route226_FireMasterReady
    GoTo Route226_FireMasterInvalidTeam

Route226_FireMasterInvalidTeam:
    Message Route226_Text_Imported_009
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route226_FireMasterReady:
    Message Route226_Text_Imported_010
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route226_FireMasterDecline
    Message Route226_Text_Imported_011
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1044_EDMUND
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route226_FireMasterLostBattle
    Message Route226_Text_Imported_012
    SetVar VAR_0x8004, ITEM_FLAME_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08E7
    GoTo Route226_FireMasterPostBattle

Route226_FireMasterDecline:
    Message Route226_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route226_FireMasterLostBattle:
    ReturnToField
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message Route226_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End
