#include "macros/scrcmd.inc"
#include "res/text/bank/iron_ruins.h"


    ScriptEntry IronRuins_OnTransition
    ScriptEntry IronRuins_Statue
    ScriptEntry IronRuins_DotNorthWest
    ScriptEntry IronRuins_DotNorthEast
    ScriptEntry IronRuins_DotWest
    ScriptEntry IronRuins_DotMiddle
    ScriptEntry IronRuins_DotEast
    ScriptEntry IronRuins_DotSouthWest
    ScriptEntry IronRuins_DotSouthEast
    ScriptEntryEnd

// Renegade keeps each map-local dot dispatch and its orphaned continuations
// bytes in this order; the macro emits the repeated target sequence natively.
.macro IronRuins_DotActivation localVar
    SetVar \localVar, 1
    GoToIfGe VAR_IRON_RUINS_STATE, RUINS_STATE_ACTIVATED_ALL_DOTS, IronRuins_DotEnd
    GoTo IronRuins_ActivateDot
.endm

IronRuins_OnTransition:
    GoToIfLt VAR_IRON_RUINS_STATE, RUINS_STATE_DID_NOT_CATCH_REGI, IronRuins_ResetState
    End

IronRuins_Statue:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq VAR_IRON_RUINS_STATE, RUINS_STATE_CAUGHT_REGI, IronRuins_CaughtRegisteelStatueStoppedEmanatingPower
    GoToIfEq VAR_IRON_RUINS_STATE, RUINS_STATE_DID_NOT_CATCH_REGI, IronRuins_DidNotCatchRegisteelStatueStoppedEmanatingPower
    GoToIfEq VAR_IRON_RUINS_STATE, RUINS_STATE_ACTIVATED_STATUE, IronRuins_EncounterRegisteel
    GoToIfLt VAR_IRON_RUINS_STATE, RUINS_STATE_ACTIVATED_ALL_DOTS, IronRuins_ItsAStatueOfAPokemon
    WaitSE SE_CONFIRM_sseq_3
    ScrCmd_29F 1
    SetVar VAR_IRON_RUINS_STATE, RUINS_STATE_ACTIVATED_STATUE
    Message IronRuins_Text_SomethingChangedInTheAir
    GoTo IronRuins_StatueEnd

    IronRuins_DotActivation VAR_MAP_LOCAL_0x01
    IronRuins_DotActivation VAR_MAP_LOCAL_0x02
    IronRuins_DotActivation VAR_MAP_LOCAL_0x03
    IronRuins_DotActivation VAR_MAP_LOCAL_0x04
    IronRuins_DotActivation VAR_MAP_LOCAL_0x05
    IronRuins_DotActivation VAR_MAP_LOCAL_0x06
    IronRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_IRON_RUINS_STATE, 0
    End

IronRuins_DotNorthWest:
    IronRuins_DotActivation VAR_MAP_LOCAL_0x01
    IronRuins_DotActivation VAR_MAP_LOCAL_0x02
    IronRuins_DotActivation VAR_MAP_LOCAL_0x03
    IronRuins_DotActivation VAR_MAP_LOCAL_0x04
    IronRuins_DotActivation VAR_MAP_LOCAL_0x05
    IronRuins_DotActivation VAR_MAP_LOCAL_0x06
    IronRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_IRON_RUINS_STATE, 0
    End

IronRuins_DotNorthEast:
    IronRuins_DotActivation VAR_MAP_LOCAL_0x02
    IronRuins_DotActivation VAR_MAP_LOCAL_0x03
    IronRuins_DotActivation VAR_MAP_LOCAL_0x04
    IronRuins_DotActivation VAR_MAP_LOCAL_0x05
    IronRuins_DotActivation VAR_MAP_LOCAL_0x06
    IronRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_IRON_RUINS_STATE, 0
    End

IronRuins_DotWest:
    IronRuins_DotActivation VAR_MAP_LOCAL_0x03
    IronRuins_DotActivation VAR_MAP_LOCAL_0x04
    IronRuins_DotActivation VAR_MAP_LOCAL_0x05
    IronRuins_DotActivation VAR_MAP_LOCAL_0x06
    IronRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_IRON_RUINS_STATE, 0
    End

IronRuins_DotMiddle:
    IronRuins_DotActivation VAR_MAP_LOCAL_0x04
    IronRuins_DotActivation VAR_MAP_LOCAL_0x05
    IronRuins_DotActivation VAR_MAP_LOCAL_0x06
    IronRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_IRON_RUINS_STATE, 0
    End

IronRuins_DotEast:
    IronRuins_DotActivation VAR_MAP_LOCAL_0x05
    IronRuins_DotActivation VAR_MAP_LOCAL_0x06
    IronRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_IRON_RUINS_STATE, 0
    End

IronRuins_DotSouthWest:
    IronRuins_DotActivation VAR_MAP_LOCAL_0x06
    IronRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_IRON_RUINS_STATE, 0
    End

IronRuins_DotSouthEast:
    IronRuins_DotActivation VAR_MAP_LOCAL_0x07
    SetVar VAR_IRON_RUINS_STATE, 0
    End

IronRuins_ResetState:
    SetVar VAR_IRON_RUINS_STATE, 0
    End

IronRuins_CaughtRegisteelStatueStoppedEmanatingPower:
    Message IronRuins_Text_StatueStoppedEmanatingPower
    GoTo IronRuins_StatueEnd

IronRuins_DidNotCatchRegisteelStatueStoppedEmanatingPower:
    SetVar VAR_IRON_RUINS_STATE, RUINS_STATE_DID_NOT_CATCH_REGI
    Message IronRuins_Text_StatueStoppedEmanatingPower
    GoTo IronRuins_StatueEnd

IronRuins_ItsAStatueOfAPokemon:
    Message IronRuins_Text_ItsAStatueOfAPokemon
    GoTo IronRuins_StatueEnd

IronRuins_EncounterRegisteel:
    PlayCry SPECIES_REGISTEEL
    Message IronRuins_Text_RegisteelCry
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_REGISTEEL, 60
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, IronRuins_BlackOut
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, IronRuins_DidNotCatchRegisteelStatueStoppedEmanatingPower
    SetVar VAR_IRON_RUINS_STATE, RUINS_STATE_CAUGHT_REGI
    ReleaseAll
    End

IronRuins_StatueEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

IronRuins_DotEnd:
    End

IronRuins_ActivateDot:
    LockAll
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    ActivateRegiRuinsDot VAR_IRON_RUINS_STATE, DOT_TYPE_IRON_RUINS, VAR_0x8004, VAR_0x8005
    GoToIfGe VAR_IRON_RUINS_STATE, RUINS_STATE_ACTIVATED_ALL_DOTS, IronRuins_ActivateStatue
    ReleaseAll
    End

IronRuins_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

IronRuins_ActivateStatue:
    WaitSE SE_CONFIRM_sseq_3
    ScrCmd_29F 1
    SetVar VAR_IRON_RUINS_STATE, RUINS_STATE_ACTIVATED_STATUE
    Message IronRuins_Text_SomethingChangedInTheAir
    WaitButton
    CloseMessage
    ReleaseAll
    End
