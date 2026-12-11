#include "macros/scrcmd.inc"
#include "res/text/bank/fullmoon_island_forest.h"
#include "res/field/maps/locals/fullmoon_island_forest.h"


    ScriptEntry FullmoonIslandForest_Dummy1
    ScriptEntry FullmoonIslandForest_Cresselia
    ScriptEntry FullmoonIslandForest_MysteriousRock
    ScriptEntryEnd

FullmoonIslandForest_Dummy1:
    End

FullmoonIslandForest_Cresselia:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    DrawPokemonPreview SPECIES_CRESSELIA, GENDER_FEMALE
    WaitABPress
    RemovePokemonPreview
    PlayCry SPECIES_CRESSELIA
    GetPlayerDir VAR_RESULT
    CallIfEq VAR_RESULT, DIR_NORTH, FullmoonIslandForest_CresseliaMoveAwayForLunarWing
    ReleaseObject LOCALID_CRESSELIA
    FlickerObject LOCALID_CRESSELIA, 6, 8
    LockObject LOCALID_CRESSELIA
    SetFlag FLAG_HIDE_FULLMOON_ISLAND_FOREST_CRESSELIA
    RemoveObject LOCALID_CRESSELIA
    ActivateRoamingPokemon ROAMING_SLOT_CRESSELIA
    GoToIfEq VAR_ROAMING_CRESSELIA_STATE, ROAMER_STATE_RESET, FullmoonIslandForest_ResetCresseliaRoamingState
    ClearFlag FLAG_OBTAINED_FULLMOON_ISLAND_FOREST_LUNAR_WING
    AddObject LOCALID_ITEM_LUNAR_WING
    SetFlag FLAG_MET_CRESSELIA
    Message FullmoonIslandForest_Text_SomethingSparkling
    WaitButton
    CloseMessage
    ReleaseAll
    End

FullmoonIslandForest_ResetCresseliaRoamingState:
    SetVar VAR_ROAMING_CRESSELIA_STATE, ROAMER_STATE_ROAMING
    ReleaseAll
    End

FullmoonIslandForest_CresseliaMoveAwayForLunarWing:
    SetObjectEventPos LOCALID_ITEM_LUNAR_WING, 16, 14
    ApplyMovement LOCALID_CRESSELIA, FullmoonIslandForest_Movement_CresseliaMoveBackNorth
    WaitMovement
    Return

FullmoonIslandForest_MysteriousRock:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, DIR_NORTH, FullmoonIslandForest_MysteriousRockFront
    Message FullmoonIslandForest_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockFront:
    Message FullmoonIslandForest_Text_Imported_003
    CheckItem ITEM_SOUL_DEW, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, FullmoonIslandForest_MysteriousRockNoSoulDew
    Message FullmoonIslandForest_Text_Imported_004
    Message FullmoonIslandForest_Text_Imported_007
    InitLocalTextMenu 30, 11, 0, VAR_RESULT
    AddMenuEntryImm FullmoonIslandForest_Text_Imported_008, 0
    AddMenuEntryImm FullmoonIslandForest_Text_Imported_009, 1
    AddMenuEntryImm FullmoonIslandForest_Text_Imported_010, 2
    ShowMenu
    GoToIfEq VAR_RESULT, 0, FullmoonIslandForest_MysteriousRockLatias
    GoToIfEq VAR_RESULT, 1, FullmoonIslandForest_MysteriousRockLatios
    Message FullmoonIslandForest_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockNoSoulDew:
    Message FullmoonIslandForest_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockLatias:
    GoToIfSet FLAG_UNK_0x0A38, FullmoonIslandForest_MysteriousRockLatiasAlreadyCaught
    CloseMessage
    PlayCry SPECIES_LATIAS
    WaitCry
    StartLegendaryBattle SPECIES_LATIAS, 68
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, FullmoonIslandForest_MysteriousRockLost
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, FullmoonIslandForest_MysteriousRockEscaped
    SetFlag FLAG_UNK_0x0A38
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockLatiasAlreadyCaught:
    Message FullmoonIslandForest_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockLatios:
    GoToIfSet FLAG_UNK_0x0A39, FullmoonIslandForest_MysteriousRockLatiosAlreadyCaught
    CloseMessage
    PlayCry SPECIES_LATIOS
    WaitCry
    StartLegendaryBattle SPECIES_LATIOS, 68
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, FullmoonIslandForest_MysteriousRockLost
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, FullmoonIslandForest_MysteriousRockEscaped
    SetFlag FLAG_UNK_0x0A39
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockLatiosAlreadyCaught:
    Message FullmoonIslandForest_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockEscaped:
    Message FullmoonIslandForest_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockLost:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
FullmoonIslandForest_Movement_CresseliaMoveBackNorth:
    LockDir
    WalkNormalNorth
    UnlockDir
    EndMovement
