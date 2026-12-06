#include "macros/scrcmd.inc"
#include "res/text/bank/route_210_north.h"
#include "res/field/maps/locals/route_210_north.h"


    ScriptEntry Route210North_BlackBelt
    ScriptEntry Route210North_ArrowSignpostCelesticTown
    ScriptEntry Route210North_SignboardGrandmaWilmasHouse
    ScriptEntry Route210North_Nurse
    ScriptEntry Route210North_CounterpartBattle
    ScriptEntry RenegadeHoneyTree_route_210_north
    ScriptEntryEnd

Route210North_BlackBelt:
    NPCMessage Route210North_Text_HowDoesDefogWork
    End

Route210North_ArrowSignpostCelesticTown:
    ShowArrowSign Route210North_Text_SignCelesticTown
    End

Route210North_SignboardGrandmaWilmasHouse:
    ShowLandmarkSign Route210North_Text_SignGrandmaWilmasHouse
    End

    .balign 4, 0

RenegadeHoneyTree_route_210_north:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_210_north_NoHoney
    Message Route210North_Text_Imported_011
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_210_north_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route210North_Text_Imported_012
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_STARAVIA
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_PIDGEOTTO
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_PIDGEOTTO
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_NOCTOWL
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_NOCTOWL
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_SWELLOW
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_SWELLOW
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_210_north_Battle
    SetVar VAR_0x8004, SPECIES_FARFETCHD
RenegadeHoneyTree_route_210_north_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 37
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_210_north_Blackout
    ReleaseAll
    End
RenegadeHoneyTree_route_210_north_NoHoney:
    Message Route210North_Text_Imported_013
    WaitButton
RenegadeHoneyTree_route_210_north_Cancel:
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_210_north_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End

Route210North_Nurse:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route210North_Text_Imported_003
    HealParty
    WaitButton
    CloseMessage
    Message Route210North_Text_Imported_004
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route210North_CounterpartBattle:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, GENDER_MALE, Route210North_DawnBattle
    GoToIfEq VAR_RESULT, GENDER_FEMALE, Route210North_LucasBattle
    ReleaseAll
    End

Route210North_DawnBattle:
    SetVar VAR_OBJ_GFX_ID_0, OBJ_EVENT_GFX_PLAYER_F
    GoTo Route210North_RevealCounterpart

Route210North_LucasBattle:
    SetVar VAR_OBJ_GFX_ID_0, OBJ_EVENT_GFX_PLAYER_M

Route210North_RevealCounterpart:
    SetObjectEventPos LOCALID_ROUTE_210_NORTH_COUNTERPART, 489, 530
    AddObject LOCALID_ROUTE_210_NORTH_COUNTERPART
    WaitMovement
    CallCommonScript 0x07F8
    BufferPlayerName 0
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    GoToIfEq VAR_0x8005, 528, Route210North_Approach528
    GoToIfEq VAR_0x8005, 529, Route210North_Approach529
    GoToIfEq VAR_0x8005, 530, Route210North_Approach530
    GoToIfEq VAR_0x8005, 531, Route210North_Approach531
    ApplyMovement LOCALID_ROUTE_210_NORTH_COUNTERPART, Route210North_Movement_Approach532
    GoTo Route210North_ApproachDone
Route210North_Approach528:
    ApplyMovement LOCALID_ROUTE_210_NORTH_COUNTERPART, Route210North_Movement_Approach528
    GoTo Route210North_ApproachDone
Route210North_Approach529:
    ApplyMovement LOCALID_ROUTE_210_NORTH_COUNTERPART, Route210North_Movement_Approach529
    GoTo Route210North_ApproachDone
Route210North_Approach530:
    ApplyMovement LOCALID_ROUTE_210_NORTH_COUNTERPART, Route210North_Movement_Approach530
    GoTo Route210North_ApproachDone
Route210North_Approach531:
    ApplyMovement LOCALID_ROUTE_210_NORTH_COUNTERPART, Route210North_Movement_Approach531
Route210North_ApproachDone:
    WaitMovement
    BufferPlayerName 0
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, GENDER_MALE, Route210North_DawnGreeting
    GoTo Route210North_LucasGreeting

Route210North_DawnGreeting:
    BufferPlayerName 0
    Message Route210North_Text_Imported_005
    WaitButton
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn
    WaitFadeScreen
    Message Route210North_Text_Imported_006
    GoTo Route210North_StartCounterpartBattle

Route210North_LucasGreeting:
    BufferPlayerName 0
    Message Route210North_Text_Imported_008
    WaitButton
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn
    WaitFadeScreen
    Message Route210North_Text_Imported_009

Route210North_StartCounterpartBattle:
    WaitButton
    CloseMessage
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, GENDER_MALE, Route210North_SetDawnBattleTeam
    GoToIfEq VAR_RESULT, GENDER_FEMALE, Route210North_SetLucasBattleTeam
    End

Route210North_SetDawnBattleTeam:
    GetPlayerStarterSpecies VAR_RESULT
    SetVar VAR_0x8004, TRAINER_RENEGADE_0963_DAWN
    GoToIfEq VAR_RESULT, SPECIES_CHIMCHAR, Route210North_Battle
    SetVar VAR_0x8004, TRAINER_RENEGADE_0964_DAWN
    GoToIfEq VAR_RESULT, SPECIES_PIPLUP, Route210North_Battle
    SetVar VAR_0x8004, TRAINER_RENEGADE_0965_DAWN
    GoTo Route210North_Battle

Route210North_SetLucasBattleTeam:
    GetPlayerStarterSpecies VAR_RESULT
    SetVar VAR_0x8004, TRAINER_RENEGADE_0966_LUCAS
    GoToIfEq VAR_RESULT, SPECIES_CHIMCHAR, Route210North_Battle
    SetVar VAR_0x8004, TRAINER_RENEGADE_0967_LUCAS
    GoToIfEq VAR_RESULT, SPECIES_PIPLUP, Route210North_Battle
    SetVar VAR_0x8004, TRAINER_RENEGADE_0968_LUCAS

Route210North_Battle:
    StartTrainerBattle VAR_0x8004, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route210North_Blackout
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, GENDER_MALE, Route210North_DawnWon
    Message Route210North_Text_Imported_010
    GoTo Route210North_FinishCounterpartEvent
Route210North_DawnWon:
    Message Route210North_Text_Imported_007
Route210North_FinishCounterpartEvent:
    WaitButton
    CloseMessage
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    CallIfEq VAR_0x8005, 528, Route210North_Depart528
    CallIfEq VAR_0x8005, 529, Route210North_Depart529
    CallIfEq VAR_0x8005, 530, Route210North_Depart530
    CallIfEq VAR_0x8005, 531, Route210North_Depart531
    CallIfEq VAR_0x8005, 532, Route210North_Depart532
    SetVar VAR_UNUSED_0x40EC, 1
    SetVar VAR_UNUSED_0x406D, 1
    SetFlag FLAG_UNK_0x09F6
    ReleaseAll
    End

Route210North_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End

Route210North_Depart528:
    ApplyMovement LOCALID_ROUTE_210_NORTH_COUNTERPART, Route210North_Movement_Depart528
    WaitMovement
    Return

Route210North_Depart529:
    ApplyMovement LOCALID_ROUTE_210_NORTH_COUNTERPART, Route210North_Movement_Depart529
    WaitMovement
    Return

Route210North_Depart530:
    ApplyMovement LOCALID_ROUTE_210_NORTH_COUNTERPART, Route210North_Movement_Depart530
    WaitMovement
    Return

Route210North_Depart531:
    ApplyMovement LOCALID_ROUTE_210_NORTH_COUNTERPART, Route210North_Movement_Depart531
    WaitMovement
    Return

Route210North_Depart532:
    ApplyMovement LOCALID_ROUTE_210_NORTH_COUNTERPART, Route210North_Movement_Depart532
    WaitMovement
    Return

    .balign 4, 0

Route210North_Movement_Approach528:
    WalkNormalWest 3
    WalkNormalNorth 2
    WalkNormalWest 2
    EndMovement

Route210North_Movement_Approach529:
    WalkNormalWest 3
    WalkNormalNorth 1
    WalkNormalWest 2
    EndMovement

Route210North_Movement_Approach530:
    WalkNormalWest 5
    EndMovement

Route210North_Movement_Approach531:
    WalkNormalWest 3
    WalkNormalSouth 1
    WalkNormalWest 2
    EndMovement

Route210North_Movement_Approach532:
    WalkNormalWest 3
    WalkNormalSouth 2
    WalkNormalWest 2
    EndMovement

Route210North_Movement_Depart528:
    WalkNormalEast 3
    WalkNormalSouth 2
    WalkNormalEast 5
    EndMovement

Route210North_Movement_Depart529:
    WalkNormalEast 3
    WalkNormalSouth 1
    WalkNormalEast 5
    EndMovement

Route210North_Movement_Depart530:
    WalkNormalEast 8
    EndMovement

Route210North_Movement_Depart531:
    WalkNormalEast 3
    WalkNormalNorth 1
    WalkNormalEast 5
    EndMovement

Route210North_Movement_Depart532:
    WalkNormalEast 3
    WalkNormalNorth 2
    WalkNormalEast 5
    EndMovement
