#include "macros/scrcmd.inc"
#include "res/text/bank/rock_peak_ruins.h"


    ScriptEntry RockPeakRuins_OnTransition
    ScriptEntry RockPeakRuins_Statue
    ScriptEntry RockPeakRuins_DotNorthWest
    ScriptEntry RockPeakRuins_DotNorthEast
    ScriptEntry RockPeakRuins_DotWest
    ScriptEntry RockPeakRuins_DotMiddle
    ScriptEntry RockPeakRuins_DotEast
    ScriptEntry RockPeakRuins_DotSouthWest
    ScriptEntry RockPeakRuins_DotSouthEast
    ScriptEntryEnd

// Renegade keeps each map-local dot dispatch and its orphaned continuations
// bytes in this order; the macro emits the repeated target sequence natively.
.macro RockPeakRuins_DotActivation localVar
    SetVar \localVar, 1
    GoToIfGe VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_ACTIVATED_ALL_DOTS, RockPeakRuins_DotEnd
    GoTo RockPeakRuins_ActivateDot
.endm

RockPeakRuins_OnTransition:
    GoToIfLt VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_DID_NOT_CATCH_REGI, RockPeakRuins_ResetState
    End

RockPeakRuins_Statue:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_CAUGHT_REGI, RockPeakRuins_CaughtRegirockStatueStoppedEmanatingPower
    GoToIfEq VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_DID_NOT_CATCH_REGI, RockPeakRuins_DidNotCatchRegirockStatueStoppedEmanatingPower
    GoToIfEq VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_ACTIVATED_STATUE, RockPeakRuins_EncounterRegirock
    GoToIfLt VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_ACTIVATED_ALL_DOTS, RockPeakRuins_FromSomewhereSomethingSpokeOut
    WaitSE SE_CONFIRM_sseq_3
    ScrCmd_29F 1
    SetVar VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_ACTIVATED_STATUE
    Message RockPeakRuins_Text_SomethingChangedInTheAir
    GoTo RockPeakRuins_StatueEnd

    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x01
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x02
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x03
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x04
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x05
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x06
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    End

RockPeakRuins_DotNorthWest:
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x01
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x02
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x03
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x04
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x05
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x06
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    End

RockPeakRuins_DotNorthEast:
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x02
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x03
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x04
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x05
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x06
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    End

RockPeakRuins_DotWest:
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x03
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x04
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x05
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x06
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    End

RockPeakRuins_DotMiddle:
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x04
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x05
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x06
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    End

RockPeakRuins_DotEast:
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x05
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x06
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    End

RockPeakRuins_DotSouthWest:
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x06
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    End

RockPeakRuins_DotSouthEast:
    RockPeakRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    End

RockPeakRuins_ResetState:
    SetVar VAR_ROCK_PEAK_RUINS_STATE, 0
    End

RockPeakRuins_CaughtRegirockStatueStoppedEmanatingPower:
    Message RockPeakRuins_Text_StatueStoppedEmanatingPower
    GoTo RockPeakRuins_StatueEnd

RockPeakRuins_DidNotCatchRegirockStatueStoppedEmanatingPower:
    SetVar VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_DID_NOT_CATCH_REGI
    Message RockPeakRuins_Text_StatueStoppedEmanatingPower
    GoTo RockPeakRuins_StatueEnd

RockPeakRuins_FromSomewhereSomethingSpokeOut:
    Message RockPeakRuins_Text_FromSomewhereSomethingSpokeOut
    GoTo RockPeakRuins_StatueEnd

RockPeakRuins_EncounterRegirock:
    PlayCry SPECIES_REGIROCK
    Message RockPeakRuins_Text_RegirockCry
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_REGIROCK, 60
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RockPeakRuins_BlackOut
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, RockPeakRuins_DidNotCatchRegirockStatueStoppedEmanatingPower
    SetVar VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_CAUGHT_REGI
    ReleaseAll
    End

RockPeakRuins_StatueEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

RockPeakRuins_DotEnd:
    End

RockPeakRuins_ActivateDot:
    LockAll
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    ActivateRegiRuinsDot VAR_ROCK_PEAK_RUINS_STATE, DOT_TYPE_ROCK_PEAK_RUINS, VAR_0x8004, VAR_0x8005
    GoToIfGe VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_ACTIVATED_ALL_DOTS, RockPeakRuins_ActivateStatue
    ReleaseAll
    End

RockPeakRuins_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

RockPeakRuins_ActivateStatue:
    WaitSE SE_CONFIRM_sseq_3
    ScrCmd_29F 1
    SetVar VAR_ROCK_PEAK_RUINS_STATE, RUINS_STATE_ACTIVATED_STATUE
    Message RockPeakRuins_Text_SomethingChangedInTheAir
    WaitButton
    CloseMessage
    ReleaseAll
    End
