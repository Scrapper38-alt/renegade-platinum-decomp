#include "macros/scrcmd.inc"
#include "res/text/bank/route_213.h"
#include "res/field/maps/locals/route_213.h"

    ScriptEntry Route213_OnTransition
    ScriptEntry Route213_GruntM
    ScriptEntry Route213_Fisherman
    ScriptEntry Route213_Beauty
    ScriptEntry Route213_Collector
    ScriptEntry Route213_ArrowSignpostPastoriaCity
    ScriptEntry Route213_SignboardHotelGrandLake
    ScriptEntry Route213_SignboardDrFootstepsHouse
    ScriptEntry RenegadeHoneyTree_route_213
    ScriptEntry Route213_SuicunePortal
    ScriptEntry Route213_Fisherman2
    ScriptEntryEnd

Route213_OnTransition:
    GoToIfUnset FLAG_ROUTE_213_GRUNT_M_LEFT, Route213_CheckBadge
    End

Route213_GruntM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet FLAG_TALKED_TO_ROUTE_213_GRUNT_M, Route213_GruntMEast
    Message Route213_Text_WeNeededEnergy
    CloseMessage
    FacePlayer
    ApplyMovement LOCALID_GRUNT_M, Route213_Movement_GruntMExclamationMark
    WaitMovement
    Message Route213_Text_YouWereEavesdropping
    CloseMessage
    GetPlayerDir VAR_0x8004
    GoToIfEq VAR_0x8004, DIR_WEST, Route213_GruntMLeaveWest
    GoToIfEq VAR_0x8004, DIR_EAST, Route213_GruntMLeaveEast
    GoTo Route213_GruntMLeaveNorthSouth

Route213_GruntMUnreferencedDialogue:
    NPCMessage Route213_Text_RatherPoolThanSea
    End

Route213_Beauty:
    NPCMessage Route213_Text_RatherPoolThanSea
    End

Route213_Collector:
    NPCMessage Route213_Text_SomethingOnBigCliff
    End

Route213_Fisherman:
    NPCMessage Route213_Text_TheresAFancyHotel
    End

Route213_ArrowSignpostPastoriaCity:
    ShowArrowSign Route213_Text_SignPastoriaCity
    End

Route213_SignboardHotelGrandLake:
    ShowLandmarkSign Route213_Text_SignHotelGrandLake
    End

Route213_SignboardDrFootstepsHouse:
    ShowLandmarkSign Route213_Text_SignDrFootstepsHouse
    End

RenegadeHoneyTree_route_213:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route213_HoneyTreeNoHoney
    Message Route213_Text_Imported_013
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route213_CloseAndRelease
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route213_Text_Imported_014
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call Route213_HoneyTreeChooseSpecies
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle 0x8004, 33
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route213_BattleBlackout
    ReleaseAll
    End

Route213_SuicunePortal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message Route213_Text_Imported_017
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route213_CloseAndRelease
    FadeOutBGM 0, 10
    Message Route213_Text_Imported_018
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlayCry SPECIES_SUICUNE
    Message Route213_Text_Imported_016
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_SUICUNE, 60
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route213_BattleBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, Route213_PortalEnd
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_SUICUNE_PORTAL
    SetFlag FLAG_UNK_0x0A2E
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Message Route213_Text_Imported_019
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route213_Fisherman2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message Route213_Text_Imported_020
    CloseMessage
    WaitTime 15, VAR_RESULT
    FacePlayer
    Message Route213_Text_Imported_021
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_FISHERMAN_2, Route213_Movement_Fisherman2WalkOnSpotSouth
    WaitMovement
    ReleaseAll
    End

Route213_CheckBadge:
    CheckBadgeAcquired BADGE_ID_FEN, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, Route213_ShowGruntM
    End

Route213_GruntMEast:
    GetPlayerDir VAR_0x8004
    Message Route213_Text_BombPacksAWallop
    CloseMessage
    FacePlayer
    ApplyMovement LOCALID_GRUNT_M, Route213_Movement_GruntMExclamationMark
    WaitMovement
    Message Route213_Text_YoureAPersistentPest
    CloseMessage
    GetPlayerDir VAR_0x8004
    GoToIfEq VAR_0x8004, DIR_WEST, Route213_GruntMEastLeaveWest
    GoTo Route213_GruntMEastLeaveNorthSouthEast

Route213_GruntMLeaveWest:
    ApplyMovement LOCALID_GRUNT_M, Route213_Movement_GruntMLeaveWest
    ApplyMovement LOCALID_PLAYER, Route213_Movement_WatchGruntMLeave
    WaitMovement
    GoTo Route213_MoveGruntMEast

Route213_GruntMLeaveEast:
    ApplyMovement LOCALID_GRUNT_M, Route213_Movement_GruntMLeaveNorthSouthEast
    WaitMovement
    GoTo Route213_MoveGruntMEast

Route213_GruntMLeaveNorthSouth:
    ApplyMovement LOCALID_GRUNT_M, Route213_Movement_GruntMLeaveNorthSouthEast
    ApplyMovement LOCALID_PLAYER, Route213_Movement_WatchGruntMLeave
    WaitMovement
    GoTo Route213_MoveGruntMEast

Route213_HoneyTreeNoHoney:
    Message Route213_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route213_CloseAndRelease:
    CloseMessage
    ReleaseAll
    End

Route213_HoneyTreeChooseSpecies:
    GetRandom VAR_RESULT, 10
    SetVarFromValue VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 0, Route213_HoneyTreeSpeciesReady
    SetVarFromValue VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 1, Route213_HoneyTreeSpeciesReady
    SetVarFromValue VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 2, Route213_HoneyTreeSpeciesReady
    SetVarFromValue VAR_0x8004, SPECIES_PIDGEOTTO
    GoToIfEq VAR_RESULT, 3, Route213_HoneyTreeSpeciesReady
    SetVarFromValue VAR_0x8004, SPECIES_PIDGEOTTO
    GoToIfEq VAR_RESULT, 4, Route213_HoneyTreeSpeciesReady
    SetVarFromValue VAR_0x8004, SPECIES_NOCTOWL
    GoToIfEq VAR_RESULT, 5, Route213_HoneyTreeSpeciesReady
    SetVarFromValue VAR_0x8004, SPECIES_NOCTOWL
    GoToIfEq VAR_RESULT, 6, Route213_HoneyTreeSpeciesReady
    SetVarFromValue VAR_0x8004, SPECIES_SWELLOW
    GoToIfEq VAR_RESULT, 7, Route213_HoneyTreeSpeciesReady
    SetVarFromValue VAR_0x8004, SPECIES_SWELLOW
    GoToIfEq VAR_RESULT, 8, Route213_HoneyTreeSpeciesReady
    SetVarFromValue VAR_0x8004, SPECIES_FARFETCHD
    Return

Route213_BattleBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

Route213_PortalEnd:
    ReleaseAll
    End

Route213_ShowGruntM:
    GoToIfSet FLAG_TALKED_TO_PASTORIA_CITY_GRUNT_M, Route213_CheckShowGruntM
    End

Route213_GruntMEastLeaveWest:
    ApplyMovement LOCALID_PLAYER, Route213_Movement_PlayerWatchGruntMEastLeave
    ApplyMovement LOCALID_GRUNT_M, Route213_Movement_GruntMEastLeaveWest
    WaitMovement
    GoTo Route213_Looker

Route213_GruntMEastLeaveNorthSouthEast:
    ApplyMovement LOCALID_PLAYER, Route213_Movement_PlayerWatchGruntMEastLeave
    ApplyMovement LOCALID_GRUNT_M, Route213_Movement_GruntMEastLeaveNorthSouthEast
    WaitMovement
    GoTo Route213_Looker

Route213_MoveGruntMEast:
    SetFlag FLAG_TALKED_TO_ROUTE_213_GRUNT_M
    RemoveObject LOCALID_GRUNT_M
    SetObjectEventPos LOCALID_GRUNT_M, 0x02AB, 0x0341
    SetObjectEventDir LOCALID_GRUNT_M, DIR_EAST
    SetObjectEventMovementType LOCALID_GRUNT_M, MOVEMENT_TYPE_LOOK_EAST
    ClearFlag FLAG_HIDE_ROUTE_213_GRUNT_M
    AddObject LOCALID_GRUNT_M
    ReleaseAll
    End

Route213_HoneyTreeSpeciesReady:
    Return

Route213_CheckShowGruntM:
    CallIfUnset FLAG_TALKED_TO_ROUTE_213_GRUNT_M, Route213_SetGruntMPositionNearPastoria
    ClearFlag FLAG_HIDE_ROUTE_213_GRUNT_M
    End

Route213_Looker:
    RemoveObject LOCALID_GRUNT_M
    SetFlag FLAG_ROUTE_213_GRUNT_M_LEFT
    ClearFlag FLAG_HIDE_ROUTE_213_LOOKER
    AddObject LOCALID_LOOKER
    CallCommonScript CommonScript_SetLookerBGM
    GetOverworldWeather VAR_RESULT
    CallIfEq VAR_RESULT, 2, Route213_PlayRainSound
    CallIfEq VAR_0x8004, DIR_WEST, Route213_LookerEnterWest
    CallIfEq VAR_0x8004, DIR_EAST, Route213_LookerEnterEast
    CallIfEq VAR_0x8004, DIR_NORTH, Route213_LookerEnterNorth
    CallIfEq VAR_0x8004, DIR_SOUTH, Route213_LookerEnterSouth
    Message Route213_Text_ThatIsTeamGalactic
    ApplyMovement LOCALID_LOOKER, Route213_Movement_LookerWalkOnSpotSouth
    WaitMovement
    Message Route213_Text_HowDidIMissIt
    Message Route213_Text_ThisWillNotDo
    CloseMessage
    CallIfEq VAR_0x8004, DIR_WEST, Route213_LookerLeaveWest
    CallIfEq VAR_0x8004, DIR_EAST, Route213_LookerLeaveEast
    CallIfEq VAR_0x8004, DIR_NORTH, Route213_LookerLeaveNorth
    CallIfEq VAR_0x8004, DIR_SOUTH, Route213_LookerLeaveSouth
    RemoveObject LOCALID_LOOKER
    CallCommonScript CommonScript_FadeToDefaultMusic_4
    GetOverworldWeather VAR_RESULT
    CallIfEq VAR_RESULT, 2, Route213_PlayRainSound
    ClearFlag FLAG_HIDE_GRAND_LAKE_ROUTE_213_LOBBY_LOOKER
    ClearFlag FLAG_HIDE_VALOR_LAKEFRONT_GRUNT_M
    ReleaseAll
    End

Route213_SetGruntMPositionNearPastoria:
    SetObjectEventPos LOCALID_GRUNT_M, 0x028E, 0x032C
    SetObjectEventDir LOCALID_GRUNT_M, DIR_EAST
    SetObjectEventMovementType LOCALID_GRUNT_M, MOVEMENT_TYPE_LOOK_EAST
    Return

Route213_PlayRainSound:
    PlaySE SEQ_SE_DP_T_AME_sseq
    Return

Route213_LookerEnterWest:
    ApplyMovement LOCALID_LOOKER, Route213_Movement_LookerEnterWest
    ApplyMovement LOCALID_PLAYER, Route213_Movement_PlayerWatchLookerEnterNorthWestEast
    WaitMovement
    Return

Route213_LookerEnterEast:
    ApplyMovement LOCALID_LOOKER, Route213_Movement_LookerEnterEast
    ApplyMovement LOCALID_PLAYER, Route213_Movement_PlayerWatchLookerEnterNorthWestEast
    WaitMovement
    Return

Route213_LookerEnterNorth:
    ApplyMovement LOCALID_LOOKER, Route213_Movement_LookerEnterNorth
    ApplyMovement LOCALID_PLAYER, Route213_Movement_PlayerWatchLookerEnterNorthWestEast
    WaitMovement
    Return

Route213_LookerEnterSouth:
    ApplyMovement LOCALID_LOOKER, Route213_Movement_LookerEnterSouth
    ApplyMovement LOCALID_PLAYER, Route213_Movement_PlayerWatchLookerEnterSouth
    WaitMovement
    Return

Route213_LookerLeaveWest:
    ApplyMovement LOCALID_LOOKER, Route213_Movement_LookerLeaveWest
    ApplyMovement LOCALID_PLAYER, Route213_Movement_PlayerWatchLookerLeave
    WaitMovement
    Return

Route213_LookerLeaveEast:
    ApplyMovement LOCALID_LOOKER, Route213_Movement_LookerLeaveEast
    ApplyMovement LOCALID_PLAYER, Route213_Movement_PlayerWatchLookerLeave
    WaitMovement
    Return

Route213_LookerLeaveNorth:
    ApplyMovement LOCALID_LOOKER, Route213_Movement_LookerLeaveNorth
    ApplyMovement LOCALID_PLAYER, Route213_Movement_PlayerWatchLookerLeave
    WaitMovement
    Return

Route213_LookerLeaveSouth:
    ApplyMovement LOCALID_LOOKER, Route213_Movement_LookerLeaveSouth
    ApplyMovement LOCALID_PLAYER, Route213_Movement_PlayerWatchLookerLeave
    WaitMovement
    Return

    .balign 4, 0

Route213_Movement_GruntMExclamationMark:
    EmoteExclamationMark
    EndMovement

Route213_Movement_Fisherman2WalkOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

Route213_Movement_GruntMLeaveWest:
    WalkFastSouth 2
    WalkFastEast 9
    EndMovement

Route213_Movement_WatchGruntMLeave:
    Delay8
    WalkOnSpotNormalEast
    EndMovement

Route213_Movement_GruntMLeaveNorthSouthEast:
    WalkFastEast 10
    EndMovement

Route213_Movement_PlayerWatchGruntMEastLeave:
    Delay8
    FaceEast
    EndMovement

Route213_Movement_GruntMEastLeaveWest:
    WalkFastNorth
    WalkFastEast 10
    EndMovement

Route213_Movement_GruntMEastLeaveNorthSouthEast:
    WalkFastEast 4
    WalkFastNorth
    WalkFastEast 6
    EndMovement

Route213_Movement_LookerWalkOnSpotSouth:
    WalkOnSpotFastSouth
    EndMovement

Route213_Movement_LookerEnterWest:
    WalkFastEast 10
    WalkFastNorth 2
    WalkFastEast 2
    EndMovement

Route213_Movement_PlayerWatchLookerEnterNorthWestEast:
    Delay4 10
    WalkOnSpotNormalWest
    EndMovement

Route213_Movement_LookerEnterEast:
    WalkFastEast 10
    WalkFastNorth 2
    WalkOnSpotFastEast
    EndMovement

Route213_Movement_LookerEnterNorth:
    WalkFastEast 10
    WalkFastNorth
    WalkFastEast
    EndMovement

Route213_Movement_LookerEnterSouth:
    WalkFastEast 10
    WalkFastNorth 3
    WalkFastEast
    EndMovement

Route213_Movement_PlayerWatchLookerEnterSouth:
    Delay4 11
    WalkOnSpotNormalWest
    EndMovement

Route213_Movement_LookerLeaveWest:
    WalkFastNorth
    WalkFastEast 10
    EndMovement

Route213_Movement_PlayerWatchLookerLeave:
    Delay4 3
    WalkOnSpotNormalEast
    EndMovement

Route213_Movement_LookerLeaveEast:
    WalkFastNorth
    WalkFastEast 10
    EndMovement

Route213_Movement_LookerLeaveNorth:
    WalkFastNorth 2
    WalkFastEast 10
    EndMovement

Route213_Movement_LookerLeaveSouth:
    WalkFastSouth
    WalkFastEast 4
    WalkFastNorth
    WalkFastEast 6
    EndMovement
