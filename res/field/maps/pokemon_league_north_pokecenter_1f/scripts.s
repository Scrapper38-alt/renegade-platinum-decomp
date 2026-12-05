#include "macros/scrcmd.inc"
#include "res/text/bank/pokemon_league_north_pokecenter_1f.h"
#include "res/field/maps/locals/pokemon_league_north_pokecenter_1f.h"


    ScriptEntry PokemonLeagueNorthPokecenter1F_DoorGuard
    ScriptEntry PokemonLeagueNorthPokecenter1F_VendorCommon
    ScriptEntry PokemonLeagueNorthPokecenter1F_VendorSpecial
    ScriptEntry PokemonLeagueNorthPokecenter1F_CoordEvent_Rival
    ScriptEntry PokemonLeagueNorthPokecenter1F_OnTransition
    ScriptEntry PokemonLeagueNorthPokecenter1F_AceTrainerF
    ScriptEntry PokemonLeagueNorthPokecenter1F_Guitarist
    ScriptEntry PokemonLeagueNorthPokecenter1F_Nurse
    ScriptEntry PokemonLeagueNorthPokecenter1F_TMReset
    ScriptEntryEnd

PokemonLeagueNorthPokecenter1F_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_POKEMON_LEAGUE
    SetFlag FLAG_HIDE_POKEMON_LEAGUE_AARON_ROOM_ENTRANCE_DOOR
    SetFlag FLAG_HIDE_POKEMON_LEAGUE_BERTHA_ROOM_ENTRANCE_DOOR
    SetFlag FLAG_HIDE_POKEMON_LEAGUE_FLINT_ROOM_ENTRANCE_DOOR
    SetFlag FLAG_HIDE_POKEMON_LEAGUE_LUCIAN_ROOM_ENTRANCE_DOOR
    ClearFlag FLAG_HIDE_POKEMON_LEAGUE_AARON_ROOM_EXIT_DOOR
    ClearFlag FLAG_HIDE_POKEMON_LEAGUE_BERTHA_ROOM_EXIT_DOOR
    ClearFlag FLAG_HIDE_POKEMON_LEAGUE_FLINT_ROOM_EXIT_DOOR
    ClearFlag FLAG_HIDE_POKEMON_LEAGUE_LUCIAN_ROOM_EXIT_DOOR
    ClearFlag FLAG_DEFEATED_AARON
    ClearFlag FLAG_DEFEATED_BERTHA
    ClearFlag FLAG_DEFEATED_FLINT
    ClearFlag FLAG_DEFEATED_LUCIAN
    GoToIfSet FLAG_POKEMON_LEAGUE_DOOR_GUARD_MOVED_AWAY, PokemonLeagueNorthPokecenter1F_SetPositionDoorGuardAwayFromDoor
    End

PokemonLeagueNorthPokecenter1F_SetPositionDoorGuardAwayFromDoor:
    SetObjectEventPos LOCALID_LEAGUE_NORTH_DOOR_GUARD, 12, 3
    End

PokemonLeagueNorthPokecenter1F_DoorGuard:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_POKEMON_LEAGUE_DOOR_GUARD_MOVED_AWAY, PokemonLeagueNorthPokecenter1F_DoorGuardAfterMovingAway
    Message PokemonLeagueNorthPokecenter1F_Text_ExamineGymBadges
    CloseMessage
    PlayFanfare SEQ_BADGE_sseq
    WaitFanfare
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, DIR_NORTH, PokemonLeagueNorthPokecenter1F_DoorGuardMoveAwayEastSouth
    GoToIfEq VAR_RESULT, DIR_WEST, PokemonLeagueNorthPokecenter1F_DoorGuardMoveAwayWest
    GoToIfEq VAR_RESULT, DIR_EAST, PokemonLeagueNorthPokecenter1F_DoorGuardMoveAwayEastWest
    End

PokemonLeagueNorthPokecenter1F_DoorGuardMoveAwayEastSouth:
    ApplyMovement LOCALID_LEAGUE_NORTH_DOOR_GUARD, PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayEastSouth
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_DoorGuardMovedAway

PokemonLeagueNorthPokecenter1F_DoorGuardMoveAwayWest:
    ApplyMovement LOCALID_LEAGUE_NORTH_DOOR_GUARD, PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayWest
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_DoorGuardMovedAway

PokemonLeagueNorthPokecenter1F_DoorGuardMoveAwayEastWest:
    ApplyMovement LOCALID_LEAGUE_NORTH_DOOR_GUARD, PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayEastWest
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_DoorGuardMovedAway

PokemonLeagueNorthPokecenter1F_DoorGuardMovedAway:
    SetFlag FLAG_POKEMON_LEAGUE_DOOR_GUARD_MOVED_AWAY
    Message PokemonLeagueNorthPokecenter1F_Text_CollectedAllGymBadges
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeagueNorthPokecenter1F_DoorGuardAfterMovingAway:
    Message PokemonLeagueNorthPokecenter1F_Text_YouWillFaceTheEliteFour
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayEastSouth:
    WalkNormalEast
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayWest:
    WalkNormalWest
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayEastWest:
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

PokemonLeagueNorthPokecenter1F_TMReset:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonLeagueNorthPokecenter1F_Text_TMResetPrompt
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PokemonLeagueNorthPokecenter1F_TMResetCancel
    CloseMessage
    GetItemQuantity ITEM_TM01, VAR_0x8002
    RemoveItem ITEM_TM01, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM02, VAR_0x8002
    RemoveItem ITEM_TM02, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM03, VAR_0x8002
    RemoveItem ITEM_TM03, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM04, VAR_0x8002
    RemoveItem ITEM_TM04, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM05, VAR_0x8002
    RemoveItem ITEM_TM05, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM06, VAR_0x8002
    RemoveItem ITEM_TM06, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM07, VAR_0x8002
    RemoveItem ITEM_TM07, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM08, VAR_0x8002
    RemoveItem ITEM_TM08, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM09, VAR_0x8002
    RemoveItem ITEM_TM09, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM10, VAR_0x8002
    RemoveItem ITEM_TM10, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM11, VAR_0x8002
    RemoveItem ITEM_TM11, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM12, VAR_0x8002
    RemoveItem ITEM_TM12, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM13, VAR_0x8002
    RemoveItem ITEM_TM13, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM14, VAR_0x8002
    RemoveItem ITEM_TM14, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM15, VAR_0x8002
    RemoveItem ITEM_TM15, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM16, VAR_0x8002
    RemoveItem ITEM_TM16, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM17, VAR_0x8002
    RemoveItem ITEM_TM17, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM18, VAR_0x8002
    RemoveItem ITEM_TM18, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM19, VAR_0x8002
    RemoveItem ITEM_TM19, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM20, VAR_0x8002
    RemoveItem ITEM_TM20, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM21, VAR_0x8002
    RemoveItem ITEM_TM21, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM22, VAR_0x8002
    RemoveItem ITEM_TM22, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM23, VAR_0x8002
    RemoveItem ITEM_TM23, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM24, VAR_0x8002
    RemoveItem ITEM_TM24, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM25, VAR_0x8002
    RemoveItem ITEM_TM25, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM26, VAR_0x8002
    RemoveItem ITEM_TM26, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM27, VAR_0x8002
    RemoveItem ITEM_TM27, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM28, VAR_0x8002
    RemoveItem ITEM_TM28, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM29, VAR_0x8002
    RemoveItem ITEM_TM29, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM30, VAR_0x8002
    RemoveItem ITEM_TM30, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM31, VAR_0x8002
    RemoveItem ITEM_TM31, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM32, VAR_0x8002
    RemoveItem ITEM_TM32, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM33, VAR_0x8002
    RemoveItem ITEM_TM33, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM34, VAR_0x8002
    RemoveItem ITEM_TM34, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM35, VAR_0x8002
    RemoveItem ITEM_TM35, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM36, VAR_0x8002
    RemoveItem ITEM_TM36, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM37, VAR_0x8002
    RemoveItem ITEM_TM37, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM38, VAR_0x8002
    RemoveItem ITEM_TM38, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM39, VAR_0x8002
    RemoveItem ITEM_TM39, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM40, VAR_0x8002
    RemoveItem ITEM_TM40, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM41, VAR_0x8002
    RemoveItem ITEM_TM41, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM42, VAR_0x8002
    RemoveItem ITEM_TM42, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM43, VAR_0x8002
    RemoveItem ITEM_TM43, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM44, VAR_0x8002
    RemoveItem ITEM_TM44, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM45, VAR_0x8002
    RemoveItem ITEM_TM45, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM46, VAR_0x8002
    RemoveItem ITEM_TM46, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM47, VAR_0x8002
    RemoveItem ITEM_TM47, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM48, VAR_0x8002
    RemoveItem ITEM_TM48, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM49, VAR_0x8002
    RemoveItem ITEM_TM49, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM50, VAR_0x8002
    RemoveItem ITEM_TM50, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM51, VAR_0x8002
    RemoveItem ITEM_TM51, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM52, VAR_0x8002
    RemoveItem ITEM_TM52, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM53, VAR_0x8002
    RemoveItem ITEM_TM53, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM54, VAR_0x8002
    RemoveItem ITEM_TM54, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM55, VAR_0x8002
    RemoveItem ITEM_TM55, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM56, VAR_0x8002
    RemoveItem ITEM_TM56, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM57, VAR_0x8002
    RemoveItem ITEM_TM57, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM58, VAR_0x8002
    RemoveItem ITEM_TM58, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM59, VAR_0x8002
    RemoveItem ITEM_TM59, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM60, VAR_0x8002
    RemoveItem ITEM_TM60, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM61, VAR_0x8002
    RemoveItem ITEM_TM61, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM62, VAR_0x8002
    RemoveItem ITEM_TM62, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM63, VAR_0x8002
    RemoveItem ITEM_TM63, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM64, VAR_0x8002
    RemoveItem ITEM_TM64, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM65, VAR_0x8002
    RemoveItem ITEM_TM65, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM66, VAR_0x8002
    RemoveItem ITEM_TM66, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM67, VAR_0x8002
    RemoveItem ITEM_TM67, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM68, VAR_0x8002
    RemoveItem ITEM_TM68, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM69, VAR_0x8002
    RemoveItem ITEM_TM69, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM70, VAR_0x8002
    RemoveItem ITEM_TM70, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM71, VAR_0x8002
    RemoveItem ITEM_TM71, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM72, VAR_0x8002
    RemoveItem ITEM_TM72, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM73, VAR_0x8002
    RemoveItem ITEM_TM73, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM74, VAR_0x8002
    RemoveItem ITEM_TM74, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM75, VAR_0x8002
    RemoveItem ITEM_TM75, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM76, VAR_0x8002
    RemoveItem ITEM_TM76, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM77, VAR_0x8002
    RemoveItem ITEM_TM77, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM78, VAR_0x8002
    RemoveItem ITEM_TM78, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM79, VAR_0x8002
    RemoveItem ITEM_TM79, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM80, VAR_0x8002
    RemoveItem ITEM_TM80, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM81, VAR_0x8002
    RemoveItem ITEM_TM81, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM82, VAR_0x8002
    RemoveItem ITEM_TM82, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM83, VAR_0x8002
    RemoveItem ITEM_TM83, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM84, VAR_0x8002
    RemoveItem ITEM_TM84, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM85, VAR_0x8002
    RemoveItem ITEM_TM85, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM86, VAR_0x8002
    RemoveItem ITEM_TM86, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM87, VAR_0x8002
    RemoveItem ITEM_TM87, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM88, VAR_0x8002
    RemoveItem ITEM_TM88, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM89, VAR_0x8002
    RemoveItem ITEM_TM89, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM90, VAR_0x8002
    RemoveItem ITEM_TM90, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM91, VAR_0x8002
    RemoveItem ITEM_TM91, VAR_0x8002, VAR_RESULT
    GetItemQuantity ITEM_TM92, VAR_0x8002
    RemoveItem ITEM_TM92, VAR_0x8002, VAR_RESULT
    AddItem ITEM_TM01, 99, VAR_RESULT
    AddItem ITEM_TM02, 99, VAR_RESULT
    AddItem ITEM_TM03, 99, VAR_RESULT
    AddItem ITEM_TM04, 99, VAR_RESULT
    AddItem ITEM_TM05, 99, VAR_RESULT
    AddItem ITEM_TM06, 99, VAR_RESULT
    AddItem ITEM_TM07, 99, VAR_RESULT
    AddItem ITEM_TM08, 99, VAR_RESULT
    AddItem ITEM_TM09, 99, VAR_RESULT
    AddItem ITEM_TM10, 99, VAR_RESULT
    AddItem ITEM_TM11, 99, VAR_RESULT
    AddItem ITEM_TM12, 99, VAR_RESULT
    AddItem ITEM_TM13, 99, VAR_RESULT
    AddItem ITEM_TM14, 99, VAR_RESULT
    AddItem ITEM_TM15, 99, VAR_RESULT
    AddItem ITEM_TM16, 99, VAR_RESULT
    AddItem ITEM_TM17, 99, VAR_RESULT
    AddItem ITEM_TM18, 99, VAR_RESULT
    AddItem ITEM_TM19, 99, VAR_RESULT
    AddItem ITEM_TM20, 99, VAR_RESULT
    AddItem ITEM_TM21, 99, VAR_RESULT
    AddItem ITEM_TM22, 99, VAR_RESULT
    AddItem ITEM_TM23, 99, VAR_RESULT
    AddItem ITEM_TM24, 99, VAR_RESULT
    AddItem ITEM_TM25, 99, VAR_RESULT
    AddItem ITEM_TM26, 99, VAR_RESULT
    AddItem ITEM_TM27, 99, VAR_RESULT
    AddItem ITEM_TM28, 99, VAR_RESULT
    AddItem ITEM_TM29, 99, VAR_RESULT
    AddItem ITEM_TM30, 99, VAR_RESULT
    AddItem ITEM_TM31, 99, VAR_RESULT
    AddItem ITEM_TM32, 99, VAR_RESULT
    AddItem ITEM_TM33, 99, VAR_RESULT
    AddItem ITEM_TM34, 99, VAR_RESULT
    AddItem ITEM_TM35, 99, VAR_RESULT
    AddItem ITEM_TM36, 99, VAR_RESULT
    AddItem ITEM_TM37, 99, VAR_RESULT
    AddItem ITEM_TM38, 99, VAR_RESULT
    AddItem ITEM_TM39, 99, VAR_RESULT
    AddItem ITEM_TM40, 99, VAR_RESULT
    AddItem ITEM_TM41, 99, VAR_RESULT
    AddItem ITEM_TM42, 99, VAR_RESULT
    AddItem ITEM_TM43, 99, VAR_RESULT
    AddItem ITEM_TM44, 99, VAR_RESULT
    AddItem ITEM_TM45, 99, VAR_RESULT
    AddItem ITEM_TM46, 99, VAR_RESULT
    AddItem ITEM_TM47, 99, VAR_RESULT
    AddItem ITEM_TM48, 99, VAR_RESULT
    AddItem ITEM_TM49, 99, VAR_RESULT
    AddItem ITEM_TM50, 99, VAR_RESULT
    AddItem ITEM_TM51, 99, VAR_RESULT
    AddItem ITEM_TM52, 99, VAR_RESULT
    AddItem ITEM_TM53, 99, VAR_RESULT
    AddItem ITEM_TM54, 99, VAR_RESULT
    AddItem ITEM_TM55, 99, VAR_RESULT
    AddItem ITEM_TM56, 99, VAR_RESULT
    AddItem ITEM_TM57, 99, VAR_RESULT
    AddItem ITEM_TM58, 99, VAR_RESULT
    AddItem ITEM_TM59, 99, VAR_RESULT
    AddItem ITEM_TM60, 99, VAR_RESULT
    AddItem ITEM_TM61, 99, VAR_RESULT
    AddItem ITEM_TM62, 99, VAR_RESULT
    AddItem ITEM_TM63, 99, VAR_RESULT
    AddItem ITEM_TM64, 99, VAR_RESULT
    AddItem ITEM_TM65, 99, VAR_RESULT
    AddItem ITEM_TM66, 99, VAR_RESULT
    AddItem ITEM_TM67, 99, VAR_RESULT
    AddItem ITEM_TM68, 99, VAR_RESULT
    AddItem ITEM_TM69, 99, VAR_RESULT
    AddItem ITEM_TM70, 99, VAR_RESULT
    AddItem ITEM_TM71, 99, VAR_RESULT
    AddItem ITEM_TM72, 99, VAR_RESULT
    AddItem ITEM_TM73, 99, VAR_RESULT
    AddItem ITEM_TM74, 99, VAR_RESULT
    AddItem ITEM_TM75, 99, VAR_RESULT
    AddItem ITEM_TM76, 99, VAR_RESULT
    AddItem ITEM_TM77, 99, VAR_RESULT
    AddItem ITEM_TM78, 99, VAR_RESULT
    AddItem ITEM_TM79, 99, VAR_RESULT
    AddItem ITEM_TM80, 99, VAR_RESULT
    AddItem ITEM_TM81, 99, VAR_RESULT
    AddItem ITEM_TM82, 99, VAR_RESULT
    AddItem ITEM_TM83, 99, VAR_RESULT
    AddItem ITEM_TM84, 99, VAR_RESULT
    AddItem ITEM_TM85, 99, VAR_RESULT
    AddItem ITEM_TM86, 99, VAR_RESULT
    AddItem ITEM_TM87, 99, VAR_RESULT
    AddItem ITEM_TM88, 99, VAR_RESULT
    AddItem ITEM_TM89, 99, VAR_RESULT
    AddItem ITEM_TM90, 99, VAR_RESULT
    AddItem ITEM_TM91, 99, VAR_RESULT
    AddItem ITEM_TM92, 99, VAR_RESULT
    Message PokemonLeagueNorthPokecenter1F_Text_TMResetComplete
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeagueNorthPokecenter1F_TMResetCancel:
    CloseMessage
    ReleaseAll
    End

PokemonLeagueNorthPokecenter1F_VendorCommon:
    PokeMartCommonWithGreeting
    End

PokemonLeagueNorthPokecenter1F_VendorSpecial:
    PokeMartSpecialtiesWithGreeting MART_SPECIALTIES_ID_POKEMON_LEAGUE
    End

PokemonLeagueNorthPokecenter1F_CoordEvent_Rival:
    LockAll
    ClearFlag FLAG_HIDE_POKEMON_LEAGUE_NORTH_POKECENTER_1F_RIVAL
    AddObject LOCALID_LEAGUE_NORTH_RIVAL
    CallCommonScript CommonScript_SetRivalBGM
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    GoToIfEq VAR_0x8004, 10, PokemonLeagueNorthPokecenter1F_RivalEnterWest
    GoToIfEq VAR_0x8004, 11, PokemonLeagueNorthPokecenter1F_RivalEnterNorth
    GoToIfEq VAR_0x8004, 12, PokemonLeagueNorthPokecenter1F_RivalEnterEast
    End

PokemonLeagueNorthPokecenter1F_RivalEnterWest:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalEnterWest
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RivalIntro

PokemonLeagueNorthPokecenter1F_RivalEnterNorth:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalEnterNorth
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RivalIntro

PokemonLeagueNorthPokecenter1F_RivalEnterEast:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalEnterEast
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RivalIntro

PokemonLeagueNorthPokecenter1F_RivalIntro:
    ApplyMovement LOCALID_PLAYER, PokemonLeagueNorthPokecenter1F_Movement_PlayerFaceRival
    WaitMovement
    BufferRivalName 0
    Message PokemonLeagueNorthPokecenter1F_Text_RivalIntro
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, SPECIES_TURTWIG, PokemonLeagueNorthPokecenter1F_StartRivalTurtwigBattle
    GoToIfEq VAR_RESULT, SPECIES_CHIMCHAR, PokemonLeagueNorthPokecenter1F_StartRivalChimcharBattle
    GoTo PokemonLeagueNorthPokecenter1F_StartRivalPiplupBattle

PokemonLeagueNorthPokecenter1F_StartRivalPiplupBattle:
    StartTrainerBattle TRAINER_RIVAL_POKEMON_LEAGUE_PIPLUP
    GoTo PokemonLeagueNorthPokecenter1F_RivalPostBattle

PokemonLeagueNorthPokecenter1F_StartRivalTurtwigBattle:
    StartTrainerBattle TRAINER_RIVAL_POKEMON_LEAGUE_TURTWIG
    GoTo PokemonLeagueNorthPokecenter1F_RivalPostBattle

PokemonLeagueNorthPokecenter1F_StartRivalChimcharBattle:
    StartTrainerBattle TRAINER_RIVAL_POKEMON_LEAGUE_CHIMCHAR
    GoTo PokemonLeagueNorthPokecenter1F_RivalPostBattle

PokemonLeagueNorthPokecenter1F_RivalPostBattle:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonLeagueNorthPokecenter1F_BlackOutFromRivalBattle
    BufferRivalName 0
    BufferPlayerName 1
    Message PokemonLeagueNorthPokecenter1F_Text_RivalDefeat
    CloseMessage
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    GoToIfEq VAR_0x8004, 10, PokemonLeagueNorthPokecenter1F_RivalLeaveEast
    GoToIfEq VAR_0x8004, 11, PokemonLeagueNorthPokecenter1F_RivalLeaveSouth
    GoToIfEq VAR_0x8004, 12, PokemonLeagueNorthPokecenter1F_RivalLeaveWest
    End

PokemonLeagueNorthPokecenter1F_RivalLeaveEast:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveEast
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RemoveRival

PokemonLeagueNorthPokecenter1F_RivalLeaveSouth:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveSouth
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RemoveRival

PokemonLeagueNorthPokecenter1F_RivalLeaveWest:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveWest
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RemoveRival

PokemonLeagueNorthPokecenter1F_RemoveRival:
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_LEAGUE_NORTH_RIVAL
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    SetVar VAR_RIVAL_BEAT_SUNYSHORE_GYM, 1
    ReleaseAll
    End

PokemonLeagueNorthPokecenter1F_BlackOutFromRivalBattle:
    SetFlag FLAG_HIDE_POKEMON_LEAGUE_NORTH_POKECENTER_1F_RIVAL
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
PokemonLeagueNorthPokecenter1F_Movement_PlayerFaceRival:
    WalkOnSpotFastSouth
    EndMovement

    .balign 4, 0
PokemonLeagueNorthPokecenter1F_Movement_RivalEnterWest:
    WalkFastNorth 3
    WalkFastWest
    WalkFastNorth 3
    EndMovement

    .balign 4, 0
PokemonLeagueNorthPokecenter1F_Movement_RivalEnterNorth:
    WalkFastNorth 6
    EndMovement

    .balign 4, 0
PokemonLeagueNorthPokecenter1F_Movement_RivalEnterEast:
    WalkFastNorth 3
    WalkFastEast
    WalkFastNorth 3
    EndMovement

    .balign 4, 0
PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveEast:
    WalkFastSouth 3
    WalkFastEast
    WalkFastSouth 3
    EndMovement

    .balign 4, 0
PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveSouth:
    WalkFastSouth 6
    EndMovement

    .balign 4, 0
PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveWest:
    WalkFastSouth 3
    WalkFastWest
    WalkFastSouth 3
    EndMovement

PokemonLeagueNorthPokecenter1F_AceTrainerF:
    NPCMessage PokemonLeagueNorthPokecenter1F_Text_ImNeverGivingUp
    End

PokemonLeagueNorthPokecenter1F_Guitarist:
    NPCMessage PokemonLeagueNorthPokecenter1F_Text_ExperienceItForYourself
    End

PokemonLeagueNorthPokecenter1F_Nurse:
    SetVar VAR_0x8007, LOCALID_LEAGUE_NORTH_NURSE
    CallCommonScript CommonScript_PokecenterNurse
    End

    .balign 4, 0
