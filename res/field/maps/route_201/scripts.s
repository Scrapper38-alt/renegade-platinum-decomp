#include "macros/scrcmd.inc"
#include "res/text/bank/route_201.h"
#include "res/field/maps/locals/route_201.h"

#define LOCALID_DP_FOLLOWER 254

    ScriptEntry Route201_OnTransition
    ScriptEntry Route201_CoordEvent_ChooseStarterScene
    ScriptEntry Route201_CoordEvent_FollowingRivalStopPlayerSouth
    ScriptEntry Route201_CoordEvent_PickAPokemon
    ScriptEntry Route201_DPProfRowanScene_Unused
    ScriptEntry Route201_ArrowSignpostTwinleafTown
    ScriptEntry Route201_ArrowSignpostSandgemTown
    ScriptEntry Route201_TrainerTipsSignpost
    ScriptEntry Route201_BreederM
    ScriptEntry Route201_Cashier
    ScriptEntry Route201_SchoolKidM
    ScriptEntry Route201_Lass
    ScriptEntry Route201_Briefcase
    ScriptEntry Route201_CoordEvent_FollowingRivalStopPlayerEast
    ScriptEntry Route201_ProfRowan
    ScriptEntry Route201_CoordEvent_RivalStartFollowing
    ScriptEntry Route201_MewPachirisu
    ScriptEntry Route201_MewBattle
    ScriptEntryEnd


Route201_OnTransition:
    GetPlayerGender VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, Route201_Script_0543
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, Route201_Script_054B
    End

Route201_CoordEvent_ChooseStarterScene:
    LockAll
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalNoticePlayer
    WaitMovement
    Message Route201_Text_TooSlow
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 110, Route201_Script_0553
    GoToIfEq VAR_0x8004, 111, Route201_Script_057D
    GoToIfEq VAR_0x8004, 112, Route201_Script_05A7
    GoToIfEq VAR_0x8004, 113, Route201_Script_05D1
    End

Route201_Briefcase:
    LockAll
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    SetFlag FLAG_HIDE_ROUTE_201_BRIEFCASE
    RemoveObject LOCALID_BRIEFCASE
    StartChooseStarterScene
    SaveChosenStarter
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GetPlayerStarterSpecies VAR_0x8000
    GivePokemon 0x8000, 5, 0, 0x800C
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_0E48
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalFaceWest
    ApplyMovement LOCALID_PLAYER, Route201_Movement_0E58
    WaitMovement
    BufferRivalName 0
    BufferRivalStarterSpeciesName 2
    Message Route201_Text_ImPickingThisStarter
    Message Route201_Text_IHopeYoullDoWell
    Message Route201_Text_ComeSeeMeInSandgemTown
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_ProfRowanLeave
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalMoveAwayForProfRowan
    ApplyMovement LOCALID_PLAYER, Route201_Movement_0E84
    WaitMovement
    SetFlag FLAG_HIDE_ROUTE_201_PROF_ROWAN
    RemoveObject LOCALID_PROF_ROWAN
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_DawnLeave
    GoTo Route201_LucasLeave

    LockAll
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, 3, Route201_Script_063F
    GoTo Route201_Script_066F

    LockAll
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerTurnToRivalNorth
    ApplyMovement LOCALID_RIVAL, Route201_Movement_0E98
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_TheLakesNotThatWay
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 110, Route201_PlayerAndRivalWalkBackNorth
    GoToIfEq VAR_0x8004, 111, Route201_PlayerAndRivalWalkBackNorth
    GoToIfEq VAR_0x8004, 112, Route201_PlayerAndRivalWalkBackNorth
    GoToIfEq VAR_0x8004, 113, Route201_PlayerAndRivalWalkBackNorth
    End

Route201_CoordEvent_FollowingRivalStopPlayerEast:
    LockAll
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, 3, Route201_Script_063F
    GoTo Route201_Script_066F

    LockAll
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerTurnToRivalNorth
    ApplyMovement LOCALID_RIVAL, Route201_Movement_0E98
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_TheLakesNotThatWay
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 110, Route201_PlayerAndRivalWalkBackNorth
    GoToIfEq VAR_0x8004, 111, Route201_PlayerAndRivalWalkBackNorth
    GoToIfEq VAR_0x8004, 112, Route201_PlayerAndRivalWalkBackNorth
    GoToIfEq VAR_0x8004, 113, Route201_PlayerAndRivalWalkBackNorth
    End

Route201_CoordEvent_FollowingRivalStopPlayerSouth:
    LockAll
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerTurnToRivalNorth
    ApplyMovement LOCALID_RIVAL, Route201_Movement_0E98
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_TheLakesNotThatWay
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 110, Route201_PlayerAndRivalWalkBackNorth
    GoToIfEq VAR_0x8004, 111, Route201_PlayerAndRivalWalkBackNorth
    GoToIfEq VAR_0x8004, 112, Route201_PlayerAndRivalWalkBackNorth
    GoToIfEq VAR_0x8004, 113, Route201_PlayerAndRivalWalkBackNorth
    End

Route201_CoordEvent_PickAPokemon:
    LockAll
    ApplyMovement LOCALID_RIVAL, Route201_Movement_0EA0
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_PickAPokemon
    CloseMessage
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, 3, Route201_Script_06BF
    GoTo Route201_Script_06CF

    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x0355, Route201_Script_06DF
    GoToIfEq VAR_0x8005, 0x0356, Route201_Script_0711
    GoToIfEq VAR_0x8005, 0x0357, Route201_DPNoticeProfRowanZ855_Unused
    End

Route201_DPProfRowanScene_Unused:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x0355, Route201_Script_06DF
    GoToIfEq VAR_0x8005, 0x0356, Route201_Script_0711
    GoToIfEq VAR_0x8005, 0x0357, Route201_DPNoticeProfRowanZ855_Unused
    End

Route201_BreederM:
    NPCMessage Route201_Text_PokemonLurkInGrass
    End

Route201_SchoolKidM:
    NPCMessage Route201_Text_ThatLedgeIsOneWay
    End

Route201_Lass:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_HAS_POKEDEX, Route201_Script_077D
    Message Route201_Text_IfHPIsLowGoHome
    GoTo Route201_Script_0786

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_ROUTE_201_POTION, Route201_Script_078E
    Message Route201_Text_PotionAsFreeSample
    SetVarFromValue VAR_0x8004, 17
    SetVarFromValue VAR_0x8005, 10
    CanFitItem 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_Script_0799
    SetFlag FLAG_RECEIVED_ROUTE_201_POTION
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    ReleaseAll
    End

Route201_Cashier:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_ROUTE_201_POTION, Route201_Script_078E
    Message Route201_Text_PotionAsFreeSample
    SetVarFromValue VAR_0x8004, 17
    SetVarFromValue VAR_0x8005, 10
    CanFitItem 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_Script_0799
    SetFlag FLAG_RECEIVED_ROUTE_201_POTION
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    ReleaseAll
    End

Route201_ProfRowan:
    NPCMessage Route201_Text_RowanGoOnChooseAPokemon
    End

Route201_CoordEvent_RivalStartFollowing:
    LockAll
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalNoticePlayer
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_LetsCatchThatLegendary
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 110, Route201_Script_07A3
    GoToIfEq VAR_0x8004, 111, Route201_Script_07B3
    GoToIfEq VAR_0x8004, 112, Route201_Script_07C3
    GoToIfEq VAR_0x8004, 113, Route201_Script_07D3
    End

Route201_ArrowSignpostTwinleafTown:
    ShowArrowSign Route201_Text_SignTwinleafTown
    End

Route201_ArrowSignpostSandgemTown:
    ShowArrowSign Route201_Text_SignSandgemTown
    End

Route201_TrainerTipsSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage Route201_Text_TrainerTipsTalkToAnyone, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

Route201_MewPachirisu:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayCry SPECIES_PACHIRISU, 0
    Message Route201_Text_Imported_063
    WaitCry
    CloseMessage
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    SetFlag FLAG_UNK_0x0A1D
    RemoveObject LOCALID_MEW_PACHIRISU
    RemoveObject LOCALID_MEW_ROUTE_201
    ClearFlag FLAG_UNK_0x0A3A
    AddObject LOCALID_MEW_ROUTE_201
    Call Route201_Script_07E3
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    WaitTime 15, VAR_RESULT
    PlayCry SPECIES_MEW, 0
    Message Route201_Text_Imported_064
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route201_MewBattle:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayCry SPECIES_MEW, 0
    Message Route201_Text_Imported_065
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_MEW, 40
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_Script_0803
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route201_Script_0809
    RemoveObject LOCALID_MEW_ROUTE_201
    SetFlag FLAG_UNK_0x0A3A
    ReleaseAll
    End

Route201_Script_0543:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 97
    End

Route201_Script_054B:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 0
    End

Route201_Script_0553:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalRunToPlayerX110
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_LetsGetMoving
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalWalkToGrassX110
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerWalkToGrassX110
    WaitMovement
    GoTo Route201_Script_080D

Route201_Script_057D:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalRunToPlayerX111
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_LetsGetMoving
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalWalkToGrassX111
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerWalkToGrassX111
    WaitMovement
    GoTo Route201_Script_080D

Route201_Script_05A7:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalRunToPlayerX112
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_LetsGetMoving
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalWalkToGrassX112
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerWalkToGrassX112
    WaitMovement
    GoTo Route201_Script_080D

Route201_Script_05D1:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalRunToPlayerX113
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_LetsGetMoving
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalWalkToGrassX113
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerWalkToGrassX113
    WaitMovement
    GoTo Route201_Script_080D

Route201_DawnLeave:
    Message Route201_Text_DawnWaitForMe
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_0F90
    ApplyMovement LOCALID_PLAYER, Route201_Movement_0F98
    WaitMovement
    Message Route201_Text_DawnPleaseLetMePass
    CloseMessage
    GoTo Route201_Script_08F7

Route201_LucasLeave:
    Message Route201_Text_LucasWaitForMe
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_0F90
    ApplyMovement LOCALID_PLAYER, Route201_Movement_0F98
    WaitMovement
    Message Route201_Text_LucasSorryFolks
    CloseMessage
    GoTo Route201_Script_08F7

Route201_Script_063F:
    ApplyMovement LOCALID_PLAYER, Route201_Movement_0FA0
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalFacePlayerEast
    WaitMovement
    Call Route201_ISaidTheLakesNotThatWay
    ApplyMovement LOCALID_PLAYER, Route201_Movement_0FB0
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalLeadPlayerBackWest
    WaitMovement
    GoTo Route201_Script_094C

Route201_Script_066F:
    ApplyMovement LOCALID_PLAYER, Route201_Movement_0FC4
    ApplyMovement LOCALID_RIVAL, Route201_Movement_0FCC
    WaitMovement
    Call Route201_ISaidTheLakesNotThatWay
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerWalkBackSouth
    ApplyMovement LOCALID_RIVAL, Route201_Movement_0FDC
    WaitMovement
    GoTo Route201_Script_094C

Route201_PlayerAndRivalWalkBackNorth:
    ClearHasPartner
    SetMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_SOUTH
    ApplyMovement LOCALID_PLAYER, Route201_Movement_0FE8
    ApplyMovement LOCALID_RIVAL, Route201_Movement_0FF0
    WaitMovement
    GoTo Route201_Script_0956

Route201_Script_06BF:
    ApplyMovement LOCALID_PLAYER, Route201_Movement_0FFC
    WaitMovement
    GoTo Route201_Script_0960

Route201_Script_06CF:
    ApplyMovement LOCALID_PLAYER, Route201_Movement_1004
    WaitMovement
    GoTo Route201_Script_0960

Route201_Script_06DF:
    ApplyMovement LOCALID_DP_FOLLOWER, Route201_Movement_RivalNoticeProfRowan_Unused
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_101C
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_ISaidTheLakesNotThatWay
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_ProfRowanWalkToPlayerZ853_Unused
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_1030
    WaitMovement
    GoTo Route201_Script_0964

Route201_Script_0711:
    ApplyMovement LOCALID_DP_FOLLOWER, Route201_Movement_RivalNoticeProfRowan_Unused
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_101C
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_ISaidTheLakesNotThatWay
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_ProfRowanWalkToPlayer_Unused
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_1030
    WaitMovement
    GoTo Route201_Script_0964

Route201_DPNoticeProfRowanZ855_Unused:
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerMoveAwayForRival_Unused
    ApplyMovement LOCALID_DP_FOLLOWER, Route201_Movement_RivalNoticeProfRowanZ855_Unused
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_101C
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_ISaidTheLakesNotThatWay
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_ProfRowanWalkToPlayer_Unused
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_1030
    WaitMovement
    GoTo Route201_Script_0964

Route201_Script_077D:
    Message Route201_Text_IfHPIsLowGoToAPokemonCenter
    GoTo Route201_Script_0786

Route201_Script_0786:
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route201_Script_078E:
    Message Route201_Text_FindMartsInCitiesAndTowns
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route201_Script_0799:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

Route201_Script_07A3:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalRunToPlayerX110
    WaitMovement
    GoTo Route201_SetRivalPartner

Route201_Script_07B3:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalRunToPlayerX111
    WaitMovement
    GoTo Route201_SetRivalPartner

Route201_Script_07C3:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalRunToPlayerX112
    WaitMovement
    GoTo Route201_SetRivalPartner

Route201_Script_07D3:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalRunToPlayerX113
    WaitMovement
    GoTo Route201_SetRivalPartner

Route201_Script_07E3:
    GetPlayerDir VAR_RESULT
    CallIfEq VAR_RESULT, 2, Route201_Script_09D4
    CallIfEq VAR_RESULT, 3, Route201_Script_09E0
    Return

Route201_Script_0803:
    BlackOutFromBattle
    ReleaseAll
    End

Route201_Script_0809:
    ReleaseAll
    End

Route201_Script_080D:
    BufferRivalName 0
    Message Route201_Text_IveGotAnIdea
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalWalkToPlayer
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerWatchRivalWalkUp
    WaitMovement
    Message Route201_Text_JustKeepDashing
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalWalkBackToRun
    ApplyMovement LOCALID_PLAYER, Route201_Movement_109C
    WaitMovement
    Message Route201_Text_HereGoes
    CloseMessage
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalRunTowardsGrass
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerWatchRivalRunTowardsGrass
    WaitMovement
    Message Route201_Text_HoldIt
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route201_Movement_NoticeProfRowan
    ApplyMovement LOCALID_RIVAL, Route201_Movement_NoticeProfRowan
    WaitMovement
    PlayMusic SEQ_OPENING_sseq_1
    ClearFlag FLAG_HIDE_ROUTE_201_PROF_ROWAN
    AddObject LOCALID_PROF_ROWAN
    LockObject LOCALID_PROF_ROWAN
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_10CC
    WaitMovement
    Message Route201_Text_YouHaveNoPokemon
    BufferRivalName 0
    Message Route201_Text_RivalEllipsis
    Message Route201_Text_ProfessorEllipsis
    ApplyMovement LOCALID_RIVAL, Route201_Movement_10D4
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_ThisIsProfRowan
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route201_Movement_10DC
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_ProfRowanWalkAway
    WaitMovement
    Message Route201_Text_HmmWhatToDo
    CloseMessage
    WaitTime 20, VAR_RESULT
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_ProfRowanWalkBack
    WaitMovement
    Message Route201_Text_YouLovePokemonDoYou
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_WeLovePokemon
    GoToIfEq VAR_RESULT, 1, Route201_Script_0A05
    End

Route201_Script_08F7:
    ApplyMovement LOCALID_PLAYER, Route201_Movement_10F4
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_CounterpartLeave
    WaitMovement
    SetFlag FLAG_HIDE_ROUTE_201_COUNTERPART
    RemoveObject LOCALID_COUNTERPART
    BufferRivalName 0
    Message Route201_Text_ProfRowansReallyNice
    CloseMessage
    WaitTime 40, VAR_RESULT
    ApplyMovement LOCALID_RIVAL, Route201_Movement_RivalRunToPlayerForBattle
    ApplyMovement LOCALID_PLAYER, Route201_Movement_PlayerFaceRivalForBattle
    WaitMovement
    GoTo Route201_AskUpForABattle

Route201_ISaidTheLakesNotThatWay:
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_ISaidTheLakesNotThatWay
    CloseMessage
    ClearHasPartner
    SetMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_SOUTH
    Return

Route201_Script_094C:
    Call Route201_ResetRivalPartner
    ReleaseAll
    End

Route201_Script_0956:
    Call Route201_ResetRivalPartner
    ReleaseAll
    End

Route201_Script_0960:
    ReleaseAll
    End

Route201_Script_0964:
    BufferCounterpartName 0
    BufferPlayerStarterSpeciesName 1
    BufferRivalStarterSpeciesName 2
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_112C
    WaitMovement
    GoToIfEq VAR_0x8005, 0x0355, Route201_Script_0A79
    GoToIfEq VAR_0x8005, 0x0356, Route201_Script_0A91
    GoToIfEq VAR_0x8005, 0x0357, Route201_Script_0AA9
    GoToIfEq VAR_0x8005, 0x0358, Route201_Script_0AA9
    End

Route201_SetRivalPartner:
    BufferRivalName 0
    Message Route201_Text_NothingToFear
    WaitButton
    CloseMessage
    SetVarFromValue VAR_FOLLOWER_RIVAL_STATE, 3
    SetStepFlag
    SetHasPartner
    SetMovementType LOCALID_RIVAL, MOVEMENT_TYPE_FOLLOW_PLAYER
    SetObjectFlagIsPersistent LOCALID_RIVAL, 1
    SetFlag FLAG_HIDE_ROUTE_201_RIVAL
    ReleaseAll
    End

Route201_Script_09D4:
    ApplyMovement LOCALID_MEW_ROUTE_201, Route201_Movement_1134
    WaitMovement
    Return

Route201_Script_09E0:
    ApplyMovement LOCALID_MEW_ROUTE_201, Route201_Movement_113C
    WaitMovement
    Return

Route201_WeLovePokemon:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_1144
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_ILovePokemonToo
    Message Route201_Text_IWillAskOnceAgain
    GoTo Route201_Script_0AC1

Route201_Script_0A05:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_114C
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_YoureNotMakingSense
    CloseMessage
    ApplyMovement LOCALID_RIVAL, Route201_Movement_1144
    WaitMovement
    Message Route201_Text_IDidntCatchThat
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_WeLovePokemon
    GoToIfEq VAR_RESULT, 1, Route201_Script_0A05
    End

Route201_AskUpForABattle:
    BufferPlayerName 1
    Message Route201_Text_OnlyOneThingToDo
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_StartRivalBattle
    GoToIfEq VAR_RESULT, 1, Route201_DontBeThatWay
    End

Route201_ResetRivalPartner:
    SetHasPartner
    SetMovementType LOCALID_RIVAL, MOVEMENT_TYPE_FOLLOW_PLAYER
    SetObjectFlagIsPersistent LOCALID_RIVAL, 1
    Return

Route201_Script_0A79:
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_1154
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_CounterpartWatchProfRowanLeaveZ853_Unused
    WaitMovement
    GoTo Route201_CheckGender_Unused

Route201_Script_0A91:
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_1154
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_CounterpartWatchProfRowanLeave_Unused
    WaitMovement
    GoTo Route201_CheckGender_Unused

Route201_Script_0AA9:
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_1154
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_CounterpartWatchProfRowanLeave_Unused
    WaitMovement
    GoTo Route201_CheckGender_Unused

Route201_Script_0AC1:
    ApplyMovement LOCALID_RIVAL, Route201_Movement_117C
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_TheAnswerWillNeverChange
    ApplyMovement LOCALID_RIVAL, Route201_Movement_1184
    WaitMovement
    ApplyMovement LOCALID_PLAYER, Route201_Movement_118C
    WaitMovement
    BufferPlayerName 1
    Message Route201_Text_RightPlayer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_Script_0B63
    GoToIfEq VAR_RESULT, 1, Route201_ThatJokesGettingOld
    End

Route201_StartRivalBattle:
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_IChallengeYouToABattle
    CloseMessage
    SetMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_SOUTH
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, 0x0183, Route201_Script_0BD0
    GoToIfEq VAR_RESULT, 0x0186, Route201_Script_0C08
    GoTo Route201_Script_0C36

Route201_DontBeThatWay:
    BufferRivalName 0
    Message Route201_Text_DontBeThatWay
    GoTo Route201_AskUpForABattle

Route201_CheckGender_Unused:
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_Script_0C78
    GoTo Route201_Script_0C7E

Route201_Script_0B63:
    Message Route201_Text_ItWorriesMe
    ApplyMovement LOCALID_RIVAL, Route201_Movement_117C
    ApplyMovement LOCALID_PLAYER, Route201_Movement_1194
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_GiveAPokemonToMyFriend
    Message Route201_Text_EntrustYouWithPokemon
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_ProfRowanLookAround
    WaitMovement
    WaitTime 25, VAR_RESULT
    ClearFlag FLAG_HIDE_ROUTE_201_COUNTERPART
    AddObject LOCALID_COUNTERPART
    LockObject LOCALID_COUNTERPART
    CallCommonScript CommonScript_SetCounterpartBGM
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_CounterpartEnter
    WaitMovement
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_Script_0C84
    GoTo Route201_Script_0CBA

Route201_ThatJokesGettingOld:
    BufferRivalName 0
    Message Route201_Text_ThatJokesGettingOld
    GoTo Route201_Script_0AC1

Route201_Script_0BD0:
    StartFirstBattle 0x0353
    GoTo Route201_HandleRivalBattleEnd

    StartFirstBattle 0x0354
    GoTo Route201_HandleRivalBattleEnd

Route201_HandleRivalBattleEnd:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_RivalWonLetsGoHome
    LockObject LOCALID_RIVAL
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_WhewLetsGoHome
    GoTo Route201_EndChooseStarterSequenceAndWarpHome

Route201_Script_0C08:
    StartFirstBattle 0x0354
    GoTo Route201_Script_0C12

Route201_Script_0C12:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_RivalWonLetsGoHome
    LockObject LOCALID_RIVAL
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_WhewLetsGoHome
    GoTo Route201_EndChooseStarterSequenceAndWarpHome

Route201_Script_0C36:
    StartFirstBattle 0x0352
    GoTo Route201_Script_0C54

    StartFirstBattle 0x0353
    GoTo Route201_Script_0C54

    StartFirstBattle 0x0354
    GoTo Route201_Script_0C54

Route201_Script_0C54:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route201_RivalWonLetsGoHome
    LockObject LOCALID_RIVAL
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_WhewLetsGoHome
    GoTo Route201_EndChooseStarterSequenceAndWarpHome

Route201_Script_0C78:
    GoTo Route201_GoToCounterpartLeave_Unused

Route201_Script_0C7E:
    GoTo Route201_GoToCounterpartLeave_Unused

Route201_Script_0C84:
    Message Route201_Text_DawnYouLeftYourBriefcase
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_11B4
    WaitMovement
    ClearFlag FLAG_HIDE_ROUTE_201_BRIEFCASE
    AddObject LOCALID_BRIEFCASE
    WaitTime 15, VAR_RESULT
    Message Route201_Text_OhIsSomethingWrong
    Message Route201_Text_NiceWorkDawn
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_11BC
    WaitMovement
    Message Route201_Text_DawnPokemonHardToReplace
    GoTo Route201_Script_0D87

Route201_Script_0CBA:
    Message Route201_Text_LucasYouLeftYourBriefcase
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_11B4
    WaitMovement
    ClearFlag FLAG_HIDE_ROUTE_201_BRIEFCASE
    AddObject LOCALID_BRIEFCASE
    WaitTime 15, VAR_RESULT
    Message Route201_Text_IsSomethingWrong
    Message Route201_Text_NiceWorkLucas
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_11BC
    WaitMovement
    Message Route201_Text_LucasThosePokemonAreCrucial
    GoTo Route201_Script_0D87

Route201_RivalWonLetsGoHome:
    ReturnToField
    LockObject LOCALID_RIVAL
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    BufferRivalName 0
    BufferPlayerName 1
    Message Route201_Text_IWonLetsGoHome
    GoTo Route201_EndChooseStarterSequenceAndWarpHome

Route201_EndChooseStarterSequenceAndWarpHome:
    CloseMessage
    SetVarFromValue VAR_FOLLOWER_RIVAL_STATE, 2
    SetVarFromValue VAR_PLAYER_HOUSE_STATE, 3
    WaitTime 30, VAR_RESULT
    FadeScreen 6, 3, 0, 0
    WaitFadeScreen
    HealParty
    Warp 0x019E, 2, 6, 0
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

Route201_GoToCounterpartLeave_Unused:
    CloseMessage
    GoToIfEq VAR_0x8005, 0x0355, Route201_CounterpartLeave_Unused
    GoToIfEq VAR_0x8005, 0x0356, Route201_CounterpartLeave_Unused
    GoToIfEq VAR_0x8005, 0x0357, Route201_CounterpartLeave_Unused
    GoToIfEq VAR_0x8005, 0x0358, Route201_CounterpartLeave_Unused
    End

Route201_Script_0D87:
    Message Route201_Text_PeopleShouldMeetPokemon
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, Route201_Movement_11C4
    WaitMovement
    WaitTime 15, VAR_RESULT
    Message Route201_Text_GoOnChooseAPokemon
    ApplyMovement LOCALID_RIVAL, Route201_Movement_11CC
    WaitMovement
    BufferRivalName 0
    Message Route201_Text_ICantBelieveIt
    ApplyMovement LOCALID_RIVAL, Route201_Movement_11D4
    WaitMovement
    BufferPlayerName 1
    Message Route201_Text_YouCanChooseFirst
    WaitButton
    CloseMessage
    CallCommonScript CommonScript_FadeToDefaultMusic
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_WEST
    SetVarFromValue VAR_FOLLOWER_RIVAL_STATE, 1
    ReleaseAll
    End

Route201_CounterpartLeave_Unused:
    ApplyMovement LOCALID_COUNTERPART, Route201_Movement_CounterpartLeave_Unused
    WaitMovement
    GoTo Route201_Script_0DE7

Route201_Script_0DE7:
    RemoveObject LOCALID_COUNTERPART
    RemoveObject LOCALID_PROF_ROWAN
    SetVarFromValue VAR_FOLLOWER_RIVAL_STATE, 3
    SetObjectFlagIsPersistent LOCALID_DP_FOLLOWER, 0
    ClearHasPartner
    SetFlag FLAG_HIDE_ROUTE_201_RIVAL
    SetFlag FLAG_DUMMY_0x0193
    SetVarFromValue VAR_VERITY_LAKEFRONT_STATE, 4
    SetFlag FLAG_HIDE_LAKE_VERITY_LOW_WATER_RIVAL
    WaitTime 30, VAR_RESULT
    FadeScreen 6, 3, 0, 0
    WaitFadeScreen
    Warp 0x019E, 2, 6, 0
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

    .balign 4, 0


Route201_Movement_RivalNoticePlayer:
    WalkOnSpotFastSouth
    EmoteExclamationMark
    EndMovement

Route201_Movement_0E48:
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_RivalFaceWest:
    FaceWest
    EndMovement

Route201_Movement_0E58:
    WalkOnSpotNormalNorth
    EndMovement

Route201_Movement_ProfRowanLeave:
    Delay8 2
    Delay4
    WalkNormalEast 9
    EndMovement

Route201_Movement_RivalMoveAwayForProfRowan:
    WalkNormalNorth
    WalkOnSpotNormalSouth
    Delay8 2
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_0E84:
    Delay8
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_PlayerTurnToRivalNorth:
    WalkOnSpotFastNorth
    EndMovement

Route201_Movement_0E98:
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_0EA0:
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_RivalRunToPlayerX110:
    WalkFastSouth
    WalkFastWest 2
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_RivalWalkToGrassX110:
    WalkNormalNorth
    WalkNormalEast 4
    WalkNormalNorth 2
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_PlayerWalkToGrassX110:
    WalkNormalNorth 2
    WalkNormalEast 4
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_RivalRunToPlayerX111:
    WalkFastSouth
    WalkFastWest
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_RivalWalkToGrassX111:
    WalkNormalNorth
    WalkNormalEast 3
    WalkNormalNorth 2
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_PlayerWalkToGrassX111:
    WalkNormalNorth 2
    WalkNormalEast 3
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_RivalRunToPlayerX112:
    WalkFastSouth
    EndMovement

Route201_Movement_RivalWalkToGrassX112:
    WalkNormalNorth
    WalkNormalEast 2
    WalkNormalNorth 2
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_PlayerWalkToGrassX112:
    WalkNormalNorth 2
    WalkNormalEast 2
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_RivalRunToPlayerX113:
    WalkFastSouth
    WalkFastEast
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_RivalWalkToGrassX113:
    WalkNormalNorth
    WalkNormalEast
    WalkNormalNorth 2
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_PlayerWalkToGrassX113:
    WalkNormalNorth 2
    WalkNormalEast
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_0F90:
    WalkNormalEast
    EndMovement

Route201_Movement_0F98:
    WalkOnSpotNormalNorth
    EndMovement

Route201_Movement_0FA0:
    WalkOnSpotFastWest
    EndMovement

Route201_Movement_RivalFacePlayerEast:
    FaceEast
    EndMovement

Route201_Movement_0FB0:
    WalkNormalWest
    EndMovement

Route201_Movement_RivalLeadPlayerBackWest:
    WalkNormalWest
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_0FC4:
    WalkOnSpotFastSouth
    EndMovement

Route201_Movement_0FCC:
    FaceNorth
    EndMovement

Route201_Movement_PlayerWalkBackSouth:
    WalkNormalSouth
    EndMovement

Route201_Movement_0FDC:
    WalkNormalNorth
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_0FE8:
    WalkNormalNorth
    EndMovement

Route201_Movement_0FF0:
    WalkNormalNorth
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_0FFC:
    WalkNormalWest
    EndMovement

Route201_Movement_1004:
    WalkNormalNorth
    EndMovement

Route201_Movement_RivalNoticeProfRowan_Unused:
    WalkOnSpotNormalEast
    EmoteExclamationMark
    Delay16
    EndMovement

Route201_Movement_101C:
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_ProfRowanWalkToPlayerZ853_Unused:
    Delay8 4
    WalkNormalWest 2
    EndMovement

Route201_Movement_1030:
    Delay8
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_ProfRowanWalkToPlayer_Unused:
    Delay8 4
    WalkNormalWest
    WalkNormalSouth
    WalkNormalWest
    EndMovement

Route201_Movement_PlayerMoveAwayForRival_Unused:
    Delay8
    WalkOnSpotNormalWest
    Delay8
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_RivalNoticeProfRowanZ855_Unused:
    WalkNormalNorth
    WalkOnSpotNormalEast
    EmoteExclamationMark
    EndMovement

Route201_Movement_RivalWalkToPlayer:
    WalkNormalWest
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_PlayerWatchRivalWalkUp:
    Delay4
    WalkOnSpotNormalNorth
    EndMovement

Route201_Movement_RivalWalkBackToRun:
    WalkNormalWest 3
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_109C:
    Delay8
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_RivalRunTowardsGrass:
    WalkFastEast 3
    EndMovement

Route201_Movement_PlayerWatchRivalRunTowardsGrass:
    Delay8
    WalkOnSpotFastNorth
    EndMovement

Route201_Movement_NoticeProfRowan:
    EmoteExclamationMark
    Delay16
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_10CC:
    WalkNormalEast 8
    EndMovement

Route201_Movement_10D4:
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_10DC:
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_ProfRowanWalkAway:
    WalkNormalWest 3
    EndMovement

Route201_Movement_ProfRowanWalkBack:
    WalkNormalEast 3
    EndMovement

Route201_Movement_10F4:
    Delay8
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_CounterpartLeave:
    WalkNormalEast 9
    EndMovement

Route201_Movement_RivalRunToPlayerForBattle:
    WalkOnSpotNormalSouth
    Delay8 3
    WalkOnSpotFastSouth 8
    WalkFastWest
    WalkFastSouth
    EndMovement

Route201_Movement_PlayerFaceRivalForBattle:
    Delay8
    WalkOnSpotNormalNorth
    EndMovement

Route201_Movement_112C:
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_1134:
    FaceEast
    EndMovement

Route201_Movement_113C:
    FaceWest
    EndMovement

Route201_Movement_1144:
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_114C:
    WalkOnSpotFastSouth
    EndMovement

Route201_Movement_1154:
    WalkNormalEast 8
    EndMovement

Route201_Movement_CounterpartWatchProfRowanLeaveZ853_Unused:
    Delay8 3
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_CounterpartWatchProfRowanLeave_Unused:
    Delay4
    WalkNormalNorth
    WalkOnSpotNormalSouth
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_117C:
    WalkOnSpotFastWest
    EndMovement

Route201_Movement_1184:
    WalkOnSpotFastSouth
    EndMovement

Route201_Movement_118C:
    FaceNorth
    EndMovement

Route201_Movement_1194:
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_ProfRowanLookAround:
    WalkOnSpotNormalWest
    Delay8 2
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_CounterpartEnter:
    WalkNormalEast 7
    EndMovement

Route201_Movement_11B4:
    WalkOnSpotNormalWest
    EndMovement

Route201_Movement_11BC:
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_11C4:
    WalkOnSpotNormalEast
    EndMovement

Route201_Movement_11CC:
    WalkOnSpotFastWest
    EndMovement

Route201_Movement_11D4:
    WalkOnSpotNormalSouth
    EndMovement

Route201_Movement_CounterpartLeave_Unused:
    WalkFastEast 8
    EndMovement
