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
    GoToIfSet FLAG_POKEMON_LEAGUE_DOOR_GUARD_MOVED_AWAY, PokemonLeagueNorthPokecenter1F_Script_05EC
    End

PokemonLeagueNorthPokecenter1F_DoorGuard:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_POKEMON_LEAGUE_DOOR_GUARD_MOVED_AWAY, PokemonLeagueNorthPokecenter1F_Script_05F6
    Message PokemonLeagueNorthPokecenter1F_Text_ExamineGymBadges
    CloseMessage
    PlayFanfare SEQ_BADGE_sseq
    WaitFanfare
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PokemonLeagueNorthPokecenter1F_Script_0601
    GoToIfEq VAR_RESULT, 2, PokemonLeagueNorthPokecenter1F_Script_0611
    GoToIfEq VAR_RESULT, 3, PokemonLeagueNorthPokecenter1F_Script_0621
    End

PokemonLeagueNorthPokecenter1F_VendorCommon:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CallCommonScript CommonScript_VendorGreetingGeneric
    CloseMessageWithoutErasing
    PokeMartCommon 1
    ReleaseAll
    End

PokemonLeagueNorthPokecenter1F_VendorSpecial:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CallCommonScript CommonScript_VendorGreetingGeneric
    CloseMessageWithoutErasing
    PokeMartSpecialties 18
    ReleaseAll
    End

PokemonLeagueNorthPokecenter1F_CoordEvent_Rival:
    LockAll
    ClearFlag FLAG_HIDE_POKEMON_LEAGUE_NORTH_POKECENTER_1F_RIVAL
    AddObject 5
    CallCommonScript CommonScript_SetRivalBGM
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 10, PokemonLeagueNorthPokecenter1F_Script_0631
    GoToIfEq VAR_0x8004, 11, PokemonLeagueNorthPokecenter1F_Script_0641
    GoToIfEq VAR_0x8004, 12, PokemonLeagueNorthPokecenter1F_Script_0651
    End

PokemonLeagueNorthPokecenter1F_AceTrainerF:
    NPCMessage PokemonLeagueNorthPokecenter1F_Text_ImNeverGivingUp
    End

PokemonLeagueNorthPokecenter1F_Guitarist:
    NPCMessage PokemonLeagueNorthPokecenter1F_Text_ExperienceItForYourself
    End

PokemonLeagueNorthPokecenter1F_Nurse:
    SetVarFromValue VAR_0x8007, 3
    CallCommonScript CommonScript_PokecenterNurse
    End

PokemonLeagueNorthPokecenter1F_TMReset:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonLeagueNorthPokecenter1F_Text_TMResetPrompt
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PokemonLeagueNorthPokecenter1F_Script_077C
    Message PokemonLeagueNorthPokecenter1F_Text_TMResetComplete
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    SetVarFromValue VAR_0x8004, 0x0148
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0149
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x014A
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x014B
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x014C
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x014D
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x014E
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x014F
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0150
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0151
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0152
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0153
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0154
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0155
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0156
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0157
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0158
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0159
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x015A
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x015B
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x015C
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x015D
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x015E
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x015F
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0160
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0161
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0162
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0163
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0164
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0165
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0166
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0167
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0168
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0169
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x016A
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x016B
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x016C
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x016D
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x016E
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x016F
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0170
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0171
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0172
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0173
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0174
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0175
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0176
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0177
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0178
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0179
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x017A
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x017B
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x017C
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x017D
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x017E
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x017F
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0180
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0181
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0182
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0183
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0184
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0185
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0186
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0187
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0188
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0189
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x018A
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x018B
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x018C
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x018D
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x018E
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x018F
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0190
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0191
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0192
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0193
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0194
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0195
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0196
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0197
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0198
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x0199
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x019A
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x019B
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x019C
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x019D
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x019E
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x019F
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x01A0
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x01A1
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x01A2
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    SetVarFromValue VAR_0x8004, 0x01A3
    Call PokemonLeagueNorthPokecenter1F_Script_06A6
    PlayFanfare SEQ_FANFA5_sseq
    WaitFanfare
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoTo PokemonLeagueNorthPokecenter1F_Script_077C

    SetObjectEventPos LOCALID_LEAGUE_NORTH_DOOR_GUARD, 12, 3
    End

PokemonLeagueNorthPokecenter1F_Script_05EC:
    SetObjectEventPos LOCALID_LEAGUE_NORTH_DOOR_GUARD, 12, 3
    End

PokemonLeagueNorthPokecenter1F_Script_05F6:
    Message PokemonLeagueNorthPokecenter1F_Text_YouWillFaceTheEliteFour
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeagueNorthPokecenter1F_Script_0601:
    ApplyMovement LOCALID_LEAGUE_NORTH_DOOR_GUARD, PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayEastSouth
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_DoorGuardMovedAway

PokemonLeagueNorthPokecenter1F_Script_0611:
    ApplyMovement LOCALID_LEAGUE_NORTH_DOOR_GUARD, PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayWest
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_DoorGuardMovedAway

PokemonLeagueNorthPokecenter1F_Script_0621:
    ApplyMovement LOCALID_LEAGUE_NORTH_DOOR_GUARD, PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayEastWest
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_DoorGuardMovedAway

PokemonLeagueNorthPokecenter1F_Script_0631:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalEnterWest
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RivalIntro

PokemonLeagueNorthPokecenter1F_Script_0641:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalEnterNorth
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RivalIntro

PokemonLeagueNorthPokecenter1F_Script_0651:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalEnterEast
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RivalIntro

PokemonLeagueNorthPokecenter1F_DoorGuardMovedAway:
    SetFlag FLAG_POKEMON_LEAGUE_DOOR_GUARD_MOVED_AWAY
    Message PokemonLeagueNorthPokecenter1F_Text_CollectedAllGymBadges
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeagueNorthPokecenter1F_RivalIntro:
    ApplyMovement LOCALID_PLAYER, PokemonLeagueNorthPokecenter1F_Movement_PlayerFaceRival
    WaitMovement
    BufferRivalName 0
    Message PokemonLeagueNorthPokecenter1F_Text_RivalIntro
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, 0x0183, PokemonLeagueNorthPokecenter1F_StartRivalTurtwigBattle
    GoToIfEq VAR_RESULT, 0x0186, PokemonLeagueNorthPokecenter1F_StartRivalChimcharBattle
    GoTo PokemonLeagueNorthPokecenter1F_StartRivalPiplupBattle

PokemonLeagueNorthPokecenter1F_Script_06A6:
    AddItem 0x8004, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PokemonLeagueNorthPokecenter1F_Script_06A6
    Return

PokemonLeagueNorthPokecenter1F_StartRivalTurtwigBattle:
    StartTrainerBattle 0x01E0, 0
    GoTo PokemonLeagueNorthPokecenter1F_Script_06E1

PokemonLeagueNorthPokecenter1F_StartRivalChimcharBattle:
    StartTrainerBattle 0x01E1, 0
    GoTo PokemonLeagueNorthPokecenter1F_Script_06E1

PokemonLeagueNorthPokecenter1F_StartRivalPiplupBattle:
    StartTrainerBattle 0x01DF, 0
    GoTo PokemonLeagueNorthPokecenter1F_Script_06E1

PokemonLeagueNorthPokecenter1F_Script_06E1:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PokemonLeagueNorthPokecenter1F_Script_072C
    BufferRivalName 0
    BufferPlayerName 1
    Message PokemonLeagueNorthPokecenter1F_Text_RivalDefeat
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 10, PokemonLeagueNorthPokecenter1F_Script_0736
    GoToIfEq VAR_0x8004, 11, PokemonLeagueNorthPokecenter1F_Script_0746
    GoToIfEq VAR_0x8004, 12, PokemonLeagueNorthPokecenter1F_Script_0756
    End

PokemonLeagueNorthPokecenter1F_Script_072C:
    SetFlag FLAG_HIDE_POKEMON_LEAGUE_NORTH_POKECENTER_1F_RIVAL
    BlackOutFromBattle
    ReleaseAll
    End

PokemonLeagueNorthPokecenter1F_Script_0736:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveEast
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RemoveRival

PokemonLeagueNorthPokecenter1F_Script_0746:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveSouth
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RemoveRival

PokemonLeagueNorthPokecenter1F_Script_0756:
    ApplyMovement LOCALID_LEAGUE_NORTH_RIVAL, PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveWest
    WaitMovement
    GoTo PokemonLeagueNorthPokecenter1F_RemoveRival

PokemonLeagueNorthPokecenter1F_RemoveRival:
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_LEAGUE_NORTH_RIVAL
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    SetVarFromValue VAR_RIVAL_BEAT_SUNYSHORE_GYM, 1
    ReleaseAll
    End

PokemonLeagueNorthPokecenter1F_Script_077C:
    Message PokemonLeagueNorthPokecenter1F_Text_Imported_009
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0


PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayEastSouth:
    WalkNormalEast
    WalkOnSpotNormalSouth
    EndMovement

PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayWest:
    WalkNormalWest
    WalkOnSpotNormalEast
    EndMovement

PokemonLeagueNorthPokecenter1F_Movement_DoorGuardMoveAwayEastWest:
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

PokemonLeagueNorthPokecenter1F_Movement_RivalEnterWest:
    WalkFastNorth 3
    WalkFastWest
    WalkFastNorth 3
    EndMovement

PokemonLeagueNorthPokecenter1F_Movement_RivalEnterNorth:
    WalkFastNorth 6
    EndMovement

PokemonLeagueNorthPokecenter1F_Movement_RivalEnterEast:
    WalkFastNorth 3
    WalkFastEast
    WalkFastNorth 3
    EndMovement

PokemonLeagueNorthPokecenter1F_Movement_PlayerFaceRival:
    WalkOnSpotFastSouth
    EndMovement

PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveEast:
    WalkFastSouth 3
    WalkFastEast
    WalkFastSouth 3
    EndMovement

PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveSouth:
    WalkFastSouth 6
    EndMovement

PokemonLeagueNorthPokecenter1F_Movement_RivalLeaveWest:
    WalkFastSouth 3
    WalkFastWest
    WalkFastSouth 3
    EndMovement
