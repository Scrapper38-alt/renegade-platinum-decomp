#include "macros/scrcmd.inc"
#include "res/text/bank/pastoria_city_north_house.h"


    ScriptEntry PastoriaCityNorthHouse_ScientistM
    ScriptEntry PastoriaCityNorthHouse_Psyduck
    ScriptEntry PastoriaCityNorthHouse_KidWithNDS
    ScriptEntry PastoriaCityNorthHouse_LaprasLady
    ScriptEntryEnd

PastoriaCityNorthHouse_ScientistM:
    NPCMessage PastoriaCityNorthHouse_Text_QuickTramTransportation
    End

PastoriaCityNorthHouse_Psyduck:
    PokemonCryAndMessage SPECIES_PSYDUCK, PastoriaCityNorthHouse_Text_PsyduckCry
    End

PastoriaCityNorthHouse_KidWithNDS:
    NPCMessage PastoriaCityNorthHouse_Text_QuickTramsAreSlow
    End

PastoriaCityNorthHouse_LaprasLady:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08B0, PastoriaCityNorthHouse_AfterLapras
    GoToIfSet 0x08AF, PastoriaCityNorthHouse_OfferLapras
    Message PastoriaCityNorthHouse_Text_TaleOffer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PastoriaCityNorthHouse_DeclineTale
    Message PastoriaCityNorthHouse_Text_Tale
    SetFlag 0x08AF
    GoTo PastoriaCityNorthHouse_OfferLapras

PastoriaCityNorthHouse_UnusedAfterLapras:
    Message PastoriaCityNorthHouse_Text_AfterLapras
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCityNorthHouse_AfterLapras:
    Message PastoriaCityNorthHouse_Text_AfterLapras
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCityNorthHouse_OfferLapras:
    Message PastoriaCityNorthHouse_Text_LaprasOffer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PastoriaCityNorthHouse_DeclineLapras
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 6, PastoriaCityNorthHouse_PartyFull
    Message PastoriaCityNorthHouse_Text_LaprasAccepted
    PlayFanfare SEQ_FANFA4_sseq
    BufferPlayerName 0
    Message PastoriaCityNorthHouse_Text_ReceivedLapras
    WaitFanfare
    GivePokemon SPECIES_LAPRAS, 35, ITEM_NEVERMELTICE, VAR_RESULT
    SetFlag 0x08B0
    Message PastoriaCityNorthHouse_Text_NicknameLapras
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, PastoriaCityNorthHouse_NameLapras
    CloseMessage
    ReleaseAll
    End

PastoriaCityNorthHouse_DeclineTale:
    Message PastoriaCityNorthHouse_Text_TaleDeclined
    WaitButton
    CloseMessage
    ReleaseAll
    End
PastoriaCityNorthHouse_DeclineLapras:
    Message PastoriaCityNorthHouse_Text_LaprasDeclined
    WaitButton
    CloseMessage
    ReleaseAll
    End
PastoriaCityNorthHouse_PartyFull:
    Message PastoriaCityNorthHouse_Text_LaprasPartyFull
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCityNorthHouse_NameLapras:
    CloseMessage
    GetPartyCount 0x4000
    SubVar 0x4000, 1
    FadeScreenOut
    WaitFadeScreen
    OpenPokemonNamingScreen 0x4000, VAR_RESULT
    CallIfNe VAR_RESULT, 1, PastoriaCityNorthHouse_RecordNickname
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End

PastoriaCityNorthHouse_RecordNickname:
    IncrementGameRecord RECORD_POKEMON_NICKNAMED
    Return
