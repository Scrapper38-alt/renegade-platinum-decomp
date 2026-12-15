#include "macros/scrcmd.inc"
#include "res/text/bank/iceberg_ruins.h"


    ScriptEntry IcebergRuins_OnTransition
    ScriptEntry IcebergRuins_Statue
    ScriptEntry IcebergRuins_DotNorth
    ScriptEntry IcebergRuins_DotFarWest
    ScriptEntry IcebergRuins_DotMiddleWest
    ScriptEntry IcebergRuins_DotMiddle
    ScriptEntry IcebergRuins_DotMiddleEast
    ScriptEntry IcebergRuins_DotFarEast
    ScriptEntry IcebergRuins_DotSouth
    ScriptEntryEnd

// Renegade keeps each map-local dot dispatch and its orphaned continuations
// bytes in this order; the macro emits the repeated target sequence natively.
.macro IcebergRuins_DotActivation localVar
    SetVar \localVar, 1
    GoToIfGe VAR_ICEBERG_RUINS_STATE, RUINS_STATE_ACTIVATED_ALL_DOTS, IcebergRuins_DotEnd
    GoTo IcebergRuins_ActivateDot
.endm

IcebergRuins_OnTransition:
    GoToIfLt VAR_ICEBERG_RUINS_STATE, RUINS_STATE_DID_NOT_CATCH_REGI, IcebergRuins_ResetState
    End

IcebergRuins_Statue:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq VAR_ICEBERG_RUINS_STATE, RUINS_STATE_CAUGHT_REGI, IcebergRuins_CaughtRegiceStatueStoppedEmanatingPower
    GoToIfEq VAR_ICEBERG_RUINS_STATE, RUINS_STATE_DID_NOT_CATCH_REGI, IcebergRuins_DidNotCatchRegiceStatueStoppedEmanatingPower
    GoToIfEq VAR_ICEBERG_RUINS_STATE, RUINS_STATE_ACTIVATED_STATUE, IcebergRuins_EncounterRegice
    GoToIfLt VAR_ICEBERG_RUINS_STATE, RUINS_STATE_ACTIVATED_ALL_DOTS, IcebergRuins_ItsAStatueOfAPokemon
    WaitSE SE_CONFIRM_sseq_3
    ScrCmd_29F 1
    SetVar VAR_ICEBERG_RUINS_STATE, RUINS_STATE_ACTIVATED_STATUE
    Message IcebergRuins_Text_SomethingChangedInTheAir
    GoTo IcebergRuins_StatueEnd

    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x01
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x02
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x03
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x04
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x05
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x06
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ICEBERG_RUINS_STATE, 0
    End

IcebergRuins_DotNorth:
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x01
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x02
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x03
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x04
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x05
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x06
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ICEBERG_RUINS_STATE, 0
    End

IcebergRuins_DotFarWest:
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x02
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x03
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x04
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x05
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x06
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ICEBERG_RUINS_STATE, 0
    End

IcebergRuins_DotMiddleWest:
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x03
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x04
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x05
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x06
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ICEBERG_RUINS_STATE, 0
    End

IcebergRuins_DotMiddle:
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x04
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x05
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x06
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ICEBERG_RUINS_STATE, 0
    End

IcebergRuins_DotMiddleEast:
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x05
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x06
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ICEBERG_RUINS_STATE, 0
    End

IcebergRuins_DotFarEast:
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x06
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ICEBERG_RUINS_STATE, 0
    End

IcebergRuins_DotSouth:
    IcebergRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_ICEBERG_RUINS_STATE, 0
    End

IcebergRuins_ResetState:
    SetVar VAR_ICEBERG_RUINS_STATE, 0
    End

IcebergRuins_CaughtRegiceStatueStoppedEmanatingPower:
    Message IcebergRuins_Text_StatueStoppedEmanatingPower
    GoTo IcebergRuins_StatueEnd

IcebergRuins_DidNotCatchRegiceStatueStoppedEmanatingPower:
    SetVar VAR_ICEBERG_RUINS_STATE, RUINS_STATE_DID_NOT_CATCH_REGI
    Message IcebergRuins_Text_StatueStoppedEmanatingPower
    GoTo IcebergRuins_StatueEnd

IcebergRuins_ItsAStatueOfAPokemon:
    Message IcebergRuins_Text_ItsAStatueOfAPokemon
    GoTo IcebergRuins_StatueEnd

IcebergRuins_EncounterRegice:
    PlayCry SPECIES_REGICE
    Message IcebergRuins_Text_RegiceCry
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_REGICE, 60
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, IcebergRuins_BlackOut
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, IcebergRuins_DidNotCatchRegiceStatueStoppedEmanatingPower
    SetVar VAR_ICEBERG_RUINS_STATE, RUINS_STATE_CAUGHT_REGI
    ReleaseAll
    End

IcebergRuins_StatueEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

IcebergRuins_DotEnd:
    End

IcebergRuins_ActivateDot:
    LockAll
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    ActivateRegiRuinsDot VAR_ICEBERG_RUINS_STATE, DOT_TYPE_ICEBERG_RUINS, VAR_0x8004, VAR_0x8005
    GoToIfGe VAR_ICEBERG_RUINS_STATE, RUINS_STATE_ACTIVATED_ALL_DOTS, IcebergRuins_ActivateStatue
    ReleaseAll
    End

IcebergRuins_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

IcebergRuins_ActivateStatue:
    WaitSE SE_CONFIRM_sseq_3
    ScrCmd_29F 1
    SetVar VAR_ICEBERG_RUINS_STATE, RUINS_STATE_ACTIVATED_STATUE
    Message IcebergRuins_Text_SomethingChangedInTheAir
    WaitButton
    CloseMessage
    ReleaseAll
    End
