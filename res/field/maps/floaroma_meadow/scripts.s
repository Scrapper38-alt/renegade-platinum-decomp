#include "macros/scrcmd.inc"
#include "res/text/bank/floaroma_meadow.h"
#include "res/field/maps/locals/floaroma_meadow.h"


    ScriptEntry FloaromaMeadow_OnTransition
    ScriptEntry FloaromaMeadow_CoordEvent_Grunts
    ScriptEntry FloaromaMeadow_Grunt_Unused_West
    ScriptEntry FloaromaMeadow_Grunt_Unused_East
    ScriptEntry FloaromaMeadow_PokefanM
    ScriptEntry FloaromaMeadow_Dummy6
    ScriptEntry FloaromaMeadow_ItemWorksKey
    ScriptEntry RenegadeHoneyTree_floaroma_meadow
    ScriptEntry FloaromaMeadow_GrassMaster
    ScriptEntryEnd

FloaromaMeadow_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_FLOAROMA_MEADOW
    End

FloaromaMeadow_CoordEvent_Grunts:
    LockAll
    Call FloaromaMeadow_GruntsNoticePlayer
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, FloaromaMeadow_OnePokemon
    StartTrainerBattle TRAINER_GALACTIC_GRUNT_FLOAROMA_MEADOW_1, TRAINER_GALACTIC_GRUNT_FLOAROMA_MEADOW_2
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, FloaromaMeadow_BlackOut
    Call FloaromaMeadow_DefeatedGrunts
    SetFlag FLAG_ALT_MUSIC_FLOAROMA_MEADOW
    ReleaseAll
    End

FloaromaMeadow_Grunt_Unused_West:

FloaromaMeadow_Grunt_Unused_East:
    End

FloaromaMeadow_PokefanM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message FloaromaMeadow_Text_BuySomeHoney
    ShowMoney 20, 2
    GoTo FloaromaMeadow_ShowMenuHoney

FloaromaMeadow_Unused:
    ShowArrowSign FloaromaMeadow_Text_Dummy18
    End

FloaromaMeadow_Dummy6:
    ShowArrowSign FloaromaMeadow_Text_Dummy18
    End

FloaromaMeadow_ItemWorksKey:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    SetVar VAR_0x8004, ITEM_WORKS_KEY
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    CloseMessage
    SetFlag FLAG_OBTAINED_FLOAROMA_MEADOW_WORKS_KEY
    RemoveObject LOCALID_ITEM_WORKS_KEY
    ReleaseAll
    End

RenegadeHoneyTree_floaroma_meadow:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_floaroma_meadow_NoHoney
    Message FloaromaMeadow_Text_Imported_019
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_floaroma_meadow_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message FloaromaMeadow_Text_Imported_020
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call RenegadeHoneyTree_floaroma_meadow_SelectSpecies

RenegadeHoneyTree_floaroma_meadow_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 12
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_floaroma_meadow_Blackout
    ReleaseAll
    End

FloaromaMeadow_GrassMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08E9, FloaromaMeadow_GrassMasterRepeat
    Message FloaromaMeadow_Text_Imported_023
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, FloaromaMeadow_GrassMasterCheckType
    GoTo FloaromaMeadow_GrassMasterInvalidParty

FloaromaMeadow_DefeatedGrunt1:
    Message FloaromaMeadow_Text_HandOverThatHoney
    Message FloaromaMeadow_Text_DoAsWeSay
    ApplyMovement LOCALID_GRUNT_M_WEST, FloaromaMeadow_Movement_GruntNoticePlayer
    ApplyMovement LOCALID_GRUNT_M_EAST, FloaromaMeadow_Movement_GruntNoticePlayer
    WaitMovement
    Message FloaromaMeadow_Text_WhatllWeDo
    Message FloaromaMeadow_Text_EnsureTheBratStaysQuiet
    CloseMessage
    Return

FloaromaMeadow_GruntsNoticePlayer:
    Message FloaromaMeadow_Text_HandOverThatHoney
    Message FloaromaMeadow_Text_DoAsWeSay
    ApplyMovement LOCALID_GRUNT_M_WEST, FloaromaMeadow_Movement_GruntNoticePlayer
    ApplyMovement LOCALID_GRUNT_M_EAST, FloaromaMeadow_Movement_GruntNoticePlayer
    WaitMovement
    Message FloaromaMeadow_Text_WhatllWeDo
    Message FloaromaMeadow_Text_EnsureTheBratStaysQuiet
    CloseMessage
    Return

FloaromaMeadow_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

FloaromaMeadow_DefeatedGrunts:
    Message FloaromaMeadow_Text_LetsGetBackToWindworks
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    RemoveObject LOCALID_GRUNT_M_WEST
    RemoveObject LOCALID_GRUNT_M_EAST
    SetVar VAR_FLOAROMA_MEADOW_STATE, 1
    FadeScreenIn
    WaitFadeScreen
    ClearFlag FLAG_HIDE_FLOAROMA_MEADOW_WORKS_KEY
    AddObject LOCALID_ITEM_WORKS_KEY
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8004, 12, FloaromaMeadow_PokefanMWalkToPlayerX12
    CallIfEq VAR_0x8004, 13, FloaromaMeadow_PokefanMWalkToPlayerX13
    RemoveObject LOCALID_ITEM_WORKS_KEY
    Message FloaromaMeadow_Text_KeyMustBeForWindworks
    SetVar VAR_0x8004, ITEM_WORKS_KEY
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_OBTAINED_FLOAROMA_MEADOW_WORKS_KEY
    Message FloaromaMeadow_Text_ThankYouTakeALot
    SetVar VAR_0x8004, ITEM_HONEY
    SetVar VAR_0x8005, 10
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, FloaromaMeadow_CantGiveHoneyBagIsFull
    CallCommonScript CommonScript_AddItemQuantity
    Message FloaromaMeadow_Text_SlatherHoneyOnATree
    GoTo FloaromaMeadow_DefeatedGruntsReturn_Alt

FloaromaMeadow_ShowMenuHoney:
    InitLocalTextMenu 30, 11, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm FloaromaMeadow_Text_Times1, 0
    AddMenuEntryImm FloaromaMeadow_Text_Times10, 1
    AddMenuEntryImm FloaromaMeadow_Text_NoThanks, 2
    ShowMenu
    SetVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 0, FloaromaMeadow_TryBuy1Honey
    GoToIfEq VAR_0x8008, 1, FloaromaMeadow_TryBuy10Honey
    GoToIfEq VAR_0x8008, 2, FloaromaMeadow_OopsyWellComeAgain
    GoTo FloaromaMeadow_OopsyWellComeAgain

RenegadeHoneyTree_floaroma_meadow_NoHoney:
    Message FloaromaMeadow_Text_Imported_022
    WaitButton
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_floaroma_meadow_Cancel:
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_floaroma_meadow_SelectSpecies:
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_CHERUBI
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_floaroma_meadow_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_CHERUBI
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_floaroma_meadow_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_CHERUBI
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_floaroma_meadow_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_SHROOMISH
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_floaroma_meadow_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_SHROOMISH
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_floaroma_meadow_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_EXEGGCUTE
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_floaroma_meadow_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_EXEGGCUTE
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_floaroma_meadow_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_SEEDOT
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_floaroma_meadow_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_SEEDOT
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_floaroma_meadow_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_TANGELA
    Return

RenegadeHoneyTree_floaroma_meadow_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End

FloaromaMeadow_GrassMasterRepeat:
    Message FloaromaMeadow_Text_Imported_029
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaMeadow_GrassMasterCheckType:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_GRASS, FloaromaMeadow_GrassMasterReady
    GoToIfEq VAR_0x8005, TYPE_GRASS, FloaromaMeadow_GrassMasterReady
    GoTo FloaromaMeadow_GrassMasterInvalidParty

FloaromaMeadow_GrassMasterInvalidParty:
    Message FloaromaMeadow_Text_Imported_024
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaMeadow_PokefanMWalkToPlayerX12:
    ApplyMovement LOCALID_POKEFAN_M, FloaromaMeadow_Movement_PokefanMWalkToPlayerX12
    WaitMovement
    Return

FloaromaMeadow_PokefanMWalkToPlayerX13:
    ApplyMovement LOCALID_POKEFAN_M, FloaromaMeadow_Movement_PokefanMWalkToPlayerX13
    WaitMovement
    Return

FloaromaMeadow_CantGiveHoneyBagIsFull:
    Message FloaromaMeadow_Text_YourBagsFull

FloaromaMeadow_DefeatedGruntsReturn:
    SetFlag FLAG_DEFEATED_FLOAROMA_MEADOW_GRUNTS
    WaitButton
    CloseMessage
    Return

FloaromaMeadow_DefeatedGruntsReturn_Alt:
    SetFlag FLAG_DEFEATED_FLOAROMA_MEADOW_GRUNTS
    WaitButton
    CloseMessage
    Return

FloaromaMeadow_TryBuy1Honey:
    GoToIfNotEnoughMoney 100, FloaromaMeadow_NotEnoughMoney
    SetVar VAR_0x8005, 1
    SetVar VAR_0x8006, 100
    GoTo FloaromaMeadow_TryGiveHoney

FloaromaMeadow_TryBuy10Honey:
    GoToIfNotEnoughMoney 1000, FloaromaMeadow_NotEnoughMoney
    SetVar VAR_0x8005, 10
    SetVar VAR_0x8006, 1000
    GoTo FloaromaMeadow_TryGiveHoney

FloaromaMeadow_OopsyWellComeAgain:
    Message FloaromaMeadow_Text_OopsyWellComeAgain
    WaitButton
    HideMoney
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_floaroma_meadow_SpeciesSelected:
    Return

FloaromaMeadow_GrassMasterReady:
    Message FloaromaMeadow_Text_Imported_025
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, FloaromaMeadow_GrassMasterDeclined
    Message FloaromaMeadow_Text_Imported_026
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1046_SAL
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, FloaromaMeadow_GrassMasterLost
    Message FloaromaMeadow_Text_Imported_027
    SetVar VAR_0x8004, ITEM_MEADOW_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08E9
    GoTo FloaromaMeadow_GrassMasterRepeat

FloaromaMeadow_NotEnoughMoney:
    Message FloaromaMeadow_Text_NotEnoughMoney
    WaitButton
    HideMoney
    CloseMessage
    ReleaseAll
    End

FloaromaMeadow_TryGiveHoney:
    SetVar VAR_0x8004, ITEM_HONEY
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, FloaromaMeadow_CantBuyHoneyBagIsFull
    RemoveMoney2 VAR_0x8006
    UpdateMoneyDisplay
    PlaySE SEQ_SE_DP_REGI_sseq
    WaitSE SEQ_SE_DP_REGI_sseq
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    HideMoney
    CloseMessage
    ReleaseAll
    End

FloaromaMeadow_GrassMasterDeclined:
    Message FloaromaMeadow_Text_Imported_030
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaMeadow_GrassMasterLost:
    ReturnToField

FloaromaMeadow_GrassMasterUnusedLoss:
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message FloaromaMeadow_Text_Imported_028
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaMeadow_CantBuyHoneyBagIsFull:
    Message FloaromaMeadow_Text_YourBagsFull
    WaitButton
    HideMoney
    CloseMessage
    ReleaseAll
    End

FloaromaMeadow_OnePokemon:
    ApplyMovement LOCALID_GRUNT_M_WEST, FloaromaMeadow_Movement_GruntExclaim
    ApplyMovement LOCALID_GRUNT_M_EAST, FloaromaMeadow_Movement_GruntExclaim
    WaitMovement
    Message FloaromaMeadow_Text_Imported_031
    Message FloaromaMeadow_Text_Imported_032
    CloseMessage
    ApplyMovement LOCALID_PLAYER, FloaromaMeadow_Movement_PlayerRetreat
    WaitMovement
    ApplyMovement LOCALID_GRUNT_M_WEST, FloaromaMeadow_Movement_GruntsRetreat
    ApplyMovement LOCALID_GRUNT_M_EAST, FloaromaMeadow_Movement_GruntsRetreat
    WaitMovement
    ReleaseAll
    End


    .balign 4, 0
FloaromaMeadow_Movement_GruntExclaim:
    EmoteExclamationMark
    EndMovement


    .balign 4, 0
FloaromaMeadow_Movement_PlayerRetreat:
    WalkNormalSouth
    EndMovement


    .balign 4, 0
FloaromaMeadow_Movement_GruntsRetreat:
    WalkOnSpotNormalNorth
    EndMovement


    .balign 4, 0
FloaromaMeadow_Movement_GruntNoticePlayer:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement


    .balign 4, 0
FloaromaMeadow_Movement_GruntWestWalkOnSpotEast:
    WalkOnSpotNormalEast
    EndMovement


    .balign 4, 0
FloaromaMeadow_Movement_GruntWestWalkOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

FloaromaMeadow_Movement_Unused:
    WalkNormalNorth 9
    EndMovement

FloaromaMeadow_Movement_Unused2:
    WalkNormalNorth 9
    EndMovement


    .balign 4, 0
FloaromaMeadow_Movement_PokefanMWalkToPlayerX12:
    WalkNormalSouth
    WalkOnSpotNormalEast
    Delay8 3
    WalkOnSpotNormalSouth
    EndMovement


    .balign 4, 0
FloaromaMeadow_Movement_PokefanMWalkToPlayerX13:
    WalkNormalSouth
    WalkOnSpotNormalEast
    Delay8 3
    WalkNormalEast
    WalkOnSpotNormalSouth
    EndMovement
