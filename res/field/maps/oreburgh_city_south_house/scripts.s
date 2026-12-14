#include "macros/scrcmd.inc"
#include "res/text/bank/oreburgh_city_south_house.h"

#define VAR_0x4000 0x4000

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
    GoTo OreburghCitySouthHouse_OfferBeldum

OreburghCitySouthHouse_UnusedMenu:
    Message OreburghCitySouthHouse_Text_MenuPrompt
    InitLocalTextMenu 31, 9, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuGeneral, 0
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuQuests, 1
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuBattle, 2
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuExit, 3
    ShowMenu
    SetVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 0, OreburghCitySouthHouse_General
    GoToIfEq VAR_0x8008, 1, OreburghCitySouthHouse_Quests
    GoToIfEq VAR_0x8008, 2, OreburghCitySouthHouse_Battle
    CloseMessage
    ReleaseAll
    End

OreburghCitySouthHouse_Menu:
    Message OreburghCitySouthHouse_Text_MenuPrompt
    InitLocalTextMenu 31, 9, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuGeneral, 0
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuQuests, 1
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuBattle, 2
    AddMenuEntryImm OreburghCitySouthHouse_Text_MenuExit, 3
    ShowMenu
    SetVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 0, OreburghCitySouthHouse_General
    GoToIfEq VAR_0x8008, 1, OreburghCitySouthHouse_Quests
    GoToIfEq VAR_0x8008, 2, OreburghCitySouthHouse_Battle
    CloseMessage
    ReleaseAll
    End

OreburghCitySouthHouse_OfferBeldum:
    DrawPokemonPreview SPECIES_BELDUM, GENDER_MALE
    Message OreburghCitySouthHouse_Text_BeldumOffer
    ShowYesNoMenu VAR_RESULT
    RemovePokemonPreview
    GoToIfEq VAR_RESULT, MENU_NO, OreburghCitySouthHouse_Decline
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 6, OreburghCitySouthHouse_PartyFull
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

OreburghCitySouthHouse_General:
    GetRandom VAR_RESULT, 5
    GoToIfEq VAR_RESULT, 0, OreburghCitySouthHouse_GeneralHoenn
    GoToIfEq VAR_RESULT, 1, OreburghCitySouthHouse_GeneralSteel
    GoToIfEq VAR_RESULT, 2, OreburghCitySouthHouse_GeneralUnova
    GoToIfEq VAR_RESULT, 3, OreburghCitySouthHouse_GeneralAlola
    GoTo OreburghCitySouthHouse_GeneralVilla

OreburghCitySouthHouse_Quests:
    GoToIfSet 0x08D2, OreburghCitySouthHouse_CheckLatiasLatios
    Message OreburghCitySouthHouse_Text_MagmaIntro
    WaitButton
    CloseMessage
    CheckItem ITEM_MAGMA_STONE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    ApplyMovement 0, OreburghCitySouthHouse_Movement_Steven
    WaitMovement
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

OreburghCitySouthHouse_Decline:
    Message OreburghCitySouthHouse_Text_Declined
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCitySouthHouse_PartyFull:
    Message OreburghCitySouthHouse_Text_PartyFull
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCitySouthHouse_NameBeldum:
    GetPartyCount VAR_0x4000
    SubVar VAR_0x4000, 1
    FadeScreenOut
    WaitFadeScreen
    OpenPokemonNamingScreen VAR_0x4000, VAR_RESULT
    CallIfNe VAR_RESULT, 1, OreburghCitySouthHouse_RecordNickname
    FadeScreenIn
    WaitFadeScreen
    Return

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
OreburghCitySouthHouse_GeneralVilla:
    Message OreburghCitySouthHouse_Text_GeneralVilla
    GoTo OreburghCitySouthHouse_Close

OreburghCitySouthHouse_CheckLatiasLatios:
    GoToIfSet 0x08D4, OreburghCitySouthHouse_Titans
    Message OreburghCitySouthHouse_Text_SoulDewExplanation
    WaitButton
    CloseMessage
    CheckPartyHasSpecies VAR_RESULT, SPECIES_LATIAS
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    CheckPartyHasSpecies VAR_RESULT, SPECIES_LATIOS
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    ApplyMovement 0, OreburghCitySouthHouse_Movement_Steven
    WaitMovement
    SetFlag 0x08D4
    Message OreburghCitySouthHouse_Text_SeenLatiasLatios
    GoTo OreburghCitySouthHouse_Titans

OreburghCitySouthHouse_End:
    ReleaseAll
    End

OreburghCitySouthHouse_RecordNickname:
    IncrementGameRecord RECORD_POKEMON_NICKNAMED
    Return

OreburghCitySouthHouse_Close:
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCitySouthHouse_Titans:
    GoToIfSet 0x08D5, OreburghCitySouthHouse_QuestFinished
    Message OreburghCitySouthHouse_Text_TitansIntro
    WaitButton
    CloseMessage
    CheckPartyHasSpecies VAR_RESULT, SPECIES_REGIROCK
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    CheckPartyHasSpecies VAR_RESULT, SPECIES_REGICE
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    CheckPartyHasSpecies VAR_RESULT, SPECIES_REGISTEEL
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_End
    ApplyMovement 0, OreburghCitySouthHouse_Movement_Steven
    WaitMovement
    SetFlag 0x08D5
    Message OreburghCitySouthHouse_Text_TitansShown
    SetVar VAR_0x8005, 1
    SetVar VAR_0x8004, ITEM_COUPON_2
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_0x8004, ITEM_COUPON_1
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_0x8004, ITEM_COUPON_3
    CallCommonScript CommonScript_AddItemQuantity
    GoTo OreburghCitySouthHouse_OrbExplanation

OreburghCitySouthHouse_QuestFinished:
    Message OreburghCitySouthHouse_Text_QuestFinished
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCitySouthHouse_OrbExplanation:
    Message OreburghCitySouthHouse_Text_OrbExplanation
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCitySouthHouse_Battle:
    GoToIfSet FLAG_GAME_COMPLETED, OreburghCitySouthHouse_BattleReady
    Message OreburghCitySouthHouse_Text_BattleLocked
    WaitButton
    CloseMessage
    ReleaseAll
    End
OreburghCitySouthHouse_BattleReady:
    Message OreburghCitySouthHouse_Text_BattleOffer
    CloseMessage
    StartTrainerBattle TRAINER_DUMMY_005
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghCitySouthHouse_Blackout
    Message OreburghCitySouthHouse_Text_BattleWon
    WaitButton
    CloseMessage
    ReleaseAll
    End
OreburghCitySouthHouse_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
OreburghCitySouthHouse_Movement_Steven:
    EmoteExclamationMark
    EndMovement
