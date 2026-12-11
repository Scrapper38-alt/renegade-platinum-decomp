#include "macros/scrcmd.inc"
#include "res/text/bank/pokemon_league.h"


    ScriptEntry PokemonLeague_ArrowSignpostPokemonleague
    ScriptEntry PokemonLeague_SignboardVictoryRoad
    ScriptEntry PokemonLeague_Statue
    ScriptEntry PokemonLeague_GameDirector
    ScriptEntry PokemonLeague_FlyingMaster
    ScriptEntryEnd

PokemonLeague_ArrowSignpostPokemonleague:
    ShowArrowSign PokemonLeague_Text_PokemonLeagueAhead
    End

PokemonLeague_SignboardVictoryRoad:
    ShowLandmarkSign PokemonLeague_Text_VictoryRoadAhead
    End

PokemonLeague_Statue:
    EventMessage PokemonLeague_Text_PinnacleOfTrainerdom
    End

PokemonLeague_GameDirector:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfUnset FLAG_GAME_COMPLETED, PokemonLeague_RiftNoResponse
    CheckItem ITEM_COUPON_3, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonLeague_RiftNoResponse
    Message PokemonLeague_Text_Imported_003
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PokemonLeague_RiftDeclined
    CheckItem ITEM_RED_CHAIN, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonLeague_RiftNoResponse
    CloseMessage
    Message PokemonLeague_Text_Imported_004
    WaitButton
    RemoveItem ITEM_RED_CHAIN, 1, VAR_RESULT
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlayCry SPECIES_RAYQUAZA
    WaitCry
    Message PokemonLeague_Text_Imported_005
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_RAYQUAZA, 70
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonLeague_RiftBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, PokemonLeague_RiftEnd
    FadeScreenOut
    WaitFadeScreen
    SetFlag FLAG_UNK_0x0A37
    FadeScreenIn
    WaitFadeScreen
    Message PokemonLeague_Text_Imported_006
    WaitButton
    GoTo PokemonLeague_RiftEnd

PokemonLeague_RiftNoResponse:
    Message PokemonLeague_Text_Imported_007
    WaitButton
    GoTo PokemonLeague_RiftEnd

PokemonLeague_RiftDeclined:
    CloseMessage
    GoTo PokemonLeague_RiftEnd

PokemonLeague_RiftBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

PokemonLeague_RiftEnd:
    CloseMessage
    ReleaseAll
    End

PokemonLeague_FlyingMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckTrainerFlag TRAINER_RENEGADE_1038_LOUIE
    GoToIfDefeated TRAINER_RENEGADE_1038_LOUIE, PokemonLeague_FlyingMasterRepeat
    Message PokemonLeague_Text_Imported_009
    WaitButton
    Message PokemonLeague_Text_Imported_010
    CloseMessage
    GetPartyCount VAR_RESULT
    GoToIfNe VAR_RESULT, 1, PokemonLeague_FlyingMasterInvalidParty
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_FLYING, PokemonLeague_FlyingMasterReady
    GoToIfEq VAR_0x8005, TYPE_FLYING, PokemonLeague_FlyingMasterReady

PokemonLeague_FlyingMasterInvalidParty:
    Message PokemonLeague_Text_Imported_016
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeague_FlyingMasterReady:
    Message PokemonLeague_Text_Imported_011
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PokemonLeague_FlyingMasterDeclined
    CloseMessage
    Message PokemonLeague_Text_Imported_012
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1038_LOUIE
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonLeague_FlyingMasterLost
    Message PokemonLeague_Text_Imported_013
    WaitButton
    SetVar VAR_0x8004, ITEM_SKY_PLATE
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, PokemonLeague_FlyingMasterBagFull
    CallCommonScript CommonScript_AddItemQuantity
    SetTrainerFlag TRAINER_RENEGADE_1038_LOUIE
    Message PokemonLeague_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeague_FlyingMasterBagFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

PokemonLeague_FlyingMasterDeclined:
    Message PokemonLeague_Text_Imported_016
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeague_FlyingMasterRepeat:
    Message PokemonLeague_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeague_FlyingMasterLost:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
