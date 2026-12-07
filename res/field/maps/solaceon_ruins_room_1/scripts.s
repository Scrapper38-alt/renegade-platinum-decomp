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
    CheckTrainerFlag TRAINER_RENEGADE_1048_FRASIER
    GoToIfDefeated TRAINER_RENEGADE_1048_FRASIER, SolaceonRuinsRoom1_PsychicMasterRepeat
    Message SolaceonRuinsRoom1_Text_Imported_001
    WaitButton
    Message SolaceonRuinsRoom1_Text_Imported_002
    CloseMessage
    GetPartyCount VAR_RESULT
    GoToIfNe VAR_RESULT, 1, SolaceonRuinsRoom1_PsychicMasterInvalidParty
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_PSYCHIC, SolaceonRuinsRoom1_PsychicMasterReady
    GoToIfEq VAR_0x8005, TYPE_PSYCHIC, SolaceonRuinsRoom1_PsychicMasterReady

SolaceonRuinsRoom1_PsychicMasterInvalidParty:
    Message SolaceonRuinsRoom1_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom1_PsychicMasterReady:
    Message SolaceonRuinsRoom1_Text_Imported_003
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, SolaceonRuinsRoom1_PsychicMasterDeclined
    CloseMessage
    Message SolaceonRuinsRoom1_Text_Imported_004
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1048_FRASIER
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, SolaceonRuinsRoom1_PsychicMasterLost
    Message SolaceonRuinsRoom1_Text_Imported_005
    WaitButton
    SetVar VAR_0x8004, ITEM_MIND_PLATE
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, SolaceonRuinsRoom1_PsychicMasterBagFull
    CallCommonScript CommonScript_AddItemQuantity
    SetTrainerFlag TRAINER_RENEGADE_1048_FRASIER
    Message SolaceonRuinsRoom1_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom1_PsychicMasterBagFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom1_PsychicMasterDeclined:
    Message SolaceonRuinsRoom1_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom1_PsychicMasterRepeat:
    Message SolaceonRuinsRoom1_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom1_PsychicMasterLost:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
