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
    GetTimeOfDay VAR_MAP_LOCAL_0x00
    GoToIfInRange VAR_MAP_LOCAL_0x00, TIMEOFDAY_MORNING, TIMEOFDAY_TWILIGHT, Route212North_SetPolicemenNoBattle
    GoToIfInRange VAR_MAP_LOCAL_0x00, TIMEOFDAY_NIGHT, TIMEOFDAY_LATE_NIGHT, Route212North_SetPolicemenBattle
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
    ShowScrollingSign Route212North_Text_TrainerTipsReorganizeItems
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
    NPCMessage Route212North_Text_Imported_009
    End

Route212North_GalacticGruntPath:
    NPCMessage Route212North_Text_Imported_011
    End

Route212North_GalacticGruntWoman:
    NPCMessage Route212North_Text_Imported_013
    End

Route212North_GalacticInvasion:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message Route212North_Text_Imported_017
    WaitButton
    CloseMessage
    SetVar VAR_UNUSED_0x40A2, 1
    ReleaseAll
    End

Route212North_BarryReturn:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message Route212North_Text_Imported_020
    WaitButton
    Message Route212North_Text_Imported_021
    WaitButton
    CloseMessage
    SetVar VAR_UNUSED_0x408F, 1
    ReleaseAll
    End

Route212North_Idol:
    NPCMessage Route212North_Text_Imported_022
    End

Route212North_Reporter:
    NPCMessage Route212North_Text_Imported_023
    End

Route212North_Cameraman:
    NPCMessage Route212North_Text_Imported_024
    End

Route212North_Worker:
    NPCMessage Route212North_Text_Imported_025
    End

Route212North_Dummy20:
    End

Route212North_Dummy21:
    End

    .balign 4, 0

RenegadeHoneyTree_route_212_north:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_212_north_NoHoney
    Message Route212North_Text_Imported_026
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_212_north_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route212North_Text_Imported_027
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_CHERUBI
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_212_north_Battle
    SetVar VAR_0x8004, SPECIES_CHERUBI
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_212_north_Battle
    SetVar VAR_0x8004, SPECIES_CHERUBI
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_212_north_Battle
    SetVar VAR_0x8004, SPECIES_SHROOMISH
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_212_north_Battle
    SetVar VAR_0x8004, SPECIES_SHROOMISH
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_212_north_Battle
    SetVar VAR_0x8004, SPECIES_EXEGGCUTE
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_212_north_Battle
    SetVar VAR_0x8004, SPECIES_EXEGGCUTE
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_212_north_Battle
    SetVar VAR_0x8004, SPECIES_NUZLEAF
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_212_north_Battle
    SetVar VAR_0x8004, SPECIES_NUZLEAF
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_212_north_Battle
    SetVar VAR_0x8004, SPECIES_TANGELA
RenegadeHoneyTree_route_212_north_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 25
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_212_north_Blackout
    ReleaseAll
    End
RenegadeHoneyTree_route_212_north_NoHoney:
    Message Route212North_Text_Imported_028
    WaitButton
RenegadeHoneyTree_route_212_north_Cancel:
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_212_north_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
