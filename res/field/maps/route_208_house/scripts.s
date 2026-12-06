#include "macros/scrcmd.inc"
#include "constants/items.h"
#include "res/text/bank/menu_entries.h"
#include "res/text/bank/route_208_house.h"


    ScriptEntry Route208House_OnTransition
    ScriptEntry Route208House_OldMan
    ScriptEntry Route208House_Twin
    ScriptEntry Route208House_PokemonBreederF
    ScriptEntry Route208House_Book
    ScriptEntry Route208House_RareBerrySeller
    ScriptEntryEnd

Route208House_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_BERRY_MASTERS_HOUSE
    End

Route208House_OldMan:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DAILY_RECEIVED_ROUTE_208_HOUSE_RANDOM_BERRY, Route208House_FeedBerriesToPokemon
    Message Route208House_Text_YouDeserveABerry
    GetRandom VAR_0x8004, 26
    AddVar VAR_0x8004, ITEM_CHERI_BERRY /* Random berry from Cheri to Tamato */
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route208House_BagIsFull
    SetFlag FLAG_DAILY_RECEIVED_ROUTE_208_HOUSE_RANDOM_BERRY
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    ReleaseAll
    End

Route208House_FeedBerriesToPokemon:
    Message Route208House_Text_FeedBerriesToPokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_BagIsFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

Route208House_Twin:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, Route208House_ExplainBerrySearcher
    CheckPoketchAppRegistered POKETCH_APPID_BERRYSEARCHER, VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, Route208House_CertainBerriesNeedLotsOfWater
    Message Route208House_Text_DoYouForgetWherePlanted
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, Route208House_GiveBerrySearcherApp
    GoToIfEq VAR_RESULT, MENU_NO, Route208House_OKWithoutThis
    End

Route208House_GiveBerrySearcherApp:
    Message Route208House_Text_HaveThisPoketchApp
    SetVar VAR_MAP_LOCAL_0x00, 1
    SetVar VAR_0x8004, POKETCH_APPID_BERRYSEARCHER
    CallCommonScript CommonScript_ObtainPoketchApp
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_OKWithoutThis:
    Message Route208House_Text_OKWithoutThis
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_ExplainBerrySearcher:
    BufferPoketchAppName 0, POKETCH_APPID_BERRYSEARCHER
    Message Route208House_Text_BerrySearcherShowsRipeLocations
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_CertainBerriesNeedLotsOfWater:
    Message Route208House_Text_CertainBerriesNeedLotsOfWater
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_PokemonBreederF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route208House_Text_WouldYouLikeSomeMulch
    ShowMoney 20, 2
    InitGlobalTextMenu 1, 1, 0, VAR_RESULT
    AddMenuEntryImm MenuEntries_Text_MulchShop_GrowthMulch, 0
    AddMenuEntryImm MenuEntries_Text_MulchShop_DampMulch, 1
    AddMenuEntryImm MenuEntries_Text_MulchShop_StableMulch, 2
    AddMenuEntryImm MenuEntries_Text_MulchShop_GooeyMulch, 3
    AddMenuEntryImm MenuEntries_Text_MulchShop_Exit, 4
    ShowMenu
    SetVar VAR_0x8000, VAR_RESULT
    SetVar VAR_0x8008, VAR_0x8000
    GoToIfEq VAR_0x8008, 0, Route208House_TryBuyGrowthMulch
    GoToIfEq VAR_0x8008, 1, Route208House_TryBuyDampMulch
    GoToIfEq VAR_0x8008, 2, Route208House_TryBuyStableMulch
    GoToIfEq VAR_0x8008, 3, Route208House_TryBuyGooeyMulch
    Message Route208House_Text_PleaseComeAgain
    GoTo Route208House_PokemonBreederFEnd

Route208House_TryBuyMulch:
    CallIfEq VAR_0x8000, 0, Route208House_CheckMoneyGrowthMulch
    CallIfEq VAR_0x8000, 1, Route208House_CheckMoneyDampMulch
    CallIfEq VAR_0x8000, 2, Route208House_CheckMoneyStableMulch
    CallIfEq VAR_0x8000, 3, Route208House_CheckMoneyGooeyMulch
    GoToIfEq VAR_RESULT, 0, Route208House_YouDontHaveEnoughMoney
    GoToIfCannotFitItem VAR_0x8001, 1, VAR_RESULT, Route208House_YourBagAppearsToBeFull
    CallIfEq VAR_0x8000, 0, Route208House_SpendMoneyGrowthMulch
    CallIfEq VAR_0x8000, 1, Route208House_SpendMoneyDampMulch
    CallIfEq VAR_0x8000, 2, Route208House_SpendMoneyStableMulch
    CallIfEq VAR_0x8000, 3, Route208House_SpendMoneyGooeyMulch
    UpdateMoneyDisplay
    PlaySE SEQ_SE_DP_REGI_sseq
    AddItem VAR_0x8001, 1, VAR_RESULT
    BufferItemName 0, VAR_0x8001
    Message Route208House_Text_YouBoughtSomeMulch
    Message Route208House_Text_MulchWillPromoteBerryGrowth
    GoTo Route208House_PokemonBreederFEnd

Route208House_PokemonBreederFEnd:
    WaitButton
    CloseMessage
    HideMoney
    ReleaseAll
    End

Route208House_YourBagAppearsToBeFull:
    Message Route208House_Text_YourBagAppearsToBeFull
    GoTo Route208House_PokemonBreederFEnd

Route208House_YouDontHaveEnoughMoney:
    Message Route208House_Text_YouDontHaveEnoughMoney
    GoTo Route208House_PokemonBreederFEnd

Route208House_TryBuyGrowthMulch:
    SetVar VAR_0x8001, ITEM_GROWTH_MULCH
    GoTo Route208House_TryBuyMulch

Route208House_TryBuyDampMulch:
    SetVar VAR_0x8001, ITEM_DAMP_MULCH
    GoTo Route208House_TryBuyMulch

Route208House_TryBuyStableMulch:
    SetVar VAR_0x8001, ITEM_STABLE_MULCH
    GoTo Route208House_TryBuyMulch

Route208House_TryBuyGooeyMulch:
    SetVar VAR_0x8001, ITEM_GOOEY_MULCH
    GoTo Route208House_TryBuyMulch

Route208House_CheckMoneyGrowthMulch:
    CheckMoney VAR_RESULT, 200
    Return

Route208House_CheckMoneyDampMulch:
    CheckMoney VAR_RESULT, 200
    Return

Route208House_CheckMoneyStableMulch:
    CheckMoney VAR_RESULT, 200
    Return

Route208House_CheckMoneyGooeyMulch:
    CheckMoney VAR_RESULT, 200
    Return

Route208House_SpendMoneyGrowthMulch:
    AddToGameRecord RECORD_MONEY_SPENT, 200
    RemoveMoney 200
    Return

Route208House_SpendMoneyDampMulch:
    AddToGameRecord RECORD_MONEY_SPENT, 200
    RemoveMoney 200
    Return

Route208House_SpendMoneyStableMulch:
    AddToGameRecord RECORD_MONEY_SPENT, 200
    RemoveMoney 200
    Return

Route208House_SpendMoneyGooeyMulch:
    AddToGameRecord RECORD_MONEY_SPENT, 200
    RemoveMoney 200
    Return

Route208House_Book:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route208House_Text_BookMuchAdoAboutMulch
    GoTo Route208House_ReadAboutWhatMulch
    End

Route208House_ReadAboutWhatMulch:
    Message Route208House_Text_ReadAboutWhatMulch
    InitLocalTextMenu 30, 7, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm Route208House_Text_GrowthMulch, 0
    AddMenuEntryImm Route208House_Text_DampMulch, 1
    AddMenuEntryImm Route208House_Text_StableMulch, 2
    AddMenuEntryImm Route208House_Text_GooeyMulch, 3
    AddMenuEntryImm Route208House_Text_Exit, 4
    ShowMenu
    SetVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 0, Route208House_ExplainGrowthMulch
    GoToIfEq VAR_0x8008, 1, Route208House_ExplainDampMulch
    GoToIfEq VAR_0x8008, 2, Route208House_ExplainStableMulch
    GoToIfEq VAR_0x8008, 3, Route208House_ExplainGooeyMulch
    GoToIfEq VAR_0x8008, 4, Route208House_BookEnd
    GoTo Route208House_BookEnd
    End

Route208House_ExplainGrowthMulch:
    Message Route208House_Text_ExplainGrowthMulch
    GoTo Route208House_ReadAboutWhatMulch
    End

Route208House_ExplainDampMulch:
    Message Route208House_Text_ExplainDampMulch
    GoTo Route208House_ReadAboutWhatMulch
    End

Route208House_ExplainStableMulch:
    Message Route208House_Text_ExplainStableMulch
    GoTo Route208House_ReadAboutWhatMulch
    End

Route208House_ExplainGooeyMulch:
    Message Route208House_Text_ExplainGooeyMulch
    GoTo Route208House_ReadAboutWhatMulch
    End

Route208House_BookEnd:
    CloseMessage
    ReleaseAll
    End

Route208House_RareBerrySeller:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    ShowMoney 20, 2
    Message Route208House_Text_RareBerryPrompt
    GoTo Route208House_RareBerryPage1

Route208House_RareBerryPage1:
    InitLocalTextMenu 31, 7, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm Route208House_Text_LiechiBerry, 0
    AddMenuEntryImm Route208House_Text_GanlonBerry, 1
    AddMenuEntryImm Route208House_Text_SalacBerry, 2
    AddMenuEntryImm Route208House_Text_PetayaBerry, 3
    AddMenuEntryImm Route208House_Text_ApicotBerry, 4
    AddMenuEntryImm Route208House_Text_LansatBerry, 5
    AddMenuEntryImm Route208House_Text_MoreBerries, 6
    AddMenuEntryImm MenuEntries_Text_Exit, 7
    ShowMenu
    SetVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 0, Route208House_BuyLiechiBerry
    GoToIfEq VAR_0x8008, 1, Route208House_BuyGanlonBerry
    GoToIfEq VAR_0x8008, 2, Route208House_BuySalacBerry
    GoToIfEq VAR_0x8008, 3, Route208House_BuyPetayaBerry
    GoToIfEq VAR_0x8008, 4, Route208House_BuyApicotBerry
    GoToIfEq VAR_0x8008, 5, Route208House_BuyLansatBerry
    GoToIfEq VAR_0x8008, 6, Route208House_RareBerryPage2
    GoTo Route208House_RareBerryClose

Route208House_RareBerryPage2:
    InitLocalTextMenu 31, 7, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm Route208House_Text_StarfBerry, 0
    AddMenuEntryImm Route208House_Text_EnigmaBerry, 1
    AddMenuEntryImm Route208House_Text_MicleBerry, 2
    AddMenuEntryImm Route208House_Text_CustapBerry, 3
    AddMenuEntryImm Route208House_Text_JabocaBerry, 4
    AddMenuEntryImm Route208House_Text_RowapBerry, 5
    AddMenuEntryImm Route208House_Text_MoreBerries, 6
    AddMenuEntryImm MenuEntries_Text_Exit, 7
    ShowMenu
    SetVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 0, Route208House_BuyStarfBerry
    GoToIfEq VAR_0x8008, 1, Route208House_BuyEnigmaBerry
    GoToIfEq VAR_0x8008, 2, Route208House_BuyMicleBerry
    GoToIfEq VAR_0x8008, 3, Route208House_BuyCustapBerry
    GoToIfEq VAR_0x8008, 4, Route208House_BuyJabocaBerry
    GoToIfEq VAR_0x8008, 5, Route208House_BuyRowapBerry
    GoToIfEq VAR_0x8008, 6, Route208House_RareBerryPage1
    GoTo Route208House_RareBerryClose

.macro Route208House_BuyRareBerry item
    SetVarFromValue VAR_0x8004, \item
    GoToIfCannotFitItem VAR_0x8004, 1, VAR_RESULT, Route208House_RareBerryBagFull
    BufferItemName 0, VAR_0x8004
    Message Route208House_Text_ConfirmRareBerryPurchase
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route208House_RareBerryClose
    GoToIfNotEnoughMoney 10000, Route208House_RareBerryCannotAfford
    AddItem \item, 1, VAR_RESULT
    PlaySE SEQ_SE_DP_REGI_sseq
    AddToGameRecord RECORD_MONEY_SPENT, 10000
    RemoveMoney 10000
    UpdateMoneyDisplay
    WaitSE SEQ_SE_DP_REGI_sseq
    GoTo Route208House_RareBerryClose
.endm

Route208House_BuyLiechiBerry:
    Route208House_BuyRareBerry ITEM_LIECHI_BERRY
Route208House_BuyGanlonBerry:
    Route208House_BuyRareBerry ITEM_GANLON_BERRY
Route208House_BuySalacBerry:
    Route208House_BuyRareBerry ITEM_SALAC_BERRY
Route208House_BuyPetayaBerry:
    Route208House_BuyRareBerry ITEM_PETAYA_BERRY
Route208House_BuyApicotBerry:
    Route208House_BuyRareBerry ITEM_APICOT_BERRY
Route208House_BuyLansatBerry:
    Route208House_BuyRareBerry ITEM_LANSAT_BERRY
Route208House_BuyStarfBerry:
    Route208House_BuyRareBerry ITEM_STARF_BERRY
Route208House_BuyEnigmaBerry:
    Route208House_BuyRareBerry ITEM_ENIGMA_BERRY
Route208House_BuyMicleBerry:
    Route208House_BuyRareBerry ITEM_MICLE_BERRY
Route208House_BuyCustapBerry:
    Route208House_BuyRareBerry ITEM_CUSTAP_BERRY
Route208House_BuyJabocaBerry:
    Route208House_BuyRareBerry ITEM_JABOCA_BERRY
Route208House_BuyRowapBerry:
    Route208House_BuyRareBerry ITEM_ROWAP_BERRY

Route208House_RareBerryBagFull:
    CallCommonScript CommonScript_BagIsFull
    GoTo Route208House_RareBerryClose

Route208House_RareBerryCannotAfford:
    Message Route208House_Text_CannotAffordRareBerry

Route208House_RareBerryClose:
    Message Route208House_Text_RareBerrySellerComeAgain
    WaitButton
    CloseMessage
    HideMoney
    ReleaseAll
    End

    .balign 4, 0
