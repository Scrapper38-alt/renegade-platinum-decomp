#include "macros/scrcmd.inc"
#include "res/text/bank/pokemon_league.h"
#include "res/field/maps/locals/pokemon_league.h"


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
    BufferPlayerName 0
    Message PokemonLeague_Text_Imported_003
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PokemonLeague_RiftDeclined
    FadeOutBGM 0, 10
    Message PokemonLeague_Text_Imported_004
    CloseMessage
    WaitTime 30, VAR_RESULT
    CheckItem ITEM_COUPON_3, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonLeague_RiftNoResponse
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Message PokemonLeague_Text_Imported_008
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    PlayCry SPECIES_RAYQUAZA
    Message PokemonLeague_Text_Imported_005
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_RAYQUAZA, 70
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonLeague_RiftBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, PokemonLeague_RiftEnd
    FadeScreenOut FADE_SCREEN_SPEED_MEDIUM, COLOR_WHITE
    WaitFadeScreen
    RemoveObject LOCALID_GAME_DIRECTOR
    SetFlag FLAG_UNK_0x0A37
    FadeScreenIn FADE_SCREEN_SPEED_MEDIUM, COLOR_WHITE
    WaitFadeScreen
    Message PokemonLeague_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeague_FlyingMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    // The target repurposes this existing flag for the Flying Master rematch.
    GoToIfSet FLAG_DEFEATED_TRAINER_CAMERAMAN_TEVIN_REMATCH_4, PokemonLeague_FlyingMasterRepeat
    Message PokemonLeague_Text_Imported_009
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PokemonLeague_FlyingMasterCheckType
    GoTo PokemonLeague_FlyingMasterInvalidParty

PokemonLeague_FlyingMasterExtraEnd:
    CloseMessage
    ReleaseAll
    End

PokemonLeague_RiftDeclined:
    CloseMessage
    ReleaseAll
    End

PokemonLeague_RiftNoResponse:
    FadeOutBGM 100, 10
    Message PokemonLeague_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeague_RiftBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

PokemonLeague_RiftEnd:
    ReleaseAll
    End

PokemonLeague_FlyingMasterRepeat:
    Message PokemonLeague_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeague_FlyingMasterCheckType:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_FLYING, PokemonLeague_FlyingMasterReady
    GoToIfEq VAR_0x8005, TYPE_FLYING, PokemonLeague_FlyingMasterReady
    GoTo PokemonLeague_FlyingMasterInvalidParty

PokemonLeague_FlyingMasterInvalidParty:
    Message PokemonLeague_Text_Imported_010
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeague_FlyingMasterReady:
    Message PokemonLeague_Text_Imported_011
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PokemonLeague_FlyingMasterDeclined
    Message PokemonLeague_Text_Imported_012
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1052_THEA
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonLeague_FlyingMasterLost
    Message PokemonLeague_Text_Imported_013
    SetVar VAR_0x8004, ITEM_SKY_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_DEFEATED_TRAINER_CAMERAMAN_TEVIN_REMATCH_4
    GoTo PokemonLeague_FlyingMasterRepeat

PokemonLeague_FlyingMasterDeclined:
    Message PokemonLeague_Text_Imported_016
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeague_FlyingMasterLost:
    ReturnToField
    FadeScreenIn FADE_SCREEN_SPEED_MEDIUM
    WaitFadeScreen
    HealParty
    Message PokemonLeague_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End
