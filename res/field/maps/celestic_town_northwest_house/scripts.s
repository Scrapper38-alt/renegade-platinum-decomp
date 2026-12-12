#include "macros/scrcmd.inc"
#include "constants/renegade_platinum.h"
#include "res/text/bank/celestic_town_northwest_house.h"


    ScriptEntry CelesticTownNorthwestHouse_Vendor_Unused
    ScriptEntry CelesticTownNorthwestHouse_ExpertF
    ScriptEntry CelesticTownNorthwestHouse_ExpertM
    ScriptEntry CelesticTownNorthwestHouse_GymGuide
    ScriptEntryEnd

CelesticTownNorthwestHouse_Vendor_Unused:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message CelesticTownNorthwestHouse_Text_AWhileSinceCustomer
    CallCommonScript CommonScript_VendorGreetingGeneric
    CloseMessageWithoutErasing
    PokeMartCommon
    ReleaseAll
    End

CelesticTownNorthwestHouse_ExpertF:
    PokeMartCommonWithGreeting
    End

CelesticTownNorthwestHouse_ExpertM:
    PokeMartSpecialtiesWithGreeting MART_SPECIALTIES_ID_CELESTIC
    End

CelesticTownNorthwestHouse_GymGuide:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RP_RECEIVED_CELESTIC_GLASSES, CelesticTownNorthwestHouse_GlassesAlreadyReceived
    Message CelesticTownNorthwestHouse_Text_GlassesChangeTheWorld
    Message CelesticTownNorthwestHouse_Text_ChangeHowWorldLooks
    SetVar VAR_0x8004, ITEM_WISE_GLASSES
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_0x8004, ITEM_CHOICE_SPECS
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_0x8004, ITEM_BLACKGLASSES
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    SetFlag FLAG_RP_RECEIVED_CELESTIC_GLASSES
    ReleaseAll
    End

CelesticTownNorthwestHouse_GlassesAlreadyReceived:
    Message CelesticTownNorthwestHouse_Text_Imported_010
    WaitButton
    CloseMessage
    ReleaseAll
    End
