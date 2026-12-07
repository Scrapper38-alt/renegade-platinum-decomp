#include "macros/scrcmd.inc"
#include "res/text/bank/route_209_lost_tower_5f.h"
#include "res/field/maps/locals/route_209_lost_tower_5f.h"


    ScriptEntry Route209LostTower5F_OldWoman1
    ScriptEntry Route209LostTower5F_OldWoman2
    ScriptEntry Route209LostTower5F_HoOhPortal
    ScriptEntryEnd

Route209LostTower5F_OldWoman1:
    NPCMessage Route209LostTower5F_Text_Imported_014
    End

Route209LostTower5F_OldWoman2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfUnset FLAG_USED_DEFOG_IN_ROUTE_209_LOST_TOWER_5F, Route209LostTower5F_ThisFogObscuresEverything2
    GoToIfSet FLAG_RECEIVED_ROUTE_209_LOST_TOWER_5F_CLEANSE_TAG, Route209LostTower5F_PokemonFindSolaceHere
    Message Route209LostTower5F_Text_TakeThis
    SetVar VAR_0x8004, ITEM_CLEANSE_TAG
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route209LostTower5F_BagIsFull
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_ROUTE_209_LOST_TOWER_5F_CLEANSE_TAG
    GoTo Route209LostTower5F_PokemonFindSolaceHere
    End

Route209LostTower5F_PokemonFindSolaceHere:
    Message Route209LostTower5F_Text_PokemonFindSolaceHere
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209LostTower5F_BagIsFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

Route209LostTower5F_ThisFogObscuresEverything2:
    Message Route209LostTower5F_Text_ThisFogObscuresEverything2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209LostTower5F_HoOhPortal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    GoToIfUnset FLAG_GAME_COMPLETED, Route209LostTower5F_HoOhPortalNoResponse
    CheckItem ITEM_RULE_BOOK, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209LostTower5F_HoOhPortalNoResponse
    CheckPartyHasSpecies VAR_RESULT, SPECIES_RAIKOU
    GoToIfEq VAR_RESULT, FALSE, Route209LostTower5F_HoOhPortalNoResponse
    CheckPartyHasSpecies VAR_RESULT, SPECIES_ENTEI
    GoToIfEq VAR_RESULT, FALSE, Route209LostTower5F_HoOhPortalNoResponse
    CheckPartyHasSpecies VAR_RESULT, SPECIES_SUICUNE
    GoToIfEq VAR_RESULT, FALSE, Route209LostTower5F_HoOhPortalNoResponse
    Message Route209LostTower5F_Text_Imported_015
    WaitButton
    Message Route209LostTower5F_Text_Imported_010
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route209LostTower5F_HoOhPortalDeclined
    CheckItem ITEM_RED_CHAIN, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209LostTower5F_HoOhPortalNoResponse
    CloseMessage
    Message Route209LostTower5F_Text_Imported_011
    WaitButton
    RemoveItem ITEM_RED_CHAIN, 1, VAR_RESULT
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlayCry SPECIES_HO_OH
    WaitCry
    Message Route209LostTower5F_Text_Imported_012
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_HO_OH, 70
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209LostTower5F_HoOhPortalBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, Route209LostTower5F_HoOhPortalEnd
    FadeScreenOut
    WaitFadeScreen
    RemoveObject LOCALID_HO_OH_PORTAL
    SetFlag FLAG_UNK_0x0A32
    FadeScreenIn
    WaitFadeScreen
    Message Route209LostTower5F_Text_Imported_013
    WaitButton
    GoTo Route209LostTower5F_HoOhPortalEnd

Route209LostTower5F_HoOhPortalNoResponse:
    Message Route209LostTower5F_Text_Imported_016
    WaitButton
    GoTo Route209LostTower5F_HoOhPortalEnd

Route209LostTower5F_HoOhPortalDeclined:
    Message Route209LostTower5F_Text_Imported_016
    WaitButton
    GoTo Route209LostTower5F_HoOhPortalEnd

Route209LostTower5F_HoOhPortalBlackout:
    BlackOutFromBattle

Route209LostTower5F_HoOhPortalEnd:
    CloseMessage
    ReleaseAll
    End
