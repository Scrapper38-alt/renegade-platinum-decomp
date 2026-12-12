#include "macros/scrcmd.inc"
#include "res/text/bank/cycle_shop.h"

#define LOCALID_POKEFAN_M 0

    ScriptEntry CycleShop_PokefanM
    ScriptEntry CycleShop_Clefairy
    ScriptEntry CycleShop_Youngster
    ScriptEntry CycleShop_Manual
    ScriptEntry CycleShop_Catalog
    ScriptEntryEnd

CycleShop_PokefanM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_BICYCLE, CycleShop_IllReadOperatingManual
    Message CycleShop_Text_ThanksForRescuingMe
    CloseMessage
    ApplyMovement LOCALID_POKEFAN_M, CycleShop_Movement_PokefanExclamationMark
    WaitMovement
    Message CycleShop_Text_Imported_007
    SetVar VAR_0x8004, ITEM_DAWN_STONE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_BICYCLE
    SetVar VAR_ETERNA_CITY_BLOCK_EXITS_STATE, 1
    SetBlackOutWarpId 9
    GoTo CycleShop_IllReadOperatingManual

CycleShop_Clefairy:
    PokemonCryAndMessage SPECIES_CLEFAIRY, CycleShop_Text_ClefairyPipPiih
    End

CycleShop_Youngster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_TEAM_GALACTIC_LEFT_ETERNA_BUILDING, CycleShop_WhatWasTeamGalacticTrying
    Message CycleShop_Text_ManagersGoneOff
    WaitButton
    CloseMessage
    ReleaseAll
    End

CycleShop_Manual:
    EventMessage CycleShop_Text_ManualOnLatestBicycle
    End

CycleShop_Catalog:
    EventMessage CycleShop_Text_CatalogFromHoenn
    End

CycleShop_IllReadOperatingManual:
    Message CycleShop_Text_IllReadOperatingManual
    WaitButton
    CloseMessage
    ReleaseAll
    End

CycleShop_WhatWasTeamGalacticTrying:
    Message CycleShop_Text_WhatWasTeamGalacticTrying
    WaitButton
    CloseMessage
    ReleaseAll
    End

CycleShop_Movement_PokefanExclamationMark:
    EmoteExclamationMark
    // The target terminates this movement with the opcode halfword alone.
    .short MOVEMENT_ACTION_END
