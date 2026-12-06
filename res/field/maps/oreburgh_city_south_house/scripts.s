#include "macros/scrcmd.inc"
#include "res/text/bank/oreburgh_city_south_house.h"

    ScriptEntry OreburghCitySouthHouse_Worker
    ScriptEntryEnd

OreburghCitySouthHouse_Worker:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08D1, OreburghCitySouthHouse_Menu
    GoToIfSet 0x08D0, OreburghCitySouthHouse_OfferBeldum
    Message OreburghCitySouthHouse_Text_StevenIntro
    SetFlag 0x08D0
OreburghCitySouthHouse_OfferBeldum:
    DrawPokemonPreview SPECIES_BELDUM, GENDER_MALE
    Message OreburghCitySouthHouse_Text_BeldumOffer
    ShowYesNoMenu VAR_RESULT
    RemovePokemonPreview
    GoToIfEq VAR_RESULT, MENU_NO, OreburghCitySouthHouse_Decline
    GetPartyCount VAR_RESULT
    GoToIfGe VAR_RESULT, 6, OreburghCitySouthHouse_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message OreburghCitySouthHouse_Text_ReceivedBeldum
    WaitFanfare
    GivePokemon SPECIES_BELDUM, 10, ITEM_NONE, VAR_RESULT
    CloseMessage
    Message OreburghCitySouthHouse_Text_NicknameBeldum
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    CallIfEq VAR_RESULT, MENU_YES, OreburghCitySouthHouse_NameBeldum
    Message OreburghCitySouthHouse_Text_BeldumThanks
    WaitButton
    CloseMessage
    SetFlag 0x08D1
    ReleaseAll
    End

OreburghCitySouthHouse_NameBeldum:
    GetPartyCount VAR_0x8001
    SubVar VAR_0x8001, 1
    FadeScreenOut
    WaitFadeScreen
    OpenPokemonNamingScreen VAR_0x8001, VAR_RESULT
    CallIfNe VAR_RESULT, 1, OreburghCitySouthHouse_RecordNickname
    FadeScreenIn
    WaitFadeScreen
    Return

OreburghCitySouthHouse_RecordNickname:
    IncrementGameRecord RECORD_POKEMON_NICKNAMED
    Return

OreburghCitySouthHouse_Decline:
    Message OreburghCitySouthHouse_Text_Declined
    GoTo OreburghCitySouthHouse_Close
OreburghCitySouthHouse_PartyFull:
    Message OreburghCitySouthHouse_Text_PartyFull
    GoTo OreburghCitySouthHouse_Close

OreburghCitySouthHouse_Menu:
    Message OreburghCitySouthHouse_Text_MenuPrompt
    InitLocalTextMenu 31, 9, 0, VAR_RESULT
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuGeneral, 0
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuLegends, 1
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuQuests, 2
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuBattle, 3
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuExit, 4
    ShowMenu
    GoToIfEq VAR_RESULT, 0, OreburghCitySouthHouse_General
    GoToIfEq VAR_RESULT, 1, OreburghCitySouthHouse_Legends
    GoToIfEq VAR_RESULT, 2, OreburghCitySouthHouse_Quests
    GoToIfEq VAR_RESULT, 3, OreburghCitySouthHouse_Battle
    CloseMessage
    ReleaseAll
    End

OreburghCitySouthHouse_General:
    GetRandom VAR_RESULT, 5
    GoToIfEq VAR_RESULT, 0, OreburghCitySouthHouse_GeneralHoenn
    GoToIfEq VAR_RESULT, 1, OreburghCitySouthHouse_GeneralSteel
    GoToIfEq VAR_RESULT, 2, OreburghCitySouthHouse_GeneralUnova
    GoToIfEq VAR_RESULT, 3, OreburghCitySouthHouse_GeneralAlola
    Message OreburghCitySouthHouse_Text_GeneralVilla
    GoTo OreburghCitySouthHouse_Close
OreburghCitySouthHouse_GeneralHoenn:
    Message OreburghCitySouthHouse_Text_GeneralHoenn
    GoTo OreburghCitySouthHouse_Close
OreburghCitySouthHouse_GeneralSteel:
    Message OreburghCitySouthHouse_Text_GeneralSteel
    GoTo OreburghCitySouthHouse_Close
OreburghCitySouthHouse_GeneralUnova:
    Message OreburghCitySouthHouse_Text_GeneralUnova
    GoTo OreburghCitySouthHouse_Close
OreburghCitySouthHouse_GeneralAlola:
    Message OreburghCitySouthHouse_Text_GeneralAlola
    GoTo OreburghCitySouthHouse_Close

OreburghCitySouthHouse_Legends:
    GoToIfSet 0x08D2, OreburghCitySouthHouse_Quests
    Message OreburghCitySouthHouse_Text_MagmaIntro
    WaitButton
    CloseMessage
    CheckItem ITEM_MAGMA_STONE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    Message OreburghCitySouthHouse_Text_MagmaOffer
    BufferPlayerName 0
    RemoveItem ITEM_MAGMA_STONE, 1, VAR_RESULT
    Message OreburghCitySouthHouse_Text_HandedMagma
    Message OreburghCitySouthHouse_Text_SoulDewIntro
    SetVar VAR_0x8004, ITEM_SOUL_DEW
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message OreburghCitySouthHouse_Text_SoulDewExplanation
    WaitButton
    CloseMessage
    SetFlag 0x08D2
    ReleaseAll
    End

OreburghCitySouthHouse_Quests:
    GoToIfSet 0x08D5, OreburghCitySouthHouse_QuestFinished
    GoToIfSet 0x08D4, OreburghCitySouthHouse_Titans
    Message OreburghCitySouthHouse_Text_SoulDewExplanation
    WaitButton
    CloseMessage
    CheckPartyHasSpecies VAR_RESULT, SPECIES_LATIAS
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    CheckPartyHasSpecies VAR_RESULT, SPECIES_LATIOS
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    SetFlag 0x08D4
    Message OreburghCitySouthHouse_Text_SeenLatiasLatios
OreburghCitySouthHouse_Titans:
    Message OreburghCitySouthHouse_Text_TitansIntro
    WaitButton
    CloseMessage
    CheckPartyHasSpecies VAR_RESULT, SPECIES_REGIROCK
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    CheckPartyHasSpecies VAR_RESULT, SPECIES_REGICE
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    CheckPartyHasSpecies VAR_RESULT, SPECIES_REGISTEEL
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    SetFlag 0x08D5
    Message OreburghCitySouthHouse_Text_TitansShown
    SetVar VAR_0x8005, 1
    SetVar VAR_0x8004, ITEM_COUPON_2
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_0x8004, ITEM_COUPON_1
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_0x8004, ITEM_COUPON_3
    CallCommonScript CommonScript_AddItemQuantity
    Message OreburghCitySouthHouse_Text_OrbExplanation
    GoTo OreburghCitySouthHouse_Close
OreburghCitySouthHouse_QuestFinished:
    Message OreburghCitySouthHouse_Text_QuestFinished
    GoTo OreburghCitySouthHouse_Close
OreburghCitySouthHouse_Battle:
    GoToIfSet FLAG_GAME_COMPLETED, OreburghCitySouthHouse_BattleReady
    Message OreburghCitySouthHouse_Text_BattleLocked
    GoTo OreburghCitySouthHouse_Close
OreburghCitySouthHouse_BattleReady:
    Message OreburghCitySouthHouse_Text_BattleOffer
    CloseMessage
    StartTrainerBattle TRAINER_DUMMY_005
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_Blackout
    Message OreburghCitySouthHouse_Text_BattleWon
OreburghCitySouthHouse_Close:
    WaitButton
    CloseMessage
OreburghCitySouthHouse_End:
    ReleaseAll
    End
OreburghCitySouthHouse_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
