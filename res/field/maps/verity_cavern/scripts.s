#include "macros/scrcmd.inc"
#include "res/text/bank/verity_cavern.h"
#include "res/field/maps/locals/verity_cavern.h"

    ScriptEntry VerityCavern_OnTransition
    ScriptEntry VerityCavern_Mesprit
    ScriptEntry VerityCavern_Unused
    ScriptEntry VerityCavern_Unused2
    ScriptEntryEnd

VerityCavern_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_VERITY_CAVERN
    End

VerityCavern_Mesprit:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    PlayCry SPECIES_MESPRIT
    Message VerityCavern_Text_MespritCry
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_MESPRIT, 60
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, VerityCavern_BlackOut
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, VerityCavern_NotCaptured
    RemoveObject LOCALID_MESPRIT
    SetFlag FLAG_UNK_0x0A30
    ReleaseAll
    End

VerityCavern_Unused:
VerityCavern_Unused2:
    End

VerityCavern_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

VerityCavern_NotCaptured:
    ReleaseAll
    End
