#include "macros/scrcmd.inc"
#include "res/text/bank/valor_lakefront.h"
#include "res/field/maps/locals/valor_lakefront.h"

    ScriptEntry ValorLakefront_OnTransition
    ScriptEntry ValorLakefront_OnLoad
    ScriptEntry ValorLakefront_GruntM
    ScriptEntry ValorLakefront_CameramanSouth
    ScriptEntry ValorLakefront_Beauty
    ScriptEntry ValorLakefront_CameramanNorth
    ScriptEntry ValorLakefront_SignboardSevenStarsRestaurant
    ScriptEntry ValorLakefront_Collector
    ScriptEntry ValorLakefront_CoordEvent_BlockSunyshore
    ScriptEntryEnd


ValorLakefront_OnTransition:
    CallIfSet FLAG_TALKED_TO_VALOR_LAKEFRONT_GRUNT_M, ValorLakefront_SetGruntMPositionNorth
    GoToIfUnset FLAG_GALACTIC_LEFT_LAKE_VALOR, ValorLakefront_RemoveWarpsLakeValorNormal
    GoToIfSet FLAG_GALACTIC_LEFT_LAKE_VALOR, ValorLakefront_RemoveWarpsLakeValorDrained
    End

ValorLakefront_OnLoad:
    GoToIfUnset FLAG_GALACTIC_LEFT_LAKE_VALOR, ValorLakefront_RemoveWarpsLakeValorNormal
    GoToIfSet FLAG_GALACTIC_LEFT_LAKE_VALOR, ValorLakefront_RemoveWarpsLakeValorDrained
    End

ValorLakefront_GruntM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet FLAG_TALKED_TO_VALOR_LAKEFRONT_GRUNT_M, ValorLakefront_Script_027F
    Message ValorLakefront_Text_WhyAmIRunning
    FacePlayer
    ApplyMovement LOCALID_GRUNT_M, ValorLakefront_Movement_GruntMExclamationMark
    WaitMovement
    Message ValorLakefront_Text_YouWereEavesdropping
    CloseMessage
    GetPlayerDir VAR_0x8004
    GoToIfEq VAR_0x8004, 1, ValorLakefront_Script_022B
    GoToIfEq VAR_0x8004, 0, ValorLakefront_Script_0243
    GoTo ValorLakefront_Script_0253

    ApplyMovement LOCALID_GRUNT_M, ValorLakefront_Movement_GruntMLeaveSouth
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_PlayerWatchGruntMLeaveSouth
    WaitMovement
    GoTo ValorLakefront_MoveGruntMNorth

    ApplyMovement LOCALID_GRUNT_M, ValorLakefront_Movement_GruntMLeaveNorthWestEast
    WaitMovement
    GoTo ValorLakefront_MoveGruntMNorth

    ApplyMovement LOCALID_GRUNT_M, ValorLakefront_Movement_GruntMLeaveNorthWestEast
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_06D0
    WaitMovement
    GoTo ValorLakefront_MoveGruntMNorth

    SetPosition LOCALID_GRUNT_M, 0x02D3, 1, 0x0301, DIR_NORTH
    SetFlag FLAG_TALKED_TO_VALOR_LAKEFRONT_GRUNT_M
    ReleaseAll
    End

ValorLakefront_CameramanSouth:
    NPCMessage ValorLakefront_Text_LegendaryInThisLake
    End

ValorLakefront_CameramanNorth:
    NPCMessage ValorLakefront_Text_PokemonWontComeOut
    End

ValorLakefront_Beauty:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckItem ITEM_SUITE_KEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, ValorLakefront_Script_062E
    Message ValorLakefront_Text_DroppedSuiteKey
    WaitButton
    CloseMessage
    ReleaseAll
    End

ValorLakefront_SignboardSevenStarsRestaurant:
    ShowLandmarkSign ValorLakefront_Text_SignSevenStarsRestaurant
    End

ValorLakefront_Collector:
    NPCMessage ValorLakefront_Text_SunyshoreHadBlackout2
    End

ValorLakefront_CoordEvent_BlockSunyshore:
    LockAll
    ApplyMovement LOCALID_COLLECTOR, ValorLakefront_Movement_CollectorExclamationMark
    WaitMovement
    GetPlayerMapPos 0x8000, 0x8001
    CallIfEq VAR_0x8001, 0x0315, ValorLakefront_Script_0679
    CallIfEq VAR_0x8001, 0x0316, ValorLakefront_Script_0685
    CallIfEq VAR_0x8001, 0x0317, ValorLakefront_Script_0691
    ApplyMovement LOCALID_COLLECTOR, ValorLakefront_Movement_CollectorWalkWest
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_PlayerGetPushedWest
    WaitMovement
    Message ValorLakefront_Text_SunyshoreHadBlackout
    CloseMessage
    CallIfEq VAR_0x8001, 0x0315, ValorLakefront_Script_069D
    CallIfEq VAR_0x8001, 0x0316, ValorLakefront_Script_06A9
    CallIfEq VAR_0x8001, 0x0317, ValorLakefront_Script_06B5
    ReleaseAll
    End

ValorLakefront_SetGruntMPositionNorth:
    SetObjectEventPos LOCALID_GRUNT_M, 0x02D3, 0x0301
    SetObjectEventDir LOCALID_GRUNT_M, DIR_NORTH
    SetObjectEventMovementType LOCALID_GRUNT_M, MOVEMENT_TYPE_LOOK_NORTH
    Return

ValorLakefront_RemoveWarpsLakeValorNormal:
    SetWarpEventPos 5, 0x02C9, 0x02F8
    SetWarpEventPos 6, 0x02C9, 0x02F9
    End

ValorLakefront_RemoveWarpsLakeValorDrained:
    SetWarpEventPos 3, 0x02C9, 0x02F8
    SetWarpEventPos 4, 0x02C9, 0x02F9
    End

ValorLakefront_Script_022B:
    ApplyMovement LOCALID_GRUNT_M, ValorLakefront_Movement_GruntMLeaveSouth
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_PlayerWatchGruntMLeaveSouth
    WaitMovement
    GoTo ValorLakefront_MoveGruntMNorth

ValorLakefront_Script_0243:
    ApplyMovement LOCALID_GRUNT_M, ValorLakefront_Movement_GruntMLeaveNorthWestEast
    WaitMovement
    GoTo ValorLakefront_MoveGruntMNorth

ValorLakefront_Script_0253:
    ApplyMovement LOCALID_GRUNT_M, ValorLakefront_Movement_GruntMLeaveNorthWestEast
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_06D0
    WaitMovement
    GoTo ValorLakefront_MoveGruntMNorth

ValorLakefront_MoveGruntMNorth:
    SetPosition LOCALID_GRUNT_M, 0x02D3, 1, 0x0301, DIR_NORTH
    SetFlag FLAG_TALKED_TO_VALOR_LAKEFRONT_GRUNT_M
    ReleaseAll
    End

ValorLakefront_Script_027F:
    GetPlayerDir VAR_0x8000
    FacePlayer
    Message ValorLakefront_Text_MyPokemonWillKOYou
    CloseMessage
    StartTrainerBattle 0x034F, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, ValorLakefront_Script_031C
    Message ValorLakefront_Text_ICantBattleAnymore
    CloseMessage
    GetPlayerDir VAR_0x8004
    GoToIfEq VAR_0x8004, 1, ValorLakefront_Script_02CA
    GoToIfEq VAR_0x8004, 0, ValorLakefront_Script_02E2
    GoTo ValorLakefront_Script_02F2

ValorLakefront_Script_02CA:
    ApplyMovement LOCALID_GRUNT_M, ValorLakefront_Movement_GruntMNorthLeaveSouth
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_PlayerWatchGruntMNorthLeaveSouth
    WaitMovement
    GoTo ValorLakefront_RemoveGruntM

ValorLakefront_Script_02E2:
    ApplyMovement LOCALID_GRUNT_M, ValorLakefront_Movement_GruntMNorthLeaveNorthWestEast
    WaitMovement
    GoTo ValorLakefront_RemoveGruntM

ValorLakefront_Script_02F2:
    ApplyMovement LOCALID_GRUNT_M, ValorLakefront_Movement_GruntMNorthLeaveNorthWestEast
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_06EC
    WaitMovement
    GoTo ValorLakefront_RemoveGruntM

ValorLakefront_RemoveGruntM:
    RemoveObject LOCALID_GRUNT_M
    SetFlag FLAG_HIDE_GRAND_LAKE_ROUTE_213_LOBBY_LOOKER
    ClearFlag FLAG_BLOCK_PASTORIA_CITY_CROAGUNK_EVENT
    GoTo ValorLakefront_Script_0322

ValorLakefront_Script_031C:
    BlackOutFromBattle
    ReleaseAll
    End

ValorLakefront_Script_0322:
    CallIfEq VAR_0x8000, 0, ValorLakefront_Script_04C6
    CallIfEq VAR_0x8000, 1, ValorLakefront_Script_04D0
    CallIfEq VAR_0x8000, 2, ValorLakefront_Script_04DA
    CallIfEq VAR_0x8000, 3, ValorLakefront_Script_04E4
    ClearFlag FLAG_HIDE_VALOR_LAKEFRONT_CYNTHIA
    SetObjectEventDir LOCALID_CYNTHIA, DIR_SOUTH
    SetObjectEventMovementType LOCALID_CYNTHIA, MOVEMENT_TYPE_LOOK_SOUTH
    AddObject 0
    ApplyMovement LOCALID_CYNTHIA, ValorLakefront_Movement_CynthiaEnter
    WaitMovement
    Message ValorLakefront_Text_IHadToTalk
    CloseMessage
    CallIfEq VAR_0x8000, 0, ValorLakefront_Script_051E
    CallIfEq VAR_0x8000, 1, ValorLakefront_Script_0528
    CallIfEq VAR_0x8000, 2, ValorLakefront_Script_0532
    CallIfEq VAR_0x8000, 3, ValorLakefront_Script_053C
    ClearFlag FLAG_HIDE_VALOR_LAKEFRONT_RIVAL
    SetObjectEventDir LOCALID_RIVAL, DIR_NORTH
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_NORTH
    AddObject 10
    CallCommonScript CommonScript_SetRivalBGM
    CallIfEq VAR_0x8000, 0, ValorLakefront_Script_0546
    CallIfEq VAR_0x8000, 1, ValorLakefront_Script_055A
    CallIfEq VAR_0x8000, 2, ValorLakefront_Script_056E
    CallIfEq VAR_0x8000, 3, ValorLakefront_Script_0582
    BufferPlayerName 0
    BufferRivalName 1
    Message ValorLakefront_Text_WheredThatGoonGo
    ApplyMovement LOCALID_RIVAL, ValorLakefront_Movement_RivalWalkOnSpotNorth
    WaitMovement
    Message ValorLakefront_Text_IsThisYourSister
    CallIfEq VAR_0x8000, 0, ValorLakefront_Script_0596
    CallIfEq VAR_0x8000, 1, ValorLakefront_Script_05A2
    CallIfEq VAR_0x8000, 2, ValorLakefront_Script_05AE
    CallIfEq VAR_0x8000, 3, ValorLakefront_Script_05BA
    Message ValorLakefront_Text_SeeYouAround
    CloseMessage
    ApplyMovement LOCALID_CYNTHIA, ValorLakefront_Movement_0778
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_PlayerWatchRivalLeave
    ApplyMovement LOCALID_RIVAL, ValorLakefront_Movement_RivalLeave
    WaitMovement
    RemoveObject LOCALID_RIVAL
    CallCommonScript CommonScript_FadeToDefaultMusic_2
    Message ValorLakefront_Text_HesYourFriend
    CloseMessage
    CallIfEq VAR_0x8000, 0, ValorLakefront_Script_04EE
    CallIfEq VAR_0x8000, 1, ValorLakefront_Script_04FA
    CallIfEq VAR_0x8000, 2, ValorLakefront_Script_0506
    CallIfEq VAR_0x8000, 3, ValorLakefront_Script_0512
    Message ValorLakefront_Text_HaveYouSeenPsyduck
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, ValorLakefront_Script_05C6
    GoToIfEq VAR_RESULT, 1, ValorLakefront_Script_05CF
    End

ValorLakefront_Script_04C6:
    SetObjectEventPos LOCALID_CYNTHIA, 0x02D3, 0x02F9
    Return

ValorLakefront_Script_04D0:
    SetObjectEventPos LOCALID_CYNTHIA, 0x02D3, 0x02F7
    Return

ValorLakefront_Script_04DA:
    SetObjectEventPos LOCALID_CYNTHIA, 0x02D4, 0x02F8
    Return

ValorLakefront_Script_04E4:
    SetObjectEventPos LOCALID_CYNTHIA, 0x02D2, 0x02F8
    Return

ValorLakefront_Script_04EE:
    ApplyMovement LOCALID_CYNTHIA, ValorLakefront_Movement_CynthiaWalkOnSpotSouth
    WaitMovement
    Return

ValorLakefront_Script_04FA:
    ApplyMovement LOCALID_CYNTHIA, ValorLakefront_Movement_CynthiaWalkOnSpotSouth
    WaitMovement
    Return

ValorLakefront_Script_0506:
    ApplyMovement LOCALID_CYNTHIA, ValorLakefront_Movement_CynthiaWalkOnSpotSouth
    WaitMovement
    Return

ValorLakefront_Script_0512:
    ApplyMovement LOCALID_CYNTHIA, ValorLakefront_Movement_CynthiaWalkOnSpotSouth
    WaitMovement
    Return

ValorLakefront_Script_051E:
    SetObjectEventPos LOCALID_RIVAL, 0x02D4, 0x030C
    Return

ValorLakefront_Script_0528:
    SetObjectEventPos LOCALID_RIVAL, 0x02D4, 0x030A
    Return

ValorLakefront_Script_0532:
    SetObjectEventPos LOCALID_RIVAL, 0x02D3, 0x030B
    Return

ValorLakefront_Script_053C:
    SetObjectEventPos LOCALID_RIVAL, 0x02D3, 0x030B
    Return

ValorLakefront_Script_0546:
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_PlayerWatchRivalEnterNorthSouthEast
    ApplyMovement LOCALID_RIVAL, ValorLakefront_Movement_RivalEnterNorthSouthEast
    WaitMovement
    Return

ValorLakefront_Script_055A:
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_PlayerWatchRivalEnterNorthSouthEast
    ApplyMovement LOCALID_RIVAL, ValorLakefront_Movement_RivalEnterNorthSouthEast
    WaitMovement
    Return

ValorLakefront_Script_056E:
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_PlayerWatchRivalEnterWest
    ApplyMovement LOCALID_RIVAL, ValorLakefront_Movement_RivalEnterWest
    WaitMovement
    Return

ValorLakefront_Script_0582:
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_PlayerWatchRivalEnterNorthSouthEast
    ApplyMovement LOCALID_RIVAL, ValorLakefront_Movement_RivalEnterNorthSouthEast
    WaitMovement
    Return

ValorLakefront_Script_0596:
    ApplyMovement LOCALID_RIVAL, ValorLakefront_Movement_RivalWalkOnSpotWest
    WaitMovement
    Return

ValorLakefront_Script_05A2:
    ApplyMovement LOCALID_RIVAL, ValorLakefront_Movement_RivalWalkOnSpotWest
    WaitMovement
    Return

ValorLakefront_Script_05AE:
    ApplyMovement LOCALID_RIVAL, ValorLakefront_Movement_RivalWalkOnSpotEast
    WaitMovement
    Return

ValorLakefront_Script_05BA:
    ApplyMovement LOCALID_RIVAL, ValorLakefront_Movement_RivalWalkOnSpotWest
    WaitMovement
    Return

ValorLakefront_Script_05C6:
    Message ValorLakefront_Text_YeahThatsRight
    GoTo ValorLakefront_UseMedicineOnPsyduck

ValorLakefront_Script_05CF:
    Message ValorLakefront_Text_YouHaventSeen
    GoTo ValorLakefront_UseMedicineOnPsyduck

ValorLakefront_UseMedicineOnPsyduck:
    Message ValorLakefront_Text_UseMedicineOnPsyduck
    SetVarFromValue VAR_0x8004, 0x01D0
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message ValorLakefront_Text_SeeYouLater
    CloseMessage
    GoTo ValorLakefront_CynthiaLeave

ValorLakefront_CynthiaLeave:
    ApplyMovement LOCALID_CYNTHIA, ValorLakefront_Movement_CynthiaLeave
    ApplyMovement LOCALID_PLAYER, ValorLakefront_Movement_PlayerWatchCynthiaLeave
    WaitMovement
    GoTo ValorLakefront_RemoveCynthia

ValorLakefront_RemoveCynthia:
    RemoveObject LOCALID_CYNTHIA
    SetVarFromValue VAR_DUMMY_0x4083, 2
    SetFlag FLAG_DUMMY_0x00B7
    SetFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    ClearFlag FLAG_HIDE_PASTORIA_CITY_GYM_CRASHER_WAKE
    SetVarFromValue VAR_PASTORIA_CITY_STATE, 6
    ReleaseAll
    End

ValorLakefront_Script_062E:
    Message ValorLakefront_Text_ThatsMySuiteKey
    CloseMessage
    RemoveItem ITEM_SUITE_KEY, 1, VAR_RESULT
    ApplyMovement LOCALID_BEAUTY, ValorLakefront_Movement_07C4
    WaitMovement
    LoadDoorAnimation 22, 24, 11, 13, 77
    PlayDoorOpenAnimation 77
    WaitForAnimation 77
    ApplyMovement LOCALID_BEAUTY, ValorLakefront_Movement_WalkNorth
    WaitMovement
    RemoveObject LOCALID_BEAUTY
    PlayDoorCloseAnimation 77
    WaitForAnimation 77
    UnloadAnimation 77
    ClearFlag FLAG_HIDE_GRAND_LAKE_VALOR_LAKEFRONT_EAST_HOUSE_BEAUTY
    SetFlag FLAG_HIDE_VALOR_LAKEFRONT_BEAUTY
    ReleaseAll
    End

ValorLakefront_Script_0679:
    ApplyMovement LOCALID_COLLECTOR, ValorLakefront_Movement_CollectorBlockPlayerX789
    WaitMovement
    Return

ValorLakefront_Script_0685:
    ApplyMovement LOCALID_COLLECTOR, ValorLakefront_Movement_CollectorBlockPlayerX790
    WaitMovement
    Return

ValorLakefront_Script_0691:
    ApplyMovement LOCALID_COLLECTOR, ValorLakefront_Movement_CollectorBlockPlayerX791
    WaitMovement
    Return

ValorLakefront_Script_069D:
    ApplyMovement LOCALID_COLLECTOR, ValorLakefront_Movement_CollectorWalkBackX789
    WaitMovement
    Return

ValorLakefront_Script_06A9:
    ApplyMovement LOCALID_COLLECTOR, ValorLakefront_Movement_CollectorWalkBackX790
    WaitMovement
    Return

ValorLakefront_Script_06B5:
    ApplyMovement LOCALID_COLLECTOR, ValorLakefront_Movement_CollectorWalkBackX791
    WaitMovement
    Return

    .balign 4, 0


ValorLakefront_Movement_PlayerWatchGruntMLeaveSouth:
    WalkOnSpotNormalEast
    WalkOnSpotNormalNorth
    EndMovement

ValorLakefront_Movement_06D0:
    WalkOnSpotNormalNorth
    EndMovement

ValorLakefront_Movement_PlayerWatchGruntMNorthLeaveSouth:
    Delay8
    WalkOnSpotNormalEast
    Delay8
    WalkOnSpotNormalNorth
    EndMovement

ValorLakefront_Movement_06EC:
    Delay8
    WalkOnSpotNormalNorth
    EndMovement

ValorLakefront_Movement_GruntMExclamationMark:
    EmoteExclamationMark
    EndMovement

ValorLakefront_Movement_GruntMLeaveSouth:
    WalkFastEast
    WalkFastNorth 11
    EndMovement

ValorLakefront_Movement_GruntMLeaveNorthWestEast:
    WalkFastNorth 10
    EndMovement

ValorLakefront_Movement_GruntMNorthLeaveSouth:
    WalkNormalEast
    WalkSlowNorth 9
    EndMovement

ValorLakefront_Movement_GruntMNorthLeaveNorthWestEast:
    WalkNormalNorth
    WalkSlowNorth 9
    EndMovement

ValorLakefront_Movement_RivalEnterNorthSouthEast:
    WalkFastNorth 10
    WalkOnSpotFastWest
    EndMovement

ValorLakefront_Movement_RivalEnterWest:
    WalkFastNorth 10
    WalkOnSpotFastEast
    EndMovement

ValorLakefront_Movement_RivalWalkOnSpotNorth:
    WalkOnSpotFastNorth
    EndMovement

ValorLakefront_Movement_RivalWalkOnSpotWest:
    WalkOnSpotFastWest
    EndMovement

ValorLakefront_Movement_RivalWalkOnSpotEast:
    WalkOnSpotFastEast
    EndMovement

ValorLakefront_Movement_RivalLeave:
    WalkFastNorth 8
    EndMovement

ValorLakefront_Movement_CynthiaEnter:
    WalkNormalSouth 4
    WalkOnSpotNormalNorth
    Delay8 2
    WalkNormalSouth 4
    EndMovement

ValorLakefront_Movement_0778:
    Delay8
    WalkOnSpotNormalNorth
    EndMovement

ValorLakefront_Movement_CynthiaWalkOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

ValorLakefront_Movement_CynthiaLeave:
    WalkNormalNorth 9
    EndMovement

ValorLakefront_Movement_PlayerWatchRivalEnterNorthSouthEast:
    Delay8 4
    WalkOnSpotNormalEast
    EndMovement

ValorLakefront_Movement_PlayerWatchRivalEnterWest:
    Delay8 4
    WalkOnSpotNormalWest
    EndMovement

ValorLakefront_Movement_PlayerWatchRivalLeave:
    Delay8 2
    WalkOnSpotNormalNorth
    EndMovement

ValorLakefront_Movement_PlayerWatchCynthiaLeave:
    Delay8
    FaceNorth
    EndMovement

ValorLakefront_Movement_07C4:
    WalkOnSpotNormalNorth
    EndMovement

ValorLakefront_Movement_WalkNorth:
    WalkNormalNorth
    EndMovement

ValorLakefront_Movement_CollectorExclamationMark:
    EmoteExclamationMark
    Delay16
    EndMovement

ValorLakefront_Movement_CollectorBlockPlayerX789:
    WalkNormalEast
    WalkNormalSouth
    EndMovement

ValorLakefront_Movement_CollectorBlockPlayerX790:
    WalkNormalEast
    WalkNormalSouth 2
    EndMovement

ValorLakefront_Movement_CollectorBlockPlayerX791:
    WalkNormalEast
    WalkNormalSouth 3
    EndMovement

ValorLakefront_Movement_CollectorWalkBackX789:
    WalkNormalNorth
    FaceSouth
    EndMovement

ValorLakefront_Movement_CollectorWalkBackX790:
    WalkNormalNorth 2
    FaceSouth
    EndMovement

ValorLakefront_Movement_CollectorWalkBackX791:
    WalkNormalNorth 3
    FaceSouth
    EndMovement

ValorLakefront_Movement_CollectorWalkWest:
    WalkNormalWest
    EndMovement

ValorLakefront_Movement_PlayerGetPushedWest:
    LockDir
    WalkNormalWest
    UnlockDir
    EndMovement
