#include "macros/scrcmd.inc"
#include "res/text/bank/snowpoint_city_west_house.h"


    ScriptEntry SnowpointCityWestHouse_EvolutionItemSeller
    ScriptEntry SnowpointCityWestHouse_Unused
    ScriptEntryEnd

SnowpointCityWestHouse_Unused:
    End

SnowpointCityWestHouse_EvolutionItemSeller:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    ShowMoney 20, 2
    Message SnowpointCityWestHouse_Text_ShopPrompt
    InitLocalTextMenu 31, 11, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm SnowpointCityWestHouse_Text_DragonScale, 0
    AddMenuEntryImm SnowpointCityWestHouse_Text_DubiousDisc, 1
    AddMenuEntryImm SnowpointCityWestHouse_Text_Electirizer, 2
    AddMenuEntryImm SnowpointCityWestHouse_Text_Magmarizer, 3
    AddMenuEntryImm SnowpointCityWestHouse_Text_PrismScale, 4
    AddMenuEntryImm SnowpointCityWestHouse_Text_Protector, 5
    AddMenuEntryImm SnowpointCityWestHouse_Text_RazorClaw, 6
    AddMenuEntryImm SnowpointCityWestHouse_Text_RazorFang, 7
    AddMenuEntryImm SnowpointCityWestHouse_Text_ReaperCloth, 8
    AddMenuEntryImm SnowpointCityWestHouse_Text_UpGrade, 9
    AddMenuEntryImm SnowpointCityWestHouse_Text_MoreItems, 10
    AddMenuEntryImm SnowpointCityWestHouse_Text_NoThanks, 11
    ShowMenu
    SetVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 0, SnowpointCityWestHouse_BuyDragonScale
    GoToIfEq VAR_0x8008, 1, SnowpointCityWestHouse_BuyDubiousDisc
    GoToIfEq VAR_0x8008, 2, SnowpointCityWestHouse_BuyElectirizer
    GoToIfEq VAR_0x8008, 3, SnowpointCityWestHouse_BuyMagmarizer
    GoToIfEq VAR_0x8008, 4, SnowpointCityWestHouse_BuyPrismScale
    GoToIfEq VAR_0x8008, 5, SnowpointCityWestHouse_BuyProtector
    GoToIfEq VAR_0x8008, 6, SnowpointCityWestHouse_BuyRazorClaw
    GoToIfEq VAR_0x8008, 7, SnowpointCityWestHouse_BuyRazorFang
    GoToIfEq VAR_0x8008, 8, SnowpointCityWestHouse_BuyReaperCloth
    GoToIfEq VAR_0x8008, 9, SnowpointCityWestHouse_BuyUpGrade
    GoToIfEq VAR_0x8008, 10, SnowpointCityWestHouse_MoreItems
    GoTo SnowpointCityWestHouse_Close
    End

.macro SnowpointCityWestHouse_Buy item
    SetVarFromValue VAR_0x8004, \item
    GoToIfCannotFitItem VAR_0x8004, 1, VAR_RESULT, SnowpointCityWestHouse_BagFull
    BufferItemName 0, VAR_0x8004
    Message SnowpointCityWestHouse_Text_ConfirmPurchase
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, SnowpointCityWestHouse_CannotLowerPrice
    GoToIfNotEnoughMoney 10000, SnowpointCityWestHouse_NotEnoughMoney
    AddItem \item, 1, VAR_RESULT
    PlaySE SEQ_SE_DP_REGI_sseq
    AddToGameRecord RECORD_MONEY_SPENT, 10000
    RemoveMoney 10000
    UpdateMoneyDisplay
    WaitSE SEQ_SE_DP_REGI_sseq
    GoTo SnowpointCityWestHouse_Close
.endm

SnowpointCityWestHouse_BuyDragonScale:
    SnowpointCityWestHouse_Buy ITEM_DRAGON_SCALE
SnowpointCityWestHouse_BuyDubiousDisc:
    SnowpointCityWestHouse_Buy ITEM_DUBIOUS_DISC
SnowpointCityWestHouse_BuyElectirizer:
    SnowpointCityWestHouse_Buy ITEM_ELECTIRIZER
SnowpointCityWestHouse_BuyMagmarizer:
    SnowpointCityWestHouse_Buy ITEM_MAGMARIZER
SnowpointCityWestHouse_BuyPrismScale:
    SnowpointCityWestHouse_Buy ITEM_LOOT_SACK
SnowpointCityWestHouse_BuyProtector:
    SnowpointCityWestHouse_Buy ITEM_PROTECTOR
SnowpointCityWestHouse_BuyRazorClaw:
    SnowpointCityWestHouse_Buy ITEM_RAZOR_CLAW
SnowpointCityWestHouse_BuyRazorFang:
    SnowpointCityWestHouse_Buy ITEM_RAZOR_FANG
SnowpointCityWestHouse_BuyReaperCloth:
    SnowpointCityWestHouse_Buy ITEM_REAPER_CLOTH
SnowpointCityWestHouse_BuyUpGrade:
    SnowpointCityWestHouse_Buy ITEM_UPGRADE

SnowpointCityWestHouse_MoreItems:
    Message SnowpointCityWestHouse_Text_OtherEvolutionItems
    GoTo SnowpointCityWestHouse_Close
SnowpointCityWestHouse_BagFull:
    CallCommonScript CommonScript_BagIsFull
    GoTo SnowpointCityWestHouse_Close
SnowpointCityWestHouse_NotEnoughMoney:
    Message SnowpointCityWestHouse_Text_NotEnoughMoney
    GoTo SnowpointCityWestHouse_Close
SnowpointCityWestHouse_CannotLowerPrice:
    Message SnowpointCityWestHouse_Text_CannotLowerPrice
SnowpointCityWestHouse_Close:
    WaitButton
    CloseMessage
    HideMoney
    ReleaseAll
    End

    .balign 4, 0
