#include "macros/scrcmd.inc"
#include "res/text/bank/route_214.h"
#include "res/field/maps/locals/route_214.h"


    ScriptEntry Route214_ArrowSignpostVeilstoneCity
    ScriptEntry Route214_ArrowSignpostLakeValor
    ScriptEntry Route214_OnTransition
    ScriptEntry Route214_OnLoad
    ScriptEntry RenegadeHoneyTree_route_214
    ScriptEntry Route214_BlackBelt
    ScriptEntry Route214_Artist
    ScriptEntry Route214_Psyduck
    ScriptEntryEnd

Route214_OnLoad:
    End

Route214_OnTransition:
    End

Route214_ArrowSignpostVeilstoneCity:
    ShowArrowSign Route214_Text_SignVeilstoneCity
    End

Route214_ArrowSignpostLakeValor:
    ShowArrowSign Route214_Text_SignLakeValor
    End

RenegadeHoneyTree_route_214:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_214_NoHoney
    Message Route214_Text_Imported_002
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_214_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route214_Text_Imported_003
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call Route214_HoneyTree_SelectSpecies
RenegadeHoneyTree_route_214_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 30
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_214_Blackout
    ReleaseAll
    End

Route214_BlackBelt:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_RENEGADE_0951_GRUNT, Route214_BlackBelt_FocusBandAlreadyReceived
    Message Route214_Text_Imported_005
    SetVar VAR_0x8004, ITEM_CHOICE_BAND
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_RENEGADE_0951_GRUNT
    ReleaseAll
    End

Route214_Artist:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message Route214_Text_Imported_007
    CloseMessage
    FacePlayer
    Message Route214_Text_Imported_008
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_ARTIST_PLACEHOLDER, Route214_ArtistMovement
    WaitMovement
    ReleaseAll
    End

Route214_Psyduck:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayCry SPECIES_PSYDUCK
    Message Route214_Text_Imported_009
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_214_NoHoney:
    Message Route214_Text_Imported_004
    WaitButton
RenegadeHoneyTree_route_214_Cancel:
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_214_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End

Route214_HoneyTree_SelectSpecies:
    GetRandom VAR_0x800C, 10
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_0x800C, 0, Route214_HoneyTree_SelectSpeciesReturn
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_0x800C, 1, Route214_HoneyTree_SelectSpeciesReturn
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_0x800C, 2, Route214_HoneyTree_SelectSpeciesReturn
    SetVar VAR_0x8004, SPECIES_VIGOROTH
    GoToIfEq VAR_0x800C, 3, Route214_HoneyTree_SelectSpeciesReturn
    SetVar VAR_0x8004, SPECIES_VIGOROTH
    GoToIfEq VAR_0x800C, 4, Route214_HoneyTree_SelectSpeciesReturn
    SetVar VAR_0x8004, SPECIES_BUTTERFREE
    GoToIfEq VAR_0x800C, 5, Route214_HoneyTree_SelectSpeciesReturn
    SetVar VAR_0x8004, SPECIES_BUTTERFREE
    GoToIfEq VAR_0x800C, 6, Route214_HoneyTree_SelectSpeciesReturn
    SetVar VAR_0x8004, SPECIES_BEEDRILL
    GoToIfEq VAR_0x800C, 7, Route214_HoneyTree_SelectSpeciesReturn
    SetVar VAR_0x8004, SPECIES_BEEDRILL
    GoToIfEq VAR_0x800C, 8, Route214_HoneyTree_SelectSpeciesReturn
    SetVar VAR_0x8004, SPECIES_MUNCHLAX
Route214_HoneyTree_SelectSpeciesReturn:
    Return

Route214_BlackBelt_FocusBandAlreadyReceived:
    Message Route214_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route214_ArtistMovement:
    EndMovement
