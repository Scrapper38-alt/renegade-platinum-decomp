#include "macros/scrcmd.inc"
#include "res/text/bank/snowpoint_city_west_house.h"


    ScriptEntry SnowpointCityWestHouse_EvolutionItemSeller
    ScriptEntry SnowpointCityWestHouse_Unused
    ScriptEntryEnd

SnowpointCityWestHouse_EvolutionItemSeller:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message SnowpointCityWestHouse_Text_ShopPrompt
    GoTo SnowpointCityWestHouse_FirstPage
    End

SnowpointCityWestHouse_Unused:
    End

SnowpointCityWestHouse_FirstPage:
    InitLocalTextMenu 30, 3, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm SnowpointCityWestHouse_Text_DragonScale, 0
    AddMenuEntryImm SnowpointCityWestHouse_Text_DubiousDisc, 1
    AddMenuEntryImm SnowpointCityWestHouse_Text_Electirizer, 2
    AddMenuEntryImm SnowpointCityWestHouse_Text_Magmarizer, 3
    AddMenuEntryImm SnowpointCityWestHouse_Text_PrismScale, 4
    AddMenuEntryImm SnowpointCityWestHouse_Text_MoreItems, 5
    AddMenuEntryImm SnowpointCityWestHouse_Text_NoThanks, 6
    ShowMenu
    SetVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_RESULT, 5, SnowpointCityWestHouse_SecondPage
    SetVar VAR_0x8004, ITEM_DRAGON_SCALE
    GoToIfEq VAR_RESULT, 0, SnowpointCityWestHouse_BuySelected
    SetVar VAR_0x8004, ITEM_DUBIOUS_DISC
    GoToIfEq VAR_RESULT, 1, SnowpointCityWestHouse_BuySelected
    SetVar VAR_0x8004, ITEM_ELECTIRIZER
    GoToIfEq VAR_RESULT, 2, SnowpointCityWestHouse_BuySelected
    SetVar VAR_0x8004, ITEM_MAGMARIZER
    GoToIfEq VAR_RESULT, 3, SnowpointCityWestHouse_BuySelected
    SetVar VAR_0x8004, ITEM_LOOT_SACK
    GoToIfEq VAR_RESULT, 4, SnowpointCityWestHouse_BuySelected
    Message SnowpointCityWestHouse_Text_OtherEvolutionItems
    WaitButton
    CloseMessage
    End

SnowpointCityWestHouse_SecondPage:
    InitLocalTextMenu 30, 3, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm SnowpointCityWestHouse_Text_Protector, 0
    AddMenuEntryImm SnowpointCityWestHouse_Text_RazorClaw, 1
    AddMenuEntryImm SnowpointCityWestHouse_Text_RazorFang, 2
    AddMenuEntryImm SnowpointCityWestHouse_Text_ReaperCloth, 3
    AddMenuEntryImm SnowpointCityWestHouse_Text_UpGrade, 4
    AddMenuEntryImm SnowpointCityWestHouse_Text_MoreItems, 5
    AddMenuEntryImm SnowpointCityWestHouse_Text_NoThanks, 6
    ShowMenu
    SetVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_RESULT, 5, SnowpointCityWestHouse_FirstPage
    SetVar VAR_0x8004, ITEM_PROTECTOR
    GoToIfEq VAR_RESULT, 0, SnowpointCityWestHouse_BuySelected
    SetVar VAR_0x8004, ITEM_RAZOR_CLAW
    GoToIfEq VAR_RESULT, 1, SnowpointCityWestHouse_BuySelected
    SetVar VAR_0x8004, ITEM_RAZOR_FANG
    GoToIfEq VAR_RESULT, 2, SnowpointCityWestHouse_BuySelected
    SetVar VAR_0x8004, ITEM_REAPER_CLOTH
    GoToIfEq VAR_RESULT, 3, SnowpointCityWestHouse_BuySelected
    SetVar VAR_0x8004, ITEM_UPGRADE
    GoToIfEq VAR_RESULT, 4, SnowpointCityWestHouse_BuySelected
    Message SnowpointCityWestHouse_Text_OtherEvolutionItems
    WaitButton
    CloseMessage
    End

SnowpointCityWestHouse_BuySelected:
    ShowMoney 20, 2
    BufferItemName 0, VAR_0x8004
    Message SnowpointCityWestHouse_Text_ConfirmPurchase
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, SnowpointCityWestHouse_CannotLowerPrice
    CheckMoney VAR_RESULT, 10000
    GoToIfEq VAR_RESULT, FALSE, SnowpointCityWestHouse_NotEnoughMoney
    SetVar VAR_0x8005, 1
    SetVar VAR_0x8006, 10000
    RemoveMoney2 VAR_0x8006
    UpdateMoneyDisplay
    PlaySE SEQ_SE_DP_REGI_sseq
    WaitSE SEQ_SE_DP_REGI_sseq
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    HideMoney
    CloseMessage
    ReleaseAll
    End

SnowpointCityWestHouse_CannotLowerPrice:
    HideMoney
    Message SnowpointCityWestHouse_Text_CannotLowerPrice
    WaitButton
    CloseMessage
    ReleaseAll
    End

SnowpointCityWestHouse_NotEnoughMoney:
    Message SnowpointCityWestHouse_Text_NotEnoughMoney
    WaitButton
    CloseMessage
    ReleaseAll
    End
