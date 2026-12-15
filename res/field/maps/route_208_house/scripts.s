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
    GoToIfSet FLAG_DAILY_RECEIVED_ROUTE_208_HOUSE_RANDOM_BERRY, Route208House_Script_01A4
    Message Route208House_Text_YouDeserveABerry
    GetRandom VAR_0x8004, 26
    AddVar VAR_0x8004, 149
    SetVarFromValue VAR_0x8005, 1
    CanFitItem 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route208House_Script_01AF
    SetFlag FLAG_DAILY_RECEIVED_ROUTE_208_HOUSE_RANDOM_BERRY
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    ReleaseAll
    End

Route208House_Twin:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, Route208House_ExplainBerrySearcher
    CheckPoketchAppRegistered 7, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route208House_Script_01C9
    Message Route208House_Text_DoYouForgetWherePlanted
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route208House_GiveBerrySearcherApp
    GoToIfEq VAR_RESULT, 1, Route208House_Script_01EF
    End

Route208House_PokemonBreederF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route208House_Text_WouldYouLikeSomeMulch
    ShowMoney 20, 2
    InitGlobalTextMenu 1, 1, 0, VAR_RESULT, 1
    AddMenuEntryImm 223, 0
    AddMenuEntryImm 224, 1
    AddMenuEntryImm 225, 2
    AddMenuEntryImm 226, 3
    AddMenuEntryImm 227, 4
    ShowMenu
    SetVarFromVar VAR_0x8000, 0x800C
    SetVarFromVar VAR_0x8008, 0x8000
    GoToIfEq VAR_0x8008, 0, Route208House_TryBuyGrowthMulch
    GoToIfEq VAR_0x8008, 1, Route208House_TryBuyDampMulch
    GoToIfEq VAR_0x8008, 2, Route208House_TryBuyStableMulch
    GoToIfEq VAR_0x8008, 3, Route208House_TryBuyGooeyMulch
    Message Route208House_Text_PleaseComeAgain
    GoTo Route208House_Script_022A

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route208House_Text_BookMuchAdoAboutMulch
    GoTo Route208House_Script_0234

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route208House_Text_RareBerryPrompt
    GoTo Route208House_Script_03EA

    Message Route208House_Text_FeedBerriesToPokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_Book:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route208House_Text_BookMuchAdoAboutMulch
    GoTo Route208House_Script_0234

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route208House_Text_RareBerryPrompt
    GoTo Route208House_Script_03EA

    Message Route208House_Text_FeedBerriesToPokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_RareBerrySeller:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route208House_Text_RareBerryPrompt
    GoTo Route208House_Script_03EA

    Message Route208House_Text_FeedBerriesToPokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_Script_01A4:
    Message Route208House_Text_FeedBerriesToPokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_Script_01AF:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

Route208House_ExplainBerrySearcher:
    BufferPoketchAppName 0, 7
    Message MenuEntries_Text_Exit
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_Script_01C9:
    Message Route208House_Text_CertainBerriesNeedLotsOfWater
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_GiveBerrySearcherApp:
    Message Route208House_Text_HaveThisPoketchApp
    SetVarFromValue VAR_MAP_LOCAL_0x00, 1
    SetVarFromValue VAR_0x8004, 7
    CallCommonScript CommonScript_ObtainPoketchApp
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_Script_01EF:
    Message Route208House_Text_OKWithoutThis
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208House_TryBuyGrowthMulch:
    SetVarFromValue VAR_0x8001, 95
    GoTo Route208House_Script_02A5

Route208House_TryBuyDampMulch:
    SetVarFromValue VAR_0x8001, 96
    GoTo Route208House_Script_02A5

Route208House_TryBuyStableMulch:
    SetVarFromValue VAR_0x8001, 97
    GoTo Route208House_Script_02A5

Route208House_TryBuyGooeyMulch:
    SetVarFromValue VAR_0x8001, 98
    GoTo Route208House_Script_02A5

Route208House_Script_022A:
    WaitButton
    CloseMessage
    HideMoney
    ReleaseAll
    End

Route208House_Script_0234:
    Message Route208House_Text_ReadAboutWhatMulch
    InitLocalTextMenu 30, 7, 0, VAR_RESULT, 1
    SetMenuXOriginSide 1
    AddMenuEntryImm 19, 0
    AddMenuEntryImm 20, 1
    AddMenuEntryImm 21, 2
    AddMenuEntryImm 22, 3
    AddMenuEntryImm 23, 4
    ShowMenu
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, Route208House_Script_034E
    GoToIfEq VAR_0x8008, 1, Route208House_Script_0357
    GoToIfEq VAR_0x8008, 2, Route208House_Script_0360
    GoToIfEq VAR_0x8008, 3, Route208House_Script_0369
    GoToIfEq VAR_0x8008, 4, Route208House_Script_0372
    GoTo Route208House_Script_0372

Route208House_Script_02A5:
    CallIfEq VAR_0x8000, 0, Route208House_Script_0378
    CallIfEq VAR_0x8000, 1, Route208House_Script_0382
    CallIfEq VAR_0x8000, 2, Route208House_Script_038C
    CallIfEq VAR_0x8000, 3, Route208House_Script_0396
    GoToIfEq VAR_RESULT, 0, Route208House_Script_03A0
    CanFitItem 0x8001, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route208House_Script_03A9
    CallIfEq VAR_0x8000, 0, Route208House_Script_03B2
    CallIfEq VAR_0x8000, 1, Route208House_Script_03C0
    CallIfEq VAR_0x8000, 2, Route208House_Script_03CE
    CallIfEq VAR_0x8000, 3, Route208House_Script_03DC
    UpdateMoneyDisplay
    PlaySE SEQ_SE_DP_REGI_sseq
    AddItem 0x8001, 1, VAR_RESULT
    BufferItemName 0, 0x8001
    Message Route208House_Text_YouBoughtSomeMulch
    Message Route208House_Text_MulchWillPromoteBerryGrowth
    GoTo Route208House_Script_022A

Route208House_Script_034E:
    Message Route208House_Text_ExplainGrowthMulch
    GoTo Route208House_Script_0234

Route208House_Script_0357:
    Message Route208House_Text_ExplainDampMulch
    GoTo Route208House_Script_0234

Route208House_Script_0360:
    Message Route208House_Text_ExplainStableMulch
    GoTo Route208House_Script_0234

Route208House_Script_0369:
    Message Route208House_Text_ExplainGooeyMulch
    GoTo Route208House_Script_0234

Route208House_Script_0372:
    CloseMessage
    ReleaseAll
    End

Route208House_Script_0378:
    CheckMoney VAR_RESULT, 200
    Return

Route208House_Script_0382:
    CheckMoney VAR_RESULT, 200
    Return

Route208House_Script_038C:
    CheckMoney VAR_RESULT, 200
    Return

Route208House_Script_0396:
    CheckMoney VAR_RESULT, 200
    Return

Route208House_Script_03A0:
    Message Route208House_Text_YouDontHaveEnoughMoney
    GoTo Route208House_Script_022A

Route208House_Script_03A9:
    Message Route208House_Text_YourBagAppearsToBeFull
    GoTo Route208House_Script_022A

Route208House_Script_03B2:
    AddToGameRecord 35, 200
    RemoveMoney 200
    Return

Route208House_Script_03C0:
    AddToGameRecord 35, 200
    RemoveMoney 200
    Return

Route208House_Script_03CE:
    AddToGameRecord 35, 200
    RemoveMoney 200
    Return

Route208House_Script_03DC:
    AddToGameRecord 35, 200
    RemoveMoney 200
    Return

Route208House_Script_03EA:
    ShowMoney 20, 2
    InitLocalTextMenu 12, 1, 0, VAR_RESULT, 1
    SetMenuXOriginSide 1
    AddMenuEntryImm 25, 0
    AddMenuEntryImm 26, 1
    AddMenuEntryImm 27, 2
    AddMenuEntryImm 28, 3
    AddMenuEntryImm 29, 4
    AddMenuEntryImm 30, 5
    AddMenuEntryImm 37, 6
    AddMenuEntryImm 23, 7
    ShowMenu
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_RESULT, 6, Route208House_Script_04A8
    SetVarFromValue VAR_0x8004, 201
    GoToIfEq VAR_RESULT, 0, Route208House_Script_0566
    SetVarFromValue VAR_0x8004, 202
    GoToIfEq VAR_RESULT, 1, Route208House_Script_0566
    SetVarFromValue VAR_0x8004, 203
    GoToIfEq VAR_RESULT, 2, Route208House_Script_0566
    SetVarFromValue VAR_0x8004, 204
    GoToIfEq VAR_RESULT, 3, Route208House_Script_0566
    SetVarFromValue VAR_0x8004, 205
    GoToIfEq VAR_RESULT, 4, Route208House_Script_0566
    SetVarFromValue VAR_0x8004, 206
    GoToIfEq VAR_RESULT, 5, Route208House_Script_0566
    GoTo Route208House_Script_05BA

Route208House_Script_04A8:
    ShowMoney 20, 2
    InitLocalTextMenu 12, 1, 0, VAR_RESULT, 1
    SetMenuXOriginSide 1
    AddMenuEntryImm 31, 0
    AddMenuEntryImm 32, 1
    AddMenuEntryImm 33, 2
    AddMenuEntryImm 34, 3
    AddMenuEntryImm 35, 4
    AddMenuEntryImm 36, 5
    AddMenuEntryImm 37, 6
    AddMenuEntryImm 23, 7
    ShowMenu
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_RESULT, 6, Route208House_Script_03EA
    SetVarFromValue VAR_0x8004, 207
    GoToIfEq VAR_RESULT, 0, Route208House_Script_0566
    SetVarFromValue VAR_0x8004, 208
    GoToIfEq VAR_RESULT, 1, Route208House_Script_0566
    SetVarFromValue VAR_0x8004, 209
    GoToIfEq VAR_RESULT, 2, Route208House_Script_0566
    SetVarFromValue VAR_0x8004, 210
    GoToIfEq VAR_RESULT, 3, Route208House_Script_0566
    SetVarFromValue VAR_0x8004, 211
    GoToIfEq VAR_RESULT, 4, Route208House_Script_0566
    SetVarFromValue VAR_0x8004, 212
    GoToIfEq VAR_RESULT, 5, Route208House_Script_0566
    GoTo Route208House_Script_05BA

Route208House_Script_0566:
    BufferItemName 0, 0x8004
    Message Route208House_Text_ConfirmRareBerryPurchase
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route208House_Script_05BA
    CheckMoney VAR_RESULT, 0x2710
    GoToIfEq VAR_RESULT, 0, Route208House_Script_05C5
    SetVarFromValue VAR_0x8005, 1
    SetVarFromValue VAR_0x8006, 0x2710
    RemoveMoney2 VAR_0x8006
    UpdateMoneyDisplay
    PlaySE SEQ_SE_DP_REGI_sseq
    WaitSE SEQ_SE_DP_REGI_sseq
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    HideMoney
    CloseMessage
    ReleaseAll
    End

Route208House_Script_05BA:
    HideMoney
    Message Route208House_Text_RareBerrySellerComeAgain
    WaitButton
    CloseMessage
    End

Route208House_Script_05C5:
    HideMoney
    Message Route208House_Text_CannotAffordRareBerry
    WaitButton
    CloseMessage
    ReleaseAll
    End
