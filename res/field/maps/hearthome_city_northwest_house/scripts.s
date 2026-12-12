#include "macros/scrcmd.inc"
#include "constants/renegade_platinum.h"
#include "res/text/bank/hearthome_city_northwest_house.h"

// Renegade Platinum stores this script without the assembler's final word-alignment padding.
// @script-tail-padding 2

    ScriptEntry HearthomeCityNorthwestHouse_Bebe
    ScriptEntryEnd

HearthomeCityNorthwestHouse_Bebe:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RP_RECEIVED_HEARTHOME_EEVEE, HearthomeCityNorthwestHouse_AlreadyReceivedEevee
    Message HearthomeCityNorthwestHouse_Text_MyNamesBebeDoYouWantEevee
    SetVar VAR_0x8004, ITEM_UPGRADE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message HearthomeCityNorthwestHouse_Text_Imported_009
    WaitButton
    CloseMessage
    SetFlag FLAG_MET_BEBE
    SetFlag FLAG_RP_RECEIVED_HEARTHOME_EEVEE
    ReleaseAll
    End

HearthomeCityNorthwestHouse_AlreadyReceivedEevee:
    Message HearthomeCityNorthwestHouse_Text_BillDevelopedStorageSystem
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
