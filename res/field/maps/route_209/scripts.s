#include "macros/scrcmd.inc"
#include "res/text/bank/route_209.h"
#include "res/field/maps/locals/route_209.h"


    ScriptEntry Route209_PokefanM
    ScriptEntry Route209_HallowedTower
    ScriptEntry Route209_ArrowSignpostHearthomeCity
    ScriptEntry Route209_ArrowSignpostSolaceonTown
    ScriptEntry Route209_Fisherman
    ScriptEntry Route209_JoggerRichard
    ScriptEntry Route209_JoggerRaul
    ScriptEntry Route209_OnTransition
    ScriptEntry Route209_TrainerTipsSignpost
    ScriptEntry RenegadeHoneyTree_route_209
    ScriptEntry Route209_MansionGuard
    ScriptEntry Route209_HoneyTreeBattle
    ScriptEntry Route209_MewBuneary
    ScriptEntryEnd

Route209_OnTransition:
    GetTimeOfDay VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, TIMEOFDAY_MORNING, Route209_SetJoggersBattle
    GoToIfInRange VAR_MAP_LOCAL_0x00, TIMEOFDAY_DAY, TIMEOFDAY_LATE_NIGHT, Route209_SetJoggersNoBattle
    End

Route209_PokefanM:
    NPCMessage Route209_Text_ThisIsTheLostTower
    End

Route209_HallowedTower:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_ODD_KEYSTONE, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209_ThereIsABrokenTower
    Message Route209_Text_UseTheOddKeystone
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, Route209_UseOddKeystone
    CloseMessage
    ReleaseAll
    End

Route209_Fisherman:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    SetVar VAR_0x8004, ITEM_GOOD_ROD
    BufferItemNameWithArticle 0, VAR_0x8004
    CapitalizeFirstLetter 0
    GoToIfSet FLAG_RECEIVED_GOOD_ROD, Route209_AskExplainHowToFish
    Message Route209_Text_GoodRodIsReallyGood
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, Route209_AcceptGoodRod
    GoToIfEq VAR_RESULT, MENU_NO, Route209_RefuseGoodRod
    End

Route209_ArrowSignpostHearthomeCity:
    ShowArrowSign Route209_Text_SignHearthomeCity
    End

Route209_ArrowSignpostSolaceonTown:
    ShowArrowSign Route209_Text_SignSolaceonTown
    End

Route209_TrainerTipsSignpost:
    ShowScrollingSign Route209_Text_TrainerTipsRegisterKeyItems
    End

Route209_JoggerRichard:
    NPCMessage Route209_Text_DoYouJogEveryMorning
    End

Route209_JoggerRaul:
    NPCMessage Route209_Text_PokemonChasedAfterMe
    End


RenegadeHoneyTree_route_209:
    NPCMessage Route209_Text_Imported_021
    End

Route209_MansionGuard:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    ApplyMovement LOCALID_HONEY_TREE_SKIER, Route209_MansionGuard_Movement_Guard
    WaitMovement
    Message Route209_Text_Imported_022
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route209_MansionGuard_Movement_Player
    WaitMovement
    ReleaseAll
    End

Route209_HoneyTreeBattle:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209_HoneyTreeBattle_NoHoney
    Message Route209_Text_Imported_023
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route209_HoneyTreeBattle_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route209_Text_Imported_024
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call Route209_HoneyTreeBattle_SelectSpecies
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 27
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209_HoneyTreeBattle_Blackout
    ReleaseAll
    End

Route209_MewBuneary:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayCry SPECIES_BUNEARY
    Message Route209_Text_Imported_026
    WaitCry
    Message Route209_Text_Imported_027
    CheckItem ITEM_SITRUS_BERRY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209_MewBuneary_NoBerry
    Message Route209_Text_Imported_032
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route209_MewBuneary_Declined
    RemoveItem ITEM_SITRUS_BERRY, 1, VAR_RESULT
    PlayCry SPECIES_BUNEARY
    Message Route209_Text_Imported_028
    WaitCry
    Message Route209_Text_Imported_029
    CloseMessage
    Call Route209_MewBuneary_BunearyDirections
    ApplyMovement LOCALID_PLAYER, Route209_MewBuneary_PlayerStall
    WaitMovement
    WaitTime 5, VAR_RESULT
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    RemoveObject LOCALID_MEW_BUNEARY
    SetFlag 0x0A1B
    RemoveObject LOCALID_MEW_ROUTE_209
    SetObjectEventPos LOCALID_MEW_ROUTE_209, 553, 675
    AddObject LOCALID_MEW_ROUTE_209
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    ApplyMovement LOCALID_PLAYER, Route209_MewBuneary_PlayerResume
    ApplyMovement LOCALID_MEW_ROUTE_209, Route209_MewBuneary_MewJump
    PlayCry SPECIES_MEW
    Message Route209_Text_Imported_030
    WaitCry
    WaitMovement
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    RemoveObject LOCALID_MEW_ROUTE_209
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitTime 15, VAR_RESULT
    Message Route209_Text_Imported_031
    WaitButton
    CloseMessage
    ClearFlag 0x0A1C
    ReleaseAll
    End

Route209_MewBuneary_NoBerry:
    CloseMessage
    ReleaseAll
    End

Route209_MewBuneary_Declined:
    CloseMessage
    ReleaseAll
    End

Route209_MewBuneary_BunearyDirections:
    GetPlayerDir VAR_RESULT
    CallIfEq VAR_RESULT, DIR_NORTH, Route209_MewBuneary_BunearyWalkEastThenSouth
    CallIfEq VAR_RESULT, DIR_SOUTH, Route209_MewBuneary_BunearyWalkSouthThenEast
    CallIfEq VAR_RESULT, DIR_WEST, Route209_MewBuneary_BunearyWalkSouthThenEast
    CallIfEq VAR_RESULT, DIR_EAST, Route209_MewBuneary_BunearyWalkSouthThenEast
    Return

Route209_MewBuneary_BunearyWalkEastThenSouth:
    ApplyMovement LOCALID_MEW_BUNEARY, Route209_MewBuneary_BunearyEastThenSouth
    WaitMovement
    Return

Route209_MewBuneary_BunearyWalkSouthThenEast:
    ApplyMovement LOCALID_MEW_BUNEARY, Route209_MewBuneary_BunearySouthThenEast
    WaitMovement
    Return

Route209_HoneyTreeBattle_NoHoney:
    Message Route209_Text_Imported_025
    WaitButton
Route209_HoneyTreeBattle_Cancel:
    CloseMessage
    ReleaseAll
    End

Route209_HoneyTreeBattle_SelectSpecies:
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 0, Route209_HoneyTreeBattle_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 1, Route209_HoneyTreeBattle_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 2, Route209_HoneyTreeBattle_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_PIDGEOTTO
    GoToIfEq VAR_RESULT, 3, Route209_HoneyTreeBattle_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_PIDGEOTTO
    GoToIfEq VAR_RESULT, 4, Route209_HoneyTreeBattle_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_NOCTOWL
    GoToIfEq VAR_RESULT, 5, Route209_HoneyTreeBattle_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_NOCTOWL
    GoToIfEq VAR_RESULT, 6, Route209_HoneyTreeBattle_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_SWELLOW
    GoToIfEq VAR_RESULT, 7, Route209_HoneyTreeBattle_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_SWELLOW
    GoToIfEq VAR_RESULT, 8, Route209_HoneyTreeBattle_SpeciesSelected
    SetVar VAR_0x8004, SPECIES_FARFETCHD
Route209_HoneyTreeBattle_SpeciesSelected:
    Return

Route209_HoneyTreeBattle_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End

Route209_SetJoggersBattle:
    ClearFlag FLAG_HIDE_ROUTE_209_JOGGER_RICHARD
    ClearFlag FLAG_HIDE_ROUTE_209_JOGGER_RAUL
    SetFlag FLAG_HIDE_ROUTE_209_JOGGER_RICHARD_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_209_JOGGER_RAUL_NO_BATTLE
    End

Route209_SetJoggersNoBattle:
    ClearFlag FLAG_HIDE_ROUTE_209_JOGGER_RICHARD_NO_BATTLE
    ClearFlag FLAG_HIDE_ROUTE_209_JOGGER_RAUL_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_209_JOGGER_RICHARD
    SetFlag FLAG_HIDE_ROUTE_209_JOGGER_RAUL
    End

Route209_UseOddKeystone:
    BufferPlayerName 0
    Message Route209_Text_PlayerUsedTheOddKeystone
    CloseMessage
    RemoveItem ITEM_ODD_KEYSTONE, 1, VAR_RESULT
    WaitTime 30, VAR_RESULT
    GoTo Route209_EncounterSpiritomb

Route209_CheckSpiritombCounter:
    GetSpiritombCounter VAR_RESULT
    GoToIfGe VAR_RESULT, 32, Route209_EncounterSpiritomb
    GoToIfGe VAR_RESULT, 29, Route209_SomeSortOfPresence
    GoToIfGe VAR_RESULT, 22, Route209_IsThatTowerShaking
    GoToIfGe VAR_RESULT, 15, Route209_CryingComingFromInside
    GoToIfGe VAR_RESULT, 8, Route209_StonesAppearToHaveShifted
    GoTo Route209_BuiltManyYearsAgo

Route209_EncounterSpiritomb:
    WaitSE SE_CONFIRM_sseq_3
    PlayCry SPECIES_SPIRITOMB
    Message Route209_Text_SpiritombCry
    WaitCry
    CloseMessage
    StartWildBattle SPECIES_SPIRITOMB, 30
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209_BlackOut
    End

Route209_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

Route209_BuiltManyYearsAgo:
    Message Route209_Text_BuiltManyYearsAgo
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209_StonesAppearToHaveShifted:
    Message Route209_Text_StonesAppearToHaveShifted
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209_CryingComingFromInside:
    Message Route209_Text_CryingComingFromInside
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209_IsThatTowerShaking:
    Message Route209_Text_IsTheTowerShaking
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209_SomeSortOfPresence:
    Message Route209_Text_SomeSortOfPresence
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209_ThereIsABrokenTower:
    Message Route209_Text_ThereIsABrokenTower
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209_AskExplainHowToFish:
    BufferItemName 0, VAR_0x8004
    Message Route209_Text_DoINeedToExplain
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, Route209_ExplainHowToFish
    GoToIfEq VAR_RESULT, MENU_NO, Route209_WhenYouReelYouBattle
    End

Route209_ExplainHowToFish:
    Message Route209_Text_ExplainHowToFish
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209_WhenYouReelYouBattle:
    Message Route209_Text_WhenYouReelYouBattle
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209_RefuseGoodRod:
    Message Route209_Text_YouDontLikeToFish
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209_AcceptGoodRod:
    BufferItemName 0, VAR_0x8004
    Message Route209_Text_TakeThisGoodRod
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_GOOD_ROD
    GoTo Route209_AskExplainHowToFish


    .balign 4, 0
Route209_MansionGuard_Movement_Guard:
    FaceSouth
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
Route209_MansionGuard_Movement_Player:
    WalkNormalWest
    EndMovement

    .balign 4, 0
Route209_MewBuneary_BunearyEastThenSouth:
    WalkFastEast 5
    WalkFastSouth
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
Route209_MewBuneary_BunearySouthThenEast:
    WalkFastSouth
    WalkFastEast 5
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
Route209_MewBuneary_PlayerStall:
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
Route209_MewBuneary_PlayerResume:
    ResumeAnimation
    EndMovement

    .balign 4, 0
Route209_MewBuneary_MewJump:
    JumpOnSpotFastWest 3
    EndMovement
