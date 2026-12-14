#include "macros/scrcmd.inc"
#include "res/text/bank/floaroma_town_southeast_house.h"


    ScriptEntry FloaromaTownSoutheastHouse_ItemFanatic
    ScriptEntry FloaromaTownSoutheastHouse_AceTrainerF
    ScriptEntry FloaromaTownSoutheastHouse_ItemFanaticTrainer
    ScriptEntryEnd

FloaromaTownSoutheastHouse_ItemFanatic:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08BB, FloaromaTownSoutheastHouse_ItemFanaticPostIntro
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticIntro
    WaitButton
    CloseMessage
    SetFlag 0x08BB
    ReleaseAll
    End

FloaromaTownSoutheastHouse_AceTrainerF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticMarowakRegionalForm
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownSoutheastHouse_ItemFanaticTrainer:
    StartTrainerBattle 404
    ReleaseAll
    End

FloaromaTownSoutheastHouse_ItemFanaticPostIntro:
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticShowPokemon
    SetVar VAR_0x8008, SPECIES_PIKACHU
    CheckPartyHasSpecies VAR_0x800C, VAR_0x8008
    GoToIfEq VAR_0x800C, TRUE, FloaromaTownSoutheastHouse_ItemFanaticPikachu
    SetVar VAR_0x8008, SPECIES_FARFETCHD
    CheckPartyHasSpecies VAR_0x800C, VAR_0x8008
    GoToIfEq VAR_0x800C, TRUE, FloaromaTownSoutheastHouse_ItemFanaticFarfetchd
    SetVar VAR_0x8008, SPECIES_CUBONE
    CheckPartyHasSpecies VAR_0x800C, VAR_0x8008
    GoToIfEq VAR_0x800C, TRUE, FloaromaTownSoutheastHouse_ItemFanaticCubone
    SetVar VAR_0x8008, SPECIES_MAROWAK
    CheckPartyHasSpecies VAR_0x800C, VAR_0x8008
    GoToIfEq VAR_0x800C, TRUE, FloaromaTownSoutheastHouse_ItemFanaticCubone
    SetVar VAR_0x8008, SPECIES_CHANSEY
    CheckPartyHasSpecies VAR_0x800C, VAR_0x8008
    GoToIfEq VAR_0x800C, TRUE, FloaromaTownSoutheastHouse_ItemFanaticChansey
    SetVar VAR_0x8008, SPECIES_DITTO
    CheckPartyHasSpecies VAR_0x800C, VAR_0x8008
    GoToIfEq VAR_0x800C, TRUE, FloaromaTownSoutheastHouse_ItemFanaticDitto
    SetVar VAR_0x8008, SPECIES_CLAMPERL
    CheckPartyHasSpecies VAR_0x800C, VAR_0x8008
    GoToIfEq VAR_0x800C, TRUE, FloaromaTownSoutheastHouse_ItemFanaticClamperl
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticNoEligiblePokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownSoutheastHouse_ItemFanaticPikachu:
    GoToIfSet 0x08BC, FloaromaTownSoutheastHouse_ItemFanaticTwoItemsAlreadyGiven
    SetVar VAR_0x8004, ITEM_LIGHT_BALL
    SetFlag 0x08BC
    GoTo FloaromaTownSoutheastHouse_ItemFanaticGiveSingle

FloaromaTownSoutheastHouse_ItemFanaticFarfetchd:
    GoToIfSet 0x08BD, FloaromaTownSoutheastHouse_ItemFanaticTwoItemsAlreadyGiven
    SetVar VAR_0x8004, ITEM_STICK
    SetFlag 0x08BD
    GoTo FloaromaTownSoutheastHouse_ItemFanaticGiveSingle

FloaromaTownSoutheastHouse_ItemFanaticCubone:
    GoToIfSet 0x08BE, FloaromaTownSoutheastHouse_ItemFanaticTwoItemsAlreadyGiven
    SetVar VAR_0x8004, ITEM_THICK_CLUB
    SetFlag 0x08BE
    GoTo FloaromaTownSoutheastHouse_ItemFanaticGiveSingle

FloaromaTownSoutheastHouse_ItemFanaticChansey:
    GoToIfSet 0x08BF, FloaromaTownSoutheastHouse_ItemFanaticTwoItemsAlreadyGiven
    SetVar VAR_0x8004, ITEM_LUCKY_PUNCH
    SetFlag 0x08BF
    GoTo FloaromaTownSoutheastHouse_ItemFanaticGiveSingle

FloaromaTownSoutheastHouse_ItemFanaticDitto:
    GoToIfSet 0x08C0, FloaromaTownSoutheastHouse_ItemFanaticTwoItemsAlreadyGiven
    SetFlag 0x08C0
    BufferSpeciesNameFromVar 0, VAR_0x8008, 0, 0
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticTwoItems
    SetVar VAR_0x8004, ITEM_METAL_POWDER
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_0x8004, ITEM_QUICK_POWDER
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticComeAgain
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownSoutheastHouse_ItemFanaticClamperl:
    GoToIfSet 0x08C1, FloaromaTownSoutheastHouse_ItemFanaticTwoItemsAlreadyGiven
    SetFlag 0x08C1
    BufferSpeciesNameFromVar 0, VAR_0x8008, 0, 0
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticTwoItems
    SetVar VAR_0x8004, ITEM_DEEPSEATOOTH
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_0x8004, ITEM_DEEPSEASCALE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticComeAgain
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownSoutheastHouse_ItemFanaticTwoItemsAlreadyGiven:
    BufferSpeciesNameFromVar 0, VAR_0x8008, 0, 0
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticTwoItemsAlreadyGiven
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownSoutheastHouse_ItemFanaticGiveSingle:
    BufferSpeciesNameFromVar 0, VAR_0x8008, 0, 0
    BufferItemName 1, VAR_0x8004
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticFoundItem
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticComeAgain
    WaitButton
    CloseMessage
    ReleaseAll
    End
