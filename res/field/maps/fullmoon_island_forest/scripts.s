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
    PlayCry SPECIES_CRESSELIA
    Message FullmoonIslandForest_Text_Imported_001
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_CRESSELIA, 68
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, FullmoonIslandForest_BlackOut
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, FullmoonIslandForest_CresseliaEscaped
    RemoveObject LOCALID_CRESSELIA
    SetFlag 0x024F
    SetFlag 0x011F
    Message FullmoonIslandForest_Text_SomethingSparkling
    SetVar VAR_0x8004, ITEM_LUNAR_WING
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message FullmoonIslandForest_Text_Imported_002
    CloseMessage
    FadeScreen 6, 3, 0, 0
    WaitFadeScreen
    ClearFlag 0x0452
    AddObject LOCALID_MYSTERIOUS_ROCK
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRock:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, DIR_NORTH, FullmoonIslandForest_MysteriousRockFront
    Message FullmoonIslandForest_Text_Imported_003
    WaitButton
    CloseMessage
    ReleaseAll
    End

FullmoonIslandForest_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

FullmoonIslandForest_CresseliaEscaped:
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockFront:
    Message FullmoonIslandForest_Text_Imported_006
    WaitButton
    CloseMessage
    CheckItem ITEM_SOUL_DEW, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, FullmoonIslandForest_CresseliaEscaped
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_PLAYER, FullmoonIslandForest_Movement_PlayerFaceRock
    WaitMovement
    Message FullmoonIslandForest_Text_Imported_004
    Message FullmoonIslandForest_Text_Imported_007
    InitLocalTextMenu 31, 11, 0, VAR_RESULT
    .short 0x033A
    .byte 1
    .short 0x0042
    .short 0x0008
    AddMenuEntryImm FullmoonIslandForest_Text_Imported_009, 1
    AddMenuEntryImm FullmoonIslandForest_Text_Imported_010, 2
    ShowMenu
    CloseMessage
    SetVarFromVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 0, FullmoonIslandForest_MysteriousRockLatias
    GoToIfEq VAR_0x8008, 1, FullmoonIslandForest_MysteriousRockLatios
    GoTo FullmoonIslandForest_CresseliaEscaped

FullmoonIslandForest_MysteriousRockLatias:
    WaitTime 15, VAR_RESULT
    GoToIfSet 0x0A38, FullmoonIslandForest_MysteriousRockNothingHappened
    PlayCry SPECIES_LATIAS
    Message FullmoonIslandForest_Text_Imported_005
    WaitCry
    CloseMessage
    RemoveObject LOCALID_LATIAS_PLACEHOLDER
    ClearFlag 0x0A38
    SetObjectEventPos LOCALID_LATIAS_PLACEHOLDER, 16, 6
    AddObject LOCALID_LATIAS_PLACEHOLDER
    ApplyMovement LOCALID_LATIAS_PLACEHOLDER, FullmoonIslandForest_Movement_LatiasAppear
    WaitMovement
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_LATIAS_PLACEHOLDER, FullmoonIslandForest_Movement_LatiasIdle
    WaitMovement
    PlayCry SPECIES_LATIAS
    Message FullmoonIslandForest_Text_Imported_005
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_LATIAS, 68
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, FullmoonIslandForest_BlackOut
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, FullmoonIslandForest_HideLatias
    RemoveObject LOCALID_LATIAS_PLACEHOLDER
    SetFlag 0x0A38
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockLatios:
    WaitTime 15, VAR_RESULT
    GoToIfSet 0x0A39, FullmoonIslandForest_MysteriousRockNothingHappened
    PlayCry SPECIES_LATIOS
    Message FullmoonIslandForest_Text_Imported_012
    WaitCry
    CloseMessage
    RemoveObject LOCALID_LATIOS_PLACEHOLDER
    ClearFlag 0x0A39
    SetObjectEventPos LOCALID_LATIOS_PLACEHOLDER, 16, 6
    AddObject LOCALID_LATIOS_PLACEHOLDER
    ApplyMovement LOCALID_LATIOS_PLACEHOLDER, FullmoonIslandForest_Movement_LatiasAppear
    WaitMovement
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_LATIOS_PLACEHOLDER, FullmoonIslandForest_Movement_LatiasIdle
    WaitMovement
    PlayCry SPECIES_LATIOS
    Message FullmoonIslandForest_Text_Imported_012
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_LATIOS, 68
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, FullmoonIslandForest_BlackOut
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, FullmoonIslandForest_HideLatios
    RemoveObject LOCALID_LATIOS_PLACEHOLDER
    SetFlag 0x0A39
    ReleaseAll
    End

FullmoonIslandForest_MysteriousRockNothingHappened:
    Message FullmoonIslandForest_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End

FullmoonIslandForest_HideLatias:
    FadeScreen 6, 3, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_LATIAS_PLACEHOLDER
    ClearFlag 0x0A38
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

FullmoonIslandForest_HideLatios:
    FadeScreen 6, 3, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_LATIOS_PLACEHOLDER
    ClearFlag 0x0A39
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

    .balign 4, 0
FullmoonIslandForest_Movement_PlayerFaceRock:
    .short 0x004B, 1
    .short MOVEMENT_ACTION_END

    .balign 4, 0
FullmoonIslandForest_Movement_LatiasAppear:
    .short 0x0011, 6
    .short MOVEMENT_ACTION_END

    .balign 4, 0
FullmoonIslandForest_Movement_LatiasIdle:
    .short 0x000D, 3
    .short MOVEMENT_ACTION_END
