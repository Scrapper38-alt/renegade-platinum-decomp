#include "macros/scrcmd.inc"
#include "res/text/bank/pastoria_city.h"
#include "res/field/maps/locals/pastoria_city.h"

    ScriptEntry PastoriaCity_OnTransition
    ScriptEntry PastoriaCity_Collector1
    ScriptEntry PastoriaCity_ScientistM
    ScriptEntry PastoriaCity_Picnicker
    ScriptEntry PastoriaCity_Beauty
    ScriptEntry PastoriaCity_BlackBelt
    ScriptEntry PastoriaCity_AceTrainerM1
    ScriptEntry PastoriaCity_Clefairy
    ScriptEntry PastoriaCity_GruntM
    ScriptEntry PastoriaCity_ParasolLady
    ScriptEntry PastoriaCity_Collector2
    ScriptEntry PastoriaCity_AceTrainerM2
    ScriptEntry PastoriaCity_MapSignpost
    ScriptEntry PastoriaCity_GymSignpost
    ScriptEntry PastoriaCity_SignboardGreatMarsh
    ScriptEntry PastoriaCity_SignboardSafariGame
    ScriptEntry PastoriaCity_Rival
    ScriptEntry PastoriaCity_CoordEvent_RivalBattle
    ScriptEntry PastoriaCity_OnFrame_ExitGym
    ScriptEntry PastoriaCity_CrasherWake
    ScriptEntry PastoriaCity_CoordEvent_Bomb
    ScriptEntry PastoriaCity_CoordEvent_BlockGreatMarsh
    ScriptEntry PastoriaCity_CoordEvent_FaceBoard
    ScriptEntry PastoriaCity_GymGuide
    ScriptEntry PastoriaCity_MewTorchic
    ScriptEntry PastoriaCity_NinjaBoy
    ScriptEntryEnd


PastoriaCity_OnTransition:
    SetVarFromValue VAR_PASTORIA_CITY_CROAGUNK_SCENE_STATE, 0
    SetFlag FLAG_HIDE_ROUTE_212_BLOCKADE
    CallIfEq VAR_PASTORIA_CITY_STATE, 5, PastoriaCity_SetRivalPositionAfterExplosion
    CallIfEq VAR_PASTORIA_CITY_STATE, 4, PastoriaCity_SetRivalPositionAfterGym
    CallIfEq VAR_PASTORIA_CITY_STATE, 4, PastoriaCity_SetCrasherWakePositionAfterGym
    GoToIfSet FLAG_PASTORIA_CITY_GRUNT_M_MOVED_EAST, PastoriaCity_SetGruntMEastPosition
    End

PastoriaCity_Collector1:
    NPCMessage PastoriaCity_Text_ImInTheMiddle
    End

PastoriaCity_ScientistM:
    NPCMessage PastoriaCity_Text_IStudyRarePokemon
    End

PastoriaCity_Picnicker:
    NPCMessage PastoriaCity_Text_SomeTrainersPreventEvolution
    End

PastoriaCity_Beauty:
    NPCMessage PastoriaCity_Text_ImVisitingTheGreatMarsh
    End

PastoriaCity_BlackBelt:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckBadgeAcquired BADGE_ID_FEN, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PastoriaCity_Script_0A65
    Message PastoriaCity_Text_GymLeaderIsAwesome
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCity_ParasolLady:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_PASTORIA_CITY_ACCESSORY_STARTER_MASK, PastoriaCity_Script_0A70
    GetPlayerStarterSpecies VAR_RESULT
    CallIfEq VAR_RESULT, 0x0183, PastoriaCity_Script_0A7B
    CallIfEq VAR_RESULT, 0x0186, PastoriaCity_Script_0A83
    CallIfEq VAR_RESULT, 0x0189, PastoriaCity_Script_0A8B
    BufferAccessoryName 0, 0x8004
    Message PastoriaCity_Text_TryDressingUpPokemon
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_ObtainAccessoryWaitForConfirm
    SetFlag FLAG_RECEIVED_PASTORIA_CITY_ACCESSORY_STARTER_MASK
    CloseMessage
    ReleaseAll
    End

PastoriaCity_Collector2:
    NPCMessage PastoriaCity_Text_ICantUseSurf
    End

PastoriaCity_AceTrainerM2:
    NPCMessage PastoriaCity_Text_HaveYouBeenToPokemonMansion
    End

PastoriaCity_AceTrainerM1:
    NPCMessage PastoriaCity_Text_GreatMarshKeepsWeatherCool
    End

PastoriaCity_Clefairy:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    WaitSE SE_CONFIRM_sseq_3
    PlayCry SPECIES_CLEFAIRY, 0
    Message PastoriaCity_Text_ClefairyCry
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCity_GruntM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet FLAG_PASTORIA_CITY_GRUNT_M_MOVED_EAST, PastoriaCity_StopChasingMe
    Message PastoriaCity_Text_PackageHasntArrived
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCity_MapSignpost:
    DrawSignpostInstantMessage PastoriaCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

PastoriaCity_GymSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage PastoriaCity_Text_SignPokemonGym, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

PastoriaCity_SignboardGreatMarsh:
    ShowLandmarkSign PastoriaCity_Text_SignGreatMarsh
    End

PastoriaCity_SignboardSafariGame:
    ShowLandmarkSign PastoriaCity_Text_SignSafariGame
    End

PastoriaCity_Rival:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CompareVarToValue VAR_PASTORIA_CITY_STATE, 5
    GoToIf 4, PastoriaCity_WhyArentYouGone
    CompareVarToValue VAR_PASTORIA_CITY_STATE, 4
    GoToIf 4, PastoriaCity_RivalCroagunk
    BufferRivalName 0
    BufferPlayerName 1
    Message PastoriaCity_Text_MrWakeWentToVeilstone
    GoTo PastoriaCity_Script_0B03

    LockAll
    ClearFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    SetObjectEventPos LOCALID_RIVAL, 0x0253, 0x0333
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_WEST
    SetObjectEventDir LOCALID_RIVAL, DIR_WEST
    AddObject 26
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalEnterForBattle
    WaitMovement
    CallCommonScript CommonScript_SetRivalBGM
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWalkToPlayerForBattle
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerFaceRivalForBattle
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message PastoriaCity_Text_IllTestYou
    CloseMessage
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWalkWest
    WaitMovement
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, 0x0183, PastoriaCity_StartRivalBattleTurtwig
    GoToIfEq VAR_RESULT, 0x0186, PastoriaCity_StartRivalBattleChimchar
    GoTo PastoriaCity_StartRivalBattlePiplup

    LockAll
    ClearFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    SetObjectEventPos LOCALID_RIVAL, 0x0253, 0x0333
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_SOUTH
    SetObjectEventDir LOCALID_RIVAL, DIR_SOUTH
    AddObject 26
    LockObject LOCALID_RIVAL
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalEnterAfterGym
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerFaceRivalAfterGym
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message PastoriaCity_Text_YouGotTheGymBadge
    CloseMessage
    LoadDoorAnimation 18, 25, 13, 27, 77
    PlayDoorOpenAnimation 77
    WaitForAnimation 77
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerMoveAwayForCrasherWake
    WaitMovement
    ClearFlag FLAG_HIDE_PASTORIA_CITY_CRASHER_WAKE
    SetObjectEventPos LOCALID_CRASHER_WAKE, 0x024D, 0x033B
    SetObjectEventDir LOCALID_CRASHER_WAKE, DIR_NORTH
    SetObjectEventMovementType LOCALID_CRASHER_WAKE, MOVEMENT_TYPE_LOOK_NORTH
    AddObject 27
    LockObject LOCALID_CRASHER_WAKE
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0EF0
    WaitMovement
    PlayDoorCloseAnimation 77
    WaitForAnimation 77
    UnloadAnimation 77
    SetFlag FLAG_HIDE_PASTORIA_CITY_GYM_CRASHER_WAKE
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_CrasherWakeTurnToRivalAndPlayer
    WaitMovement
    Message PastoriaCity_Text_WhatsThisRacket
    CloseMessage
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_0F08
    WaitMovement
    BufferRivalName 0
    Message PastoriaCity_Text_OhMaster
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F10
    WaitMovement
    Message PastoriaCity_Text_ListenKid
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F18
    WaitMovement
    Message PastoriaCity_Text_YouDontNeedMe
    BufferRivalName 0
    Message PastoriaCity_Text_TheresTroubleBrewing
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F10
    WaitMovement
    Message PastoriaCity_Text_NoOneMessesWithPastoria
    CloseMessage
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0F20
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalMoveAwayForCrasherWake
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_CrasherWakeLeave
    WaitMovement
    BufferRivalName 0
    Message PastoriaCity_Text_HeyMasterWait
    CloseMessage
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalLeaveAfterGym
    WaitMovement
    Call PastoriaCity_SetCrasherWakePositionAfterGym
    ClearFlag FLAG_HIDE_PASTORIA_CITY_CRASHER_WAKE
    SetPosition LOCALID_CRASHER_WAKE, 0x0263, 0, 0x032A, DIR_NORTH
    Call PastoriaCity_SetRivalPositionAfterGym
    ClearFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    SetPosition LOCALID_RIVAL, 0x0260, 0, 0x032E, DIR_SOUTH
    SetVarFromValue VAR_PASTORIA_CITY_STATE, 4
    ReleaseAll
    End

PastoriaCity_CoordEvent_RivalBattle:
    LockAll
    ClearFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    SetObjectEventPos LOCALID_RIVAL, 0x0253, 0x0333
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_WEST
    SetObjectEventDir LOCALID_RIVAL, DIR_WEST
    AddObject 26
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalEnterForBattle
    WaitMovement
    CallCommonScript CommonScript_SetRivalBGM
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWalkToPlayerForBattle
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerFaceRivalForBattle
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message PastoriaCity_Text_IllTestYou
    CloseMessage
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWalkWest
    WaitMovement
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, 0x0183, PastoriaCity_StartRivalBattleTurtwig
    GoToIfEq VAR_RESULT, 0x0186, PastoriaCity_StartRivalBattleChimchar
    GoTo PastoriaCity_StartRivalBattlePiplup

    LockAll
    ClearFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    SetObjectEventPos LOCALID_RIVAL, 0x0253, 0x0333
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_SOUTH
    SetObjectEventDir LOCALID_RIVAL, DIR_SOUTH
    AddObject 26
    LockObject LOCALID_RIVAL
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalEnterAfterGym
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerFaceRivalAfterGym
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message PastoriaCity_Text_YouGotTheGymBadge
    CloseMessage
    LoadDoorAnimation 18, 25, 13, 27, 77
    PlayDoorOpenAnimation 77
    WaitForAnimation 77
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerMoveAwayForCrasherWake
    WaitMovement
    ClearFlag FLAG_HIDE_PASTORIA_CITY_CRASHER_WAKE
    SetObjectEventPos LOCALID_CRASHER_WAKE, 0x024D, 0x033B
    SetObjectEventDir LOCALID_CRASHER_WAKE, DIR_NORTH
    SetObjectEventMovementType LOCALID_CRASHER_WAKE, MOVEMENT_TYPE_LOOK_NORTH
    AddObject 27
    LockObject LOCALID_CRASHER_WAKE
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0EF0
    WaitMovement
    PlayDoorCloseAnimation 77
    WaitForAnimation 77
    UnloadAnimation 77
    SetFlag FLAG_HIDE_PASTORIA_CITY_GYM_CRASHER_WAKE
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_CrasherWakeTurnToRivalAndPlayer
    WaitMovement
    Message PastoriaCity_Text_WhatsThisRacket
    CloseMessage
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_0F08
    WaitMovement
    BufferRivalName 0
    Message PastoriaCity_Text_OhMaster
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F10
    WaitMovement
    Message PastoriaCity_Text_ListenKid
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F18
    WaitMovement
    Message PastoriaCity_Text_YouDontNeedMe
    BufferRivalName 0
    Message PastoriaCity_Text_TheresTroubleBrewing
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F10
    WaitMovement
    Message PastoriaCity_Text_NoOneMessesWithPastoria
    CloseMessage
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0F20
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalMoveAwayForCrasherWake
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_CrasherWakeLeave
    WaitMovement
    BufferRivalName 0
    Message PastoriaCity_Text_HeyMasterWait
    CloseMessage
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalLeaveAfterGym
    WaitMovement
    Call PastoriaCity_SetCrasherWakePositionAfterGym
    ClearFlag FLAG_HIDE_PASTORIA_CITY_CRASHER_WAKE
    SetPosition LOCALID_CRASHER_WAKE, 0x0263, 0, 0x032A, DIR_NORTH
    Call PastoriaCity_SetRivalPositionAfterGym
    ClearFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    SetPosition LOCALID_RIVAL, 0x0260, 0, 0x032E, DIR_SOUTH
    SetVarFromValue VAR_PASTORIA_CITY_STATE, 4
    ReleaseAll
    End

PastoriaCity_OnFrame_ExitGym:
    LockAll
    ClearFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    SetObjectEventPos LOCALID_RIVAL, 0x0253, 0x0333
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_SOUTH
    SetObjectEventDir LOCALID_RIVAL, DIR_SOUTH
    AddObject 26
    LockObject LOCALID_RIVAL
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalEnterAfterGym
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerFaceRivalAfterGym
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message PastoriaCity_Text_YouGotTheGymBadge
    CloseMessage
    LoadDoorAnimation 18, 25, 13, 27, 77
    PlayDoorOpenAnimation 77
    WaitForAnimation 77
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerMoveAwayForCrasherWake
    WaitMovement
    ClearFlag FLAG_HIDE_PASTORIA_CITY_CRASHER_WAKE
    SetObjectEventPos LOCALID_CRASHER_WAKE, 0x024D, 0x033B
    SetObjectEventDir LOCALID_CRASHER_WAKE, DIR_NORTH
    SetObjectEventMovementType LOCALID_CRASHER_WAKE, MOVEMENT_TYPE_LOOK_NORTH
    AddObject 27
    LockObject LOCALID_CRASHER_WAKE
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0EF0
    WaitMovement
    PlayDoorCloseAnimation 77
    WaitForAnimation 77
    UnloadAnimation 77
    SetFlag FLAG_HIDE_PASTORIA_CITY_GYM_CRASHER_WAKE
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_CrasherWakeTurnToRivalAndPlayer
    WaitMovement
    Message PastoriaCity_Text_WhatsThisRacket
    CloseMessage
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_0F08
    WaitMovement
    BufferRivalName 0
    Message PastoriaCity_Text_OhMaster
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F10
    WaitMovement
    Message PastoriaCity_Text_ListenKid
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F18
    WaitMovement
    Message PastoriaCity_Text_YouDontNeedMe
    BufferRivalName 0
    Message PastoriaCity_Text_TheresTroubleBrewing
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F10
    WaitMovement
    Message PastoriaCity_Text_NoOneMessesWithPastoria
    CloseMessage
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0F20
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalMoveAwayForCrasherWake
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_CrasherWakeLeave
    WaitMovement
    BufferRivalName 0
    Message PastoriaCity_Text_HeyMasterWait
    CloseMessage
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalLeaveAfterGym
    WaitMovement
    Call PastoriaCity_SetCrasherWakePositionAfterGym
    ClearFlag FLAG_HIDE_PASTORIA_CITY_CRASHER_WAKE
    SetPosition LOCALID_CRASHER_WAKE, 0x0263, 0, 0x032A, DIR_NORTH
    Call PastoriaCity_SetRivalPositionAfterGym
    ClearFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    SetPosition LOCALID_RIVAL, 0x0260, 0, 0x032E, DIR_SOUTH
    SetVarFromValue VAR_PASTORIA_CITY_STATE, 4
    ReleaseAll
    End

PastoriaCity_CoordEvent_Bomb:
    LockAll
    Call PastoriaCity_Script_0B2F
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F58
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_0F60
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerWatchGruntMExitGreatMarsh
    ApplyMovement LOCALID_GRUNT_M, PastoriaCity_Movement_GruntMExitGreatMarsh
    WaitMovement
    Call PastoriaCity_GruntMPushedTheButton
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F80
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWatchGruntMLeave
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0F94
    ApplyMovement LOCALID_GRUNT_M, PastoriaCity_Movement_GruntMLeave
    WaitMovement
    Call PastoriaCity_MoveGruntMEast
    Message PastoriaCity_Text_GreatMarshIsInvaluable
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0FA8
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0FB0
    WaitMovement
    Call PastoriaCity_Script_0BDC
    ReleaseAll
    End

PastoriaCity_CrasherWake:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Call PastoriaCity_Script_0B2F
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 0x0263, PastoriaCity_Script_0C41
    CallIfEq VAR_0x8004, 0x0264, PastoriaCity_Script_0C65
    Call PastoriaCity_GruntMPushedTheButton
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0F94
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F80
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWatchGruntMLeave
    ApplyMovement LOCALID_GRUNT_M, PastoriaCity_Movement_GruntMLeave
    WaitMovement
    Call PastoriaCity_MoveGruntMEast
    Message PastoriaCity_Text_GreatMarshIsInvaluable
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 0x0263, PastoriaCity_Script_0C89
    CallIfEq VAR_0x8004, 0x0264, PastoriaCity_Script_0C9D
    Call PastoriaCity_Script_0BDC
    ReleaseAll
    End

PastoriaCity_CoordEvent_BlockGreatMarsh:
    LockAll
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0FB8
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_0FC0
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message PastoriaCity_Text_WhyArentYouGone
    CloseMessage
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0FC8
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalPushBackPlayer
    WaitMovement
    ReleaseAll
    End

PastoriaCity_CoordEvent_FaceBoard:
    LockAll
    GoToIfSet FLAG_BLOCK_PASTORIA_CITY_CROAGUNK_EVENT, PastoriaCity_Script_0CB1
    SetVarFromValue VAR_PASTORIA_CITY_CROAGUNK_SCENE_STATE, 1
    GetRandom VAR_RESULT, 100
    CompareVarToValue VAR_RESULT, 90
    GoToIf 4, PastoriaCity_Script_0CB5
    GoTo PastoriaCity_Script_0CB1

    NPCMessage PastoriaCity_Text_Imported_045
    End

PastoriaCity_GymGuide:
    NPCMessage PastoriaCity_Text_Imported_045
    End

PastoriaCity_MewTorchic:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayCry SPECIES_TORCHIC, 0
    Message PastoriaCity_Text_Imported_046
    WaitCry
    Message PastoriaCity_Text_Imported_047
    CheckItem ITEM_OLD_GATEAU, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PastoriaCity_Script_0CF7
    Message PastoriaCity_Text_Imported_052
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PastoriaCity_Script_0CF7
    RemoveItem ITEM_OLD_GATEAU, 1, VAR_RESULT
    PlayCry SPECIES_TORCHIC, 0
    Message PastoriaCity_Text_Imported_048
    WaitCry
    Message PastoriaCity_Text_Imported_049
    CloseMessage
    Call PastoriaCity_Script_0CFD
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0FE0
    WaitMovement
    WaitTime 5, VAR_RESULT
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_MEW_TORCHIC
    SetFlag FLAG_UNK_0x0A1C
    RemoveObject LOCALID_MEW_PASTORIA
    SetObjectEventPos LOCALID_MEW_PASTORIA, 0x026F, 0x033F
    AddObject 31
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0FE8
    PlayCry SPECIES_MEW, 0
    Message PastoriaCity_Text_Imported_050
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_MEW_PASTORIA, PastoriaCity_Movement_0FF0
    WaitMovement
    PlayCry SPECIES_MEW, 0
    Message PastoriaCity_Text_Imported_050
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_MEW_PASTORIA, PastoriaCity_Movement_0FF0
    WaitMovement
    WaitTime 10, VAR_RESULT
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_MEW_PASTORIA
    FadeScreen 6, 1, 1, 0x7FFF
    WaitTime 15, VAR_RESULT
    Message PastoriaCity_Text_Imported_051
    WaitButton
    CloseMessage
    ClearFlag FLAG_UNK_0x0A1D
    ReleaseAll
    End

PastoriaCity_NinjaBoy:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_IDOL_GRACE_REMATCH_3, PastoriaCity_Script_0E86
    Message PastoriaCity_Text_Imported_053
    CheckPartyHasSpecies VAR_RESULT, SPECIES_CARVANHA
    GoToIfEq VAR_RESULT, 1, PastoriaCity_Script_0E31
    CheckPartyHasSpecies VAR_RESULT, SPECIES_SHARPEDO
    GoToIfEq VAR_RESULT, 1, PastoriaCity_Script_0E3A
    CheckPartyHasSpecies VAR_RESULT, SPECIES_GYARADOS
    GoToIfEq VAR_RESULT, 1, PastoriaCity_Script_0E43
    Message PastoriaCity_Text_Imported_054
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCity_SetRivalPositionAfterExplosion:
    SetObjectEventPos LOCALID_RIVAL, 0x0263, 0x032A
    SetObjectEventDir LOCALID_RIVAL, DIR_NORTH
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_NORTH
    Return

PastoriaCity_SetRivalPositionAfterGym:
    SetObjectEventPos LOCALID_RIVAL, 0x0260, 0x032E
    SetObjectEventDir LOCALID_RIVAL, DIR_SOUTH
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_SOUTH
    Return

PastoriaCity_SetCrasherWakePositionAfterGym:
    SetObjectEventPos LOCALID_CRASHER_WAKE, 0x0263, 0x032A
    SetObjectEventDir LOCALID_CRASHER_WAKE, DIR_NORTH
    SetObjectEventMovementType LOCALID_CRASHER_WAKE, MOVEMENT_TYPE_LOOK_NORTH
    Return

PastoriaCity_SetGruntMEastPosition:
    SetObjectEventPos LOCALID_GRUNT_M, 0x027D, 0x032C
    SetObjectEventDir LOCALID_GRUNT_M, DIR_EAST
    SetObjectEventMovementType LOCALID_GRUNT_M, MOVEMENT_TYPE_LOOK_EAST
    End

PastoriaCity_Script_0A65:
    Message PastoriaCity_Text_GymLeaderWrestles
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCity_Script_0A70:
    Message PastoriaCity_Text_ICookedPoffins
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCity_Script_0A7B:
    SetVarFromValue VAR_0x8004, 93
    Return

PastoriaCity_Script_0A83:
    SetVarFromValue VAR_0x8004, 94
    Return

PastoriaCity_Script_0A8B:
    SetVarFromValue VAR_0x8004, 92
    Return

PastoriaCity_StopChasingMe:
    FacePlayer
    Message PastoriaCity_Text_StopChasingMe
    CloseMessage
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, 2, PastoriaCity_GruntMLeaveWest
    GoToIfEq VAR_RESULT, 3, PastoriaCity_GruntMLeaveEast
    GoToIfEq VAR_RESULT, 0, PastoriaCity_GruntMLeaveNorth
    GoTo PastoriaCity_GruntMLeaveSouth

PastoriaCity_WhyArentYouGone:
    BufferRivalName 0
    BufferPlayerName 1
    Message PastoriaCity_Text_WhyArentYouGone2
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCity_RivalCroagunk:
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PastoriaCity_CroagunksWhereItsAt
    BufferRivalName 0
    Message PastoriaCity_Text_WhyAreYouTalkingFromThere
    CloseMessage
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_0FF8
    WaitMovement
    ReleaseAll
    End

PastoriaCity_Script_0B03:
    WaitButton
    CloseMessage
    ReleaseAll
    End

PastoriaCity_StartRivalBattleTurtwig:
    StartTrainerBattle 0x01DA, 0
    GoTo PastoriaCity_Script_0DB3

PastoriaCity_StartRivalBattleChimchar:
    StartTrainerBattle 0x01DB, 0
    GoTo PastoriaCity_Script_0DB3

PastoriaCity_StartRivalBattlePiplup:
    StartTrainerBattle 0x01D9, 0
    GoTo PastoriaCity_Script_0DB3

PastoriaCity_Script_0B2F:
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWalkToPlayerForExplosion
    WaitMovement
    BufferRivalName 0
    Message PastoriaCity_Text_DontForgetImHere
    CloseMessage
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerFaceNorth
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_1014
    WaitMovement
    Message PastoriaCity_Text_WheresThisGalac
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_101C
    WaitMovement
    PlaySE SEQ_SE_DP_FW291_sseq
    WaitTime 4, VAR_RESULT
    Message PastoriaCity_Text_BigExplosion
    WaitSE SE_CONFIRM_sseq_3
    ScrCmd_29F 1
    CloseMessage
    ClearFlag FLAG_HIDE_PASTORIA_CITY_GRUNT_M
    SetObjectEventPos LOCALID_GRUNT_M, 0x0262, 0x0328
    SetObjectEventDir LOCALID_GRUNT_M, DIR_EAST
    SetObjectEventMovementType LOCALID_GRUNT_M, MOVEMENT_TYPE_LOOK_EAST
    AddObject 21
    LockObject LOCALID_GRUNT_M
    Return

PastoriaCity_GruntMPushedTheButton:
    Message PastoriaCity_Text_ThatWasRough
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F58
    WaitMovement
    Message PastoriaCity_Text_WhatveYouDone
    ApplyMovement LOCALID_GRUNT_M, PastoriaCity_Movement_1024
    WaitMovement
    Message PastoriaCity_Text_IPushedTheButton
    CloseMessage
    Return

PastoriaCity_MoveGruntMEast:
    RemoveObject LOCALID_GRUNT_M
    ClearFlag FLAG_HIDE_PASTORIA_CITY_GRUNT_M
    SetObjectEventPos LOCALID_GRUNT_M, 0x027D, 0x032C
    SetObjectEventMovementType LOCALID_GRUNT_M, MOVEMENT_TYPE_LOOK_EAST
    SetObjectEventDir LOCALID_GRUNT_M, DIR_EAST
    AddObject 21
    Return

PastoriaCity_Script_0BDC:
    Message PastoriaCity_Text_DoNotFollowMe
    CloseMessage
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_CrasherWakeEnterGreatMarsh
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerWatchCrasherWakeEnterGreatMarsh
    WaitMovement
    RemoveObject LOCALID_CRASHER_WAKE
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 0x0261, PastoriaCity_Script_0DE7
    CallIfEq VAR_0x8004, 0x0263, PastoriaCity_Script_0DF3
    CallIfEq VAR_0x8004, 0x0264, PastoriaCity_Script_0DE7
    SetFlag FLAG_HIDE_VEILSTONE_CITY_GALACTIC_WAREHOUSE_LOOKER
    SetVarFromValue VAR_PASTORIA_CITY_STATE, 5
    SetFlag FLAG_PASTORIA_CITY_GRUNT_M_MOVED_EAST
    BufferRivalName 0
    BufferPlayerName 1
    Message PastoriaCity_Text_GoAfterThatGoon
    WaitButton
    CloseMessage
    Return

PastoriaCity_Script_0C41:
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F58
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerWatchGruntMExitGreatMarsh2
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWatchGruntMExitGreatMarsh2
    ApplyMovement LOCALID_GRUNT_M, PastoriaCity_Movement_GruntMExitGreatMarsh
    WaitMovement
    Return

PastoriaCity_Script_0C65:
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0F58
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_PlayerWatchGruntMExitGreatMarsh2
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWatchGruntMExitGreatMarsh2
    ApplyMovement LOCALID_GRUNT_M, PastoriaCity_Movement_GruntMExitGreatMarsh
    WaitMovement
    Return

PastoriaCity_Script_0C89:
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0FA8
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_0FB0
    WaitMovement
    Return

PastoriaCity_Script_0C9D:
    ApplyMovement LOCALID_CRASHER_WAKE, PastoriaCity_Movement_0FA8
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_1058
    WaitMovement
    Return

PastoriaCity_Script_0CB1:
    ReleaseAll
    End

PastoriaCity_Script_0CB5:
    ClearFlag FLAG_HIDE_PASTORIA_CITY_CROAGUNK
    AddObject 28
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_1060
    ApplyMovement LOCALID_CROAGUNK, PastoriaCity_Movement_CroagunkEnter
    WaitMovement
    PlayCry SPECIES_CROAGUNK, 0
    WaitCry
    WaitTime 30, VAR_RESULT
    ApplyMovement LOCALID_CROAGUNK, PastoriaCity_Movement_CroagunkLeave
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_CROAGUNK
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    ReleaseAll
    End

PastoriaCity_Script_0CF7:
    CloseMessage
    ReleaseAll
    End

PastoriaCity_Script_0CFD:
    GetPlayerDir VAR_RESULT
    CallIfEq VAR_RESULT, 0, PastoriaCity_Script_0DFF
    CallIfEq VAR_RESULT, 1, PastoriaCity_Script_0E0B
    CallIfEq VAR_RESULT, 2, PastoriaCity_Script_0E0B
    CallIfEq VAR_RESULT, 3, PastoriaCity_Script_0E0B
    Return

PastoriaCity_GruntMLeaveWest:
    SetVarFromValue VAR_0x8007, 2
    ApplyMovement LOCALID_GRUNT_M, PastoriaCity_Movement_107C
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_108C
    WaitMovement
    GoTo PastoriaCity_RemoveGruntM

PastoriaCity_GruntMLeaveEast:
    SetVarFromValue VAR_0x8007, 3
    ApplyMovement LOCALID_GRUNT_M, PastoriaCity_Movement_GruntMLeaveNorthSouthEast
    WaitMovement
    GoTo PastoriaCity_RemoveGruntM

PastoriaCity_GruntMLeaveNorth:
    SetVarFromValue VAR_0x8007, 0
    ApplyMovement LOCALID_GRUNT_M, PastoriaCity_Movement_GruntMLeaveNorthSouthEast
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_10A4
    WaitMovement
    GoTo PastoriaCity_RemoveGruntM

PastoriaCity_GruntMLeaveSouth:
    SetVarFromValue VAR_0x8007, 1
    ApplyMovement LOCALID_GRUNT_M, PastoriaCity_Movement_GruntMLeaveNorthSouthEast
    ApplyMovement LOCALID_PLAYER, PastoriaCity_Movement_10AC
    WaitMovement
    GoTo PastoriaCity_RemoveGruntM

PastoriaCity_CroagunksWhereItsAt:
    BufferRivalName 0
    Message PastoriaCity_Text_CroagunksWhereItsAt
    GoTo PastoriaCity_Script_0B03

PastoriaCity_Script_0DB3:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PastoriaCity_Script_0E27
    BufferRivalName 0
    BufferPlayerName 1
    Message PastoriaCity_Text_YouDidGetTougher
    CloseMessage
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalLeaveAfterBattle
    WaitMovement
    RemoveObject LOCALID_RIVAL
    SetVarFromValue VAR_PASTORIA_CITY_STATE, 2
    ReleaseAll
    End

PastoriaCity_Script_0DE7:
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWalkToGreatMarsh
    WaitMovement
    Return

PastoriaCity_Script_0DF3:
    ApplyMovement LOCALID_RIVAL, PastoriaCity_Movement_RivalWalkToGreatMarshX611
    WaitMovement
    Return

PastoriaCity_Script_0DFF:
    ApplyMovement LOCALID_MEW_TORCHIC, PastoriaCity_Movement_10E0
    WaitMovement
    Return

PastoriaCity_Script_0E0B:
    ApplyMovement LOCALID_MEW_TORCHIC, PastoriaCity_Movement_10F4
    WaitMovement
    Return

PastoriaCity_RemoveGruntM:
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_GRUNT_M
    SetFlag FLAG_TALKED_TO_PASTORIA_CITY_GRUNT_M
    ReleaseAll
    End

PastoriaCity_Script_0E27:
    SetFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    BlackOutFromBattle
    ReleaseAll
    End

PastoriaCity_Script_0E31:
    Message PastoriaCity_Text_Imported_055
    GoTo PastoriaCity_Script_0E4C

PastoriaCity_Script_0E3A:
    Message PastoriaCity_Text_Imported_056
    GoTo PastoriaCity_Script_0E4C

PastoriaCity_Script_0E43:
    Message PastoriaCity_Text_Imported_057
    GoTo PastoriaCity_Script_0E4C

PastoriaCity_Script_0E4C:
    Message PastoriaCity_Text_Imported_058
    CloseMessage
    WaitTime 10, VAR_RESULT
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    PlayCry SPECIES_JIRACHI, 0
    WaitCry
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Message PastoriaCity_Text_Imported_060
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_IDOL_GRACE_REMATCH_3
    ReleaseAll
    End

PastoriaCity_Script_0E86:
    Message PastoriaCity_Text_Imported_059
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0


PastoriaCity_Movement_RivalEnterForBattle:
    WalkFastSouth 9
    WalkOnSpotFastWest
    EmoteExclamationMark
    EndMovement

PastoriaCity_Movement_RivalWalkToPlayerForBattle:
    WalkFastWest 4
    WalkOnSpotFastWest
    EndMovement

PastoriaCity_Movement_PlayerFaceRivalForBattle:
    Delay4 13
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_RivalWalkWest:
    WalkNormalWest
    EndMovement

PastoriaCity_Movement_RivalEnterAfterGym:
    WalkFastSouth 9
    WalkFastWest 5
    EndMovement

PastoriaCity_Movement_PlayerFaceRivalAfterGym:
    Delay4 11
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_PlayerMoveAwayForCrasherWake:
    WalkOnSpotNormalNorth
    Delay8 2
    WalkNormalSouth
    WalkOnSpotNormalNorth
    EndMovement

PastoriaCity_Movement_0EF0:
    WalkNormalSouth
    EndMovement

PastoriaCity_Movement_CrasherWakeTurnToRivalAndPlayer:
    WalkOnSpotNormalEast
    Delay8 2
    WalkOnSpotNormalSouth
    EndMovement

PastoriaCity_Movement_0F08:
    EmoteExclamationMark
    EndMovement

PastoriaCity_Movement_0F10:
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_0F18:
    WalkOnSpotNormalSouth
    EndMovement

PastoriaCity_Movement_0F20:
    Delay8
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_RivalMoveAwayForCrasherWake:
    LockDir
    WalkFastSouth
    UnlockDir
    WalkOnSpotFastEast
    EndMovement

PastoriaCity_Movement_CrasherWakeLeave:
    WalkFastEast 6
    WalkFastNorth 8
    EndMovement

PastoriaCity_Movement_RivalLeaveAfterGym:
    WalkFastEast 5
    WalkFastNorth 8
    EndMovement

PastoriaCity_Movement_0F58:
    WalkOnSpotFastSouth
    EndMovement

PastoriaCity_Movement_0F60:
    WalkOnSpotFastSouth
    EndMovement

PastoriaCity_Movement_PlayerWatchGruntMExitGreatMarsh:
    WalkFastSouth
    WalkFastEast
    WalkOnSpotFastSouth
    EndMovement

PastoriaCity_Movement_GruntMExitGreatMarsh:
    WalkFastSouth 4
    EndMovement

PastoriaCity_Movement_0F80:
    Delay8
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_RivalWatchGruntMLeave:
    WalkOnSpotFastEast
    EndMovement

PastoriaCity_Movement_0F94:
    Delay8
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_GruntMLeave:
    WalkFastEast 12
    EndMovement

PastoriaCity_Movement_0FA8:
    WalkOnSpotNormalSouth
    EndMovement

PastoriaCity_Movement_0FB0:
    WalkOnSpotNormalNorth
    EndMovement

PastoriaCity_Movement_0FB8:
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_0FC0:
    WalkOnSpotNormalWest
    EndMovement

PastoriaCity_Movement_0FC8:
    WalkNormalSouth
    EndMovement

PastoriaCity_Movement_RivalPushBackPlayer:
    WalkNormalWest
    WalkNormalEast
    WalkOnSpotNormalNorth
    EndMovement

PastoriaCity_Movement_0FE0:
    WalkOnSpotNormalSouth
    EndMovement

PastoriaCity_Movement_0FE8:
    EmoteExclamationMark
    EndMovement

PastoriaCity_Movement_0FF0:
    JumpOnSpotFastEast 4
    EndMovement

PastoriaCity_Movement_0FF8:
    WalkOnSpotNormalSouth
    EndMovement

PastoriaCity_Movement_RivalWalkToPlayerForExplosion:
    WalkFastNorth 3
    WalkFastEast
    EndMovement

PastoriaCity_Movement_PlayerFaceNorth:
    FaceNorth
    EndMovement

PastoriaCity_Movement_1014:
    WalkOnSpotNormalNorth
    EndMovement

PastoriaCity_Movement_101C:
    WalkOnSpotFastNorth
    EndMovement

PastoriaCity_Movement_1024:
    WalkOnSpotNormalNorth
    EndMovement

PastoriaCity_Movement_CrasherWakeEnterGreatMarsh:
    WalkNormalNorth 2
    EndMovement

PastoriaCity_Movement_PlayerWatchCrasherWakeEnterGreatMarsh:
    Delay8
    FaceNorth
    EndMovement

PastoriaCity_Movement_PlayerWatchGruntMExitGreatMarsh2:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

PastoriaCity_Movement_RivalWatchGruntMExitGreatMarsh2:
    Delay8
    WalkOnSpotFastSouth
    EndMovement

PastoriaCity_Movement_1058:
    WalkOnSpotNormalWest
    EndMovement

PastoriaCity_Movement_1060:
    WalkOnSpotNormalSouth
    EndMovement

PastoriaCity_Movement_CroagunkEnter:
    WalkNormalNorth 7
    WalkOnSpotNormalWest
    EndMovement

PastoriaCity_Movement_CroagunkLeave:
    WalkNormalNorth 5
    EndMovement

PastoriaCity_Movement_107C:
    WalkFastSouth
    WalkFastEast 2
    WalkOnSpotFastEast
    EndMovement

PastoriaCity_Movement_108C:
    WalkOnSpotNormalSouth
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_GruntMLeaveNorthSouthEast:
    WalkFastEast 2
    WalkOnSpotFastEast
    EndMovement

PastoriaCity_Movement_10A4:
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_10AC:
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_RivalLeaveAfterBattle:
    WalkFastEast 5
    WalkFastNorth 9
    EndMovement

PastoriaCity_Movement_RivalWalkToGreatMarsh:
    WalkFastEast 2
    WalkFastNorth
    EndMovement

PastoriaCity_Movement_RivalWalkToGreatMarshX611:
    WalkFastEast
    WalkFastNorth
    WalkFastEast
    WalkOnSpotFastNorth
    EndMovement

PastoriaCity_Movement_10E0:
    WalkFastWest
    WalkFastSouth 3
    WalkFastWest
    WalkOnSpotNormalEast
    EndMovement

PastoriaCity_Movement_10F4:
    WalkFastSouth 2
    WalkFastWest
    WalkFastSouth
    WalkFastWest
    WalkOnSpotNormalEast
    EndMovement
