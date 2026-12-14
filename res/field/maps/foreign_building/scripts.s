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
    GoToIfSet 0x08F0, ForeignBuilding_OldWomanHasFlute
    GoToIfSet 0x090A, ForeignBuilding_OldWomanNationalDex
    GoToIfSet 0x08EF, ForeignBuilding_OldWomanCheckPlates
    Message ForeignBuilding_Text_Imported_024
    WaitButton
    CloseMessage
    GoToIfSet FLAG_GAME_COMPLETED, ForeignBuilding_OldWomanAlreadyActivated
    ReleaseAll
    End

ForeignBuilding_OldMan:
    NPCMessage ForeignBuilding_Text_Imported_019
    End

ForeignBuilding_AceTrainerM:
    NPCMessage ForeignBuilding_Text_Imported_020
    End

ForeignBuilding_BreederF:
    NPCMessage ForeignBuilding_Text_Imported_021
    End

ForeignBuilding_BreederM:
    NPCMessage ForeignBuilding_Text_Imported_022
    End

ForeignBuilding_NinjaBoy:
    NPCMessage ForeignBuilding_Text_OnlyNaturalWeAreDifferent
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
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08A8, ForeignBuilding_PokefanFAlreadyGaveTM
    Message ForeignBuilding_Text_Imported_016
    SetVar VAR_0x8004, ITEM_TM44
    SetVar VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08A8
    Message ForeignBuilding_Text_Imported_017
    WaitButton
    CloseMessage
    ReleaseAll
    End

ForeignBuilding_ScientistF:
    NPCMessage ForeignBuilding_Text_Imported_023
    End

ForeignBuilding_AceTrainerF:
    NPCMessage ForeignBuilding_Text_Imported_010
    End

ForeignBuilding_OldWomanHasFlute:
    Message ForeignBuilding_Text_Imported_028
    WaitButton
    CloseMessage
    ReleaseAll
    End

ForeignBuilding_OldWomanCheckPlates:
    Message ForeignBuilding_Text_Imported_026
    WaitButton
    CloseMessage
    CheckItem ITEM_FLAME_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_SPLASH_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_ZAP_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_MEADOW_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_ICICLE_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_FIST_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_TOXIC_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_EARTH_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_SKY_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_MIND_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_INSECT_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_STONE_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_SPOOKY_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_DRACO_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_DREAD_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    CheckItem ITEM_IRON_PLATE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    ApplyMovement 0, ForeignBuilding_Movement_Exclamation
    WaitMovement
    Message ForeignBuilding_Text_Imported_027
    Message ForeignBuilding_Text_Imported_030
    WaitButton
    CloseMessage
    SetFlag 0x090A
    ReleaseAll
    End

ForeignBuilding_OldWomanAlreadyActivated:
    ApplyMovement 0, ForeignBuilding_Movement_Exclamation
    WaitMovement
    Message ForeignBuilding_Text_Imported_025
    Message ForeignBuilding_Text_Imported_026
    WaitButton
    CloseMessage
    SetFlag 0x08EF
    ClearFlag FLAG_UNK_0x0A27
    ReleaseAll
    End

ForeignBuilding_PokefanFAlreadyGaveTM:
    Message ForeignBuilding_Text_Imported_017
    WaitButton
    CloseMessage
    ReleaseAll
    End

ForeignBuilding_OldWomanMissingPlate:
    ReleaseAll
    End

ForeignBuilding_OldWomanNationalDex:
    Message ForeignBuilding_Text_Imported_030
    WaitButton
    CloseMessage
    CheckNationalDexCompleted VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, ForeignBuilding_OldWomanMissingPlate
    ApplyMovement 0, ForeignBuilding_Movement_Exclamation
    WaitMovement
    Message ForeignBuilding_Text_Imported_029
    SetVar VAR_0x8004, ITEM_AZURE_FLUTE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message ForeignBuilding_Text_Imported_028
    WaitButton
    CloseMessage
    SetFlag 0x08F0
    ReleaseAll
    End

    .balign 4, 0
ForeignBuilding_Movement_Exclamation:
    EmoteExclamationMark
    Delay8 1
    EndMovement
