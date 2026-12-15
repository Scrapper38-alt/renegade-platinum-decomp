#include "macros/scrcmd.inc"
#include "generated/distribution_events.h"
#include "res/text/bank/canalave_city.h"
#include "res/text/bank/menu_entries.h"
#include "res/field/maps/locals/canalave_city.h"

    ScriptEntry CanalaveCity_OnTransition
    ScriptEntry CanalaveCity_CoordEvent_Rival
    ScriptEntry CanalaveCity_RivalBridge
    ScriptEntry CanalaveCity_OnFrame_RivalOutsideGym
    ScriptEntry CanalaveCity_OnFrame_AfterExplosion
    ScriptEntry CanalaveCity_ProfRowan
    ScriptEntry CanalaveCity_Counterpart
    ScriptEntry CanalaveCity_Collector
    ScriptEntry CanalaveCity_PokemonBreederM
    ScriptEntry CanalaveCity_AceTrainerF
    ScriptEntry CanalaveCity_Lass
    ScriptEntry CanalaveCity_Psyduck
    ScriptEntry CanalaveCity_OldMan
    ScriptEntry CanalaveCity_MapSignpost
    ScriptEntry CanalaveCity_GymSignpost
    ScriptEntry CanalaveCity_SignboardCanalaveLibrary
    ScriptEntry CanalaveCity_SignboardSailorEldritchsHouse
    ScriptEntry CanalaveCity_SignboardCanalaveDock
    ScriptEntry CanalaveCity_SignboardHarborInn
    ScriptEntry CanalaveCity_SailorEldritch
    ScriptEntry CanalaveCity_Door
    ScriptEntry CanalaveCity_AskGoingToFullmoonIsland
    ScriptEntry CanalaveCity_OnFrame_AfterDarkrai
    ScriptEntry CanalaveCity_OnLoad
    ScriptEntry CanalaveCity_RivalLibrary
    ScriptEntry CanalaveCity_GymGuide
    ScriptEntryEnd


CanalaveCity_OnTransition:
    SetFlag FLAG_HIDE_CELESTIC_TOWN_CYNTHIA
    CallIfEq VAR_DARKRAI_EVENT_STATE, 2, CanalaveCity_Script_0892
    CallIfEq VAR_DARKRAI_EVENT_STATE, 3, CanalaveCity_SetSailorEldritchPositionAfterDarkrai
    Call CanalaveCity_Script_08B0
    CallIfEq VAR_MAP_LOCAL_0x00, 0, CanalaveCity_Script_0912
    CallIfEq VAR_MAP_LOCAL_0x00, 1, CanalaveCity_Script_0939
    CallIfEq VAR_CANALAVE_CITY_STATE, 1, CanalaveCity_SetRivalPositionOutsideGym
    CallIfEq VAR_CANALAVE_CITY_STATE, 2, CanalaveCity_SetRivalPositionOutsideGym
    CallIfEq VAR_CANALAVE_CITY_STATE, 4, CanalaveCity_SetRivalPositionOutsideLibrary
    CallIfEq VAR_CANALAVE_CITY_STATE, 5, CanalaveCity_HideProfRowanAndCounterpart
    GetPlayerGender VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, CanalaveCity_Script_097B
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, CanalaveCity_Script_0983
    End

CanalaveCity_OnLoad:
    Call CanalaveCity_Script_08B0
    CallIfEq VAR_MAP_LOCAL_0x00, 0, CanalaveCity_Script_0912
    End

CanalaveCity_CoordEvent_Rival:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x02D3, CanalaveCity_SetRivalBridgePositionZ707
    GoToIfEq VAR_0x8005, 0x02D4, CanalaveCity_SetRivalBridgePositionZ708
    GoToIfEq VAR_0x8005, 0x02D5, CanalaveCity_SetRivalBridgePositionZ709
    GoToIfEq VAR_0x8005, 0x02D6, CanalaveCity_SetRivalBridgePositionZ710
    GoToIfEq VAR_0x8005, 0x02D7, CanalaveCity_SetRivalBridgePositionZ711
    End

CanalaveCity_RivalBridge:
    NPCMessage CanalaveCity_Text_TrainAtIronIsland
    End

CanalaveCity_OnFrame_RivalOutsideGym:
    LockAll
    BufferRivalName 0
    BufferPlayerName 1
    Message CanalaveCity_Text_ComeToLibrary
    CloseMessage
    ApplyMovement LOCALID_RIVAL_BRIDGE, CanalaveCity_Movement_RivalWalkToLibrary
    ApplyMovement LOCALID_PLAYER, CanalaveCity_Movement_PlayerWatchRivalWalkToLibrary
    WaitMovement
    RemoveObject LOCALID_RIVAL_BRIDGE
    SetVarFromValue VAR_CANALAVE_CITY_STATE, 3
    SetVarFromValue VAR_CANALAVE_LIBRARY_STATE, 1
    ReleaseAll
    End

CanalaveCity_OnFrame_AfterExplosion:
    LockAll
    ApplyMovement LOCALID_PROF_ROWAN, CanalaveCity_Movement_ProfRowanWalkOnSpotSouth
    WaitMovement
    Message CanalaveCity_Text_ThatTremorUnnatural
    CloseMessage
    ClearFlag FLAG_HIDE_CANALAVE_CITY_SAILOR
    AddObject 14
    LockObject LOCALID_SAILOR
    ApplyMovement LOCALID_SAILOR, CanalaveCity_Movement_SailorToWalkProfRowan
    WaitMovement
    Message CanalaveCity_Text_HugeExplosionAtLakeValor
    CloseMessage
    ApplyMovement LOCALID_SAILOR, CanalaveCity_Movement_SailorLeave
    WaitMovement
    RemoveObject LOCALID_SAILOR
    ApplyMovement LOCALID_RIVAL_BRIDGE, CanalaveCity_Movement_0D54
    WaitMovement
    BufferRivalName 0
    Message CanalaveCity_Text_BadFeelingAboutThis
    CloseMessage
    ApplyMovement LOCALID_RIVAL_BRIDGE, CanalaveCity_Movement_RivalLeaveAfterExplosion
    WaitMovement
    RemoveObject LOCALID_RIVAL_BRIDGE
    ApplyMovement LOCALID_PROF_ROWAN, CanalaveCity_Movement_ProfRowanWalkOnSpotNorth
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message CanalaveCity_Text_INeedYouAtLakeValor
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, CanalaveCity_Movement_CounterpartWalkOnSpotWest
    WaitMovement
    WaitTime 15, VAR_RESULT
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CanalaveCity_DawnYoullBeOKRight
    GoTo CanalaveCity_Script_09DD

    NPCMessage CanalaveCity_Text_WhatIsTakingPlace
    End

CanalaveCity_ProfRowan:
    NPCMessage CanalaveCity_Text_WhatIsTakingPlace
    End

CanalaveCity_Counterpart:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CanalaveCity_Script_09E6
    GoTo CanalaveCity_Script_09EF

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_09F8
    Message CanalaveCity_Text_YourClothesLookDamp
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A09
    CheckBadgeAcquired BADGE_ID_MINE, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CanalaveCity_ImpatientBoyAtLibrary
    GoTo CanalaveCity_Script_0A28

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A31
    Message CanalaveCity_Text_GoingToStudy
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A3A
    Message CanalaveCity_Text_PsyduckIsVeryClose
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_PsyduckCryGuaagwa
    PlayCry SPECIES_PSYDUCK, 0
    Message CanalaveCity_Text_PsyduckCryGua
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A52
    Message CanalaveCity_Text_WorkOutAtIronIsland
    GoTo CanalaveCity_Script_0A01

    DrawSignpostInstantMessage CanalaveCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_Collector:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_09F8
    Message CanalaveCity_Text_YourClothesLookDamp
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A09
    CheckBadgeAcquired BADGE_ID_MINE, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CanalaveCity_ImpatientBoyAtLibrary
    GoTo CanalaveCity_Script_0A28

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A31
    Message CanalaveCity_Text_GoingToStudy
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A3A
    Message CanalaveCity_Text_PsyduckIsVeryClose
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_PsyduckCryGuaagwa
    PlayCry SPECIES_PSYDUCK, 0
    Message CanalaveCity_Text_PsyduckCryGua
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A52
    Message CanalaveCity_Text_WorkOutAtIronIsland
    GoTo CanalaveCity_Script_0A01

    DrawSignpostInstantMessage CanalaveCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_PokemonBreederM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A09
    CheckBadgeAcquired BADGE_ID_MINE, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CanalaveCity_ImpatientBoyAtLibrary
    GoTo CanalaveCity_Script_0A28

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A31
    Message CanalaveCity_Text_GoingToStudy
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A3A
    Message CanalaveCity_Text_PsyduckIsVeryClose
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_PsyduckCryGuaagwa
    PlayCry SPECIES_PSYDUCK, 0
    Message CanalaveCity_Text_PsyduckCryGua
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A52
    Message CanalaveCity_Text_WorkOutAtIronIsland
    GoTo CanalaveCity_Script_0A01

    DrawSignpostInstantMessage CanalaveCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_AceTrainerF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A31
    Message CanalaveCity_Text_GoingToStudy
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A3A
    Message CanalaveCity_Text_PsyduckIsVeryClose
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_PsyduckCryGuaagwa
    PlayCry SPECIES_PSYDUCK, 0
    Message CanalaveCity_Text_PsyduckCryGua
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A52
    Message CanalaveCity_Text_WorkOutAtIronIsland
    GoTo CanalaveCity_Script_0A01

    DrawSignpostInstantMessage CanalaveCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_Lass:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A3A
    Message CanalaveCity_Text_PsyduckIsVeryClose
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_PsyduckCryGuaagwa
    PlayCry SPECIES_PSYDUCK, 0
    Message CanalaveCity_Text_PsyduckCryGua
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A52
    Message CanalaveCity_Text_WorkOutAtIronIsland
    GoTo CanalaveCity_Script_0A01

    DrawSignpostInstantMessage CanalaveCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_Psyduck:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_PsyduckCryGuaagwa
    PlayCry SPECIES_PSYDUCK, 0
    Message CanalaveCity_Text_PsyduckCryGua
    GoTo CanalaveCity_Script_0A01

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A52
    Message CanalaveCity_Text_WorkOutAtIronIsland
    GoTo CanalaveCity_Script_0A01

    DrawSignpostInstantMessage CanalaveCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_OldMan:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_LAKE_VALOR_EXPLODED, CanalaveCity_Script_0A52
    Message CanalaveCity_Text_WorkOutAtIronIsland
    GoTo CanalaveCity_Script_0A01

    DrawSignpostInstantMessage CanalaveCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_MapSignpost:
    DrawSignpostInstantMessage CanalaveCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_GymSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage CanalaveCity_Text_SignPokemonGym, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_SignboardCanalaveLibrary:
    ShowLandmarkSign CanalaveCity_Text_SignCanalaveLibrary
    End

CanalaveCity_SignboardSailorEldritchsHouse:
    ShowLandmarkSign CanalaveCity_Text_SignSailorEldritchsHouse
    End

CanalaveCity_SignboardCanalaveDock:
    ShowLandmarkSign CanalaveCity_Text_SignCanalaveDock
    End

CanalaveCity_SignboardHarborInn:
    Call CanalaveCity_Script_08B0
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, CanalaveCity_SignboardHarborInnFaded
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage CanalaveCity_Text_SignHarborInn, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_Door:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message CanalaveCity_Text_DoorIsTightlyShut
    WaitButton
    CloseMessage
    ReleaseAll
    End

CanalaveCity_SailorEldritch:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GetPlayerDir VAR_0x8004
    FacePlayer
    GoToIfEq VAR_LUNAR_WING_EVENT_STATE, 2, CanalaveCity_Script_0A70
    Message CanalaveCity_Text_DoYouWannaSetSail
    InitGlobalTextMenu 1, 1, 0, 0x800C, 1
    AddMenuEntryImm 213, 0
    CallIfSet FLAG_TALKED_TO_CANALAVE_CITY_SAILOR_ELDRITCH_HOUSE_LITTLE_BOY, CanalaveCity_Script_0AA8
    CallIfSet FLAG_TRAVELED_TO_NEWMOON_ISLAND, CanalaveCity_Script_0AAE
    AddMenuEntryImm 218, 4
    ShowMenu
    GoToIfEq VAR_RESULT, 0, CanalaveCity_TakeShipToIronIsland
    GoToIfEq VAR_RESULT, 1, CanalaveCity_TakeShipToFullmoonIsland
    GoToIfEq VAR_RESULT, 2, CanalaveCity_TakeShipToNewmoonIsland
    GoToIfEq VAR_RESULT, 3, CanalaveCity_Script_0B65
    GoTo CanalaveCity_Script_0B65

    CheckItem ITEM_LUNAR_WING, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CanalaveCity_Script_0B70
    Message CanalaveCity_Text_GoingToFullmoonIsland
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CanalaveCity_Script_0B7B
    GoToIfEq VAR_RESULT, 1, CanalaveCity_Script_0B86
    End

CanalaveCity_AskGoingToFullmoonIsland:
    CheckItem ITEM_LUNAR_WING, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CanalaveCity_Script_0B70
    Message CanalaveCity_Text_GoingToFullmoonIsland
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CanalaveCity_Script_0B7B
    GoToIfEq VAR_RESULT, 1, CanalaveCity_Script_0B86
    End

CanalaveCity_OnFrame_AfterDarkrai:
    LockAll
    ApplyMovement LOCALID_SAILOR_ELDRITCH, CanalaveCity_Movement_SailorEldritchNoticeWalkToPlayer
    WaitMovement
    Message CanalaveCity_Text_AsleepForLongTime
    CloseMessage
    ApplyMovement LOCALID_SAILOR_ELDRITCH, CanalaveCity_Movement_SailorEldritchLeave
    WaitMovement
    RemoveObject LOCALID_SAILOR_ELDRITCH
    SetObjectEventPos LOCALID_SAILOR_ELDRITCH, 45, 0x02EE
    SetObjectEventDir LOCALID_SAILOR_ELDRITCH, DIR_WEST
    SetObjectEventMovementType LOCALID_SAILOR_ELDRITCH, MOVEMENT_TYPE_LOOK_WEST
    AddObject 16
    SetVarFromValue VAR_DARKRAI_EVENT_STATE, 4
    ReleaseAll
    End

CanalaveCity_RivalLibrary:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckItem ITEM_HM04, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CanalaveCity_Script_0B91
    FindPartySlotWithMove VAR_RESULT, 70
    CompareVarToValue VAR_RESULT, 6
    GoToIf 5, CanalaveCity_Script_0B91
    BufferRivalName 0
    Message CanalaveCity_Text_DidntGetHMStrength
    WaitButton
    CloseMessage
    ReleaseAll
    End

CanalaveCity_GymGuide:
    NPCMessage CanalaveCity_Text_Imported_044
    End

CanalaveCity_Script_0892:
    SetVarFromValue VAR_DARKRAI_EVENT_STATE, 0
    Return

CanalaveCity_SetSailorEldritchPositionAfterDarkrai:
    SetObjectEventPos LOCALID_SAILOR_ELDRITCH, 55, 0x02CC
    SetObjectEventDir LOCALID_SAILOR_ELDRITCH, DIR_EAST
    SetObjectEventMovementType LOCALID_SAILOR_ELDRITCH, MOVEMENT_TYPE_LOOK_EAST
    Return

CanalaveCity_Script_08B0:
    GoToIfSet FLAG_CAUGHT_DARKRAI, CanalaveCity_Script_0BCF
    GoToIfUnset FLAG_GAME_COMPLETED, CanalaveCity_Script_0BCF
    GetSetNationalDexEnabled 2, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, CanalaveCity_Script_0BCF
    CheckItem ITEM_MEMBER_CARD, 1, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, CanalaveCity_Script_0BCF
    CheckDistributionEvent 0, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, CanalaveCity_Script_0BCF
    GoToIfUnset FLAG_WOKE_UP_CANALAVE_CITY_SAILOR_ELDRITCH_HOUSE_LITTLE_BOY, CanalaveCity_Script_0BCF
    SetVarFromValue VAR_MAP_LOCAL_0x00, 1
    Return

CanalaveCity_Script_0912:
    CheckItem ITEM_MEMBER_CARD, 1, VAR_MAP_LOCAL_0x01
    GoToIfEq VAR_MAP_LOCAL_0x01, 1, CanalaveCity_Script_0D1A
    SetBgEventPos 0, 58, 0x02C9
    SetWarpEventPos 5, 59, 0x02C8
    Return

CanalaveCity_Script_0939:
    ClearFlag FLAG_HIDE_NEWMOON_ISLAND_FOREST_DARKRAI
    Return

CanalaveCity_SetRivalPositionOutsideGym:
    SetObjectEventPos LOCALID_RIVAL_BRIDGE, 39, 0x02DD
    SetObjectEventDir LOCALID_RIVAL_BRIDGE, DIR_NORTH
    SetObjectEventMovementType LOCALID_RIVAL_BRIDGE, MOVEMENT_TYPE_LOOK_NORTH
    Return

CanalaveCity_SetRivalPositionOutsideLibrary:
    SetObjectEventPos LOCALID_RIVAL_BRIDGE, 37, 0x02D1
    SetObjectEventDir LOCALID_RIVAL_BRIDGE, DIR_SOUTH
    SetObjectEventMovementType LOCALID_RIVAL_BRIDGE, MOVEMENT_TYPE_LOOK_SOUTH
    Return

CanalaveCity_HideProfRowanAndCounterpart:
    SetFlag FLAG_HIDE_CANALAVE_CITY_PROF_ROWAN
    SetFlag FLAG_HIDE_CANALAVE_CITY_COUNTERPART
    SetVarFromValue VAR_CANALAVE_CITY_STATE, 6
    Return

CanalaveCity_Script_097B:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 97
    End

CanalaveCity_Script_0983:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 0
    End

CanalaveCity_SetRivalBridgePositionZ707:
    SetObjectEventPos LOCALID_RIVAL_BRIDGE, 38, 0x02D3
    GoTo CanalaveCity_Script_0BD7

CanalaveCity_SetRivalBridgePositionZ708:
    SetObjectEventPos LOCALID_RIVAL_BRIDGE, 38, 0x02D4
    GoTo CanalaveCity_Script_0BD7

CanalaveCity_SetRivalBridgePositionZ709:
    SetObjectEventPos LOCALID_RIVAL_BRIDGE, 38, 0x02D5
    GoTo CanalaveCity_Script_0BD7

CanalaveCity_SetRivalBridgePositionZ710:
    SetObjectEventPos LOCALID_RIVAL_BRIDGE, 38, 0x02D6
    GoTo CanalaveCity_Script_0BD7

CanalaveCity_SetRivalBridgePositionZ711:
    SetObjectEventPos LOCALID_RIVAL_BRIDGE, 38, 0x02D7
    GoTo CanalaveCity_Script_0BD7

CanalaveCity_DawnYoullBeOKRight:
    BufferPlayerName 0
    Message CanalaveCity_Text_DawnYoullBeOKRight
    GoTo CanalaveCity_ExplosionSceneEnd

CanalaveCity_Script_09DD:
    Message CanalaveCity_Text_LucasIWonderWhatHappened
    GoTo CanalaveCity_ExplosionSceneEnd

CanalaveCity_Script_09E6:
    Message CanalaveCity_Text_DawnGoingToLakeVerity
    GoTo CanalaveCity_Script_0C46

CanalaveCity_Script_09EF:
    Message CanalaveCity_Text_LucasGoingToLakeVerity
    GoTo CanalaveCity_Script_0C46

CanalaveCity_Script_09F8:
    Message CanalaveCity_Text_TremorWasNoQuake
    GoTo CanalaveCity_Script_0A01

CanalaveCity_Script_0A01:
    WaitButton
    CloseMessage
    ReleaseAll
    End

CanalaveCity_Script_0A09:
    Message CanalaveCity_Text_WhatWasThatTremor
    GoTo CanalaveCity_Script_0A01

CanalaveCity_ImpatientBoyAtLibrary:
    CompareVarToValue VAR_CANALAVE_CITY_STATE, 5
    GoToIf 4, CanalaveCity_Script_0A28
    Message CanalaveCity_Text_ImpatientBoyAtLibrary
    GoTo CanalaveCity_Script_0A01

CanalaveCity_Script_0A28:
    Message CanalaveCity_Text_WelcomeToCanalCity
    GoTo CanalaveCity_Script_0A01

CanalaveCity_Script_0A31:
    Message CanalaveCity_Text_ExplosionAtLakeValor
    GoTo CanalaveCity_Script_0A01

CanalaveCity_Script_0A3A:
    Message CanalaveCity_Text_CouldntForetellTremor
    GoTo CanalaveCity_Script_0A01

CanalaveCity_PsyduckCryGuaagwa:
    PlayCry SPECIES_PSYDUCK, 0
    Message CanalaveCity_Text_PsyduckCryGuaagwa
    GoTo CanalaveCity_Script_0A01

CanalaveCity_Script_0A52:
    Message CanalaveCity_Text_WhatCouldExplode
    GoTo CanalaveCity_Script_0A01

CanalaveCity_SignboardHarborInnFaded:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage CanalaveCity_Text_SignHarborInnFaded, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

CanalaveCity_Script_0A70:
    CheckItem ITEM_LUNAR_WING, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CanalaveCity_Script_0B70
    Message CanalaveCity_Text_GoingToFullmoonIsland
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CanalaveCity_Script_0B7B
    GoToIfEq VAR_RESULT, 1, CanalaveCity_Script_0B86
    End

CanalaveCity_Script_0AA8:
    AddMenuEntryImm 214, 1
    Return

CanalaveCity_Script_0AAE:
    AddMenuEntryImm 215, 2
    Return

CanalaveCity_TakeShipToIronIsland:
    Call CanalaveCity_SailorEldritchEnterShip
    CallIfEq VAR_0x8004, 1, CanalaveCity_Script_0C6D
    CallIfEq VAR_0x8004, 3, CanalaveCity_Script_0C87
    CallIfEq VAR_0x8004, 0, CanalaveCity_Script_0CA1
    PlayBoatCutscene 3, 3, 0x0120, 100, 0x01F6
    ReleaseAll
    End

CanalaveCity_TakeShipToFullmoonIsland:
    Call CanalaveCity_SailorEldritchEnterShip
    CallIfEq VAR_0x8004, 1, CanalaveCity_Script_0C6D
    CallIfEq VAR_0x8004, 3, CanalaveCity_Script_0C87
    CallIfEq VAR_0x8004, 0, CanalaveCity_Script_0CA1
    PlayBoatCutscene 3, 2, 0x0104, 39, 0x0115
    ReleaseAll
    End

CanalaveCity_TakeShipToNewmoonIsland:
    Call CanalaveCity_SailorEldritchEnterShip
    CallIfEq VAR_0x8004, 1, CanalaveCity_Script_0C6D
    CallIfEq VAR_0x8004, 3, CanalaveCity_Script_0C87
    CallIfEq VAR_0x8004, 0, CanalaveCity_Script_0CA1
    PlayBoatCutscene 3, 3, 0x0140, 152, 0x0115
    ReleaseAll
    End

CanalaveCity_Script_0B65:
    Message CanalaveCity_Text_TellWheneverSetSail
    WaitButton
    CloseMessage
    ReleaseAll
    End

CanalaveCity_Script_0B70:
    Message CanalaveCity_Text_TakeLunarWingToSon
    WaitButton
    CloseMessage
    ReleaseAll
    End

CanalaveCity_Script_0B7B:
    Message CanalaveCity_Text_CountingOnYou
    CloseMessage
    GoTo CanalaveCity_TakeShipToFullmoonIsland

CanalaveCity_Script_0B86:
    Message CanalaveCity_Text_IllBeWaiting
    WaitButton
    CloseMessage
    ReleaseAll
    End

CanalaveCity_Script_0B91:
    BufferRivalName 0
    Message CanalaveCity_Text_RivalTooSlowMoveIt
    CloseMessage
    ApplyMovement LOCALID_RIVAL_LIBRARY, CanalaveCity_Movement_0D9C
    WaitMovement
    LoadDoorAnimation 1, 22, 5, 14, 77
    PlayDoorOpenAnimation 77
    WaitForAnimation 77
    ApplyMovement LOCALID_RIVAL_LIBRARY, CanalaveCity_Movement_EnterDoor
    WaitMovement
    PlayDoorCloseAnimation 77
    WaitForAnimation 77
    UnloadAnimation 77
    RemoveObject LOCALID_RIVAL_LIBRARY
    ReleaseAll
    End

CanalaveCity_Script_0BCF:
    SetVarFromValue VAR_MAP_LOCAL_0x00, 0
    Return

CanalaveCity_Script_0BD7:
    SetObjectEventMovementType LOCALID_RIVAL_BRIDGE, MOVEMENT_TYPE_LOOK_EAST
    ClearFlag FLAG_HIDE_CANALAVE_CITY_RIVAL_BRIDGE
    AddObject 11
    ApplyMovement LOCALID_RIVAL_BRIDGE, CanalaveCity_Movement_RivalNoticePlayer
    WaitMovement
    CallCommonScript CommonScript_SetRivalBGM
    ApplyMovement LOCALID_RIVAL_BRIDGE, CanalaveCity_Movement_RivalWalkToPlayer
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message CanalaveCity_Text_CheckIfYoureReady
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, 0x0183, CanalaveCity_StartRivalBattleTurtwig
    GoToIfEq VAR_RESULT, 0x0186, CanalaveCity_StartRivalBattleChimchar
    GoTo CanalaveCity_StartRivalBattlePiplup

CanalaveCity_ExplosionSceneEnd:
    WaitButton
    CloseMessage
    SetVarFromValue VAR_CANALAVE_CITY_STATE, 5
    ClearFlag FLAG_HIDE_LAKE_VERITY_LOW_WATER_COUNTERPART
    ClearFlag FLAG_HIDE_LAKE_VERITY_LOW_WATER_PROF_ROWAN
    ClearFlag FLAG_HIDE_LAKE_ACUITY_LOW_WATER_RIVAL
    ReleaseAll
    End

CanalaveCity_Script_0C46:
    WaitButton
    CloseMessage
    ReleaseAll
    End

CanalaveCity_SailorEldritchEnterShip:
    Message CanalaveCity_Text_AnchorsAweigh
    CloseMessage
    ApplyMovement LOCALID_SAILOR_ELDRITCH, CanalaveCity_Movement_SailorEldritchFaceEast
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_SAILOR_ELDRITCH, CanalaveCity_Movement_SetInvisible
    WaitMovement
    Return

CanalaveCity_Script_0C6D:
    ApplyMovement LOCALID_PLAYER, CanalaveCity_Movement_PlayerWalkToShipSouth
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, CanalaveCity_Movement_SetInvisible
    WaitMovement
    Return

CanalaveCity_Script_0C87:
    ApplyMovement LOCALID_PLAYER, CanalaveCity_Movement_PlayerWalkToShipEast
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, CanalaveCity_Movement_SetInvisible
    WaitMovement
    Return

CanalaveCity_Script_0CA1:
    ApplyMovement LOCALID_PLAYER, CanalaveCity_Movement_PlayerWalkToShipNorth
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, CanalaveCity_Movement_SetInvisible
    WaitMovement
    Return

CanalaveCity_StartRivalBattleTurtwig:
    StartTrainerBattle 0x01DD, 0
    GoTo CanalaveCity_PostRivalBattle

CanalaveCity_StartRivalBattleChimchar:
    StartTrainerBattle 0x01DE, 0
    GoTo CanalaveCity_PostRivalBattle

CanalaveCity_StartRivalBattlePiplup:
    StartTrainerBattle 0x01DC, 0
    GoTo CanalaveCity_PostRivalBattle

CanalaveCity_PostRivalBattle:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CanalaveCity_Script_0D10
    BufferRivalName 0
    Message CanalaveCity_Text_TrainAtIronIsland
    CloseMessage
    ApplyMovement LOCALID_RIVAL_BRIDGE, CanalaveCity_Movement_RivalBridgeLeave
    WaitMovement
    RemoveObject LOCALID_RIVAL_BRIDGE
    SetVarFromValue VAR_CANALAVE_CITY_STATE, 1
    ReleaseAll
    End

CanalaveCity_Script_0D10:
    SetFlag FLAG_HIDE_CANALAVE_CITY_RIVAL_BRIDGE
    BlackOutFromBattle
    ReleaseAll
    End

CanalaveCity_Script_0D1A:
    Return

    .balign 4, 0


CanalaveCity_Movement_RivalWalkToLibrary:
    WalkFastSouth
    WalkFastWest 5
    WalkFastNorth 10
    EndMovement

CanalaveCity_Movement_PlayerWatchRivalWalkToLibrary:
    Delay8
    WalkOnSpotNormalWest
    EndMovement

CanalaveCity_Movement_ProfRowanWalkOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

CanalaveCity_Movement_SailorToWalkProfRowan:
    WalkFastWest 5
    WalkFastNorth 2
    EndMovement

CanalaveCity_Movement_SailorLeave:
    WalkFastSouth 6
    EndMovement

CanalaveCity_Movement_0D54:
    WalkOnSpotNormalNorth
    EndMovement

CanalaveCity_Movement_RivalLeaveAfterExplosion:
    WalkFastSouth 3
    WalkFastEast 9
    EndMovement

CanalaveCity_Movement_ProfRowanWalkOnSpotNorth:
    Delay8 2
    WalkOnSpotNormalNorth
    EndMovement

CanalaveCity_Movement_CounterpartWalkOnSpotWest:
    WalkOnSpotNormalWest
    EndMovement

CanalaveCity_Movement_SailorEldritchNoticeWalkToPlayer:
    EmoteExclamationMark
    WalkNormalEast 3
    WalkNormalNorth
    EndMovement

CanalaveCity_Movement_SailorEldritchLeave:
    WalkNormalSouth
    WalkNormalWest 3
    WalkNormalSouth 8
    EndMovement

CanalaveCity_Movement_0D9C:
    WalkOnSpotNormalNorth
    EndMovement

CanalaveCity_Movement_EnterDoor:
    WalkNormalNorth
    SetInvisible
    EndMovement

CanalaveCity_Movement_RivalNoticePlayer:
    WalkFastEast 4
    Delay8
    EmoteExclamationMark
    Delay8
    EndMovement

CanalaveCity_Movement_RivalWalkToPlayer:
    WalkFastEast 4
    EndMovement

CanalaveCity_Movement_SailorEldritchFaceEast:
    FaceEast
    Delay15
    EndMovement

CanalaveCity_Movement_SetInvisible:
    SetInvisible
    EndMovement

CanalaveCity_Movement_PlayerWalkToShipSouth:
    WalkNormalSouth
    FaceEast
    Delay15
    EndMovement

CanalaveCity_Movement_PlayerWalkToShipEast:
    WalkNormalEast
    Delay15
    EndMovement

CanalaveCity_Movement_PlayerWalkToShipNorth:
    WalkNormalNorth
    FaceEast
    Delay15
    EndMovement

CanalaveCity_Movement_RivalBridgeLeave:
    WalkFastWest 9
    EndMovement
