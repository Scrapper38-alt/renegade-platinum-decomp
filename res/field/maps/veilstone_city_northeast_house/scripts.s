#include "macros/scrcmd.inc"
#include "res/text/bank/veilstone_city_northeast_house.h"


    ScriptEntry VeilstoneCityNortheastHouse_PokefanM
    ScriptEntry VeilstoneCityNortheastHouse_PokefanF
    ScriptEntryEnd

VeilstoneCityNortheastHouse_PokefanM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_VEILSTONE_CITY_NORTHEAST_HOUSE_PORYGON, VeilstoneCityNortheastHouse_AfterGettingDisc
    GoToIfSet FLAG_TALKED_TO_VEILSTONE_CITY_NORTHEAST_HOUSE_POKEFAN_M, VeilstoneCityNortheastHouse_OfferDisc
    SetFlag FLAG_TALKED_TO_VEILSTONE_CITY_NORTHEAST_HOUSE_POKEFAN_M
    Message VeilstoneCityNortheastHouse_Text_Imported_009
    GoTo VeilstoneCityNortheastHouse_AskForDisc

// This duplicate NPC block is present in the target member between the two
// entry scripts and is not referenced by either event.
VeilstoneCityNortheastHouse_LegacyNPCMessage:
    NPCMessage VeilstoneCityNortheastHouse_Text_IDontUnderstandTheirIdea
    End

VeilstoneCityNortheastHouse_PokefanF:
    NPCMessage VeilstoneCityNortheastHouse_Text_IDontUnderstandTheirIdea
    End

VeilstoneCityNortheastHouse_AfterGettingDisc:
    Message VeilstoneCityNortheastHouse_Text_GalacticsBuildingBugsMe
    GoTo VeilstoneCityNortheastHouse_EndInteraction

VeilstoneCityNortheastHouse_OfferDisc:
    Message VeilstoneCityNortheastHouse_Text_Imported_009
    GoTo VeilstoneCityNortheastHouse_AskForDisc

VeilstoneCityNortheastHouse_AskForDisc:
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, VeilstoneCityNortheastHouse_GiveDubiousDisc
    GoTo VeilstoneCityNortheastHouse_DeclineDubiousDisc

VeilstoneCityNortheastHouse_EndInteraction:
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCityNortheastHouse_GiveDubiousDisc:
    Message VeilstoneCityNortheastHouse_Text_Imported_010
    SetVar VAR_0x8004, ITEM_DUBIOUS_DISC
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    CloseMessage
    SetFlag FLAG_RECEIVED_VEILSTONE_CITY_NORTHEAST_HOUSE_PORYGON
    ReleaseAll
    End

VeilstoneCityNortheastHouse_DeclineDubiousDisc:
    Message VeilstoneCityNortheastHouse_Text_Imported_011
    GoTo VeilstoneCityNortheastHouse_EndInteraction
