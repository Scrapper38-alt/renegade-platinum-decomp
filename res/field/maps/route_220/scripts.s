#include "macros/scrcmd.inc"
#include "generated/text_banks.h"
#include "res/text/bank/route_209_lost_tower_5f.h"
#include "res/field/maps/locals/route_220.h"

    ScriptEntry Route220_OnTransition
    ScriptEntry Route220_Reserved02
    ScriptEntry Route220_Reserved03
    ScriptEntry Route220_Reserved04
    ScriptEntry Route220_Reserved05
    ScriptEntry Route220_Reserved06
    ScriptEntry Route220_LugiaPortal
    ScriptEntryEnd

Route220_OnTransition:
    GoToIfUnset FLAG_GAME_COMPLETED, Route220_HideLugiaPortal
    GoToIfSet FLAG_UNK_0x0A40, Route220_HideLugiaPortal
    ClearFlag FLAG_UNK_0x0A33
    End

Route220_HideLugiaPortal:
    SetFlag FLAG_UNK_0x0A33
    End

Route220_Reserved02:
    End

Route220_Reserved03:
    End

Route220_Reserved04:
    End

Route220_Reserved05:
    End

Route220_Reserved06:
    End

Route220_LugiaPortal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    GoToIfUnset FLAG_GAME_COMPLETED, Route220_LugiaPortalNoResponse
    CheckItem ITEM_POINT_CARD, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route220_LugiaPortalNoResponse
    CheckPartyHasSpecies VAR_RESULT, SPECIES_ARTICUNO
    GoToIfEq VAR_RESULT, FALSE, Route220_LugiaPortalNoResponse
    CheckPartyHasSpecies VAR_RESULT, SPECIES_ZAPDOS
    GoToIfEq VAR_RESULT, FALSE, Route220_LugiaPortalNoResponse
    CheckPartyHasSpecies VAR_RESULT, SPECIES_MOLTRES
    GoToIfEq VAR_RESULT, FALSE, Route220_LugiaPortalNoResponse
    CloseMessage
    PlayCry SPECIES_LUGIA
    WaitCry
    StartLegendaryBattle SPECIES_LUGIA, 70
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route220_LugiaPortalBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, Route220_LugiaPortalEnd
    RemoveObject LOCALID_LUGIA_PORTAL
    SetFlag FLAG_UNK_0x0A33
    SetFlag FLAG_UNK_0x0A40
    GoTo Route220_LugiaPortalEnd

Route220_LugiaPortalNoResponse:
    MessageFromBank TEXT_BANK_ROUTE_209_LOST_TOWER_5F, Route209LostTower5F_Text_Imported_016
    WaitButton
    GoTo Route220_LugiaPortalEnd

Route220_LugiaPortalBlackout:
    BlackOutFromBattle

Route220_LugiaPortalEnd:
    CloseMessage
    ReleaseAll
    End
