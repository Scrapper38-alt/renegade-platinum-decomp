#include "macros/scrcmd.inc"
#include "res/text/bank/route_212_south.h"


    ScriptEntry Route212South_SchoolKidM
    ScriptEntry Route212South_Lady
    ScriptEntry Route212South_Collector
    ScriptEntry Route212South_ArrowSignpostPastoriaCity
    ScriptEntry Route212South_SignboardShardsWanted
    ScriptEntry Route212South_PolicemanDanny
    ScriptEntry Route212South_OnTransition
    ScriptEntry Route212South_TrainerTipsSignpost
    ScriptEntry Route212South_CrasherWake
    ScriptEntry RenegadeHoneyTree_route_212_south
    ScriptEntryEnd

Route212South_OnTransition:
    GetTimeOfDay VAR_MAP_LOCAL_0x00
    GoToIfInRange VAR_MAP_LOCAL_0x00, TIMEOFDAY_MORNING, TIMEOFDAY_TWILIGHT, Route212South_SetPolicemanNoBattle
    GoToIfInRange VAR_MAP_LOCAL_0x00, TIMEOFDAY_NIGHT, TIMEOFDAY_LATE_NIGHT, Route212South_SetPolicemanBattle
    End

Route212South_SchoolKidM:
    NPCMessage Route212South_Text_CrossLogsOnBike
    End

Route212South_Lady:
    NPCMessage Route212South_Text_ImNotStuck
    End

Route212South_Collector:
    NPCMessage Route212South_Text_HowAboutPokemonMansion
    End

Route212South_ArrowSignpostPastoriaCity:
    ShowArrowSign Route212South_Text_SignPastoriaCity
    End

Route212South_SignboardShardsWanted:
    ShowLandmarkSign Route212South_Text_SignShardsWanted
    End

Route212South_TrainerTipsSignpost:
    ShowScrollingSign Route212South_Text_TrainerTipsBog
    End

Route212South_PolicemanDanny:
    NPCMessage Route212South_Text_ConstantPatrol
    End

Route212South_CrasherWake:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route212South_Text_Imported_007
    CloseMessage
    ApplyMovement 44, Route212South_Movement_CrasherWakeNoticePlayer
    WaitMovement
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8004, 458, Route212South_CrasherWakeWalkToPlayerX458
    CallIfEq VAR_0x8004, 459, Route212South_CrasherWakeWalkToPlayerX459
    CallIfEq VAR_0x8004, 460, Route212South_CrasherWakeWalkToPlayerX460
    CallIfEq VAR_0x8004, 461, Route212South_CrasherWakeWalkToPlayerX461
    Message Route212South_Text_Imported_008
    CloseMessage
    ApplyMovement 44, Route212South_Movement_CrasherWakeLeave
    WaitMovement
    RemoveObject 44
    SetFlag FLAG_UNK_0x0A08
    SetVar VAR_UNUSED_0x406E, 1
    ReleaseAll
    End

RenegadeHoneyTree_route_212_south:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_212_south_NoHoney
    Message Route212South_Text_Imported_009
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_212_south_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route212South_Text_Imported_010
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    Call RenegadeHoneyTree_route_212_south_SelectSpecies
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 34
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_212_south_Blackout
    ReleaseAll
    End

Route212South_SetPolicemanNoBattle:
    ClearFlag FLAG_HIDE_ROUTE_212_SOUTH_POLICEMAN_DANNY_NO_BATTLE
    SetFlag FLAG_HIDE_ROUTE_212_SOUTH_POLICEMAN_DANNY
    End

Route212South_SetPolicemanBattle:
    ClearFlag FLAG_HIDE_ROUTE_212_SOUTH_POLICEMAN_DANNY
    SetFlag FLAG_HIDE_ROUTE_212_SOUTH_POLICEMAN_DANNY_NO_BATTLE
    End

Route212South_CrasherWakeWalkToPlayerX458:
    ApplyMovement 44, Route212South_Movement_CrasherWakeWalkToPlayerX458
    WaitMovement
    Return

Route212South_CrasherWakeWalkToPlayerX459:
    ApplyMovement 44, Route212South_Movement_CrasherWakeWalkToPlayerX459
    WaitMovement
    Return

Route212South_CrasherWakeWalkToPlayerX460:
    ApplyMovement 44, Route212South_Movement_CrasherWakeWalkToPlayerX460
    WaitMovement
    Return

Route212South_CrasherWakeWalkToPlayerX461:
    ApplyMovement 44, Route212South_Movement_CrasherWakeWalkToPlayerX461
    WaitMovement
    Return

RenegadeHoneyTree_route_212_south_NoHoney:
    Message Route212South_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_212_south_Cancel:
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_212_south_SelectSpecies:
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_CHERRIM
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_212_south_SelectSpeciesDone
    SetVar VAR_0x8004, SPECIES_CHERRIM
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_212_south_SelectSpeciesDone
    SetVar VAR_0x8004, SPECIES_CHERRIM
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_212_south_SelectSpeciesDone
    SetVar VAR_0x8004, SPECIES_SHROOMISH
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_212_south_SelectSpeciesDone
    SetVar VAR_0x8004, SPECIES_SHROOMISH
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_212_south_SelectSpeciesDone
    SetVar VAR_0x8004, SPECIES_EXEGGCUTE
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_212_south_SelectSpeciesDone
    SetVar VAR_0x8004, SPECIES_EXEGGCUTE
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_212_south_SelectSpeciesDone
    SetVar VAR_0x8004, SPECIES_NUZLEAF
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_212_south_SelectSpeciesDone
    SetVar VAR_0x8004, SPECIES_NUZLEAF
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_212_south_SelectSpeciesDone
    SetVar VAR_0x8004, SPECIES_TANGELA
    Return
RenegadeHoneyTree_route_212_south_SelectSpeciesDone:
    Return

RenegadeHoneyTree_route_212_south_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
Route212South_Movement_CrasherWakeNoticePlayer:
    FaceSouth
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
Route212South_Movement_CrasherWakeLeave:
    WalkNormalNorth 7
    EndMovement

    .balign 4, 0
Route212South_Movement_CrasherWakeWalkToPlayerX458:
    WalkNormalWest
    WalkNormalSouth 2
    EndMovement

    .balign 4, 0
Route212South_Movement_CrasherWakeWalkToPlayerX459:
    WalkNormalSouth 2
    EndMovement

    .balign 4, 0
Route212South_Movement_CrasherWakeWalkToPlayerX460:
    WalkNormalEast
    WalkNormalSouth 2
    EndMovement

    .balign 4, 0
Route212South_Movement_CrasherWakeWalkToPlayerX461:
    WalkNormalEast 2
    WalkNormalSouth 2
    EndMovement
