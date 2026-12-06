#include "macros/scrcmd.inc"
#include "res/text/bank/floaroma_town_southeast_house.h"


    ScriptEntry FloaromaTownSoutheastHouse_ItemFanatic
    ScriptEntry FloaromaTownSoutheastHouse_AceTrainerF
    ScriptEntryEnd

FloaromaTownSoutheastHouse_ItemFanatic:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticIntro
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticShowPokemon
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_0x8000
    ReturnToField
    FadeScreenIn
    WaitFadeScreen
    GoToIfEq VAR_0x8000, PARTY_SLOT_NONE, FloaromaTownSoutheastHouse_FanaticEnd
    GetPartyMonSpecies VAR_0x8000, VAR_0x8001
    BufferSpeciesNameFromVar 0, VAR_0x8001, 0, 0
    GoToIfEq VAR_0x8001, SPECIES_PIKACHU, FloaromaTownSoutheastHouse_Pikachu
    GoToIfEq VAR_0x8001, SPECIES_FARFETCHD, FloaromaTownSoutheastHouse_Farfetchd
    GoToIfEq VAR_0x8001, SPECIES_CUBONE, FloaromaTownSoutheastHouse_Cubone
    GoToIfEq VAR_0x8001, SPECIES_MAROWAK, FloaromaTownSoutheastHouse_Cubone
    GoToIfEq VAR_0x8001, SPECIES_CHANSEY, FloaromaTownSoutheastHouse_Chansey
    GoToIfEq VAR_0x8001, SPECIES_DITTO, FloaromaTownSoutheastHouse_Ditto
    GoToIfEq VAR_0x8001, SPECIES_CLAMPERL, FloaromaTownSoutheastHouse_Clamperl
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticNoItem
    GoTo FloaromaTownSoutheastHouse_FanaticEnd
    End

FloaromaTownSoutheastHouse_Pikachu:
    GoToIfSet FLAG_GAVE_ITEM_FANATIC_PIKACHU, FloaromaTownSoutheastHouse_FanaticAlreadyGiven
    SetVar VAR_0x8004, ITEM_LIGHT_BALL
    GoTo FloaromaTownSoutheastHouse_FanaticGiveSingle
FloaromaTownSoutheastHouse_Farfetchd:
    GoToIfSet FLAG_GAVE_ITEM_FANATIC_FARFETCHD, FloaromaTownSoutheastHouse_FanaticAlreadyGiven
    SetVar VAR_0x8004, ITEM_STICK
    GoTo FloaromaTownSoutheastHouse_FanaticGiveSingle
FloaromaTownSoutheastHouse_Cubone:
    GoToIfSet FLAG_GAVE_ITEM_FANATIC_CUBONE, FloaromaTownSoutheastHouse_FanaticAlreadyGiven
    SetVar VAR_0x8004, ITEM_THICK_CLUB
    GoTo FloaromaTownSoutheastHouse_FanaticGiveSingle
FloaromaTownSoutheastHouse_Chansey:
    GoToIfSet FLAG_GAVE_ITEM_FANATIC_CHANSEY, FloaromaTownSoutheastHouse_FanaticAlreadyGiven
    SetVar VAR_0x8004, ITEM_LUCKY_PUNCH
    GoTo FloaromaTownSoutheastHouse_FanaticGiveSingle
FloaromaTownSoutheastHouse_FanaticGiveSingle:
    GoToIfCannotFitItem VAR_0x8004, 1, VAR_RESULT, FloaromaTownSoutheastHouse_FanaticBagFull
    BufferItemNameWithArticle 1, VAR_0x8004
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticFoundItem
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    GoToIfEq VAR_0x8001, SPECIES_PIKACHU, FloaromaTownSoutheastHouse_FanaticSetPikachuFlag
    GoToIfEq VAR_0x8001, SPECIES_FARFETCHD, FloaromaTownSoutheastHouse_FanaticSetFarfetchdFlag
    GoToIfEq VAR_0x8001, SPECIES_CUBONE, FloaromaTownSoutheastHouse_FanaticSetCuboneFlag
    GoTo FloaromaTownSoutheastHouse_FanaticSetChanseyFlag
FloaromaTownSoutheastHouse_FanaticSetPikachuFlag:
    SetFlag FLAG_GAVE_ITEM_FANATIC_PIKACHU
    GoTo FloaromaTownSoutheastHouse_FanaticComeAgain
FloaromaTownSoutheastHouse_FanaticSetFarfetchdFlag:
    SetFlag FLAG_GAVE_ITEM_FANATIC_FARFETCHD
    GoTo FloaromaTownSoutheastHouse_FanaticComeAgain
FloaromaTownSoutheastHouse_FanaticSetCuboneFlag:
    SetFlag FLAG_GAVE_ITEM_FANATIC_CUBONE
    GoTo FloaromaTownSoutheastHouse_FanaticComeAgain
FloaromaTownSoutheastHouse_FanaticSetChanseyFlag:
    SetFlag FLAG_GAVE_ITEM_FANATIC_CHANSEY
    GoTo FloaromaTownSoutheastHouse_FanaticComeAgain
    End

FloaromaTownSoutheastHouse_Ditto:
    GoToIfSet FLAG_GAVE_ITEM_FANATIC_DITTO, FloaromaTownSoutheastHouse_FanaticTwoItemsAlreadyGiven
    GoToIfCannotFitItem ITEM_QUICK_POWDER, 1, VAR_RESULT, FloaromaTownSoutheastHouse_FanaticBagFull
    GoToIfCannotFitItem ITEM_METAL_POWDER, 1, VAR_RESULT, FloaromaTownSoutheastHouse_FanaticBagFull
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticTwoItems
    SetVar VAR_0x8004, ITEM_QUICK_POWDER
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_0x8004, ITEM_METAL_POWDER
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_GAVE_ITEM_FANATIC_DITTO
    GoTo FloaromaTownSoutheastHouse_FanaticComeAgain
    End
FloaromaTownSoutheastHouse_Clamperl:
    GoToIfSet FLAG_GAVE_ITEM_FANATIC_CLAMPERL, FloaromaTownSoutheastHouse_FanaticTwoItemsAlreadyGiven
    GoToIfCannotFitItem ITEM_DEEPSEATOOTH, 1, VAR_RESULT, FloaromaTownSoutheastHouse_FanaticBagFull
    GoToIfCannotFitItem ITEM_DEEPSEASCALE, 1, VAR_RESULT, FloaromaTownSoutheastHouse_FanaticBagFull
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticTwoItems
    SetVar VAR_0x8004, ITEM_DEEPSEATOOTH
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetVar VAR_0x8004, ITEM_DEEPSEASCALE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_GAVE_ITEM_FANATIC_CLAMPERL
    GoTo FloaromaTownSoutheastHouse_FanaticComeAgain
    End

FloaromaTownSoutheastHouse_FanaticAlreadyGiven:
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticAlreadyGiven
    GoTo FloaromaTownSoutheastHouse_FanaticEnd
FloaromaTownSoutheastHouse_FanaticTwoItemsAlreadyGiven:
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticTwoItemsAlreadyGiven
    GoTo FloaromaTownSoutheastHouse_FanaticEnd
FloaromaTownSoutheastHouse_FanaticBagFull:
    CallCommonScript CommonScript_BagIsFull
    GoTo FloaromaTownSoutheastHouse_FanaticEnd
FloaromaTownSoutheastHouse_FanaticComeAgain:
    Message FloaromaTownSoutheastHouse_Text_ItemFanaticComeAgain
FloaromaTownSoutheastHouse_FanaticEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownSoutheastHouse_AceTrainerF:
    NPCMessage FloaromaTownSoutheastHouse_Text_PokemonHaveAcuteSmell
    End
