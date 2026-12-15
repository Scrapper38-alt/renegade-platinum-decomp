#include "macros/scrcmd.inc"
#include "res/text/bank/eterna_city_underground_man_house.h"
#include "res/text/bank/menu_entries.h"
#include "res/field/maps/locals/eterna_city_underground_man_house.h"
#include "generated/goods.h"
#include "generated/sphere_types.h"
#include "generated/traps.h"

    ScriptEntry EternaCityUndergroundManHouse_UndergroundMan
    ScriptEntry EternaCityUndergroundManHouse_Youngster
    ScriptEntry EternaCityUndergroundManHouse_ScientistM
    ScriptEntry EternaCityUndergroundManHouse_BgSign
    ScriptEntry EternaCityUndergroundManHouse_PC
    ScriptEntry EternaCityUndergroundManHouse_BugCatcher
    ScriptEntry EternaCityUndergroundManHouse_FossilScientist
    ScriptEntry EternaCityUndergroundManHouse_DigBoy
    ScriptEntryEnd


EternaCityUndergroundManHouse_UndergroundMan:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CompareVarToValue VAR_CURRENT_UNDERGROUND_MISSION, 9
    GoToIf 4, EternaCityUndergroundManHouse_Script_01FD
    GoToIfSet FLAG_ACCEPTED_UNDERGROUND_MAN_AS_MENTOR, EternaCityUndergroundManHouse_Script_0208
    GoToIfSet FLAG_RECEIVED_EXPLORER_KIT, EternaCityUndergroundManHouse_LetMeMentorYou
    Message EternaCityUndergroundManHouse_Text_CallMeUndergroundMan
    SetVarFromValue VAR_0x8004, 0x01AC
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_EXPLORER_KIT
    ClearFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message EternaCityUndergroundManHouse_Text_MentorYouBecomingSpelunker
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, EternaCityUndergroundManHouse_Script_02A1
    SetFlag FLAG_ACCEPTED_UNDERGROUND_MAN_AS_MENTOR
    GoTo EternaCityUndergroundManHouse_Script_0208

    NPCMessage EternaCityUndergroundManHouse_Text_TunnelsGoEverywhere
    End

EternaCityUndergroundManHouse_Youngster:
    NPCMessage EternaCityUndergroundManHouse_Text_TunnelsGoEverywhere
    End

EternaCityUndergroundManHouse_ScientistM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_TALKED_TO_UNDERGROUND_MAN_HOUSE_SCIENTIST_M, EternaCityUndergroundManHouse_Script_02AC
    SetFlag FLAG_TALKED_TO_UNDERGROUND_MAN_HOUSE_SCIENTIST_M
    Message EternaCityUndergroundManHouse_Text_LetsDigUpSomeTreasure
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_BgSign:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaCityUndergroundManHouse_Text_OnSaleUndergroundRadar
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_PC:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaCityUndergroundManHouse_Text_ShortcutToTheUnderground
    GoTo EternaCityUndergroundManHouse_Script_02B7

    NPCMessage EternaCityUndergroundManHouse_Text_AllIUnearthAreArmorFossils
    End

EternaCityUndergroundManHouse_BugCatcher:
    NPCMessage EternaCityUndergroundManHouse_Text_AllIUnearthAreArmorFossils
    End

EternaCityUndergroundManHouse_FossilScientist:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_LEADER_MAYLENE_REMATCH, EternaCityUndergroundManHouse_Script_0329
    GoToIfSet FLAG_DEFEATED_TRAINER_LEADER_CANDICE_REMATCH, EternaCityUndergroundManHouse_CheckAerodactyl
    Message EternaCityUndergroundManHouse_Text_FossilOffer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, EternaCityUndergroundManHouse_Script_0352
    Message EternaCityUndergroundManHouse_Text_FossilGiving
    SetVarFromValue VAR_0x8004, 101
    SetVarFromValue VAR_0x8005, 3
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 102
    SetVarFromValue VAR_0x8005, 3
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 99
    SetVarFromValue VAR_0x8005, 3
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 100
    SetVarFromValue VAR_0x8005, 3
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 105
    SetVarFromValue VAR_0x8005, 3
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 104
    SetVarFromValue VAR_0x8005, 3
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 103
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message EternaCityUndergroundManHouse_Text_ShowAerodactyl
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_LEADER_CANDICE_REMATCH
    ReleaseAll
    End

EternaCityUndergroundManHouse_DigBoy:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_RIVAL_SURVIVAL_AREA_2_PIPLUP, EternaCityUndergroundManHouse_Script_0871
    Message EternaCityUndergroundManHouse_Text_DigGift
    SetVarFromValue VAR_0x8004, 0x0163
    SetVarFromValue VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    Message EternaCityUndergroundManHouse_Text_DigExplanation
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_RIVAL_SURVIVAL_AREA_2_PIPLUP
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_01FD:
    Message EternaCityUndergroundManHouse_Text_YouAreSpelunkingMaster
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_0208:
    GoToIfEq VAR_CURRENT_UNDERGROUND_MISSION, 0, EternaCityUndergroundManHouse_Script_035D
    GoToIfEq VAR_CURRENT_UNDERGROUND_MISSION, 1, EternaCityUndergroundManHouse_Script_03BB
    GoToIfEq VAR_CURRENT_UNDERGROUND_MISSION, 2, EternaCityUndergroundManHouse_Script_0419
    GoToIfEq VAR_CURRENT_UNDERGROUND_MISSION, 3, EternaCityUndergroundManHouse_Script_0457
    GoToIfEq VAR_CURRENT_UNDERGROUND_MISSION, 4, EternaCityUndergroundManHouse_Script_04C5
    GoToIfEq VAR_CURRENT_UNDERGROUND_MISSION, 5, EternaCityUndergroundManHouse_Script_04FD
    GoToIfEq VAR_CURRENT_UNDERGROUND_MISSION, 6, EternaCityUndergroundManHouse_Script_0567
    GoToIfEq VAR_CURRENT_UNDERGROUND_MISSION, 7, EternaCityUndergroundManHouse_Script_05C3
    GoToIfEq VAR_CURRENT_UNDERGROUND_MISSION, 8, EternaCityUndergroundManHouse_Script_061F
    GoTo EternaCityUndergroundManHouse_Script_01FD

EternaCityUndergroundManHouse_LetMeMentorYou:
    Message EternaCityUndergroundManHouse_Text_MentorYouBecomeSpelunker
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, EternaCityUndergroundManHouse_Script_02A1
    SetFlag FLAG_ACCEPTED_UNDERGROUND_MAN_AS_MENTOR
    GoTo EternaCityUndergroundManHouse_Script_0208

EternaCityUndergroundManHouse_Script_02A1:
    Message EternaCityUndergroundManHouse_Text_CantForceAcceptProposal
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_02AC:
    Message EternaCityUndergroundManHouse_Text_YoudLikeMoreAdvice
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_02B7:
    Message EternaCityUndergroundManHouse_Text_ReadWhichHeading
    InitGlobalTextMenu 1, 1, 0, 0x800C, 1
    AddMenuEntryImm 180, 0
    AddMenuEntryImm 181, 1
    AddMenuEntryImm 182, 2
    AddMenuEntryImm 183, 3
    AddMenuEntryImm 184, 4
    AddMenuEntryImm 12, 5
    ShowMenu
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, EternaCityUndergroundManHouse_Script_067B
    GoToIfEq VAR_0x8008, 1, EternaCityUndergroundManHouse_Script_0684
    GoToIfEq VAR_0x8008, 2, EternaCityUndergroundManHouse_Script_068D
    GoToIfEq VAR_0x8008, 3, EternaCityUndergroundManHouse_Script_0696
    GoToIfEq VAR_0x8008, 4, EternaCityUndergroundManHouse_Script_069F
    GoTo EternaCityUndergroundManHouse_Script_06A8

EternaCityUndergroundManHouse_Script_0329:
    Message EternaCityUndergroundManHouse_Text_AerodactylThanks
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_CheckAerodactyl:
    Message EternaCityUndergroundManHouse_Text_ShowAerodactyl
    WaitButton
    CloseMessage
    CheckPartyHasSpecies VAR_RESULT, SPECIES_AERODACTYL
    GoToIfEq VAR_RESULT, 1, EternaCityUndergroundManHouse_Script_06AE
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_0352:
    Message EternaCityUndergroundManHouse_Text_FossilDeclined
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_035D:
    GoToIfUnset FLAG_HAS_ACTIVE_UNDERGROUND_MISSION, EternaCityUndergroundManHouse_StartMissionGoUnderground
    GoToIfUnset FLAG_ENTERED_UNDERGROUND, EternaCityUndergroundManHouse_Script_06E9
    SetVarFromValue VAR_CURRENT_UNDERGROUND_MISSION, 1
    ClearFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message EternaCityUndergroundManHouse_Text_YouveGoneDownToUnderground
    SetVarFromValue VAR_0x8004, 1
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_ObtainUndergroundTrap
    SetVarFromValue VAR_0x8004, 23
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_ObtainUndergroundTrap
    SetVarFromValue VAR_0x8004, 28
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_ObtainUndergroundTrap
    Message EternaCityUndergroundManHouse_Text_ThoseAreCalledTraps
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_03BB:
    GoToIfUnset FLAG_HAS_ACTIVE_UNDERGROUND_MISSION, EternaCityUndergroundManHouse_StartMissionDigUpTreasureOrSpheres
    GoToIfUnset FLAG_DIGGING_FOR_FOSSILS, EternaCityUndergroundManHouse_Script_0703
    SetVarFromValue VAR_CURRENT_UNDERGROUND_MISSION, 2
    ClearFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message EternaCityUndergroundManHouse_Text_YouDugUpWhatIWasLookingFor
    SetVarFromValue VAR_0x8004, 1
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_ObtainUndergroundSphere
    SetVarFromValue VAR_0x8004, 3
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_ObtainUndergroundSphere
    SetVarFromValue VAR_0x8004, 4
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_ObtainUndergroundSphere
    Message EternaCityUndergroundManHouse_Text_DigInWalls
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_0419:
    GoToIfUnset FLAG_HAS_ACTIVE_UNDERGROUND_MISSION, EternaCityUndergroundManHouse_StartMissionBurySpheres
    GoToIfUnset FLAG_SPHERE_ACQUIRED, EternaCityUndergroundManHouse_Script_071D
    SetVarFromValue VAR_CURRENT_UNDERGROUND_MISSION, 3
    ClearFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message EternaCityUndergroundManHouse_Text_YouveBuriedSpheres
    SetVarFromValue VAR_0x8004, 33
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_ObtainUndergroundTrap
    Message EternaCityUndergroundManHouse_Text_TheseAreSphereCollectors
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_0457:
    GoToIfUnset FLAG_HAS_ACTIVE_UNDERGROUND_MISSION, EternaCityUndergroundManHouse_StartMissionMakeASecretBase
    GoToIfUnset FLAG_CREATED_SECRET_BASE, EternaCityUndergroundManHouse_Script_0737
    SetVarFromValue VAR_CURRENT_UNDERGROUND_MISSION, 4
    ClearFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message EternaCityUndergroundManHouse_Text_YouveMadeSecretBase
    SetVarFromValue VAR_0x8004, 11
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_SendToUndergroundPCWithLinefeed
    SetVarFromValue VAR_0x8004, 9
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_SendToUndergroundPCWithLinefeed
    SetVarFromValue VAR_0x8004, 17
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_SendToUndergroundPCWithLinefeed
    SetVarFromValue VAR_0x8004, 113
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_SendToUndergroundPCWithLinefeed
    Message EternaCityUndergroundManHouse_Text_DiggerDrillUsedOnlyOnce
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_04C5:
    GoToIfUnset FLAG_HAS_ACTIVE_UNDERGROUND_MISSION, EternaCityUndergroundManHouse_StartMissionDecorateASecretBase
    GoToIfUnset FLAG_DECORATED_SECRET_BASE, EternaCityUndergroundManHouse_Script_0751
    SetVarFromValue VAR_CURRENT_UNDERGROUND_MISSION, 5
    ClearFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    ClearFlag FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD
    Message EternaCityUndergroundManHouse_Text_YouveDecoratedSecretBase
    Call EternaCityUndergroundManHouse_SendStarterDollToUndergroundPC
    Message EternaCityUndergroundManHouse_Text_WaysOfCollectingMoreGoods
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_04FD:
    GoToIfUnset FLAG_HAS_ACTIVE_UNDERGROUND_MISSION, EternaCityUndergroundManHouse_StartMissionStealAFlag
    GoToIfUnset FLAG_DELIVERED_STOLEN_FLAG, EternaCityUndergroundManHouse_Script_079A
    CallIfSet FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD, EternaCityUndergroundManHouse_Script_07A5
    CallIfUnset FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD, EternaCityUndergroundManHouse_Script_07AA
    SetVarFromValue VAR_0x8004, 81
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, EternaCityUndergroundManHouse_UndergroundPCIsFull
    CallCommonScript CommonScript_SendToUndergroundPCWithLinefeed
    SetVarFromValue VAR_CURRENT_UNDERGROUND_MISSION, 6
    ClearFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    ClearFlag FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD
    Message EternaCityUndergroundManHouse_Text_NothingElseICanTeachYou
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_0567:
    GetCapturedFlagCount 0x800C
    CompareVarToValue VAR_RESULT, 3
    GoToIf 0, EternaCityUndergroundManHouse_Script_07BE
    CallIfSet FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD, EternaCityUndergroundManHouse_Script_07A5
    CallIfUnset FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD, EternaCityUndergroundManHouse_Script_07C9
    SetVarFromValue VAR_0x8004, 82
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, EternaCityUndergroundManHouse_UndergroundPCIsFull
    CallCommonScript CommonScript_SendToUndergroundPC
    SetVarFromValue VAR_CURRENT_UNDERGROUND_MISSION, 7
    ClearFlag FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_05C3:
    GetCapturedFlagCount 0x800C
    CompareVarToValue VAR_RESULT, 10
    GoToIf 0, EternaCityUndergroundManHouse_Script_07BE
    CallIfSet FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD, EternaCityUndergroundManHouse_Script_07A5
    CallIfUnset FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD, EternaCityUndergroundManHouse_Script_07CE
    SetVarFromValue VAR_0x8004, 83
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, EternaCityUndergroundManHouse_UndergroundPCIsFull
    CallCommonScript CommonScript_SendToUndergroundPC
    SetVarFromValue VAR_CURRENT_UNDERGROUND_MISSION, 8
    ClearFlag FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_061F:
    GetCapturedFlagCount 0x800C
    CompareVarToValue VAR_RESULT, 50
    GoToIf 0, EternaCityUndergroundManHouse_Script_07BE
    CallIfSet FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD, EternaCityUndergroundManHouse_Script_07A5
    CallIfUnset FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD, EternaCityUndergroundManHouse_Script_07D3
    SetVarFromValue VAR_0x8004, 84
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, EternaCityUndergroundManHouse_UndergroundPCIsFull
    CallCommonScript CommonScript_SendToUndergroundPC
    SetVarFromValue VAR_CURRENT_UNDERGROUND_MISSION, 9
    ClearFlag FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_067B:
    Message EternaCityUndergroundManHouse_Text_ExplainFlags
    GoTo EternaCityUndergroundManHouse_Script_02B7

EternaCityUndergroundManHouse_Script_0684:
    Message EternaCityUndergroundManHouse_Text_ExplainSpheres
    GoTo EternaCityUndergroundManHouse_Script_02B7

EternaCityUndergroundManHouse_Script_068D:
    Message EternaCityUndergroundManHouse_Text_ExplainTraps
    GoTo EternaCityUndergroundManHouse_Script_02B7

EternaCityUndergroundManHouse_Script_0696:
    Message EternaCityUndergroundManHouse_Text_ExplainGoods
    GoTo EternaCityUndergroundManHouse_Script_02B7

EternaCityUndergroundManHouse_Script_069F:
    Message EternaCityUndergroundManHouse_Text_ExplainTreasures
    GoTo EternaCityUndergroundManHouse_Script_02B7

EternaCityUndergroundManHouse_Script_06A8:
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_06AE:
    ApplyMovement LOCALID_SCIENTIST_F, EternaCityUndergroundManHouse_Movement_087C
    WaitMovement
    Message EternaCityUndergroundManHouse_Text_AerodactylShown
    SetVarFromValue VAR_0x8004, 0x0197
    SetVarFromValue VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    Message EternaCityUndergroundManHouse_Text_AerodactylThanks
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_LEADER_MAYLENE_REMATCH
    ReleaseAll
    End

EternaCityUndergroundManHouse_StartMissionGoUnderground:
    SetFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message EternaCityUndergroundManHouse_Text_FirstGoUnderground
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_06E9:
    Message EternaCityUndergroundManHouse_Text_UseExplorerKit
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_StartMissionDigUpTreasureOrSpheres:
    SetFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message EternaCityUndergroundManHouse_Text_DigUpTreasureOrSpheres
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_0703:
    Message EternaCityUndergroundManHouse_Text_CheckRadarYellowSpots
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_StartMissionBurySpheres:
    SetFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message MenuEntries_Text_ListMenu_Exit
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_071D:
    Message EternaCityUndergroundManHouse_Text_GoBuryThoseSpheres
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_StartMissionMakeASecretBase:
    SetFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message EternaCityUndergroundManHouse_Text_GoMakeSecretBase
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_0737:
    Message EternaCityUndergroundManHouse_Text_ExplainDiggerDrill
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_StartMissionDecorateASecretBase:
    SetFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message EternaCityUndergroundManHouse_Text_DecorateSecretBase
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_0751:
    Message EternaCityUndergroundManHouse_Text_FinallyStumpedYou
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_SendStarterDollToUndergroundPC:
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, 0x0186, EternaCityUndergroundManHouse_SendChimcharDollToUndergroundPC
    GoToIfEq VAR_RESULT, 0x0183, EternaCityUndergroundManHouse_SendTurtwigDollToUndergroundPC
    GoTo EternaCityUndergroundManHouse_SendPiplupDollToUndergroundPC

EternaCityUndergroundManHouse_StartMissionStealAFlag:
    SetFlag FLAG_HAS_ACTIVE_UNDERGROUND_MISSION
    Message EternaCityUndergroundManHouse_Text_OneMoreThing
    CloseMessage
    Call EternaCityUndergroundManHouse_UndergroundManWalkAround
    Message EternaCityUndergroundManHouse_Text_StealYourFriendsFlag
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_079A:
    Message EternaCityUndergroundManHouse_Text_IfYouStealFlagShowMe
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_07A5:
    Message EternaCityUndergroundManHouse_Text_HmThisBelongsToYou
    Return

EternaCityUndergroundManHouse_Script_07AA:
    Message EternaCityUndergroundManHouse_Text_CapturedAFlagReward
    Return

EternaCityUndergroundManHouse_UndergroundPCIsFull:
    SetFlag FLAG_COULD_NOT_RECEIVE_UNDERGROUND_MAN_REWARD
    Message EternaCityUndergroundManHouse_Text_UndergroundPCAppearsFull
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_07BE:
    Message EternaCityUndergroundManHouse_Text_AreYouGoingUnderground
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityUndergroundManHouse_Script_07C9:
    Message EternaCityUndergroundManHouse_Text_CapturedThreeFlagsReward
    Return

EternaCityUndergroundManHouse_Script_07CE:
    Message EternaCityUndergroundManHouse_Text_CapturedTenFlagsReward
    Return

EternaCityUndergroundManHouse_Script_07D3:
    Message EternaCityUndergroundManHouse_Text_CapturedFiftyFlagsReward
    Return

EternaCityUndergroundManHouse_SendChimcharDollToUndergroundPC:
    SetVarFromValue VAR_0x8004, 101
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_SendToUndergroundPCWithLinefeed
    Return

EternaCityUndergroundManHouse_SendTurtwigDollToUndergroundPC:
    SetVarFromValue VAR_0x8004, 102
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_SendToUndergroundPCWithLinefeed
    Return

EternaCityUndergroundManHouse_SendPiplupDollToUndergroundPC:
    SetVarFromValue VAR_0x8004, 103
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_SendToUndergroundPCWithLinefeed
    Return

EternaCityUndergroundManHouse_UndergroundManWalkAround:
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 5, EternaCityUndergroundManHouse_Script_0841
    GoToIfEq VAR_0x8004, 7, EternaCityUndergroundManHouse_Script_084D
    GoToIfEq VAR_0x8005, 4, EternaCityUndergroundManHouse_Script_0859
    GoTo EternaCityUndergroundManHouse_Script_0865

EternaCityUndergroundManHouse_Script_0841:
    ApplyMovement LOCALID_UNDERGROUND_MAN, EternaCityUndergroundManHouse_Movement_UndergroundManWalkAroundFaceWest
    WaitMovement
    Return

EternaCityUndergroundManHouse_Script_084D:
    ApplyMovement LOCALID_UNDERGROUND_MAN, EternaCityUndergroundManHouse_Movement_UndergroundManWalkAroundFaceEast
    WaitMovement
    Return

EternaCityUndergroundManHouse_Script_0859:
    ApplyMovement LOCALID_UNDERGROUND_MAN, EternaCityUndergroundManHouse_Movement_UndergroundManWalkAroundFaceNorth
    WaitMovement
    Return

EternaCityUndergroundManHouse_Script_0865:
    ApplyMovement LOCALID_UNDERGROUND_MAN, EternaCityUndergroundManHouse_Movement_UndergroundManWalkAroundFaceSouth
    WaitMovement
    Return

EternaCityUndergroundManHouse_Script_0871:
    Message EternaCityUndergroundManHouse_Text_DigRepeat
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0


EternaCityUndergroundManHouse_Movement_087C:
    EmoteExclamationMark
    EndMovement

EternaCityUndergroundManHouse_Movement_UndergroundManWalkAroundFaceWest:
    WalkSlowNorth
    WalkSlowSouth 2
    WalkSlowNorth
    WalkOnSpotFastWest
    EndMovement

EternaCityUndergroundManHouse_Movement_UndergroundManWalkAroundFaceEast:
    WalkSlowNorth
    WalkSlowSouth 2
    WalkSlowNorth
    WalkOnSpotFastEast
    EndMovement

EternaCityUndergroundManHouse_Movement_UndergroundManWalkAroundFaceNorth:
    WalkSlowWest
    WalkSlowEast 2
    WalkSlowWest
    WalkOnSpotFastNorth
    EndMovement

EternaCityUndergroundManHouse_Movement_UndergroundManWalkAroundFaceSouth:
    WalkSlowWest
    WalkSlowEast 2
    WalkSlowWest
    WalkOnSpotFastSouth
    EndMovement
