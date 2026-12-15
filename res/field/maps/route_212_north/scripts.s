#include "macros/scrcmd.inc"
#include "res/text/bank/route_212_north.h"

    ScriptEntry Route212North_Youngster
    ScriptEntry Route212North_ArrowSignpostHearthomeCity
    ScriptEntry Route212North_SignboardPokemonMansion
    ScriptEntry Route212North_TrainerTipsSignpost
    ScriptEntry Route212North_Collector
    ScriptEntry Route212North_PolicemanBobby
    ScriptEntry Route212North_PolicemanAlex
    ScriptEntry Route212North_PolicemanDylan
    ScriptEntry Route212North_PolicemanCaleb
    ScriptEntry Route212North_OnTransition
    ScriptEntry Route212North_GalacticGruntTree
    ScriptEntry Route212North_GalacticGruntPath
    ScriptEntry Route212North_GalacticGruntWoman
    ScriptEntry Route212North_GalacticInvasion
    ScriptEntry Route212North_BarryReturn
    ScriptEntry Route212North_Idol
    ScriptEntry Route212North_Reporter
    ScriptEntry Route212North_Cameraman
    ScriptEntry Route212North_Worker
    ScriptEntry Route212North_Dummy20
    ScriptEntry Route212North_Dummy21
    ScriptEntry RenegadeHoneyTree_route_212_north
    ScriptEntryEnd


Route212North_OnTransition:
    GoToIfSet FLAG_UNK_0x09F9, Route212North_Script_0431
    GetTimeOfDay VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, Route212North_SetPolicemenNoBattle
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, Route212North_SetPolicemenNoBattle
    GoToIfEq VAR_MAP_LOCAL_0x00, 2, Route212North_SetPolicemenNoBattle
    GoToIfEq VAR_MAP_LOCAL_0x00, 3, Route212North_SetPolicemenBattle
    GoToIfEq VAR_MAP_LOCAL_0x00, 4, Route212North_SetPolicemenBattle
    End

Route212North_Youngster:
    NPCMessage Route212North_Text_MrBacklotLikesVisitors
    End

Route212North_ArrowSignpostHearthomeCity:
    ShowArrowSign Route212North_Text_SignHearthomeCity
    End

Route212North_SignboardPokemonMansion:
    ShowLandmarkSign Route212North_Text_SignPokemonMansion
    End

Route212North_TrainerTipsSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage Route212North_Text_TrainerTipsReorganizeItems, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

Route212North_Collector:
    NPCMessage Route212North_Text_FindAttractiveTree
    End

Route212North_PolicemanBobby:
    NPCMessage Route212North_Text_SayHiToPolicemen
    End

Route212North_PolicemanAlex:
    NPCMessage Route212North_Text_PatrolsDayAndNight
    End

Route212North_PolicemanDylan:
    NPCMessage Route212North_Text_WorkingHard
    End

Route212North_PolicemanCaleb:
    NPCMessage Route212North_Text_PatrolTooMuch
    End

Route212North_GalacticGruntTree:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_LEADER_GARDENIA_REMATCH, Route212North_Script_0497
    PlayFanfare SEQ_EYE_GINGA_sseq
    Message Route212North_Text_Imported_009
    CloseMessage
    StartTrainerBattle 0x03B3, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212North_Script_04A2
    SetFlag FLAG_DEFEATED_TRAINER_LEADER_GARDENIA_REMATCH
    ReleaseAll
    End

Route212North_GalacticGruntPath:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_LEADER_ROARK_REMATCH, Route212North_Script_04AA
    PlayFanfare SEQ_EYE_GINGA_sseq
    Message Route212North_Text_Imported_010
    CloseMessage
    StartTrainerBattle 0x03B4, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212North_Script_04A2
    SetFlag FLAG_DEFEATED_TRAINER_LEADER_ROARK_REMATCH
    ReleaseAll
    End

Route212North_GalacticGruntWoman:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_LEADER_WAKE_REMATCH, Route212North_Script_04B5
    PlayFanfare SEQ_EYE_GINGA_sseq
    Message Route212North_Text_Imported_013
    CloseMessage
    StartTrainerBattle 0x03B5, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212North_Script_04A2
    SetFlag FLAG_DEFEATED_TRAINER_LEADER_WAKE_REMATCH
    ReleaseAll
    End

Route212North_GalacticInvasion:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    PlayFanfare SEQ_EYE_GINGA_sseq
    BufferPlayerName 0
    ApplyMovement 33, Route212North_Movement_05AC
    ApplyMovement 34, Route212North_Movement_05AC
    WaitMovement
    ApplyMovement 33, Route212North_Movement_05B4
    WaitMovement
    Message Route212North_Text_Imported_015
    CloseMessage
    ApplyMovement 34, Route212North_Movement_05B4
    WaitMovement
    Message Route212North_Text_Imported_016
    CloseMessage
    ApplyMovement 33, Route212North_Movement_05B4
    ApplyMovement 34, Route212North_Movement_05B4
    WaitMovement
    Message Route212North_Text_Imported_017
    CloseMessage
    StartTrainerBattle 0x03B6, 0x03B7
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212North_Script_04A2
    SetVarFromValue VAR_UNUSED_0x40A2, 1
    ApplyMovement 33, Route212North_Movement_05BC
    ApplyMovement 34, Route212North_Movement_05C4
    WaitMovement
    ApplyMovement 33, Route212North_Movement_05CC
    WaitMovement
    Message Route212North_Text_Imported_018
    CloseMessage
    ApplyMovement 34, Route212North_Movement_05D4
    WaitMovement
    Message Route212North_Text_Imported_019
    CloseMessage
    ApplyMovement 33, Route212North_Movement_05DC
    ApplyMovement 34, Route212North_Movement_05DC
    WaitMovement
    RemoveObject 33
    RemoveObject 34
    SetFlag FLAG_UNK_0x09FB
    ReleaseAll
    End

Route212North_BarryReturn:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferRivalName 0
    BufferPlayerName 1
    Message Route212North_Text_Imported_020
    CloseMessage
    CallCommonScript CommonScript_SetRivalBGM
    ApplyMovement LOCALID_PLAYER, Route212North_Movement_05E4
    WaitMovement
    RemoveObject 35
    GetPlayerMapPos 0x8004, 0x8005
    SetObjectEventPos 35, 0x8004, 0x0326
    AddObject 35
    LockObject 35
    ApplyMovement 35, Route212North_Movement_05DC
    WaitMovement
    Message Route212North_Text_Imported_021
    CloseMessage
    CallIfEq VAR_0x8004, 0x01D5, Route212North_Script_04C0
    CallIfEq VAR_0x8004, 0x01D6, Route212North_Script_04C0
    CallIfEq VAR_0x8004, 0x01D7, Route212North_Script_04CC
    CallCommonScript CommonScript_FadeToDefaultMusic
    SetVarFromValue VAR_UNUSED_0x408F, 1
    RemoveObject 35
    ReleaseAll
    End

Route212North_Idol:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message Route212North_Text_Imported_022
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212North_Reporter:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message Route212North_Text_Imported_023
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212North_Cameraman:
    NPCMessage Route212North_Text_Imported_024
    End

Route212North_Worker:
    NPCMessage Route212North_Text_Imported_025
    End

Route212North_Dummy20:
Route212North_Dummy21:
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_BOBBY_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_ALEX_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_DYLAN_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_CALEB_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_BOBBY
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_ALEX
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_DYLAN
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_CALEB
    End

RenegadeHoneyTree_route_212_north:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212North_Script_04D8
    Message Route212North_Text_Imported_026
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route212North_Script_04E3
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route212North_Text_Imported_027
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call Route212North_Script_04E9
    PlayCry 0x8004, 0
    WaitCry
    StartLegendaryBattle 0x8004, 25
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212North_Script_05A2
    ReleaseAll
    End

Route212North_Script_0431:
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_BOBBY_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_ALEX_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_DYLAN_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_CALEB_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_BOBBY
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_ALEX
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_DYLAN
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_CALEB
    End

Route212North_SetPolicemenNoBattle:
    ClearFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_BOBBY_NO_BATTLE
    ClearFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_ALEX_NO_BATTLE
    ClearFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_DYLAN_NO_BATTLE
    ClearFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_CALEB_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_BOBBY
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_ALEX
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_DYLAN
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_CALEB
    End

Route212North_SetPolicemenBattle:
    ClearFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_BOBBY
    ClearFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_ALEX
    ClearFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_DYLAN
    ClearFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_CALEB
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_BOBBY_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_ALEX_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_DYLAN_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_NORTH_POLICEMAN_CALEB_NO_BATTLE
    End

Route212North_Script_0497:
    Message Route212North_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212North_Script_04A2:
    WaitFanfare
    BlackOutFromBattle
    ReleaseAll
    End

Route212North_Script_04AA:
    Message Route212North_Text_Imported_012
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212North_Script_04B5:
    Message Route212North_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212North_Script_04C0:
    ApplyMovement 35, Route212North_Movement_05EC
    WaitMovement
    Return

Route212North_Script_04CC:
    ApplyMovement 35, Route212North_Movement_05F8
    WaitMovement
    Return

Route212North_Script_04D8:
    Message Route212North_Text_Imported_028
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212North_Script_04E3:
    CloseMessage
    ReleaseAll
    End

Route212North_Script_04E9:
    GetRandom VAR_RESULT, 10
    SetVarFromValue VAR_0x8004, 0x01A4
    GoToIfEq VAR_RESULT, 0, Route212North_Script_05A8
    SetVarFromValue VAR_0x8004, 0x01A4
    GoToIfEq VAR_RESULT, 1, Route212North_Script_05A8
    SetVarFromValue VAR_0x8004, 0x01A4
    GoToIfEq VAR_RESULT, 2, Route212North_Script_05A8
    SetVarFromValue VAR_0x8004, 0x011D
    GoToIfEq VAR_RESULT, 3, Route212North_Script_05A8
    SetVarFromValue VAR_0x8004, 0x011D
    GoToIfEq VAR_RESULT, 4, Route212North_Script_05A8
    SetVarFromValue VAR_0x8004, 102
    GoToIfEq VAR_RESULT, 5, Route212North_Script_05A8
    SetVarFromValue VAR_0x8004, 102
    GoToIfEq VAR_RESULT, 6, Route212North_Script_05A8
    SetVarFromValue VAR_0x8004, 0x0112
    GoToIfEq VAR_RESULT, 7, Route212North_Script_05A8
    SetVarFromValue VAR_0x8004, 0x0112
    GoToIfEq VAR_RESULT, 8, Route212North_Script_05A8
    SetVarFromValue VAR_0x8004, 114
    Return

Route212North_Script_05A2:
    BlackOutFromBattle
    ReleaseAll
    End

Route212North_Script_05A8:
    Return

    .balign 4, 0


Route212North_Movement_05AC:
    EmoteExclamationMark
    EndMovement

Route212North_Movement_05B4:
    WalkOnSpotFastSouth 4
    EndMovement

Route212North_Movement_05BC:
    WalkOnSpotFastEast
    EndMovement

Route212North_Movement_05C4:
    WalkOnSpotFastWest
    EndMovement

Route212North_Movement_05CC:
    WalkOnSpotFastEast 4
    EndMovement

Route212North_Movement_05D4:
    WalkOnSpotFastWest 4
    EndMovement

Route212North_Movement_05DC:
    WalkFastNorth 7
    EndMovement

Route212North_Movement_05E4:
    WalkOnSpotNormalSouth
    EndMovement

Route212North_Movement_05EC:
    WalkFastEast
    WalkFastNorth 10
    EndMovement

Route212North_Movement_05F8:
    WalkFastWest
    WalkFastNorth 10
    EndMovement
