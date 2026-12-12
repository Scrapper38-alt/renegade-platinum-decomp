#include "macros/scrcmd.inc"
#include "res/text/bank/snowpoint_temple_b5f.h"
#include "res/field/maps/locals/snowpoint_temple_b5f.h"


    ScriptEntry SnowpointTempleB5F_OnLoad
    ScriptEntry SnowpointTempleB5F_Regigigas
    ScriptEntry SnowpointTempleB5F_Maylene
    ScriptEntry SnowpointTempleB5F_Candice
    ScriptEntry SnowpointTempleB5F_CoordEvent
    ScriptEntryEnd

SnowpointTempleB5F_OnLoad:
    GoToIfSet FLAG_MAP_LOCAL_REMOVE_OBJECT, SnowpointTempleB5F_RemoveRegigigas
    End

SnowpointTempleB5F_Regigigas:
    LockAll
    PlaySE SE_CONFIRM_sseq_3
    WaitSE SE_CONFIRM_sseq_3
    GoToIfSet FLAG_AWAKENED_REGIGIGAS, SnowpointTempleB5F_EncounterRegigigas
    CheckHasAllLegendaryTitansInParty VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, SnowpointTempleB5F_GatherThreePokemon
    CheckFlag 0x0964
    GoToIf 0, SnowpointTempleB5F_GatherThreePokemon
    SetFlag FLAG_AWAKENED_REGIGIGAS
    BufferPlayerName 0
    Message SnowpointTempleB5F_Text_KingShallAppear
    CloseMessage
    ReleaseObject LOCALID_REGIGIGAS
    ShakeObject LOCALID_REGIGIGAS, 8, 90, 3, 0
    LockObject LOCALID_REGIGIGAS
    GoTo SnowpointTempleB5F_EncounterRegigigas
    End

SnowpointTempleB5F_Maylene:
    End

SnowpointTempleB5F_Candice:
    End

SnowpointTempleB5F_CoordEvent:
    LockAll
    ApplyMovement LOCALID_MAYLENE, SnowpointTempleB5F_Movement_LeadersReact
    ApplyMovement LOCALID_CANDICE, SnowpointTempleB5F_Movement_LeadersReact
    WaitMovement
    BufferPlayerName 0
    Message SnowpointTempleB5F_Text_Imported_006
    CloseMessage
    Message SnowpointTempleB5F_Text_Imported_007
    CloseMessage
    ApplyMovement LOCALID_MAYLENE, SnowpointTempleB5F_Movement_LeadersTurn
    ApplyMovement LOCALID_CANDICE, SnowpointTempleB5F_Movement_LeadersTurn
    WaitMovement
    WaitTime 15, VAR_0x800C
    ReleaseObject LOCALID_REGIGIGAS
    ShakeObject LOCALID_REGIGIGAS, 8, 90, 3, 0
    LockObject LOCALID_REGIGIGAS
    PlayCry SPECIES_REGIGIGAS
    Message SnowpointTempleB5F_Text_RegigigasCry
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_PLAYER, SnowpointTempleB5F_Movement_PlayerStepForward
    WaitMovement
    FadeScreenOut
    WaitFadeScreen
    PlayCry SPECIES_REGIGIGAS
    WaitCry
    WaitTime 30, VAR_0x800C
    PlayCry SPECIES_REGIGIGAS
    WaitCry
    WaitTime 30, VAR_0x800C
    FadeScreenIn
    WaitFadeScreen
    Message SnowpointTempleB5F_Text_Imported_009
    CloseMessage
    ApplyMovement LOCALID_CANDICE, SnowpointTempleB5F_Movement_West
    ApplyMovement LOCALID_MAYLENE, SnowpointTempleB5F_Movement_East
    ApplyMovement LOCALID_PLAYER, SnowpointTempleB5F_Movement_East
    WaitMovement
    Message SnowpointTempleB5F_Text_Imported_013
    CloseMessage
    SetVar VAR_0x8004, ITEM_HM08
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message SnowpointTempleB5F_Text_Imported_014
    CloseMessage
    ApplyMovement LOCALID_PLAYER, SnowpointTempleB5F_Movement_West
    WaitMovement
    BufferPlayerName 0
    Message SnowpointTempleB5F_Text_Imported_011
    CloseMessage
    SetVar 0x4054, 1
    FadeScreenOut
    WaitFadeScreen
    RemoveObject LOCALID_MAYLENE
    RemoveObject LOCALID_CANDICE
    SetFlag FLAG_UNK_0x0A0F
    SetVar 0x4064, 7
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End

SnowpointTempleB5F_RemoveRegigigas:
    SetFlag FLAG_HIDE_SNOWPOINT_TEMPLE_B5F_REGIGIGAS
    RemoveObject LOCALID_REGIGIGAS
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    End

SnowpointTempleB5F_EncounterRegigigas:
    Message SnowpointTempleB5F_Text_RegigigasCry
    CloseMessage
    PlayCry SPECIES_REGIGIGAS
    WaitCry
    SetFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    StartLegendaryBattle SPECIES_REGIGIGAS, 70
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, FALSE, SnowpointTempleB5F_BlackOut
    CheckDidNotCapture VAR_0x800C
    GoToIfEq VAR_0x800C, TRUE, SnowpointTempleB5F_RegigigasDisappeared
    SetFlag FLAG_CAUGHT_REGIGIGAS
    ReleaseAll
    End

SnowpointTempleB5F_GatherThreePokemon:
    BufferPlayerName 0
    Message SnowpointTempleB5F_Text_GatherThreePokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointTempleB5F_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

SnowpointTempleB5F_RegigigasDisappeared:
    Message SnowpointTempleB5F_Text_RegigigasDisappeared
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
SnowpointTempleB5F_Movement_LeadersReact:
    FaceSouth
    EmoteExclamationMark 1
    EndMovement

    .balign 4, 0
SnowpointTempleB5F_Movement_LeadersTurn:
    WalkOnSpotNormalNorth
    EndMovement

    .balign 4, 0
SnowpointTempleB5F_Movement_PlayerStepForward:
    WalkNormalNorth 2
    EndMovement

    .balign 4, 0
SnowpointTempleB5F_Movement_West:
    WalkOnSpotNormalWest
    EndMovement

    .balign 4, 0
SnowpointTempleB5F_Movement_East:
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
