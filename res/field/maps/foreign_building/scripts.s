#include "macros/scrcmd.inc"
#include "res/text/bank/foreign_building.h"


    ScriptEntry ForeignBuilding_OldWoman
    ScriptEntry ForeignBuilding_OldMan
    ScriptEntry ForeignBuilding_AceTrainerM
    ScriptEntry ForeignBuilding_BreederF
    ScriptEntry ForeignBuilding_BreederM
    ScriptEntry ForeignBuilding_NinjaBoy
    ScriptEntry ForeignBuilding_ExpertM
    ScriptEntry ForeignBuilding_Psychic
    ScriptEntry ForeignBuilding_Lady
    ScriptEntry ForeignBuilding_PokefanF
    ScriptEntry ForeignBuilding_ScientistF
    ScriptEntry ForeignBuilding_AceTrainerF
    ScriptEntryEnd

ForeignBuilding_OldWoman:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfUnset FLAG_GAME_COMPLETED, ForeignBuilding_OldWomanBeforeChampion
    ClearFlag FLAG_UNK_0x0A27
    CheckItem ITEM_FLAME_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_SPLASH_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_ZAP_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_MEADOW_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_ICICLE_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_FIST_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_TOXIC_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_EARTH_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_SKY_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_MIND_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_INSECT_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_STONE_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_SPOOKY_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_DRACO_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_DREAD_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    CheckItem ITEM_IRON_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlates
    Message ForeignBuilding_Text_Imported_027
    WaitButton
    CheckNationalDexCompleted VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanNeedsDex
    CheckItem ITEM_AZURE_FLUTE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, ForeignBuilding_OldWomanHasFlute
    SetVar VAR_0x8004, ITEM_AZURE_FLUTE
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, ForeignBuilding_OldWomanBagFull
    CallCommonScript CommonScript_AddItemQuantity
    Message ForeignBuilding_Text_Imported_029
    WaitButton
    GoTo ForeignBuilding_OldWomanRelease

ForeignBuilding_OldWomanBeforeChampion:
    Message ForeignBuilding_Text_Imported_024
    WaitButton
    Message ForeignBuilding_Text_Imported_025
    WaitButton
    Message ForeignBuilding_Text_Imported_026
    WaitButton
    GoTo ForeignBuilding_OldWomanRelease

ForeignBuilding_OldWomanMissingPlates:
    Message ForeignBuilding_Text_Imported_026
    WaitButton
    GoTo ForeignBuilding_OldWomanRelease

ForeignBuilding_OldWomanNeedsDex:
    Message ForeignBuilding_Text_Imported_030
    WaitButton
    GoTo ForeignBuilding_OldWomanRelease

ForeignBuilding_OldWomanHasFlute:
    Message ForeignBuilding_Text_Imported_028
    WaitButton
    GoTo ForeignBuilding_OldWomanRelease

ForeignBuilding_OldWomanBagFull:
    CallCommonScript CommonScript_BagIsFull
    GoTo ForeignBuilding_OldWomanRelease

ForeignBuilding_OldWomanRelease:
    CloseMessage
    ReleaseAll
    End

ForeignBuilding_OldMan:
    NPCMessage ForeignBuilding_Text_CraftingFatiguesOnesSpirit
    End

ForeignBuilding_AceTrainerM:
    NPCMessage ForeignBuilding_Text_TheStrongMustShowRestraint
    End

ForeignBuilding_BreederF:
    NPCMessage ForeignBuilding_Text_WordsThatNotEveryoneCanDescribe
    End

ForeignBuilding_BreederM:
    NPCMessage ForeignBuilding_Text_OnlyNaturalWeAreDifferent
    End

ForeignBuilding_NinjaBoy:
    NPCMessage ForeignBuilding_Text_ItMakesEveryoneComeTogether
    End

ForeignBuilding_ExpertM:
    NPCMessage ForeignBuilding_Text_TheStrongMustShowRestraint
    End

ForeignBuilding_Psychic:
    NPCMessage ForeignBuilding_Text_WeCannotReadMinds
    End

ForeignBuilding_Lady:
    NPCMessage ForeignBuilding_Text_BalanceIsWhatsNeeded
    End

ForeignBuilding_PokefanF:
    NPCMessage ForeignBuilding_Text_OnlyNaturalWeAreDifferent
    End

ForeignBuilding_ScientistF:
    NPCMessage ForeignBuilding_Text_Imported_021
    End

ForeignBuilding_AceTrainerF:
    NPCMessage ForeignBuilding_Text_Imported_020
    End

    .balign 4, 0
