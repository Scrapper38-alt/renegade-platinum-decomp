#include "macros/scrcmd.inc"
#include "res/text/bank/veilstone_city.h"
#include "res/field/maps/locals/veilstone_city.h"

    ScriptEntry VeilstoneCity_OnTransition
    ScriptEntry VeilstoneCity_Guitarist1
    ScriptEntry VeilstoneCity_Guitarist2
    ScriptEntry VeilstoneCity_PokefanM
    ScriptEntry VeilstoneCity_BattleGirl1
    ScriptEntry VeilstoneCity_Roughneck1
    ScriptEntry VeilstoneCity_Roughneck2
    ScriptEntry VeilstoneCity_Lady
    ScriptEntry VeilstoneCity_BattleGirl2
    ScriptEntry VeilstoneCity_CoordEvent_GruntBlockWarehouse
    ScriptEntry VeilstoneCity_GruntMWarehouseNorth
    ScriptEntry VeilstoneCity_GruntMWarehouseSouth
    ScriptEntry VeilstoneCity_GruntMStorageKey
    ScriptEntry VeilstoneCity_GruntMSoutheast
    ScriptEntry VeilstoneCity_CoordEvent_CrasherWake
    ScriptEntry VeilstoneCity_Counterpart
    ScriptEntry VeilstoneCity_MapSignpost
    ScriptEntry VeilstoneCity_GymSignpost
    ScriptEntry VeilstoneCity_SignboardGalacticWarehouse
    ScriptEntry VeilstoneCity_SignboardGalacticBuilding
    ScriptEntry VeilstoneCity_SignboardDepartmentStore
    ScriptEntry VeilstoneCity_SignboardGameCorner
    ScriptEntry VeilstoneCity_SignboardPrizeExchange
    ScriptEntry VeilstoneCity_SignboardLakeValor
    ScriptEntry VeilstoneCity_DeoxysMeteoriteSpeed
    ScriptEntry VeilstoneCity_DeoxysMeteoriteDefense
    ScriptEntry VeilstoneCity_DeoxysMeteoriteAttack
    ScriptEntry VeilstoneCity_DeoxysMeteoriteNormal
    ScriptEntry VeilstoneCity_OnFrame_CounterpartNeedsHelp
    ScriptEntry VeilstoneCity_Looker
    ScriptEntry VeilstoneCity_Guitarist3
    ScriptEntry VeilstoneCity_BattleGirl3
    ScriptEntry VeilstoneCity_DeoxysEncounter
    ScriptEntryEnd


VeilstoneCity_OnTransition:
    CallIfSet FLAG_VEILSTONE_CITY_GRUNT_DROPPED_STORAGE_KEY, VeilstoneCity_SetLookerPositionAtGalacticBuilding
    CompareVarToValue VAR_VEILSTONE_CITY_COUNTERPART_NEEDS_HELP_STATE, 2
    CallIf 4, VeilstoneCity_SetCounterpartPositionAtWarehouse
    GetPlayerGender VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, VeilstoneCity_Script_07BD
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, VeilstoneCity_Script_07C5
    End

VeilstoneCity_CoordEvent_CrasherWake:
    LockAll
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartNoticePlayerBeforeGym
    WaitMovement
    CallCommonScript CommonScript_SetCounterpartBGM
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 0x02A9, VeilstoneCity_Script_07CD
    CallIfEq VAR_0x8004, 0x02AA, VeilstoneCity_Script_07D9
    CallIfEq VAR_0x8004, 0x02AB, VeilstoneCity_Script_07E5
    CallIfEq VAR_0x8004, 0x02AC, VeilstoneCity_Script_07F1
    GetPlayerGender VAR_0x8004
    CallIfEq VAR_0x8004, 0, VeilstoneCity_Script_07FD
    CallIfEq VAR_0x8004, 1, VeilstoneCity_Script_0805
    CloseMessage
    CallCommonScript CommonScript_FadeToDefaultMusic
    LoadDoorAnimation 21, 19, 12, 3, 77
    PlayDoorOpenAnimation 77
    WaitForAnimation 77
    ClearFlag FLAG_HIDE_VEILSTONE_CRASHER_WAKE
    AddObject LOCALID_CRASHER_WAKE
    ApplyMovement LOCALID_CRASHER_WAKE, VeilstoneCity_Movement_0FB0
    WaitMovement
    PlayDoorCloseAnimation 77
    WaitForAnimation 77
    UnloadAnimation 77
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartFaceCrasherWake
    WaitMovement
    Message VeilstoneCity_Text_CrashCrashCrasherWake
    CloseMessage
    ApplyMovement LOCALID_CRASHER_WAKE, VeilstoneCity_Movement_0FC0
    WaitMovement
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 0x02A9, VeilstoneCity_Script_080D
    CallIfEq VAR_0x8004, 0x02AA, VeilstoneCity_Script_0829
    CallIfEq VAR_0x8004, 0x02AB, VeilstoneCity_Script_0845
    CallIfEq VAR_0x8004, 0x02AC, VeilstoneCity_Script_0861
    Message VeilstoneCity_Text_YoureChallengingTheGymLeader
    Message VeilstoneCity_Text_ImCrasherWakeOfPastoriaGym
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 0x02A9, VeilstoneCity_Script_087D
    CallIfEq VAR_0x8004, 0x02AA, VeilstoneCity_Script_0899
    CallIfEq VAR_0x8004, 0x02AB, VeilstoneCity_Script_08B5
    CallIfEq VAR_0x8004, 0x02AC, VeilstoneCity_Script_08D1
    RemoveObject LOCALID_CRASHER_WAKE
    WaitTime 20, VAR_0x800C
    GetPlayerGender VAR_0x8004
    CallIfEq VAR_0x8004, 0, VeilstoneCity_DawnGoodLuck
    CallIfEq VAR_0x8004, 1, VeilstoneCity_LucasGoodLuck
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 0x02A9, VeilstoneCity_Script_0927
    CallIfEq VAR_0x8004, 0x02AA, VeilstoneCity_Script_093B
    CallIfEq VAR_0x8004, 0x02AB, VeilstoneCity_Script_094F
    CallIfEq VAR_0x8004, 0x02AC, VeilstoneCity_Script_0963
    RemoveObject LOCALID_COUNTERPART
    SetVarFromValue VAR_VEILSTONE_CITY_CRASHER_WAKE_STATE, 1
    ReleaseAll
    End

VeilstoneCity_Counterpart:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GetPlayerGender VAR_0x8004
    GoToIfEq VAR_0x8004, 0, VeilstoneCity_Dawn
    GoToIfEq VAR_0x8004, 1, VeilstoneCity_Lucas
    End

VeilstoneCity_Guitarist1:
    NPCMessage VeilstoneCity_Text_GalacticHasHMInWarehouse
    End

VeilstoneCity_Guitarist2:
    NPCMessage VeilstoneCity_Text_AClownIsGivingAwayCoinCases
    End

VeilstoneCity_PokefanM:
    NPCMessage VeilstoneCity_Text_GameCornerIsDangerous
    End

VeilstoneCity_BattleGirl1:
    NPCMessage VeilstoneCity_Text_IGotATMFromGameCorner
    End

VeilstoneCity_Roughneck1:
    NPCMessage VeilstoneCity_Text_MayleneIsVeilstonesGymLeader
    End

VeilstoneCity_Roughneck2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_VEILSTONE_CITY_TM63, VeilstoneCity_Script_09B1
    Message VeilstoneCity_Text_VeilstoneIsTheCityOfStone
    SetVarFromValue VAR_0x8004, 0x0186
    SetVarFromValue VAR_0x8005, 99
    CanFitItem 0x8004, 0x8005, VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_09BC
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_VEILSTONE_CITY_TM63
    GoTo VeilstoneCity_Script_09B1

    NPCMessage VeilstoneCity_Text_ICameToShopAtDepartmentStore
    End

VeilstoneCity_Lady:
    NPCMessage VeilstoneCity_Text_ICameToShopAtDepartmentStore
    End

VeilstoneCity_BattleGirl2:
    NPCMessage VeilstoneCity_Text_IBoughtANewParasol
    End

VeilstoneCity_CoordEvent_GruntBlockWarehouse:
    LockAll
    ApplyMovement LOCALID_GRUNT_M_WAREHOUSE_NORTH, VeilstoneCity_Movement_GruntFaceSouth
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_0FD4
    WaitMovement
    Message VeilstoneCity_Text_ThisIsGalacticsWarehouse
    CloseMessage
    ApplyMovement LOCALID_GRUNT_M_WAREHOUSE_NORTH, VeilstoneCity_Movement_GruntPushPlayerBack
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerGetPushed
    WaitMovement
    ReleaseAll
    End

VeilstoneCity_GruntMWarehouseNorth:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckBadgeAcquired BADGE_ID_COBBLE, VAR_0x800C
    GoToIfEq VAR_0x800C, 1, VeilstoneCity_Script_09C6
    Message VeilstoneCity_Text_ThisIsGalacticsWarehouse2
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_GruntMWarehouseSouth:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckBadgeAcquired BADGE_ID_COBBLE, VAR_0x800C
    GoToIfEq VAR_0x800C, 1, VeilstoneCity_Script_09D1
    Message VeilstoneCity_Text_ThisIsTheAwesomeWarehouse
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_GruntMStorageKey:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message VeilstoneCity_Text_LookAtThoseAntennae
    CloseMessage
    FacePlayer
    ApplyMovement LOCALID_GRUNT_M_STORAGE_KEY, VeilstoneCity_Movement_0FFC
    WaitMovement
    Message VeilstoneCity_Text_IKnowNothingAboutStorageKey
    CloseMessage
    SetFlag FLAG_VEILSTONE_CITY_GRUNT_DROPPED_STORAGE_KEY
    SetObjectEventPos LOCALID_LOOKER, 0x02D3, 0x0259
    SetObjectEventMovementType LOCALID_LOOKER, MOVEMENT_TYPE_LOOK_NORTH
    SetObjectEventDir LOCALID_LOOKER, DIR_NORTH
    ClearFlag FLAG_HIDE_VEILSTONE_CITY_LOOKER
    AddObject LOCALID_LOOKER
    GetPlayerDir VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_09DC
    GoToIfEq VAR_0x800C, 1, VeilstoneCity_GruntMStorageKeyLeaveSouth
    GoToIfEq VAR_0x800C, 2, VeilstoneCity_Script_0A20
    GoToIfEq VAR_0x800C, 3, VeilstoneCity_Script_0A46
    End

VeilstoneCity_Looker:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerNoticePlayer
    WaitMovement
    BufferPlayerName 0
    Message VeilstoneCity_Text_Player
    CallCommonScript CommonScript_SetLookerBGM
    GoToIfSet FLAG_AGREED_WITH_LOOKER_TO_ENTER_HIDEOUT, VeilstoneCity_WeWillMeetInside
    GoTo VeilstoneCity_AskWillYouEnterTheHideout

    NPCMessage VeilstoneCity_Text_WeHaveHMFlyInWarehouse
    End

VeilstoneCity_GruntMSoutheast:
    NPCMessage VeilstoneCity_Text_WeHaveHMFlyInWarehouse
    End

VeilstoneCity_MapSignpost:
    DrawSignpostInstantMessage VeilstoneCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, VAR_0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

VeilstoneCity_GymSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage VeilstoneCity_Text_SignPokemonGym, VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

VeilstoneCity_SignboardGalacticWarehouse:
    DrawSignpostInstantMessage VeilstoneCity_Text_SignGalacticWarehouse, SIGNPOST_TYPE_LANDMARK, 0, VAR_0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

VeilstoneCity_SignboardGalacticBuilding:
    DrawSignpostInstantMessage VeilstoneCity_Text_SignGalacticVeilstoneBuilding, SIGNPOST_TYPE_LANDMARK, 0, VAR_0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

VeilstoneCity_SignboardDepartmentStore:
    DrawSignpostInstantMessage VeilstoneCity_Text_SignVeilstoneDepartmentStore, SIGNPOST_TYPE_LANDMARK, 0, VAR_0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

VeilstoneCity_SignboardGameCorner:
    DrawSignpostInstantMessage VeilstoneCity_Text_SignVeilstoneGameCorner, SIGNPOST_TYPE_LANDMARK, 0, VAR_0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

VeilstoneCity_SignboardPrizeExchange:
    DrawSignpostInstantMessage VeilstoneCity_Text_SignPrizeExchange, SIGNPOST_TYPE_LANDMARK, 0, VAR_0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

VeilstoneCity_SignboardLakeValor:
    DrawSignpostInstantMessage VeilstoneCity_Text_SignLakeValor, SIGNPOST_TYPE_LANDMARK, 0, VAR_0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

VeilstoneCity_DeoxysMeteoriteSpeed:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckPartyHasSpecies2 SPECIES_DEOXYS, VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_0A9D
    ChangeDeoxysForm 3
    PlayCry SPECIES_DEOXYS, 0
    Message VeilstoneCity_Text_MeteoriteSpeed
    WaitButton
    WaitCry
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_DeoxysMeteoriteDefense:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckPartyHasSpecies2 SPECIES_DEOXYS, VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_0A9D
    ChangeDeoxysForm 2
    PlayCry SPECIES_DEOXYS, 0
    Message VeilstoneCity_Text_MeteoriteDefense
    WaitButton
    WaitCry
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_DeoxysMeteoriteAttack:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckPartyHasSpecies2 SPECIES_DEOXYS, VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_0A9D
    ChangeDeoxysForm 1
    PlayCry SPECIES_DEOXYS, 0
    Message VeilstoneCity_Text_MeteoriteAttack
    WaitButton
    WaitCry
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_DeoxysMeteoriteNormal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckPartyHasSpecies2 SPECIES_DEOXYS, VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_0A9D
    ChangeDeoxysForm 0
    PlayCry SPECIES_DEOXYS, 0
    Message VeilstoneCity_Text_MeteoriteNormal
    WaitButton
    WaitCry
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_OnFrame_CounterpartNeedsHelp:
    LockAll
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartNoticePlayerAfterGym
    WaitMovement
    GetPlayerGender VAR_0x8004
    CallIfEq VAR_0x8004, 0, VeilstoneCity_Script_0ABE
    CallIfEq VAR_0x8004, 1, VeilstoneCity_Script_0AC6
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartLeaveNeedsHelp
    WaitMovement
    RemoveObject LOCALID_COUNTERPART
    Call VeilstoneCity_SetCounterpartPositionAtWarehouse
    ClearFlag FLAG_HIDE_VEILSTONE_COUNTERPART
    AddObject LOCALID_COUNTERPART
    SetVarFromValue VAR_VEILSTONE_CITY_COUNTERPART_NEEDS_HELP_STATE, 2
    ReleaseAll
    End

VeilstoneCity_Guitarist3:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message VeilstoneCity_Text_FrenchDoYouLikePokemon
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, 1, VeilstoneCity_Script_0ACE
    Message VeilstoneCity_Text_FrenchMeToo
    GoTo VeilstoneCity_Script_0AD7

    NPCMessage VeilstoneCity_Text_AManSpokeInForeignLanguage
    End

VeilstoneCity_BattleGirl3:
    NPCMessage VeilstoneCity_Text_AManSpokeInForeignLanguage
    End

VeilstoneCity_DeoxysEncounter:
    GetPlayerDir VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_0ADF
    GoToIfEq VAR_0x800C, 2, VeilstoneCity_Script_0ADF
    GoToIfEq VAR_0x800C, 3, VeilstoneCity_Script_0ADF
    LockAll
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_OVEN
    RemoveObject LOCALID_UNUSED_OBJECT_31
    SetObjectEventPos LOCALID_UNUSED_OVEN, 0x02DB, 0x0274
    SetObjectEventPos LOCALID_UNUSED_OBJECT_31, 0x02DB, 0x0275
    AddObject LOCALID_UNUSED_OVEN
    AddObject LOCALID_UNUSED_OBJECT_31
    PlayCry SPECIES_DEOXYS, 0
    WaitCry
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    WaitTime 10, VAR_0x800C
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_1030
    WaitMovement
    ApplyMovement LOCALID_UNUSED_OBJECT_31, VeilstoneCity_DeoxysObjectMovement
    WaitMovement
    PlayCry SPECIES_DEOXYS, 0
    Message VeilstoneCity_Text_Imported_073
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_DEOXYS, 70
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_0AE1
    CheckDidNotCapture VAR_0x800C
    GoToIfEq VAR_0x800C, 1, VeilstoneCity_DeoxysEncounterNotCaught
    RemoveObject LOCALID_UNUSED_OVEN
    RemoveObject LOCALID_UNUSED_OBJECT_31
    SetFlag FLAG_UNK_0x0A3D
    SetVarFromValue VAR_RENEGADE_VEILSTONE_DEOXYS_STATE, 6
    ReleaseAll
    End

VeilstoneCity_SetLookerPositionAtGalacticBuilding:
    SetObjectEventPos LOCALID_LOOKER, 0x02CD, 0x0251
    SetObjectEventMovementType LOCALID_LOOKER, MOVEMENT_TYPE_LOOK_NORTH
    SetObjectEventDir LOCALID_LOOKER, DIR_NORTH
    Return

VeilstoneCity_SetCounterpartPositionAtWarehouse:
    SetObjectEventPos LOCALID_COUNTERPART, 0x02B8, 0x0254
    SetObjectEventMovementType LOCALID_COUNTERPART, MOVEMENT_TYPE_LOOK_EAST
    SetObjectEventDir LOCALID_COUNTERPART, DIR_EAST
    Return

VeilstoneCity_Script_07BD:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 97
    End

VeilstoneCity_Script_07C5:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 0
    End

VeilstoneCity_Script_07CD:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartWalkToPlayerX681
    WaitMovement
    Return

VeilstoneCity_Script_07D9:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_1050
    WaitMovement
    Return

VeilstoneCity_Script_07E5:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartWalkToPlayerX683
    WaitMovement
    Return

VeilstoneCity_Script_07F1:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartWalkToPlayerX684
    WaitMovement
    Return

VeilstoneCity_Script_07FD:
    BufferPlayerName 0
    Message VeilstoneCity_Text_DawnWillYouTakeTheGymChallenge
    Return

VeilstoneCity_Script_0805:
    BufferPlayerName 0
    Message VeilstoneCity_Text_LucasWillYouTakeOnTheGymLeader
    Return

VeilstoneCity_Script_080D:
    ApplyMovement LOCALID_CRASHER_WAKE, VeilstoneCity_Movement_CrasherWakeWalkToPlayerX681
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartWatchCrasherWakeWalkToPlayerX681
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCrasherWakeWalkToPlayerX681
    WaitMovement
    Return

VeilstoneCity_Script_0829:
    ApplyMovement LOCALID_CRASHER_WAKE, VeilstoneCity_Movement_CrasherWakeWalkToPlayerX682
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartWatchCrasherWakeWalkToPlayerX682
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCrasherWakeWalkToPlayerX682
    WaitMovement
    Return

VeilstoneCity_Script_0845:
    ApplyMovement LOCALID_CRASHER_WAKE, VeilstoneCity_Movement_CrasherWakeWalkToPlayerX683
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartWatchCrasherWakeWalkToPlayerX683
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCrasherWakeWalkToPlayerX683
    WaitMovement
    Return

VeilstoneCity_Script_0861:
    ApplyMovement LOCALID_CRASHER_WAKE, VeilstoneCity_Movement_CrasherWakeWalkToPlayerX684
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartWatchCrasherWakeWalkToPlayerX684
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCrasherWakeWalkToPlayerX684
    WaitMovement
    Return

VeilstoneCity_Script_087D:
    ApplyMovement LOCALID_CRASHER_WAKE, VeilstoneCity_Movement_1118
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_1120
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCrasherWakeLeave
    WaitMovement
    Return

VeilstoneCity_Script_0899:
    ApplyMovement LOCALID_CRASHER_WAKE, VeilstoneCity_Movement_113C
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_1120
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCrasherWakeLeave
    WaitMovement
    Return

VeilstoneCity_Script_08B5:
    ApplyMovement LOCALID_CRASHER_WAKE, VeilstoneCity_Movement_1144
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_1120
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCrasherWakeLeave
    WaitMovement
    Return

VeilstoneCity_Script_08D1:
    ApplyMovement LOCALID_CRASHER_WAKE, VeilstoneCity_Movement_114C
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_1120
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCrasherWakeLeave
    WaitMovement
    Return

VeilstoneCity_DawnGoodLuck:
    BufferPlayerName 0
    Message VeilstoneCity_Text_DawnDotDotDot
    CloseMessage
    WaitTime 15, VAR_0x800C
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_1154
    WaitMovement
    Message VeilstoneCity_Text_DawnGoodLuck
    Return

VeilstoneCity_LucasGoodLuck:
    BufferPlayerName 0
    Message VeilstoneCity_Text_LucasDotDotDot
    CloseMessage
    WaitTime 15, VAR_0x800C
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_1154
    WaitMovement
    Message VeilstoneCity_Text_LucasGoodLuck
    Return

VeilstoneCity_Script_0927:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartLeaveWest
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCounterpartLeaveWest
    WaitMovement
    Return

VeilstoneCity_Script_093B:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartLeaveWest
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCounterpartLeaveWest
    WaitMovement
    Return

VeilstoneCity_Script_094F:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartLeaveEast
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCounterpartLeaveEast
    WaitMovement
    Return

VeilstoneCity_Script_0963:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartLeaveEast
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchCounterpartLeaveEast
    WaitMovement
    Return

VeilstoneCity_Dawn:
    BufferPlayerName 0
    Message VeilstoneCity_Text_DawnAskForHelp
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_0B18
    GoTo VeilstoneCity_Script_0B21

VeilstoneCity_Lucas:
    BufferPlayerName 0
    Message VeilstoneCity_Text_LucasAskForHelp
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_0B2C
    GoTo VeilstoneCity_Script_0B35

VeilstoneCity_Script_09B1:
    Message VeilstoneCity_Text_EmbargoMakesItemsUnusable
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_Script_09BC:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_Script_09C6:
    Message VeilstoneCity_Text_YouveBroughtYourBuddy
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_Script_09D1:
    Message VeilstoneCity_Text_WellTakeYouOn
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_Script_09DC:
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchGruntMStorageKeyLeaveNorth
    ApplyMovement LOCALID_GRUNT_M_STORAGE_KEY, VeilstoneCity_Movement_GruntMStorageKeyLeaveNorthSouthEast
    WaitMovement
    CallCommonScript CommonScript_SetLookerBGM
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerEnterNorth
    WaitMovement
    GoTo VeilstoneCity_Script_0B40

VeilstoneCity_GruntMStorageKeyLeaveSouth:
    ApplyMovement LOCALID_GRUNT_M_STORAGE_KEY, VeilstoneCity_Movement_GruntMStorageKeyLeaveNorthSouthEast
    WaitMovement
    CallCommonScript CommonScript_SetLookerBGM
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerEnterSouth
    WaitMovement
    GoTo VeilstoneCity_Script_0B40

VeilstoneCity_Script_0A20:
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_11D8
    ApplyMovement LOCALID_GRUNT_M_STORAGE_KEY, VeilstoneCity_Movement_GruntMStorageKeyLeaveWest
    WaitMovement
    CallCommonScript CommonScript_SetLookerBGM
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerEnterWest
    WaitMovement
    GoTo VeilstoneCity_Script_0B40

VeilstoneCity_Script_0A46:
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWatchGruntMStorageKeyLeaveEast
    ApplyMovement LOCALID_GRUNT_M_STORAGE_KEY, VeilstoneCity_Movement_GruntMStorageKeyLeaveNorthSouthEast
    WaitMovement
    CallCommonScript CommonScript_SetLookerBGM
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerEnterEast
    WaitMovement
    GoTo VeilstoneCity_Script_0B40

VeilstoneCity_WeWillMeetInside:
    SetVarFromValue VAR_VEILSTONE_CITY_GALACTIC_WAREHOUSE_STATE, 3
    SetFlag FLAG_AGREED_WITH_LOOKER_TO_ENTER_HIDEOUT
    Message VeilstoneCity_Text_WeWillMeetInside
    CloseMessage
    CallCommonScript CommonScript_FadeToDefaultMusic_4
    ReleaseAll
    End

VeilstoneCity_AskWillYouEnterTheHideout:
    Message VeilstoneCity_Text_WillYouEnterTheHideout
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_WeWillMeetInside
    GoTo VeilstoneCity_SneakingInIsDaunting

VeilstoneCity_Script_0A9D:
    Message VeilstoneCity_Text_MeteoriteFromTheStars
    WaitButton
    CloseMessage
    GoToIfSet FLAG_UNK_0x0A3D, VeilstoneCity_Script_0B59
    GoToIfSet FLAG_GAME_COMPLETED, VeilstoneCity_Script_0B5D
    ReleaseAll
    End

VeilstoneCity_Script_0ABE:
    BufferPlayerName 0
    Message VeilstoneCity_Text_DawnPleaseCanYouHelpMe
    Return

VeilstoneCity_Script_0AC6:
    BufferPlayerName 0
    Message VeilstoneCity_Text_LucasListenINeedYourHelp
    Return

VeilstoneCity_Script_0ACE:
    Message VeilstoneCity_Text_FrenchHardToBelieve
    GoTo VeilstoneCity_Script_0AD7

VeilstoneCity_Script_0AD7:
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_Script_0ADF:
    End

VeilstoneCity_Script_0AE1:
    BlackOutFromBattle
    ReleaseAll
    End

VeilstoneCity_DeoxysEncounterNotCaught:
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_OVEN
    RemoveObject LOCALID_UNUSED_OBJECT_31
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    WaitTime 10, VAR_0x800C
    Message VeilstoneCity_Text_Imported_074
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_Script_0B18:
    Message VeilstoneCity_Text_DawnTeamUp
    GoTo VeilstoneCity_Script_0B94

VeilstoneCity_Script_0B21:
    Message VeilstoneCity_Text_DawnIllBeWaiting
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_Script_0B2C:
    Message VeilstoneCity_Text_LucasTeamUp
    GoTo VeilstoneCity_Script_0B94

VeilstoneCity_Script_0B35:
    Message VeilstoneCity_Text_LucasIllBeWaiting
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCity_Script_0B40:
    RemoveObject LOCALID_GRUNT_M_STORAGE_KEY
    GoTo VeilstoneCity_AskWillYouEnterTheHideout

VeilstoneCity_SneakingInIsDaunting:
    Message VeilstoneCity_Text_SneakingInIsDaunting
    WaitButton
    CloseMessage
    CallCommonScript CommonScript_FadeToDefaultMusic_4
    ReleaseAll
    End

VeilstoneCity_Script_0B59:
    ReleaseAll
    End

VeilstoneCity_Script_0B5D:
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayCry SPECIES_DEOXYS, 0
    WaitCry
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    WaitTime 10, VAR_0x800C
    Message VeilstoneCity_Text_Imported_072
    WaitButton
    CloseMessage
    SetVarFromValue VAR_RENEGADE_VEILSTONE_DEOXYS_STATE, 5
    ReleaseAll
    End

VeilstoneCity_Script_0B94:
    CloseMessage
    GetPlayerDir VAR_0x800C
    CallIfEq VAR_0x800C, 3, VeilstoneCity_Script_0D78
    CallIfEq VAR_0x800C, 1, VeilstoneCity_Script_0D8C
    CallIfEq VAR_0x800C, 0, VeilstoneCity_Script_0DA0
    Call VeilstoneCity_SetPlayerCounterpartPartnerTeam
    StartTagBattle 0x8004, 0x0350, 0x0351
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_Script_0DD4
    Message VeilstoneCity_Text_AwwThatStinks
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8005, 0x0253, VeilstoneCity_Script_0DDA
    CallIfEq VAR_0x8005, 0x0255, VeilstoneCity_Script_0DE6
    Message VeilstoneCity_Text_TakeYourPokedex
    CloseMessage
    WaitTime 15, VAR_0x800C
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8005, 0x0253, VeilstoneCity_Script_0DF2
    CallIfEq VAR_0x8005, 0x0255, VeilstoneCity_Script_0DFE
    RemoveObject LOCALID_GRUNT_M_WAREHOUSE_NORTH
    Message VeilstoneCity_Text_WeWillRunLikeGrunts
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8005, 0x0253, VeilstoneCity_Script_0E0A
    CallIfEq VAR_0x8005, 0x0255, VeilstoneCity_Script_0E16
    RemoveObject LOCALID_GRUNT_M_WAREHOUSE_SOUTH
    GetPlayerGender VAR_0x8004
    CallIfEq VAR_0x8004, 0, VeilstoneCity_Script_0E22
    CallIfEq VAR_0x8004, 1, VeilstoneCity_Script_0E27
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8005, 0x0253, VeilstoneCity_Script_0E2C
    CallIfEq VAR_0x8005, 0x0255, VeilstoneCity_Script_0E40
    WaitTime 10, VAR_0x800C
    BufferPlayerName 0
    GetPlayerGender VAR_0x8004
    CallIfEq VAR_0x8004, 0, VeilstoneCity_Script_0E54
    CallIfEq VAR_0x8004, 1, VeilstoneCity_Script_0E59
    CloseMessage
    WaitTime 15, VAR_0x800C
    ClearFlag FLAG_HIDE_VEILSTONE_CITY_LOOKER
    SetObjectEventPos LOCALID_LOOKER, 0x02B4, 0x025E
    AddObject LOCALID_LOOKER
    CallCommonScript CommonScript_SetLookerBGM
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerEnterAfterBattle
    WaitMovement
    Message VeilstoneCity_Text_HaveNoFear
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartFaceLooker
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_1234
    WaitMovement
    GetPlayerGender VAR_0x8004
    CallIfEq VAR_0x8004, 0, VeilstoneCity_Script_0E5E
    CallIfEq VAR_0x8004, 1, VeilstoneCity_Script_0E63
    Message VeilstoneCity_Text_YouInsultMeToMyFace
    GetPlayerGender VAR_0x8004
    CallIfEq VAR_0x8004, 0, VeilstoneCity_Script_0E68
    CallIfEq VAR_0x8004, 1, VeilstoneCity_Script_0E6D
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartLeaveAfterBattle
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerWatchCounterpartLeave
    WaitMovement
    RemoveObject LOCALID_COUNTERPART
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x0253, VeilstoneCity_Script_0E72
    GoToIfEq VAR_0x8005, 0x0255, VeilstoneCity_Script_0E8A
    End

VeilstoneCity_Script_0D78:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_1254
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerWalkToGruntEast
    WaitMovement
    Return

VeilstoneCity_Script_0D8C:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_126C
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_1278
    WaitMovement
    Return

VeilstoneCity_Script_0DA0:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_CounterpartWalkToGruntNorth
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_128C
    WaitMovement
    Return

VeilstoneCity_SetPlayerCounterpartPartnerTeam:
    GetPlayerGender VAR_0x800C
    GoToIfEq VAR_0x800C, 0, VeilstoneCity_SetDawnPartnerTeam
    GoToIfEq VAR_0x800C, 1, VeilstoneCity_SetLucasPartnerTeam
    End

VeilstoneCity_Script_0DD4:
    BlackOutFromBattle
    ReleaseAll
    End

VeilstoneCity_Script_0DDA:
    ApplyMovement LOCALID_GRUNT_M_WAREHOUSE_SOUTH, VeilstoneCity_Movement_1294
    WaitMovement
    Return

VeilstoneCity_Script_0DE6:
    ApplyMovement LOCALID_GRUNT_M_WAREHOUSE_NORTH, VeilstoneCity_Movement_1294
    WaitMovement
    Return

VeilstoneCity_Script_0DF2:
    ApplyMovement LOCALID_GRUNT_M_WAREHOUSE_NORTH, VeilstoneCity_Movement_GruntMWarehouseNorthLeave
    WaitMovement
    Return

VeilstoneCity_Script_0DFE:
    ApplyMovement LOCALID_GRUNT_M_WAREHOUSE_NORTH, VeilstoneCity_Movement_GruntMWarehouseNorthLeave
    WaitMovement
    Return

VeilstoneCity_Script_0E0A:
    ApplyMovement LOCALID_GRUNT_M_WAREHOUSE_SOUTH, VeilstoneCity_Movement_GruntMWarehouseSouthLeave
    WaitMovement
    Return

VeilstoneCity_Script_0E16:
    ApplyMovement LOCALID_GRUNT_M_WAREHOUSE_SOUTH, VeilstoneCity_Movement_GruntMWarehouseSouthLeave
    WaitMovement
    Return

VeilstoneCity_Script_0E22:
    Message VeilstoneCity_Text_DawnWhatsGoingOn
    Return

VeilstoneCity_Script_0E27:
    Message VeilstoneCity_Text_LucasWhatsGoingOnHere
    Return

VeilstoneCity_Script_0E2C:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_12BC
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_12C4
    WaitMovement
    Return

VeilstoneCity_Script_0E40:
    ApplyMovement LOCALID_COUNTERPART, VeilstoneCity_Movement_12CC
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_12D4
    WaitMovement
    Return

VeilstoneCity_Script_0E54:
    Message VeilstoneCity_Text_DawnThankYouSincerely
    Return

VeilstoneCity_Script_0E59:
    Message VeilstoneCity_Text_LucasThanksHonestly
    Return

VeilstoneCity_Script_0E5E:
    Message VeilstoneCity_Text_DawnFunnyManFromJubilife
    Return

VeilstoneCity_Script_0E63:
    Message VeilstoneCity_Text_LucasWeirdoFromJubilife
    Return

VeilstoneCity_Script_0E68:
    Message VeilstoneCity_Text_DawnIShouldBeGoingNow
    Return

VeilstoneCity_Script_0E6D:
    Message VeilstoneCity_Text_LucasIllBeGoingNow
    Return

VeilstoneCity_Script_0E72:
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerFaceLookerSouth
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerWalkToPlayerZ595
    WaitMovement
    GoTo VeilstoneCity_WellTakeALook

VeilstoneCity_Script_0E8A:
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerFaceLookerNorth
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerWalkToPlayerZ597
    WaitMovement
    GoTo VeilstoneCity_WellTakeALook

VeilstoneCity_SetDawnPartnerTeam:
    GetPlayerStarterSpecies VAR_0x800C
    SetVarFromValue VAR_0x8004, 0x0271
    GoToIfEq VAR_0x800C, 0x0186, VeilstoneCity_Script_0F2D
    SetVarFromValue VAR_0x8004, 0x0272
    GoToIfEq VAR_0x800C, 0x0189, VeilstoneCity_Script_0F2D
    SetVarFromValue VAR_0x8004, 0x0270
    Return

VeilstoneCity_SetLucasPartnerTeam:
    GetPlayerStarterSpecies VAR_0x800C
    SetVarFromValue VAR_0x8004, 0x026E
    GoToIfEq VAR_0x800C, 0x0186, VeilstoneCity_Script_0F2D
    SetVarFromValue VAR_0x8004, 0x026F
    GoToIfEq VAR_0x800C, 0x0189, VeilstoneCity_Script_0F2D
    SetVarFromValue VAR_0x8004, 0x026D
    Return

VeilstoneCity_WellTakeALook:
    Message VeilstoneCity_Text_WellTakeALook
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x0253, VeilstoneCity_Script_0F2F
    GoToIfEq VAR_0x8005, 0x0255, VeilstoneCity_Script_0F47
    End

VeilstoneCity_Script_0F2D:
    Return

VeilstoneCity_Script_0F2F:
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerEnterWarehouse
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerEnterWarehouseZ595
    WaitMovement
    GoTo VeilstoneCity_WarpToWarehouse

VeilstoneCity_Script_0F47:
    ApplyMovement LOCALID_LOOKER, VeilstoneCity_Movement_LookerEnterWarehouse
    ApplyMovement LOCALID_PLAYER, VeilstoneCity_Movement_PlayerEnterWarehouseZ597
    WaitMovement
    GoTo VeilstoneCity_WarpToWarehouse

VeilstoneCity_WarpToWarehouse:
    SetFlag FLAG_HIDE_PASTORIA_CITY_RIVAL
    SetFlag FLAG_HIDE_VEILSTONE_CITY_LOOKER
    ClearFlag FLAG_HIDE_VEILSTONE_CITY_GALACTIC_WAREHOUSE_LOOKER
    SetVarFromValue VAR_VEILSTONE_CITY_GALACTIC_WAREHOUSE_STATE, 1
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    Warp 143, 8, 11, 0
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    End

    .balign 4, 0


VeilstoneCity_Movement_CounterpartNoticePlayerBeforeGym:
    Delay8
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    Delay8
    EndMovement

VeilstoneCity_Movement_0FB0:
    WalkNormalSouth
    EndMovement

VeilstoneCity_Movement_CounterpartFaceCrasherWake:
    WalkOnSpotFastNorth
    EndMovement

VeilstoneCity_Movement_0FC0:
    EmoteExclamationMark
    EndMovement

VeilstoneCity_Movement_GruntFaceSouth:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement

VeilstoneCity_Movement_0FD4:
    WalkOnSpotNormalNorth
    EndMovement

VeilstoneCity_Movement_GruntPushPlayerBack:
    WalkFastSouth
    WalkOnSpotNormalWest
    Delay8 2
    WalkNormalNorth
    WalkOnSpotNormalWest
    EndMovement

VeilstoneCity_Movement_PlayerGetPushed:
    WalkNormalWest
    EndMovement

VeilstoneCity_Movement_0FFC:
    EmoteExclamationMark
    EndMovement

VeilstoneCity_Movement_LookerNoticePlayer:
    Delay8
    EmoteExclamationMark
    Delay8
    EndMovement

VeilstoneCity_Movement_CounterpartNoticePlayerAfterGym:
    WalkOnSpotNormalNorth
    EmoteExclamationMark
    WalkNormalEast 2
    WalkNormalNorth
    EndMovement

VeilstoneCity_Movement_CounterpartLeaveNeedsHelp:
    WalkNormalSouth 9
    EndMovement

VeilstoneCity_Movement_1030:
    FaceNorth
    EmoteExclamationMark
    EndMovement

VeilstoneCity_DeoxysObjectMovement:
    WalkFastSouth 4
    EndMovement

VeilstoneCity_Movement_CounterpartWalkToPlayerX681:
    WalkNormalWest
    WalkNormalSouth
    EndMovement

VeilstoneCity_Movement_1050:
    WalkNormalSouth
    EndMovement

VeilstoneCity_Movement_CounterpartWalkToPlayerX683:
    WalkNormalEast
    WalkNormalSouth
    EndMovement

VeilstoneCity_Movement_CounterpartWalkToPlayerX684:
    WalkNormalEast 2
    WalkNormalSouth
    EndMovement

VeilstoneCity_Movement_CrasherWakeWalkToPlayerX681:
    WalkNormalSouth 4
    WalkNormalWest 2
    EndMovement

VeilstoneCity_Movement_CounterpartWatchCrasherWakeWalkToPlayerX681:
    Delay8 4
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_PlayerWatchCrasherWakeWalkToPlayerX681:
    Delay8 4
    Delay4
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_CrasherWakeWalkToPlayerX682:
    WalkNormalSouth 4
    WalkNormalWest
    EndMovement

VeilstoneCity_Movement_CounterpartWatchCrasherWakeWalkToPlayerX682:
    Delay8 3
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_PlayerWatchCrasherWakeWalkToPlayerX682:
    Delay8 3
    Delay4
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_CrasherWakeWalkToPlayerX683:
    WalkNormalSouth 4
    WalkOnSpotNormalWest
    EndMovement

VeilstoneCity_Movement_CounterpartWatchCrasherWakeWalkToPlayerX683:
    Delay8 2
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_PlayerWatchCrasherWakeWalkToPlayerX683:
    Delay8 2
    Delay4
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_CrasherWakeWalkToPlayerX684:
    WalkNormalSouth
    WalkNormalWest
    WalkNormalSouth 3
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_CounterpartWatchCrasherWakeWalkToPlayerX684:
    Delay8 4
    WalkOnSpotNormalWest
    EndMovement

VeilstoneCity_Movement_PlayerWatchCrasherWakeWalkToPlayerX684:
    Delay8 4
    Delay4
    WalkOnSpotNormalWest
    EndMovement

VeilstoneCity_Movement_1118:
    WalkNormalSouth 8
    EndMovement

VeilstoneCity_Movement_1120:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

VeilstoneCity_Movement_PlayerWatchCrasherWakeLeave:
    Delay8
    Delay4
    WalkOnSpotNormalSouth
    EndMovement

VeilstoneCity_Movement_113C:
    WalkNormalSouth 8
    EndMovement

VeilstoneCity_Movement_1144:
    WalkNormalSouth 8
    EndMovement

VeilstoneCity_Movement_114C:
    WalkNormalSouth 8
    EndMovement

VeilstoneCity_Movement_1154:
    WalkOnSpotNormalNorth
    EndMovement

VeilstoneCity_Movement_CounterpartLeaveWest:
    WalkNormalEast
    WalkNormalSouth 9
    EndMovement

VeilstoneCity_Movement_PlayerWatchCounterpartLeaveWest:
    Delay8 2
    WalkOnSpotNormalEast
    WalkOnSpotNormalSouth
    EndMovement

VeilstoneCity_Movement_CounterpartLeaveEast:
    WalkNormalWest
    WalkNormalSouth 9
    EndMovement

VeilstoneCity_Movement_PlayerWatchCounterpartLeaveEast:
    Delay8 2
    WalkOnSpotNormalWest
    WalkOnSpotNormalSouth
    EndMovement

VeilstoneCity_Movement_PlayerWatchGruntMStorageKeyLeaveNorth:
    Delay8
    WalkOnSpotNormalEast
    WalkOnSpotNormalSouth
    EndMovement

VeilstoneCity_Movement_GruntMStorageKeyLeaveNorthSouthEast:
    WalkFastEast
    WalkFastSouth 2
    WalkFastEast
    WalkFastSouth 9
    EndMovement

VeilstoneCity_Movement_LookerEnterNorth:
    WalkNormalNorth 6
    WalkNormalWest 2
    WalkOnSpotNormalNorth
    EndMovement

VeilstoneCity_Movement_LookerEnterSouth:
    WalkNormalNorth 6
    WalkNormalWest 2
    WalkNormalNorth 2
    EndMovement

VeilstoneCity_Movement_11D8:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

VeilstoneCity_Movement_GruntMStorageKeyLeaveWest:
    WalkFastSouth 2
    WalkFastEast 2
    WalkFastSouth 9
    EndMovement

VeilstoneCity_Movement_LookerEnterWest:
    WalkNormalNorth 6
    WalkNormalWest
    WalkNormalNorth
    EndMovement

VeilstoneCity_Movement_PlayerWatchGruntMStorageKeyLeaveEast:
    Delay8 2
    WalkOnSpotNormalSouth
    EndMovement

VeilstoneCity_Movement_LookerEnterEast:
    WalkNormalNorth 6
    WalkNormalWest 3
    WalkNormalNorth
    EndMovement

VeilstoneCity_Movement_LookerEnterAfterBattle:
    WalkFastNorth 10
    WalkFastEast 3
    EndMovement

VeilstoneCity_Movement_CounterpartFaceLooker:
    WalkOnSpotFastWest
    EndMovement

VeilstoneCity_Movement_1234:
    WalkOnSpotNormalWest
    EndMovement

VeilstoneCity_Movement_CounterpartLeaveAfterBattle:
    WalkNormalWest 3
    WalkNormalSouth 10
    EndMovement

VeilstoneCity_Movement_LookerWatchCounterpartLeave:
    Delay8 2
    WalkOnSpotNormalWest
    EndMovement

VeilstoneCity_Movement_1254:
    WalkNormalSouth
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_PlayerWalkToGruntEast:
    WalkNormalNorth
    WalkNormalEast
    EndMovement

VeilstoneCity_Movement_126C:
    WalkNormalSouth
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_1278:
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_CounterpartWalkToGruntNorth:
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_128C:
    WalkOnSpotNormalEast
    EndMovement

VeilstoneCity_Movement_1294:
    WalkOnSpotNormalWest
    EndMovement

VeilstoneCity_Movement_GruntMWarehouseNorthLeave:
    WalkFastEast 4
    WalkFastNorth 4
    WalkOnSpotFastNorth
    EndMovement

VeilstoneCity_Movement_GruntMWarehouseSouthLeave:
    WalkFastEast 4
    WalkFastNorth 6
    WalkOnSpotFastNorth
    EndMovement

VeilstoneCity_Movement_12BC:
    WalkOnSpotNormalNorth
    EndMovement

VeilstoneCity_Movement_12C4:
    WalkOnSpotNormalSouth
    EndMovement

VeilstoneCity_Movement_12CC:
    WalkOnSpotNormalSouth
    EndMovement

VeilstoneCity_Movement_12D4:
    WalkOnSpotNormalNorth
    EndMovement

VeilstoneCity_Movement_PlayerFaceLookerSouth:
    Delay8
    FaceSouth
    EndMovement

VeilstoneCity_Movement_LookerWalkToPlayerZ595:
    WalkNormalEast
    WalkOnSpotNormalNorth
    EndMovement

VeilstoneCity_Movement_PlayerFaceLookerNorth:
    Delay8
    FaceNorth
    EndMovement

VeilstoneCity_Movement_LookerWalkToPlayerZ597:
    WalkNormalEast
    WalkOnSpotNormalSouth
    EndMovement

VeilstoneCity_Movement_LookerEnterWarehouse:
    WalkNormalEast 5
    WalkNormalNorth 4
    SetInvisible
    EndMovement

VeilstoneCity_Movement_PlayerEnterWarehouseZ595:
    WalkNormalSouth
    WalkNormalEast 5
    WalkNormalNorth 5
    SetInvisible
    EndMovement

VeilstoneCity_Movement_PlayerEnterWarehouseZ597:
    WalkNormalNorth
    WalkNormalEast 5
    WalkNormalNorth 5
    SetInvisible
    EndMovement
