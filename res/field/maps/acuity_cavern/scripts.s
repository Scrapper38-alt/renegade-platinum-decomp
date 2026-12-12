#include "macros/scrcmd.inc"
#include "res/text/bank/acuity_cavern.h"
#include "res/field/maps/locals/acuity_cavern.h"


    ScriptEntry AcuityCavern_OnTransition
    ScriptEntry AcuityCavern_OnLoad
    ScriptEntry AcuityCavern_Uxie
    ScriptEntryEnd

AcuityCavern_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_ACUITY_CAVERN
    End

AcuityCavern_OnLoad:
    End

AcuityCavern_Uxie:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    PlayCry SPECIES_UXIE
    Message AcuityCavern_Text_UxieCry
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_UXIE, 60
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, AcuityCavern_LostBattle
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, AcuityCavern_UxieNotCaptured
    RemoveObject LOCALID_UXIE
    SetFlag FLAG_UNK_0x0A2F
    ReleaseAll
    End

AcuityCavern_LostBattle:
    BlackOutFromBattle
    ReleaseAll
    End

AcuityCavern_UxieNotCaptured:
    ReleaseAll
    End
