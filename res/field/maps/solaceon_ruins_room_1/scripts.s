#include "macros/scrcmd.inc"
#include "res/text/bank/solaceon_ruins_room_1.h"


    ScriptEntry SolaceonRuinsRoom1_OnTransition
    ScriptEntry SolaceonRuinsRoom1_Inscription
    ScriptEntry SolaceonRuinsRoom1_PsychicMaster
    ScriptEntryEnd

SolaceonRuinsRoom1_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_SOLACEON_RUINS
    End

SolaceonRuinsRoom1_Inscription:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    MessageUnown SolaceonRuinsRoom1_Text_Directions
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom1_PsychicMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08EB, SolaceonRuinsRoom1_PsychicMasterRepeat
    Message SolaceonRuinsRoom1_Text_Imported_001
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SolaceonRuinsRoom1_PsychicMasterCheckType
    GoTo SolaceonRuinsRoom1_PsychicMasterInvalidParty

SolaceonRuinsRoom1_PsychicMasterPostBattleDuplicate:
    Message SolaceonRuinsRoom1_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom1_PsychicMasterRepeat:
    Message SolaceonRuinsRoom1_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom1_PsychicMasterCheckType:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_PSYCHIC, SolaceonRuinsRoom1_PsychicMasterReady
    GoToIfEq VAR_0x8005, TYPE_PSYCHIC, SolaceonRuinsRoom1_PsychicMasterReady
    GoTo SolaceonRuinsRoom1_PsychicMasterInvalidParty

SolaceonRuinsRoom1_PsychicMasterInvalidParty:
    Message SolaceonRuinsRoom1_Text_Imported_002
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom1_PsychicMasterReady:
    Message SolaceonRuinsRoom1_Text_Imported_003
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, SolaceonRuinsRoom1_PsychicMasterDeclined
    Message SolaceonRuinsRoom1_Text_Imported_004
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1048_FRASIER
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, SolaceonRuinsRoom1_PsychicMasterLost
    Message SolaceonRuinsRoom1_Text_Imported_005
    SetVar VAR_0x8004, ITEM_MIND_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08EB
    GoTo SolaceonRuinsRoom1_PsychicMasterRepeat

SolaceonRuinsRoom1_PsychicMasterDeclined:
    Message SolaceonRuinsRoom1_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom1_PsychicMasterLost:
    ReturnToField
    FadeScreen FADE_SCREEN_CMD_STEPS, 3, FADE_TYPE_BRIGHTNESS_IN, COLOR_BLACK
    WaitFadeScreen
    HealParty
    Message SolaceonRuinsRoom1_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End
