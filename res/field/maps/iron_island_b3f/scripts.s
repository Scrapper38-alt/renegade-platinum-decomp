#include "macros/scrcmd.inc"
#include "res/field/maps/locals/iron_island_b3f.h"


    ScriptEntry IronIslandB3F_OnTransition
    ScriptEntry IronIslandB3F_CoordEvent_PlatformLift
    ScriptEntry IronIslandB3F_Dummy3
    ScriptEntry IronIslandB3F_OnLoad
    ScriptEntryEnd

IronIslandB3F_OnLoad:
    CheckPartyHasSpecies VAR_MAP_LOCAL_0x01, SPECIES_RELICANTH
    CheckPartyHasSpecies VAR_MAP_LOCAL_0x02, SPECIES_WAILORD
    CheckFlag FLAG_GALACTIC_LEFT_LAKE_VALOR
    GoToIf 0, IronIslandB3F_RemoveWarpIronRuinsWithRegisteel
    GoToIfEq VAR_MAP_LOCAL_0x01, FALSE, IronIslandB3F_RemoveWarpIronRuinsWithRegisteel
    GoToIfEq VAR_MAP_LOCAL_0x02, FALSE, IronIslandB3F_RemoveWarpIronRuinsWithRegisteel
    GoTo IronIslandB3F_RemoveWarpIronRuinsWithoutRegisteel

IronIslandB3F_OnTransitionHelper:
    InitPersistedMapFeaturesForPlatformLift
    CallIfNe VAR_IRON_RUINS_STATE, RUINS_STATE_CAUGHT_REGI, IronIslandB3F_ResetIronRuinsState
    End

IronIslandB3F_OnTransition:
    InitPersistedMapFeaturesForPlatformLift
    CallIfNe VAR_IRON_RUINS_STATE, RUINS_STATE_CAUGHT_REGI, IronIslandB3F_ResetIronRuinsState
    End

IronIslandB3F_CoordEvent_PlatformLift:
    TriggerPlatformLift
    End

IronIslandB3F_Dummy3:
    End

IronIslandB3F_RemoveWarpIronRuinsWithRegisteel:
    SetWarpEventPos WARP_IRON_RUINS, 17, 1
    End

IronIslandB3F_RemoveWarpIronRuinsWithoutRegisteel:
    SetWarpEventPos WARP_IRON_ISLAND_IRON_RUINS, 17, 1
    End

IronIslandB3F_ResetIronRuinsState:
    SetVar VAR_IRON_RUINS_STATE, 0
    Return
