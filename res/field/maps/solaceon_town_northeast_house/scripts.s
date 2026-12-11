#include "macros/scrcmd.inc"
#include "res/text/bank/solaceon_town_northeast_house.h"


    ScriptEntry SolaceonTownNortheastHouse_PokemonBreederF
    ScriptEntry SolaceonTownNortheastHouse_Cowgirl
    ScriptEntry SolaceonTownNortheastHouse_WishSocialite
    ScriptEntryEnd

SolaceonTownNortheastHouse_PokemonBreederF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GetFirstNonEggInParty VAR_RESULT
    GetPartyMonNature VAR_0x8004, VAR_RESULT
    BufferNatureName 0, VAR_0x8004
    Message SolaceonTownNortheastHouse_Text_YourPokemonHasThisNature
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonTownNortheastHouse_Cowgirl:
    NPCMessage SolaceonTownNortheastHouse_Text_ThisAreaHadManyPokemon
    End

SolaceonTownNortheastHouse_WishSocialite:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08DB, SolaceonTownNortheastHouse_WishSocialiteAlreadyHelped
    Message SolaceonTownNortheastHouse_Text_Imported_002
    CheckPartyHasSpecies VAR_0x800C, SPECIES_PONYTA
    GoToIfEq VAR_0x800C, TRUE, SolaceonTownNortheastHouse_WishSocialitePonyta
    CheckPartyHasSpecies VAR_0x800C, SPECIES_RAPIDASH
    GoToIfEq VAR_0x800C, TRUE, SolaceonTownNortheastHouse_WishSocialiteRapidash
    CheckPartyHasSpecies VAR_0x800C, SPECIES_MOLTRES
    GoToIfEq VAR_0x800C, TRUE, SolaceonTownNortheastHouse_WishSocialiteMoltres
    CheckPartyHasSpecies VAR_0x800C, SPECIES_QUILAVA
    GoToIfEq VAR_0x800C, TRUE, SolaceonTownNortheastHouse_WishSocialiteQuilava
    CheckPartyHasSpecies VAR_0x800C, SPECIES_INFERNAPE
    GoToIfEq VAR_0x800C, TRUE, SolaceonTownNortheastHouse_WishSocialiteInfernape
    CheckPartyHasSpecies VAR_0x800C, SPECIES_MAGMAR
    GoToIfEq VAR_0x800C, TRUE, SolaceonTownNortheastHouse_WishSocialiteMagmar
    CheckPartyHasSpecies VAR_0x800C, SPECIES_SLUGMA
    GoToIfEq VAR_0x800C, TRUE, SolaceonTownNortheastHouse_WishSocialiteSlugma
    CheckPartyHasSpecies VAR_0x800C, SPECIES_MAGMORTAR
    GoToIfEq VAR_0x800C, TRUE, SolaceonTownNortheastHouse_WishSocialiteMagmortar
    Message SolaceonTownNortheastHouse_Text_Imported_013
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonTownNortheastHouse_WishSocialiteShowedPokemon:
    Message SolaceonTownNortheastHouse_Text_Imported_011
    CloseMessage
    WaitTime 10, VAR_0x800C
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    PlayCry SPECIES_JIRACHI
    WaitCry
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Message SolaceonTownNortheastHouse_Text_Imported_015
    WaitButton
    CloseMessage
    SetFlag 0x08DB
    ReleaseAll
    End

SolaceonTownNortheastHouse_WishSocialitePonyta:
    Message SolaceonTownNortheastHouse_Text_Imported_003
    GoTo SolaceonTownNortheastHouse_WishSocialiteShowedPokemon

SolaceonTownNortheastHouse_WishSocialiteRapidash:
    Message SolaceonTownNortheastHouse_Text_Imported_004
    GoTo SolaceonTownNortheastHouse_WishSocialiteShowedPokemon

SolaceonTownNortheastHouse_WishSocialiteMoltres:
    Message SolaceonTownNortheastHouse_Text_Imported_006
    GoTo SolaceonTownNortheastHouse_WishSocialiteShowedPokemon

SolaceonTownNortheastHouse_WishSocialiteQuilava:
    Message SolaceonTownNortheastHouse_Text_Imported_007
    GoTo SolaceonTownNortheastHouse_WishSocialiteShowedPokemon

SolaceonTownNortheastHouse_WishSocialiteInfernape:
    Message SolaceonTownNortheastHouse_Text_Imported_009
    GoTo SolaceonTownNortheastHouse_WishSocialiteShowedPokemon

SolaceonTownNortheastHouse_WishSocialiteReject:
    Message SolaceonTownNortheastHouse_Text_Imported_012
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonTownNortheastHouse_WishSocialiteMagmar:
    Message SolaceonTownNortheastHouse_Text_Imported_005
    GoTo SolaceonTownNortheastHouse_WishSocialiteReject

SolaceonTownNortheastHouse_WishSocialiteSlugma:
    Message SolaceonTownNortheastHouse_Text_Imported_008
    GoTo SolaceonTownNortheastHouse_WishSocialiteReject

SolaceonTownNortheastHouse_WishSocialiteMagmortar:
    Message SolaceonTownNortheastHouse_Text_Imported_010
    GoTo SolaceonTownNortheastHouse_WishSocialiteReject

SolaceonTownNortheastHouse_WishSocialiteAlreadyHelped:
    Message SolaceonTownNortheastHouse_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
