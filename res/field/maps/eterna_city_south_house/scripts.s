#include "macros/scrcmd.inc"
#include "res/text/bank/eterna_city_south_house.h"
#include "res/field/maps/locals/eterna_city_south_house.h"
#include "res/field/maps/scripts_pokedex_ratings.h"


    ScriptEntry EternaCitySouthHouse_ProfOak
    ScriptEntryEnd

EternaCitySouthHouse_ProfOak:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_GAME_COMPLETED, EternaCitySouthHouse_PostgameMenu
    GoToIfSet FLAG_CAUGHT_ROAMING_LEGENDARY_BIRDS, EternaCitySouthHouse_PokedexRatingsCheckOak2
    Call EternaCitySouthHouse_CheckCaughtAllRoamingLegendaryBirds
    GoToIfEq VAR_RESULT, TRUE, EternaCitySouthHouse_CaughtAllRoamingLegendaryBirds
    GoToIfSet FLAG_ACTIVATED_ROAMING_LEGENDARY_BIRDS, EternaCitySouthHouse_TryReactivateRoamingLegendaryBirds
    GoToIfSet FLAG_RECEIVED_ETERNA_CITY_SOUTH_HOUSE_UPGRADE, EternaCitySouthHouse_PokedexRatingsCheckOak
    BufferPlayerName 0
    Message EternaCitySouthHouse_Text_HowIsYourPokedex
    CloseMessage
    ApplyMovement LOCALID_PROF_OAK, EternaCitySouthHouse_Movement_EmoteExclamationMark
    WaitMovement
    Message EternaCitySouthHouse_Text_AcquaintanceSentSomething
    SetVar VAR_0x8004, ITEM_UPGRADE
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, EternaCitySouthHouse_BagIsFull
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_ETERNA_CITY_SOUTH_HOUSE_UPGRADE
    Message EternaCitySouthHouse_Text_PokemonThatEvolvesTradingWithUpgrade
    GoTo EternaCitySouthHouse_ActivateRoamingLegendaryBirds
    End

EternaCitySouthHouse_PokedexRatingsCheckOak:
    CallCommonScript PokedexRatings_CheckOak
    End

EternaCitySouthHouse_BagIsFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

EternaCitySouthHouse_ActivateRoamingLegendaryBirds:
    ActivateRoamingPokemon ROAMING_SLOT_MOLTRES
    ActivateRoamingPokemon ROAMING_SLOT_ZAPDOS
    ActivateRoamingPokemon ROAMING_SLOT_ARTICUNO
    SetFlag FLAG_ACTIVATED_ROAMING_LEGENDARY_BIRDS
    Message EternaCitySouthHouse_Text_SightingsOfLegendaryBirds
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_TryReactivateRoamingLegendaryBirds:
    CallIfEq VAR_ROAMING_MOLTRES_STATE, ROAMER_STATE_RESET, EternaCitySouthHouse_ReactivateRoamingMoltres
    CallIfEq VAR_ROAMING_ZAPDOS_STATE, ROAMER_STATE_RESET, EternaCitySouthHouse_ReactivateRoamingZapdos
    CallIfEq VAR_ROAMING_ARTICUNO_STATE, ROAMER_STATE_RESET, EternaCitySouthHouse_ReactivateRoamingArticuno
    Message EternaCitySouthHouse_Text_LegendaryBirdsExtremelyRare
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_ReactivateRoamingMoltres:
    SetVar VAR_ROAMING_MOLTRES_STATE, ROAMER_STATE_ROAMING
    ActivateRoamingPokemon ROAMING_SLOT_MOLTRES
    Return

EternaCitySouthHouse_ReactivateRoamingZapdos:
    SetVar VAR_ROAMING_ZAPDOS_STATE, ROAMER_STATE_ROAMING
    ActivateRoamingPokemon ROAMING_SLOT_ZAPDOS
    Return

EternaCitySouthHouse_ReactivateRoamingArticuno:
    SetVar VAR_ROAMING_ARTICUNO_STATE, ROAMER_STATE_ROAMING
    ActivateRoamingPokemon ROAMING_SLOT_ARTICUNO
    Return

EternaCitySouthHouse_CaughtAllRoamingLegendaryBirds:
    Message EternaCitySouthHouse_Text_YouveCaughtLegendaryBirds
    SetFlag FLAG_CAUGHT_ROAMING_LEGENDARY_BIRDS
    CallCommonScript PokedexRatings_CheckNationalDex
    End

EternaCitySouthHouse_PokedexRatingsCheckOak2:
    CallCommonScript PokedexRatings_CheckOak
    End

EternaCitySouthHouse_PostgameMenu:
    BufferPlayerName 0
    Message EternaCitySouthHouse_Text_Imported_019
    InitLocalTextMenu 31, 9, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm EternaCitySouthHouse_Text_Imported_020, 0
    AddMenuEntryImm EternaCitySouthHouse_Text_Imported_021, 1
    AddMenuEntryImm EternaCitySouthHouse_Text_Imported_022, 2
    ShowMenu
    GoToIfEq VAR_RESULT, 0, EternaCitySouthHouse_PostgamePokedex
    GoToIfEq VAR_RESULT, 1, EternaCitySouthHouse_LegendaryMenu
    Message EternaCitySouthHouse_Text_Imported_023
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_PostgamePokedex:
    CallCommonScript PokedexRatings_CheckOak
    End

EternaCitySouthHouse_LegendaryMenu:
    Message EternaCitySouthHouse_Text_Imported_018
    InitLocalTextMenu 31, 9, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm EternaCitySouthHouse_Text_Imported_025, 0
    AddMenuEntryImm EternaCitySouthHouse_Text_Imported_026, 1
    AddMenuEntryImm EternaCitySouthHouse_Text_Imported_027, 2
    ShowMenu
    GoToIfEq VAR_RESULT, 0, EternaCitySouthHouse_LegendaryGeneral
    GoToIfEq VAR_RESULT, 1, EternaCitySouthHouse_LegendaryQuests
    Message EternaCitySouthHouse_Text_Imported_039
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_LegendaryGeneral:
    GetRandom VAR_RESULT, 2
    GoToIfEq VAR_RESULT, 0, EternaCitySouthHouse_LegendaryBirdLore
    Message EternaCitySouthHouse_Text_Imported_029
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_LegendaryBirdLore:
    Message EternaCitySouthHouse_Text_Imported_028
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_LegendaryQuests:
    GoToIfUnset 0x0A41, EternaCitySouthHouse_CheckKantoBirds
    GoTo EternaCitySouthHouse_CheckJohtoBeasts
    End

EternaCitySouthHouse_CheckKantoBirds:
    FindPartySlotWithSpecies VAR_0x8004, SPECIES_ARTICUNO
    GoToIfEq VAR_0x8004, PARTY_SLOT_NONE, EternaCitySouthHouse_KantoQuestUnavailable
    FindPartySlotWithSpecies VAR_0x8004, SPECIES_ZAPDOS
    GoToIfEq VAR_0x8004, PARTY_SLOT_NONE, EternaCitySouthHouse_KantoQuestUnavailable
    FindPartySlotWithSpecies VAR_0x8004, SPECIES_MOLTRES
    GoToIfEq VAR_0x8004, PARTY_SLOT_NONE, EternaCitySouthHouse_KantoQuestUnavailable
    Message EternaCitySouthHouse_Text_Imported_031
    Message EternaCitySouthHouse_Text_Imported_032
    SetVar VAR_0x8004, ITEM_POINT_CARD
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, EternaCitySouthHouse_BagIsFull
    Message EternaCitySouthHouse_Text_Imported_033
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x0A41
    Message EternaCitySouthHouse_Text_Imported_034
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_KantoQuestUnavailable:
    Message EternaCitySouthHouse_Text_Imported_030
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_CheckJohtoBeasts:
    GoToIfSet 0x0A42, EternaCitySouthHouse_QuestsComplete
    FindPartySlotWithSpecies VAR_0x8004, SPECIES_RAIKOU
    GoToIfEq VAR_0x8004, PARTY_SLOT_NONE, EternaCitySouthHouse_JohtoQuestUnavailable
    FindPartySlotWithSpecies VAR_0x8004, SPECIES_ENTEI
    GoToIfEq VAR_0x8004, PARTY_SLOT_NONE, EternaCitySouthHouse_JohtoQuestUnavailable
    FindPartySlotWithSpecies VAR_0x8004, SPECIES_SUICUNE
    GoToIfEq VAR_0x8004, PARTY_SLOT_NONE, EternaCitySouthHouse_JohtoQuestUnavailable
    Message EternaCitySouthHouse_Text_Imported_036
    SetVar VAR_0x8004, ITEM_RULE_BOOK
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, EternaCitySouthHouse_BagIsFull
    Message EternaCitySouthHouse_Text_Imported_037
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x0A42
    Message EternaCitySouthHouse_Text_Imported_038
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_JohtoQuestUnavailable:
    Message EternaCitySouthHouse_Text_Imported_035
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_QuestsComplete:
    Message EternaCitySouthHouse_Text_Imported_039
    GoTo EternaCitySouthHouse_ProfOakEnd
    End

EternaCitySouthHouse_CheckCaughtAllRoamingLegendaryBirds:
    GoToIfNe VAR_ROAMING_MOLTRES_STATE, ROAMER_STATE_CAPTURED, EternaCitySouthHouse_DidNotCatchAllRoamingLegendaryBirds
    GoToIfNe VAR_ROAMING_ZAPDOS_STATE, ROAMER_STATE_CAPTURED, EternaCitySouthHouse_DidNotCatchAllRoamingLegendaryBirds
    GoToIfNe VAR_ROAMING_ARTICUNO_STATE, ROAMER_STATE_CAPTURED, EternaCitySouthHouse_DidNotCatchAllRoamingLegendaryBirds
    SetVar VAR_RESULT, TRUE
    Return

EternaCitySouthHouse_DidNotCatchAllRoamingLegendaryBirds:
    SetVar VAR_RESULT, FALSE
    Return

EternaCitySouthHouse_ProfOakEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
EternaCitySouthHouse_Movement_EmoteExclamationMark:
    EmoteExclamationMark
    EndMovement
