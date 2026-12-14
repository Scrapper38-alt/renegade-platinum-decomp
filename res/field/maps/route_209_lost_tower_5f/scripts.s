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
    GoToIfSet 0x0116, Route209LostTower5F_PokemonFindSolaceHere
    Message Route209LostTower5F_Text_TakeThis
    SetVar VAR_0x8004, ITEM_CLEANSE_TAG
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route209LostTower5F_BagIsFull
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x0116
    GoTo Route209LostTower5F_PokemonFindSolaceHere

// The target archive retains this unreferenced copy before the portal entry.
// Both copies share the helper paths below, as the reference branch targets do.
Route209LostTower5F_HoOhPortal_UnreferencedCopy:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message Route209LostTower5F_Text_Imported_010
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route209LostTower5F_HoOhPortalEnd
    FadeOutBGM 0, 10
    Message Route209LostTower5F_Text_Imported_011
    CloseMessage
    WaitTime 30, VAR_0x800C
    CheckItem ITEM_RULE_BOOK, 1, VAR_0x800C
    GoToIfEq VAR_0x800C, FALSE, Route209LostTower5F_HoOhPortalNoItem
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    Message Route209LostTower5F_Text_Imported_015
    CloseMessage
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    PlayCry SPECIES_HO_OH
    Message Route209LostTower5F_Text_Imported_012
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_HO_OH, 70
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209LostTower5F_HoOhPortalBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, Route209LostTower5F_HoOhPortalReleaseEnd
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_HO_OH_PORTAL
    SetFlag FLAG_UNK_0x0A32
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Message Route209LostTower5F_Text_Imported_013
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209LostTower5F_HoOhPortal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message Route209LostTower5F_Text_Imported_010
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route209LostTower5F_HoOhPortalEnd
    FadeOutBGM 0, 10
    Message Route209LostTower5F_Text_Imported_011
    CloseMessage
    WaitTime 30, VAR_0x800C
    CheckItem ITEM_RULE_BOOK, 1, VAR_0x800C
    GoToIfEq VAR_0x800C, FALSE, Route209LostTower5F_HoOhPortalNoItem
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    Message Route209LostTower5F_Text_Imported_015
    CloseMessage
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    PlayCry SPECIES_HO_OH
    Message Route209LostTower5F_Text_Imported_012
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_HO_OH, 70
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209LostTower5F_HoOhPortalBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, Route209LostTower5F_HoOhPortalReleaseEnd
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_HO_OH_PORTAL
    SetFlag FLAG_UNK_0x0A32
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Message Route209LostTower5F_Text_Imported_013
    WaitButton
    CloseMessage
    ReleaseAll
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

Route209LostTower5F_HoOhPortalEnd:
    CloseMessage
    ReleaseAll
    End

Route209LostTower5F_HoOhPortalNoItem:
    FadeOutBGM 100, 10
    Message Route209LostTower5F_Text_Imported_016
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209LostTower5F_HoOhPortalBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

Route209LostTower5F_HoOhPortalReleaseEnd:
    ReleaseAll
    End
