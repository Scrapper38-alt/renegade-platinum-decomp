#include "macros/scrcmd.inc"
#include "res/text/bank/pastoria_city_observatory_gate_2f.h"

// Renegade Platinum uses this existing save flag for the Poison Master's
// completion state.
#define FLAG_PASTORIA_POISON_MASTER_DEFEATED 0x08E3

    ScriptEntry PastoriaCityObservatoryGate2F_Binocular
    ScriptEntry PastoriaCityObservatoryGate2F_AceTrainerF
    ScriptEntry PastoriaCityObservatoryGate2F_BugCatcher
    ScriptEntry PastoriaCityObservatoryGate2F_PokefanM
    ScriptEntry PastoriaCityObservatoryGate2F_Picnicker
    ScriptEntry PastoriaCityObservatoryGate2F_Scientist
    ScriptEntryEnd

PastoriaCityObservatoryGate2F_Binocular:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    ShowMoney 20, 2
    Message PastoriaCityObservatoryGate2F_Text_AskPut100InBinoculars
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    GoToIfEq VAR_RESULT, MENU_YES, PastoriaCityObservatoryGate2F_TryUseBinocularsRetained
    HideMoney
    ReleaseAll
    End

PastoriaCityObservatoryGate2F_AceTrainerF:
    NPCMessage PastoriaCityObservatoryGate2F_Text_PokemonDifferFromYesterday
    End

PastoriaCityObservatoryGate2F_BugCatcher:
    NPCMessage PastoriaCityObservatoryGate2F_Text_YouCanSeePokemon
    End

PastoriaCityObservatoryGate2F_PokefanM:
    NPCMessage PastoriaCityObservatoryGate2F_Text_TakeQuickTrams
    End

PastoriaCityObservatoryGate2F_Picnicker:
    NPCMessage PastoriaCityObservatoryGate2F_Text_YouCanSinkInBog
    End

PastoriaCityObservatoryGate2F_Scientist:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_PASTORIA_POISON_MASTER_DEFEATED
    GoToIf 1, PastoriaCityObservatoryGate2F_MasterRepeat
    Message PastoriaCityObservatoryGate2F_Text_Imported_006
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PastoriaCityObservatoryGate2F_MasterCheckPoison
    GoTo PastoriaCityObservatoryGate2F_MasterInvalidTeam

PastoriaCityObservatoryGate2F_TryUseBinoculars:
    CheckMoney VAR_RESULT, 100
    CompareVar VAR_RESULT, 0
    GoToIf 1, PastoriaCityObservatoryGate2F_NotEnoughMoney
    RemoveMoney 100
    UpdateMoneyDisplay
    PlaySE SEQ_SE_DP_REGI_sseq
    WaitSE SEQ_SE_DP_REGI_sseq

PastoriaCityObservatoryGate2F_BinocularLookout:
    HideMoney
    StartGreatMarshLookout
    ReleaseAll
    End

// The target retains a second copy of this binocular path in the archive.
PastoriaCityObservatoryGate2F_TryUseBinocularsRetained:
    CheckMoney VAR_RESULT, 100
    CompareVar VAR_RESULT, 0
    GoToIf 1, PastoriaCityObservatoryGate2F_NotEnoughMoney
    RemoveMoney 100
    UpdateMoneyDisplay
    PlaySE SEQ_SE_DP_REGI_sseq
    WaitSE SEQ_SE_DP_REGI_sseq

    HideMoney
    StartGreatMarshLookout
    ReleaseAll
    End

PastoriaCityObservatoryGate2F_NotEnoughMoney:
    Message PastoriaCityObservatoryGate2F_Text_NotEnoughMoney
    WaitButton
    CloseMessage
    HideMoney
    ReleaseAll
    End

PastoriaCityObservatoryGate2F_MasterRepeat:
    Message PastoriaCityObservatoryGate2F_Text_Imported_012
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCityObservatoryGate2F_MasterCheckPoison:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_POISON, PastoriaCityObservatoryGate2F_MasterReady
    GoToIfEq VAR_0x8005, TYPE_POISON, PastoriaCityObservatoryGate2F_MasterReady
    GoTo PastoriaCityObservatoryGate2F_MasterInvalidTeam

PastoriaCityObservatoryGate2F_MasterInvalidTeam:
    Message PastoriaCityObservatoryGate2F_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCityObservatoryGate2F_MasterReady:
    Message PastoriaCityObservatoryGate2F_Text_Imported_008
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PastoriaCityObservatoryGate2F_MasterDeclined
    Message PastoriaCityObservatoryGate2F_Text_Imported_009
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1040_DONNIE
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PastoriaCityObservatoryGate2F_MasterLost
    Message PastoriaCityObservatoryGate2F_Text_Imported_010
    SetVar VAR_0x8004, ITEM_TOXIC_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_PASTORIA_POISON_MASTER_DEFEATED
    GoTo PastoriaCityObservatoryGate2F_MasterRepeat

PastoriaCityObservatoryGate2F_MasterDeclined:
    Message PastoriaCityObservatoryGate2F_Text_Imported_013
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCityObservatoryGate2F_MasterLost:
    ReturnToField
    FadeScreen FADE_SCREEN_CMD_STEPS, FADE_SCREEN_SPEED_MEDIUM, 1, COLOR_BLACK
    WaitFadeScreen
    HealParty
    Message PastoriaCityObservatoryGate2F_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End
