#include "macros/scrcmd.inc"
#include "res/text/bank/jubilife_city.h"
#include "res/text/bank/menu_entries.h"
#include "res/field/maps/locals/jubilife_city.h"

    ScriptEntry JubilifeCity_OnTransition
    ScriptEntry JubilifeCity_CoordEvent_FirstArrival
    ScriptEntry JubilifeCity_CoordEvent_LookerBlockRoute203
    ScriptEntry JubilifeCity_CoordEvent_TeamGalactic
    ScriptEntry JubilifeCity_Looker
    ScriptEntry JubilifeCity_SchoolKidM1
    ScriptEntry JubilifeCity_Twin
    ScriptEntry JubilifeCity_AceTrainerF
    ScriptEntry JubilifeCity_SchoolKidM2
    ScriptEntry JubilifeCity_AceTrainerM1
    ScriptEntry JubilifeCity_ExpertM1
    ScriptEntry JubilifeCity_ExpertM2
    ScriptEntry JubilifeCity_AceTrainerM3
    ScriptEntry JubilifeCity_Clown1
    ScriptEntry JubilifeCity_Clown2
    ScriptEntry JubilifeCity_Clown3
    ScriptEntry JubilifeCity_CoordEvent_PoketchCampaign
    ScriptEntry JubilifeCity_PoketchCoPresident
    ScriptEntry JubilifeCity_CoordEvent_GTSGreeterBlockPlayer
    ScriptEntry JubilifeCity_KidWithNDS1
    ScriptEntry JubilifeCity_KidWithNDS2
    ScriptEntry JubilifeCity_MapSignpost
    ScriptEntry JubilifeCity_SignboardJubilifeCondominiums
    ScriptEntry JubilifeCity_SignboardPoketchCompany
    ScriptEntry JubilifeCity_SignboardTrainersSchool
    ScriptEntry JubilifeCity_SignboardJubilifeTV
    ScriptEntry JubilifeCity_SignboardGlobalTerminal
    ScriptEntry JubilifeCity_CoordEvent_LookerPalPad
    ScriptEntryEnd


JubilifeCity_OnTransition:
    CallIfEq VAR_JUBILIFE_CITY_STATE, 0, JubilifeCity_SetLookerPositionFirstArrival
    CompareVarToValue VAR_JUBILIFE_CITY_STATE, 3
    CallIf 4, JubilifeCity_SetCounterpartPositionTeamGalactic
    GetPlayerGender VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, JubilifeCity_Script_051D
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, JubilifeCity_Script_0525
    End

JubilifeCity_CoordEvent_FirstArrival:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 173, JubilifeCity_FirstArrivalX173
    GoToIfEq VAR_0x8004, 174, JubilifeCity_FirstArrivalX174
    GoToIfEq VAR_0x8004, 175, JubilifeCity_FirstArrivalX175
    End

JubilifeCity_ExpertM2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckBadgeAcquired BADGE_ID_COAL, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, JubilifeCity_Script_0557
    Message JubilifeCity_Text_CarvedOutOfAMountain
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_AceTrainerM3:
    NPCMessage JubilifeCity_Text_PastHereIsGlobalTerminal
    End

JubilifeCity_CoordEvent_GTSGreeterBlockPlayer:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x030B, JubilifeCity_Script_0562
    GoToIfEq VAR_0x8005, 0x030C, JubilifeCity_Script_0589
    GoToIfEq VAR_0x8005, 0x030D, JubilifeCity_Script_05B0
    End

JubilifeCity_CoordEvent_LookerBlockRoute203:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x02F5, JubilifeCity_Script_05D7
    GoToIfEq VAR_0x8005, 0x02F6, JubilifeCity_Script_05EF
    GoToIfEq VAR_0x8005, 0x02F7, JubilifeCity_Script_0607
    GoToIfEq VAR_0x8005, 0x02F8, JubilifeCity_Script_061F
    End

JubilifeCity_Looker:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_POKETCH, JubilifeCity_HaveYouNotObtainedAGymBadge
    Call JubilifeCity_Script_064C
    WaitABPress
    CloseMessage
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerFaceSouth
    WaitMovement
    ReleaseAll
    End

JubilifeCity_CoordEvent_TeamGalactic:
    LockAll
    ApplyMovement LOCALID_GRUNT_M_2, JubilifeCity_Movement_1024
    WaitMovement
    Message JubilifeCity_Text_HandOverResearchFindings
    CloseMessage
    GetPlayerMapPos 0x8000, 0x8001
    GoToIfEq VAR_0x8000, 173, JubilifeCity_Script_0667
    GoToIfEq VAR_0x8000, 174, JubilifeCity_Script_067F
    GoToIfEq VAR_0x8000, 175, JubilifeCity_Script_0697
    End

JubilifeCity_SchoolKidM1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message JubilifeCity_Text_CanYouTellTypePreference
    InitGlobalTextListMenu 29, 11, 0, 0x800C, 0
    SetMenuXOriginSide 1
    AddListMenuEntry 45, 0, 255
    AddListMenuEntry 46, 1, 255
    AddListMenuEntry 47, 2, 255
    ShowListMenu
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, JubilifeCity_Script_06AF
    GoToIfEq VAR_0x8008, 1, JubilifeCity_Script_06BA
    Message JubilifeCity_Text_GrassNoWonderYouLookCalm
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Twin:
    NPCMessage JubilifeCity_Text_DidYouSeeMeOnTV
    End

JubilifeCity_AceTrainerM1:
    NPCMessage JubilifeCity_Text_WheredYouComeFrom
    End

JubilifeCity_AceTrainerF:
    NPCMessage JubilifeCity_Text_GraduallyGrowFriendlier
    End

JubilifeCity_ExpertM1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message JubilifeCity_Text_DoYouKnowMuchAboutPokemon
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, JubilifeCity_Script_06C5
    GoToIfEq VAR_RESULT, 1, JubilifeCity_Script_06D0
    End

JubilifeCity_SchoolKidM2:
    NPCMessage JubilifeCity_Text_AtMostSixPokemonWithYou
    End

JubilifeCity_MapSignpost:
    DrawSignpostInstantMessage JubilifeCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

JubilifeCity_SignboardJubilifeCondominiums:
    ShowLandmarkSign JubilifeCity_Text_SignJubilifeCondominiums
    End

JubilifeCity_SignboardPoketchCompany:
    ShowLandmarkSign JubilifeCity_Text_SignPoketchCompany
    End

JubilifeCity_SignboardTrainersSchool:
    ShowLandmarkSign JubilifeCity_Text_SignTrainersSchool
    End

JubilifeCity_SignboardJubilifeTV:
    ShowLandmarkSign JubilifeCity_Text_SignJubilifeTV
    End

JubilifeCity_SignboardGlobalTerminal:
    ShowLandmarkSign JubilifeCity_Text_SignGlobalTerminal
    End

JubilifeCity_CoordEvent_PoketchCampaign:
    LockAll
    ApplyMovement LOCALID_POKETCH_CO_PRESIDENT, JubilifeCity_Movement_102C
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerFaceNorthPoketchCoPresident
    WaitMovement
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 172, JubilifeCity_Script_06DB
    CallIfEq VAR_0x8004, 173, JubilifeCity_Script_06E7
    CallIfEq VAR_0x8004, 174, JubilifeCity_Script_06F3
    CallIfEq VAR_0x8004, 175, JubilifeCity_Script_06FF
    CallIfEq VAR_0x8004, 176, JubilifeCity_Script_070B
    Message JubilifeCity_Text_YouHaveNoPoketch
    SetVarFromValue VAR_POKETCH_CAMPAIGN_STATE, 2
    GoTo JubilifeCity_Script_073A

    End

JubilifeCity_PoketchCoPresident:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    SetVarFromValue VAR_0x8004, 0
    Call JubilifeCity_SetObtainedCouponsCount
    GoToIfEq VAR_0x8004, 3, JubilifeCity_Script_073A
    Message JubilifeCity_Text_CollectCouponFromEachClown
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Clown1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_COUPON_1, JubilifeCity_Script_0809
    Message MenuEntries_Text_TypePreferenceFire
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, JubilifeCity_Clown1CorrectAnswer
    GoToIfEq VAR_RESULT, 1, JubilifeCity_Clown1WrongAnswer
    End

JubilifeCity_Clown2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_COUPON_2, JubilifeCity_Script_084A
    Message JubilifeCity_Text_DoMovesHaveTypes
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, JubilifeCity_Clown2CorrectAnswer
    GoToIfEq VAR_RESULT, 1, JubilifeCity_Clown2WrongAnswer
    End

JubilifeCity_Clown3:
    NPCMessage JubilifeCity_Text_Imported_101
    End

JubilifeCity_KidWithNDS1:
    NPCMessage JubilifeCity_Text_ImTradingPokemon
    End

JubilifeCity_KidWithNDS2:
    NPCMessage JubilifeCity_Text_IMadePokemonHoldItem
    End

JubilifeCity_CoordEvent_LookerPalPad:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    SetObjectEventPos LOCALID_LOOKER, 179, 0x8005
    SetObjectEventDir LOCALID_LOOKER, DIR_EAST
    SetObjectEventMovementType LOCALID_LOOKER, MOVEMENT_TYPE_LOOK_EAST
    ClearFlag FLAG_HIDE_JUBILIFE_CITY_LOOKER
    AddObject 31
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerNoticePlayer
    WaitMovement
    CallCommonScript CommonScript_SetLookerBGM
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkToPlayer
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerFaceWest
    WaitMovement
    Call JubilifeCity_CheckPalPad
    CloseMessage
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerLeavePalPad
    WaitMovement
    RemoveObject LOCALID_LOOKER
    CallCommonScript CommonScript_FadeToDefaultMusic_4
    SetVarFromValue VAR_JUBILIFE_LOOKER_PAL_PAD_STATE, 2
    ReleaseAll
    End

JubilifeCity_SetLookerPositionFirstArrival:
    SetObjectEventPos LOCALID_LOOKER, 177, 0x0306
    SetObjectEventDir LOCALID_LOOKER, DIR_SOUTH
    SetObjectEventMovementType LOCALID_LOOKER, MOVEMENT_TYPE_LOOK_SOUTH
    Return

JubilifeCity_SetCounterpartPositionTeamGalactic:
    SetObjectEventPos LOCALID_COUNTERPART, 176, 0x02E3
    SetObjectEventDir LOCALID_COUNTERPART, DIR_WEST
    SetObjectEventMovementType LOCALID_COUNTERPART, MOVEMENT_TYPE_LOOK_WEST
    Return

JubilifeCity_Script_051D:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 97
    End

JubilifeCity_Script_0525:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 0
    End

JubilifeCity_FirstArrivalX173:
    SetObjectEventPos LOCALID_COUNTERPART, 173, 0x0314
    GoTo JubilifeCity_Script_08B4

JubilifeCity_FirstArrivalX174:
    SetObjectEventPos LOCALID_COUNTERPART, 174, 0x0314
    GoTo JubilifeCity_Script_08B4

JubilifeCity_FirstArrivalX175:
    SetObjectEventPos LOCALID_COUNTERPART, 175, 0x0314
    GoTo JubilifeCity_Script_08B4

JubilifeCity_Script_0557:
    Message JubilifeCity_Text_HaveYouVisitedTVStation
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Script_0562:
    ApplyMovement LOCALID_ACE_TRAINER_M_3, JubilifeCity_Movement_GTSGreeterNoticePlayerZ779
    WaitMovement
    Message JubilifeCity_Text_OffLimitsIfNoGymBadge
    CloseMessage
    ApplyMovement LOCALID_ACE_TRAINER_M_3, JubilifeCity_Movement_GTSGreeterWalkBackZ779
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerStepBackEast
    WaitMovement
    GoTo JubilifeCity_Script_08F8

JubilifeCity_Script_0589:
    ApplyMovement LOCALID_ACE_TRAINER_M_3, JubilifeCity_Movement_GTSGreeterNoticePlayerZ780
    WaitMovement
    Message JubilifeCity_Text_OffLimitsIfNoGymBadge
    CloseMessage
    ApplyMovement LOCALID_ACE_TRAINER_M_3, JubilifeCity_Movement_GTSGreeterWalkBackZ780
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerStepBackEast
    WaitMovement
    GoTo JubilifeCity_Script_08F8

JubilifeCity_Script_05B0:
    ApplyMovement LOCALID_ACE_TRAINER_M_3, JubilifeCity_Movement_GTSGreeterNoticePlayerZ781
    WaitMovement
    Message JubilifeCity_Text_OffLimitsIfNoGymBadge
    CloseMessage
    ApplyMovement LOCALID_ACE_TRAINER_M_3, JubilifeCity_Movement_GTSGreeterWalkBackZ781
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerStepBackEast
    WaitMovement
    GoTo JubilifeCity_Script_08F8

JubilifeCity_Script_05D7:
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkOnSpotWest
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkToPlayerZ757
    WaitMovement
    GoTo JubilifeCity_Script_08FC

JubilifeCity_Script_05EF:
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkOnSpotWest
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkToPlayerZ758
    WaitMovement
    GoTo JubilifeCity_Script_08FC

JubilifeCity_Script_0607:
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkOnSpotWest
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkToPlayerZ759
    WaitMovement
    GoTo JubilifeCity_Script_08FC

JubilifeCity_Script_061F:
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkOnSpotWest
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkToPlayerZ760
    WaitMovement
    GoTo JubilifeCity_Script_08FC

JubilifeCity_HaveYouNotObtainedAGymBadge:
    Message JubilifeCity_Text_HaveYouNotObtainedAGymBadge
    WaitABPress
    CloseMessage
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerFaceSouth
    WaitMovement
    ReleaseAll
    End

JubilifeCity_Script_064C:
    GoToIfUnset FLAG_TALKED_TO_TRAINERS_SCHOOL_RIVAL, JubilifeCity_Script_0952
    GoToIfUnset FLAG_RECEIVED_POKETCH, JubilifeCity_Script_0957
    Message JubilifeCity_Text_HaveYouNotObtainedAGymBadge
    Return

JubilifeCity_Script_0667:
    ApplyMovement LOCALID_PROF_ROWAN, JubilifeCity_Movement_1158
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkToProfRowanX173
    WaitMovement
    GoTo JubilifeCity_Script_095C

JubilifeCity_Script_067F:
    ApplyMovement LOCALID_PROF_ROWAN, JubilifeCity_Movement_1158
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkToProfRowanX174
    WaitMovement
    GoTo JubilifeCity_Script_095C

JubilifeCity_Script_0697:
    ApplyMovement LOCALID_PROF_ROWAN, JubilifeCity_Movement_1158
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkToProfRowanX175
    WaitMovement
    GoTo JubilifeCity_Script_095C

JubilifeCity_Script_06AF:
    Message JubilifeCity_Text_FireMustHaveFieryPersonality
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Script_06BA:
    Message JubilifeCity_Text_WaterMustBeCool
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Script_06C5:
    Message JubilifeCity_Text_YouAreKnowledgeable
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Script_06D0:
    Message JubilifeCity_Text_YoureNotKnowledgeable
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Script_06DB:
    ApplyMovement LOCALID_POKETCH_CO_PRESIDENT, JubilifeCity_Movement_PoketchCoPresidentWalkToPlayerX172
    WaitMovement
    Return

JubilifeCity_Script_06E7:
    ApplyMovement LOCALID_POKETCH_CO_PRESIDENT, JubilifeCity_Movement_PoketchCoPresidentWalkToPlayerX173
    WaitMovement
    Return

JubilifeCity_Script_06F3:
    ApplyMovement LOCALID_POKETCH_CO_PRESIDENT, JubilifeCity_Movement_PoketchCoPresidentWalkToPlayerX174
    WaitMovement
    Return

JubilifeCity_Script_06FF:
    ApplyMovement LOCALID_POKETCH_CO_PRESIDENT, JubilifeCity_Movement_PoketchCoPresidentWalkToPlayerX175
    WaitMovement
    Return

JubilifeCity_Script_070B:
    ApplyMovement LOCALID_POKETCH_CO_PRESIDENT, JubilifeCity_Movement_PoketchCoPresidentWalkToPlayerX176
    WaitMovement
    Return

JubilifeCity_SetObtainedCouponsCount:
    CallIfSet FLAG_RECEIVED_COUPON_1, JubilifeCity_Script_09CE
    CallIfSet FLAG_RECEIVED_COUPON_2, JubilifeCity_Script_09CE
    CallIfSet FLAG_RECEIVED_COUPON_3, JubilifeCity_Script_09CE
    Return

JubilifeCity_Script_073A:
    RemoveItem ITEM_COUPON_1, 1, VAR_RESULT
    RemoveItem ITEM_COUPON_2, 1, VAR_RESULT
    RemoveItem ITEM_COUPON_3, 1, VAR_RESULT
    EnablePoketch
    SetVarFromValue VAR_JUBILIFE_CITY_STATE, 2
    RegisterPoketchApp 0
    RegisterPoketchApp 1
    RegisterPoketchApp 2
    RegisterPoketchApp 3
    RegisterPoketchApp 4
    RegisterPoketchApp 5
    RegisterPoketchApp 6
    RegisterPoketchApp 7
    RegisterPoketchApp 8
    RegisterPoketchApp 9
    RegisterPoketchApp 10
    RegisterPoketchApp 11
    RegisterPoketchApp 12
    RegisterPoketchApp 13
    RegisterPoketchApp 14
    RegisterPoketchApp 15
    RegisterPoketchApp 16
    RegisterPoketchApp 17
    RegisterPoketchApp 18
    RegisterPoketchApp 19
    RegisterPoketchApp 20
    RegisterPoketchApp 21
    RegisterPoketchApp 22
    RegisterPoketchApp 23
    RegisterPoketchApp 24
    BufferPlayerName 0
    Message JubilifeCity_Text_PlayerReceivedAPoketch
    PlayFanfare SEQ_FANFA4_sseq
    WaitFanfare
    Message JubilifeCity_Text_AddAppsToPoketch
    CloseMessage
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, 0, JubilifeCity_Script_09D6
    GoToIfEq VAR_RESULT, 1, JubilifeCity_Script_09EE
    GoToIfEq VAR_RESULT, 2, JubilifeCity_Script_09D6
    GoToIfEq VAR_RESULT, 3, JubilifeCity_Script_09D6
    End

JubilifeCity_Script_0809:
    Message JubilifeCity_Text_PokemonGrowStrongerThroughBattling
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Clown1CorrectAnswer:
    PlaySE SEQ_SE_DP_PINPON_sseq
    Message JubilifeCity_Text_AbsolutelyCorrect1
    Message JubilifeCity_Text_GrowStrongerByDefeatingOthers
    Message JubilifeCity_Text_HeresPoketchCoupon1
    SetVarFromValue VAR_0x8004, 0x01CC
    SetVarFromValue VAR_0x8005, 1
    SetFlag FLAG_RECEIVED_COUPON_1
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Clown1WrongAnswer:
    PlaySE SEQ_SE_DP_BOX03_sseq
    Message JubilifeCity_Text_WrongAnswer1
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Script_084A:
    Message JubilifeCity_Text_IfPokemonMatchTypeMoveMorePowerful2
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Clown2CorrectAnswer:
    PlaySE SEQ_SE_DP_PINPON_sseq
    Message JubilifeCity_Text_AbsolutelyCorrect2
    Message JubilifeCity_Text_IfPokemonMatchTypeMoveMorePowerful
    Message JubilifeCity_Text_HeresPoketchCoupon2
    SetVarFromValue VAR_0x8004, 0x01CD
    SetVarFromValue VAR_0x8005, 1
    SetFlag FLAG_RECEIVED_COUPON_2
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    ReleaseAll
    End

JubilifeCity_Clown2WrongAnswer:
    PlaySE SEQ_SE_DP_BOX03_sseq
    Message JubilifeCity_Text_WrongAnswer2
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCity_CheckPalPad:
    CheckItem ITEM_PAL_PAD, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, JubilifeCity_YouObtainedPalPad
    Message JubilifeCity_Text_HaveYouNotObtainedAPalPad
    CloseMessage
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkOnSpotWestEast
    WaitMovement
    Message JubilifeCity_Text_TakeInvestigationElsewhere
    Return

JubilifeCity_Script_08B4:
    ClearFlag FLAG_HIDE_JUBILIFE_CITY_COUNTERPART
    AddObject 7
    LockObject LOCALID_COUNTERPART
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_CounterpartNoticePlayer
    WaitMovement
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_CounterpartWalkToPlayerFirstArrival
    WaitMovement
    CallCommonScript CommonScript_SetCounterpartBGM
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, JubilifeCity_Script_0A1A
    GoToIfEq VAR_RESULT, 1, JubilifeCity_Script_0AA5
    End

JubilifeCity_Script_08F8:
    ReleaseAll
    End

JubilifeCity_Script_08FC:
    Call JubilifeCity_Script_0B30
    CloseMessage
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_120C
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkWestWithPlayer
    WaitMovement
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x02F5, JubilifeCity_Script_0B4B
    GoToIfEq VAR_0x8005, 0x02F6, JubilifeCity_Script_0B5B
    GoToIfEq VAR_0x8005, 0x02F7, JubilifeCity_Script_0B6B
    GoToIfEq VAR_0x8005, 0x02F8, JubilifeCity_Script_0B7B
    End

JubilifeCity_Script_0952:
    Message JubilifeCity_Text_ItIsYouHaveYouVisitedTrainersSchool
    Return

JubilifeCity_Script_0957:
    Message JubilifeCity_Text_ItIsYouHaveYouNotObtainedAPoketch
    Return

JubilifeCity_Script_095C:
    BufferPlayerName 0
    BufferCounterpartName 1
    Message JubilifeCity_Text_ThatsOreburghsGymBadge
    ApplyMovement LOCALID_GRUNT_M_2, JubilifeCity_Movement_1024
    WaitMovement
    Message JubilifeCity_Text_MustYouBeSoDifficult
    ApplyMovement LOCALID_PROF_ROWAN, JubilifeCity_Movement_ProfRowanWalkOnSpotWest
    WaitMovement
    Message JubilifeCity_Text_WhyMustYouBeSuchANuisance
    ApplyMovement LOCALID_PROF_ROWAN, JubilifeCity_Movement_122C
    WaitMovement
    Message JubilifeCity_Text_YouCallYourselvesAdults
    ApplyMovement LOCALID_GRUNT_M_1, JubilifeCity_Movement_GruntWalkOnSpotFastEast
    ApplyMovement LOCALID_GRUNT_M_2, JubilifeCity_Movement_GruntWalkOnSpotFastEast
    WaitMovement
    Message JubilifeCity_Text_RegretInsultingTeamGalactic
    Message JubilifeCity_Text_GiveThugsALessonInCivility
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_123C
    WaitMovement
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, JubilifeCity_DawnPlayerLetsBattleTogether
    GoToIfEq VAR_RESULT, 1, JubilifeCity_LucasPlayerJoinMeAndBattleTheseGuys
    End

JubilifeCity_Script_09CE:
    AddVar VAR_0x8004, 1
    Return

JubilifeCity_Script_09D6:
    ApplyMovement LOCALID_POKETCH_CO_PRESIDENT, JubilifeCity_Movement_PoketchCoPresidentLeaveNorthWestEast
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWatchPoketchCoPresidentLeaveNorthWestEast
    WaitMovement
    GoTo JubilifeCity_RemovePoketchCoPresident

JubilifeCity_Script_09EE:
    ApplyMovement LOCALID_POKETCH_CO_PRESIDENT, JubilifeCity_Movement_PoketchCoPresidentLeaveSouth
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWatchPoketchCoPresidentLeaveSouth
    WaitMovement
    GoTo JubilifeCity_RemovePoketchCoPresident

JubilifeCity_YouObtainedPalPad:
    Message JubilifeCity_Text_YouObtainedPalPad
    CloseMessage
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkOnSpotWestEast
    WaitMovement
    Message JubilifeCity_Text_TakeInvestigationElsewhere
    Return

JubilifeCity_Script_0A1A:
    BufferCounterpartName 0
    BufferPlayerName 1
    Message JubilifeCity_Text_DawnAreYouCatchingPokemon
    GetPartyCount VAR_RESULT
    BufferNumber 0, 0x800C
    CompareVarToValue VAR_RESULT, 4
    CallIf 4, JubilifeCity_Script_0BC1
    CompareVarToValue VAR_RESULT, 3
    CallIf 3, JubilifeCity_Script_0BC6
    BufferPlayerName 0
    BufferRivalName 1
    Message JubilifeCity_Text_DawnFollowMe
    Call JubilifeCity_PlayerAndCounterpartWalkNorth
    Message JubilifeCity_Text_DawnWhatIsHeDoing
    CloseMessage
    Call JubilifeCity_LookerWalkAround
    Message JubilifeCity_Text_DawnUm
    Call JubilifeCity_LookerNoticePlayerAndCounterpart
    Message JubilifeCity_Text_DawnJustMakingConversation
    Call JubilifeCity_IsSayingFamiliarToYou
    Call JubilifeCity_Script_0C6A
    Message JubilifeCity_Text_DawnInternationPoliceMustBeHard
    CloseMessage
    WaitTime 30, VAR_RESULT
    BufferPlayerName 0
    Call JubilifeCity_Script_0CC5
    Message JubilifeCity_Text_DawnHereIsTheTrainersSchool
    CloseMessage
    BufferRivalName 1
    Call JubilifeCity_CounterpartWalkBackFromTrainersSchool
    Message JubilifeCity_Text_DawnRivalWentInEarlier
    CloseMessage
    GoTo JubilifeCity_CounterpartLeave

JubilifeCity_Script_0AA5:
    BufferCounterpartName 0
    BufferPlayerName 1
    Message JubilifeCity_Text_LucasHowManyPokemon
    GetPartyCount VAR_RESULT
    BufferNumber 0, 0x800C
    CompareVarToValue VAR_RESULT, 4
    CallIf 4, JubilifeCity_Script_0D05
    CompareVarToValue VAR_RESULT, 3
    CallIf 3, JubilifeCity_Script_0D0A
    BufferPlayerName 0
    BufferRivalName 1
    Message JubilifeCity_Text_LucasFollowMe
    Call JubilifeCity_PlayerAndCounterpartWalkNorth
    Message JubilifeCity_Text_LucasWhatsHeDoing
    CloseMessage
    Call JubilifeCity_LookerWalkAround
    Message JubilifeCity_Text_LucasUhExcuse
    Call JubilifeCity_LookerNoticePlayerAndCounterpart
    Message JubilifeCity_Text_LucasJustMakingSmallTalk
    Call JubilifeCity_IsSayingFamiliarToYou
    Call JubilifeCity_Script_0C6A
    Message JubilifeCity_Text_LucasInternationPoliceSoundsHard
    CloseMessage
    WaitTime 15, VAR_RESULT
    BufferPlayerName 0
    Call JubilifeCity_Script_0CC5
    Message JubilifeCity_Text_LucasThisIsTheTrainersSchool
    CloseMessage
    BufferRivalName 1
    Call JubilifeCity_CounterpartWalkBackFromTrainersSchool
    Message JubilifeCity_Text_LucasRivalWentInEarier
    CloseMessage
    GoTo JubilifeCity_CounterpartLeave

JubilifeCity_Script_0B30:
    GoToIfUnset FLAG_TALKED_TO_TRAINERS_SCHOOL_RIVAL, JubilifeCity_Script_0D0F
    GoToIfUnset FLAG_RECEIVED_POKETCH, JubilifeCity_Script_0D14
    Message JubilifeCity_Text_HaveYouNotObtainedAGymBadge
    Return

JubilifeCity_Script_0B4B:
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkBackZ757
    WaitMovement
    GoTo JubilifeCity_Script_0D19

JubilifeCity_Script_0B5B:
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkBackZ758
    WaitMovement
    GoTo JubilifeCity_Script_0D19

JubilifeCity_Script_0B6B:
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkBackZ759
    WaitMovement
    GoTo JubilifeCity_Script_0D19

JubilifeCity_Script_0B7B:
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkBackZ760
    WaitMovement
    GoTo JubilifeCity_Script_0D19

JubilifeCity_DawnPlayerLetsBattleTogether:
    BufferCounterpartName 0
    BufferPlayerName 1
    Message JubilifeCity_Text_DawnPlayerLetsBattleTogether
    GoTo JubilifeCity_Script_0D1D

JubilifeCity_LucasPlayerJoinMeAndBattleTheseGuys:
    BufferCounterpartName 0
    BufferPlayerName 1
    Message JubilifeCity_Text_LucasPlayerJoinMeAndBattleTheseGuys
    GoTo JubilifeCity_Script_0D1D

JubilifeCity_RemovePoketchCoPresident:
    RemoveObject LOCALID_POKETCH_CO_PRESIDENT
    SetFlag FLAG_RECEIVED_POKETCH
    ClearFlag FLAG_HIDE_POKETCH_CO_1F_POKETCH_CO_PRESIDENT
    RemoveObject LOCALID_LOOKER
    SetFlag FLAG_HIDE_JUBILIFE_CITY_LOOKER
    ReleaseAll
    End

JubilifeCity_Script_0BC1:
    Message JubilifeCity_Text_DawnWowAlreadyGotXPokemon
    Return

JubilifeCity_Script_0BC6:
    Message JubilifeCity_Text_DawnSaferIfYouCatchMore
    Return

JubilifeCity_PlayerAndCounterpartWalkNorth:
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 173, JubilifeCity_Script_0DC9
    GoToIfEq VAR_0x8004, 174, JubilifeCity_Script_0DDD
    GoToIfEq VAR_0x8004, 175, JubilifeCity_Script_0DF1
    End

JubilifeCity_LookerWalkAround:
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkAround
    WaitMovement
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkEast
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_CounterpartWalkToLooker
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkToLooker
    WaitMovement
    Return

JubilifeCity_LookerNoticePlayerAndCounterpart:
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerNoticePlayerAndCounterpart
    WaitMovement
    CallCommonScript CommonScript_SetLookerBGM
    Message JubilifeCity_Text_WHAAAT
    Message JubilifeCity_Text_HowDidYouUnmaskMe
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_CounterpartWalkOnSpotNorth
    WaitMovement
    Return

JubilifeCity_IsSayingFamiliarToYou:
    Message JubilifeCity_Text_IKnowBetter
    Message JubilifeCity_Text_IsSayingFamiliarToYou
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, JubilifeCity_Script_0E05
    GoToIfEq VAR_RESULT, 1, JubilifeCity_Script_0E0A
    End

JubilifeCity_Script_0C6A:
    Message JubilifeCity_Text_PerhapsYouCanUseThis
    SetVarFromValue VAR_0x8004, 0x01D1
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message JubilifeCity_Text_DeviceForRecordingAMatch
    CloseMessage
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerWalkWestEastSouth
    WaitMovement
    Message JubilifeCity_Text_InformMeOfAnyHappenings
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_CounterpartWatchLookerLeave
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWatchLookerLeave
    ApplyMovement LOCALID_LOOKER, JubilifeCity_Movement_LookerLeaveFistArrival
    WaitMovement
    SetPosition LOCALID_LOOKER, 186, 0, 0x02F4, DIR_SOUTH
    SetObjectEventPos LOCALID_LOOKER, 186, 0x02F4
    CallCommonScript CommonScript_FadeToDefaultMusic_4
    Return

JubilifeCity_Script_0CC5:
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_CounterpartWalkToTrainersSchool
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWatchCounterpartWalkToTrainersSchool
    WaitMovement
    Return

JubilifeCity_CounterpartWalkBackFromTrainersSchool:
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_CounterpartWalkBackFromTrainersSchool
    WaitMovement
    Return

JubilifeCity_CounterpartLeave:
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_1380
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWatchCounterpartLeave
    WaitMovement
    RemoveObject LOCALID_COUNTERPART
    SetVarFromValue VAR_JUBILIFE_CITY_STATE, 1
    ReleaseAll
    End

JubilifeCity_Script_0D05:
    Message JubilifeCity_Text_LucasYouAlreadyHaveXPokemon
    Return

JubilifeCity_Script_0D0A:
    Message JubilifeCity_Text_LucasYouShouldCatchMore
    Return

JubilifeCity_Script_0D0F:
    Message JubilifeCity_Text_HelloHaveYouVisitedTrainersSchool
    Return

JubilifeCity_Script_0D14:
    Message JubilifeCity_Text_TellMeHaveYouNotObtainedAPoketch
    Return

JubilifeCity_Script_0D19:
    ReleaseAll
    End

JubilifeCity_Script_0D1D:
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, JubilifeCity_Movement_1394
    WaitMovement
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_139C
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkToGrunt
    WaitMovement
    Call JubilifeCity_SetPlayerCounterpartPartnerTeam
    StartTagBattle 0x8004, 0x019E, 0x019F
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, JubilifeCity_Script_0E2F
    ApplyMovement LOCALID_GRUNT_M_2, JubilifeCity_Movement_13B0
    WaitMovement
    Message JubilifeCity_Text_WeWillRetreatForNow
    CloseMessage
    ApplyMovement LOCALID_GRUNT_M_1, JubilifeCity_Movement_Grunt1Leave
    ApplyMovement LOCALID_GRUNT_M_2, JubilifeCity_Movement_Grunt2Leave
    WaitMovement
    RemoveObject LOCALID_GRUNT_M_1
    RemoveObject LOCALID_GRUNT_M_2
    SetFlag FLAG_HIDE_JUBILIFE_GALACTIC_GRUNTS
    ApplyMovement LOCALID_PROF_ROWAN, JubilifeCity_Movement_13C8
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_CounterpartWalkToPlayerAfterGalacticBattle
    WaitMovement
    BufferPlayerName 0
    Message JubilifeCity_Text_CalledThemselvesTeamGalactic
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_13DC
    WaitMovement
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, JubilifeCity_DawnProfessorStudiesEvolutionOfPokemon
    GoToIfEq VAR_RESULT, 1, JubilifeCity_LucasProfessorStudiesEvolutionOfPokemon
    End

JubilifeCity_Script_0DC9:
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_CounterpartWalkNorthX173
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkNorthX173
    WaitMovement
    Return

JubilifeCity_Script_0DDD:
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_1400
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_1408
    WaitMovement
    Return

JubilifeCity_Script_0DF1:
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_CounterpartWalkNorthX175
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_PlayerWalkNorthX175
    WaitMovement
    Return

JubilifeCity_Script_0E05:
    Message JubilifeCity_Text_TakingFromOthersIsWrong
    Return

JubilifeCity_Script_0E0A:
    Message JubilifeCity_Text_YouClaimToNotKnowIt
    Return

JubilifeCity_SetPlayerCounterpartPartnerTeam:
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, JubilifeCity_SetDawnPartnerTeam
    GoToIfEq VAR_RESULT, 1, JubilifeCity_SetLucasPartnerTeam
    End

JubilifeCity_Script_0E2F:
    BlackOutFromBattle
    ReleaseAll
    End

JubilifeCity_DawnProfessorStudiesEvolutionOfPokemon:
    BufferCounterpartName 0
    BufferPlayerName 1
    Message JubilifeCity_Text_DawnProfessorStudiesEvolutionOfPokemon
    GoTo JubilifeCity_CounterpartAndProfRowanLeave

JubilifeCity_LucasProfessorStudiesEvolutionOfPokemon:
    BufferCounterpartName 0
    BufferPlayerName 1
    Message JubilifeCity_Text_LucasProfessorStudiesEvolutionOfPokemon
    GoTo JubilifeCity_CounterpartAndProfRowanLeave

JubilifeCity_SetDawnPartnerTeam:
    GetPlayerStarterSpecies VAR_RESULT
    SetVarFromValue VAR_0x8004, 0x0268
    GoToIfEq VAR_RESULT, 0x0186, JubilifeCity_Script_0EDF
    SetVarFromValue VAR_0x8004, 0x0269
    GoToIfEq VAR_RESULT, 0x0189, JubilifeCity_Script_0EDF
    SetVarFromValue VAR_0x8004, 0x026A
    Return

JubilifeCity_SetLucasPartnerTeam:
    GetPlayerStarterSpecies VAR_RESULT
    SetVarFromValue VAR_0x8004, 0x0265
    GoToIfEq VAR_RESULT, 0x0186, JubilifeCity_Script_0EDF
    SetVarFromValue VAR_0x8004, 0x0266
    GoToIfEq VAR_RESULT, 0x0189, JubilifeCity_Script_0EDF
    SetVarFromValue VAR_0x8004, 0x0267
    Return

JubilifeCity_CounterpartAndProfRowanLeave:
    BufferPlayerName 0
    Message JubilifeCity_Text_CollectAllGymBadges
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, JubilifeCity_Movement_142C
    ApplyMovement LOCALID_PROF_ROWAN, JubilifeCity_Movement_1438
    ApplyMovement LOCALID_PLAYER, JubilifeCity_Movement_1440
    WaitMovement
    GoTo JubilifeCity_Script_0EE1

JubilifeCity_Script_0EDF:
    Return

JubilifeCity_Script_0EE1:
    RemoveObject LOCALID_COUNTERPART
    RemoveObject LOCALID_PROF_ROWAN
    ClearFlag FLAG_HIDE_SANDGEM_TOWN_LAB_PROF_ROWAN
    SetVarFromValue VAR_JUBILIFE_CITY_STATE, 4
    SetVarFromValue VAR_JUBILIFE_LOOKER_PAL_PAD_STATE, 2
    SetVarFromValue VAR_OREBURGH_CITY_STATE, 3
    RemoveObject LOCALID_CLOWN_1
    RemoveObject LOCALID_CLOWN_2
    RemoveObject LOCALID_CLOWN_3
    SetObjectEventPos LOCALID_COLLECTOR, 174, 0x02EE
    SetObjectEventMovementType LOCALID_COLLECTOR, MOVEMENT_TYPE_LOOK_NORTH
    ClearFlag FLAG_HIDE_JUBILIFE_CITY_COLLECTOR
    AddObject 30
    LockObject LOCALID_COLLECTOR
    ApplyMovement LOCALID_COLLECTOR, JubilifeCity_Movement_CollectorWalkToPlayer
    WaitMovement
    Message JubilifeCity_Text_OhThatWasVeryGood
    Call JubilifeCity_Script_0F55
    Message JubilifeCity_Text_DressUpYourPokemon
    CloseMessage
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_COLLECTOR, JubilifeCity_Movement_CollectorLeave
    WaitMovement
    RemoveObject LOCALID_COLLECTOR
    ReleaseAll
    End

JubilifeCity_Script_0F55:
    SetVarFromValue VAR_0x8004, 0x01B3
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_FASHION_CASE
    Call JubilifeCity_GiveRandomAccessoryFluff
    Call JubilifeCity_GiveRandomAccessoryFluff
    Call JubilifeCity_GiveRandomAccessoryFluff
    Call JubilifeCity_GiveRandomAccessoryFluff
    Call JubilifeCity_GiveRandomAccessoryFluff
    Call JubilifeCity_GiveRandomAccessoryFeatherOrMustache
    Call JubilifeCity_GiveRandomAccessoryFeatherOrMustache
    Call JubilifeCity_GiveRandomAccessoryFeatherOrMustache
    Call JubilifeCity_GiveRandomAccessoryFeatherOrMustache
    Call JubilifeCity_GiveRandomAccessoryFeatherOrMustache
    AddContestBackdrop 0
    SetVarFromValue VAR_MAP_LOCAL_0x01, 0x270F
    Call JubilifeCity_GiveRandomContestBackdrop
    Call JubilifeCity_GiveRandomContestBackdrop
    Return

JubilifeCity_GiveRandomAccessoryFluff:
    GetRandom VAR_RESULT, 6
    SetVarFromValue VAR_0x8004, 0
    AddVar VAR_0x8004, VAR_RESULT
    AddAccessory 0x8004, 1
    Return

JubilifeCity_GiveRandomAccessoryFeatherOrMustache:
    GetRandom VAR_RESULT, 6
    SetVarFromValue VAR_0x8004, 18
    AddVar VAR_0x8004, VAR_RESULT
    AddAccessory 0x8004, 1
    Return

JubilifeCity_GiveRandomContestBackdrop:
    GetRandom VAR_RESULT, 8
    CompareVarToVar 0x4001, 0x800C
    GoToIf 1, JubilifeCity_GiveRandomContestBackdrop
    SetVarFromVar VAR_MAP_LOCAL_0x01, 0x800C
    SetVarFromValue VAR_0x8004, 1
    AddVar VAR_0x8004, VAR_RESULT
    AddContestBackdrop 0x8004
    Return

    .balign 4, 0


JubilifeCity_Movement_LookerFaceSouth:
    FaceSouth
    EndMovement

JubilifeCity_Movement_1024:
    WalkOnSpotNormalEast
    EndMovement

JubilifeCity_Movement_102C:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement

JubilifeCity_Movement_PlayerFaceNorthPoketchCoPresident:
    FaceNorth
    EndMovement

JubilifeCity_Movement_LookerNoticePlayer:
    WalkSlowEast 2
    EmoteExclamationMark
    EndMovement

JubilifeCity_Movement_LookerWalkToPlayer:
    WalkFastEast 6
    EndMovement

JubilifeCity_Movement_PlayerFaceWest:
    Delay8 5
    FaceWest
    EndMovement

JubilifeCity_Movement_LookerLeavePalPad:
    WalkSlowWest
    WalkFastWest 8
    EndMovement

JubilifeCity_Movement_GTSGreeterNoticePlayerZ779:
    EmoteExclamationMark
    WalkNormalSouth
    WalkOnSpotNormalEast
    EndMovement

JubilifeCity_Movement_GTSGreeterWalkBackZ779:
    WalkNormalEast
    Delay8 2
    WalkNormalWest
    WalkNormalNorth
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_PlayerStepBackEast:
    WalkNormalEast
    EndMovement

JubilifeCity_Movement_GTSGreeterNoticePlayerZ780:
    EmoteExclamationMark
    WalkNormalSouth 2
    WalkOnSpotNormalEast
    EndMovement

JubilifeCity_Movement_GTSGreeterWalkBackZ780:
    WalkNormalEast
    Delay8 2
    WalkNormalWest
    WalkNormalNorth 2
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_GTSGreeterNoticePlayerZ781:
    EmoteExclamationMark
    WalkNormalSouth 3
    WalkOnSpotNormalEast
    EndMovement

JubilifeCity_Movement_GTSGreeterWalkBackZ781:
    WalkNormalEast
    Delay8 2
    WalkNormalWest
    WalkNormalNorth 3
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_PlayerWalkOnSpotWest:
    Delay8 5
    WalkOnSpotNormalWest
    EndMovement

JubilifeCity_Movement_LookerWalkToPlayerZ757:
    FaceSouth
    EmoteExclamationMark
    Delay16
    WalkNormalSouth
    WalkNormalEast
    EndMovement

JubilifeCity_Movement_LookerWalkToPlayerZ758:
    FaceSouth
    EmoteExclamationMark
    Delay16
    WalkNormalSouth 2
    WalkNormalEast
    EndMovement

JubilifeCity_Movement_LookerWalkToPlayerZ759:
    FaceSouth
    EmoteExclamationMark
    Delay16
    WalkNormalSouth 3
    WalkNormalEast
    EndMovement

JubilifeCity_Movement_LookerWalkToPlayerZ760:
    FaceSouth
    EmoteExclamationMark
    Delay16
    WalkNormalSouth 4
    WalkNormalEast
    EndMovement

JubilifeCity_Movement_1158:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement

JubilifeCity_Movement_PlayerWalkToProfRowanX173:
    Delay8 2
    WalkNormalNorth
    WalkNormalEast 2
    WalkNormalNorth
    EndMovement

JubilifeCity_Movement_PlayerWalkToProfRowanX174:
    Delay8 2
    WalkNormalNorth
    WalkNormalEast
    WalkNormalNorth
    EndMovement

JubilifeCity_Movement_PlayerWalkToProfRowanX175:
    Delay8 2
    WalkNormalNorth 2
    WalkOnSpotNormalNorth
    EndMovement

JubilifeCity_Movement_PoketchCoPresidentWalkToPlayerX172:
    WalkNormalSouth 2
    WalkNormalWest 2
    WalkNormalSouth 2
    EndMovement

JubilifeCity_Movement_PoketchCoPresidentWalkToPlayerX173:
    WalkNormalSouth 2
    WalkNormalWest
    WalkNormalSouth 2
    EndMovement

JubilifeCity_Movement_PoketchCoPresidentWalkToPlayerX174:
    WalkNormalSouth 4
    EndMovement

JubilifeCity_Movement_PoketchCoPresidentWalkToPlayerX175:
    WalkNormalSouth 2
    WalkNormalEast
    WalkNormalSouth 2
    EndMovement

JubilifeCity_Movement_PoketchCoPresidentWalkToPlayerX176:
    WalkNormalSouth 2
    WalkNormalEast 2
    WalkNormalSouth 2
    EndMovement

JubilifeCity_Movement_LookerWalkOnSpotWestEast:
    WalkOnSpotNormalWest
    Delay8 2
    WalkOnSpotNormalEast
    EndMovement

JubilifeCity_Movement_CounterpartNoticePlayer:
    WalkNormalSouth 4
    EmoteExclamationMark
    Delay16
    EndMovement

JubilifeCity_Movement_CounterpartWalkToPlayerFirstArrival:
    WalkNormalSouth 3
    EndMovement

JubilifeCity_Movement_120C:
    WalkNormalWest
    EndMovement

JubilifeCity_Movement_LookerWalkWestWithPlayer:
    LockDir
    WalkNormalWest
    UnlockDir
    EndMovement

JubilifeCity_Movement_ProfRowanWalkOnSpotWest:
    WalkOnSpotFastWest
    EndMovement

JubilifeCity_Movement_122C:
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_GruntWalkOnSpotFastEast:
    WalkOnSpotFastEast 2
    EndMovement

JubilifeCity_Movement_123C:
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_PoketchCoPresidentLeaveNorthWestEast:
    WalkNormalNorth 9
    EndMovement

JubilifeCity_Movement_PlayerWatchPoketchCoPresidentLeaveNorthWestEast:
    Delay8
    WalkOnSpotNormalNorth
    EndMovement

JubilifeCity_Movement_PoketchCoPresidentLeaveSouth:
    WalkNormalWest
    WalkNormalNorth 9
    EndMovement

JubilifeCity_Movement_PlayerWatchPoketchCoPresidentLeaveSouth:
    Delay8
    WalkOnSpotNormalWest
    WalkOnSpotNormalNorth
    EndMovement

JubilifeCity_Movement_LookerWalkBackZ757:
    WalkNormalNorth
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_LookerWalkBackZ758:
    WalkNormalNorth 2
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_LookerWalkBackZ759:
    WalkNormalNorth 3
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_LookerWalkBackZ760:
    WalkNormalNorth 4
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_LookerWalkAround:
    WalkOnSpotFastWest
    Delay8 2
    WalkOnSpotFastSouth
    Delay8
    WalkSlowWest
    WalkFastWest 5
    WalkOnSpotFastEast
    Delay8
    WalkOnSpotFastNorth
    Delay8
    EndMovement

JubilifeCity_Movement_LookerWalkEast:
    WalkSlowEast
    WalkFastEast 2
    EndMovement

JubilifeCity_Movement_CounterpartWalkToLooker:
    WalkNormalNorth 2
    EndMovement

JubilifeCity_Movement_PlayerWalkToLooker:
    WalkNormalNorth 2
    WalkNormalEast
    WalkNormalNorth
    EndMovement

JubilifeCity_Movement_LookerNoticePlayerAndCounterpart:
    WalkOnSpotFastSouth
    EmoteExclamationMark
    EndMovement

JubilifeCity_Movement_CounterpartWalkOnSpotNorth:
    WalkOnSpotNormalNorth
    EndMovement

JubilifeCity_Movement_LookerWalkWestEastSouth:
    WalkOnSpotFastWest
    Delay8
    WalkOnSpotFastEast
    Delay8 2
    WalkOnSpotFastSouth
    EndMovement

JubilifeCity_Movement_CounterpartWatchLookerLeave:
    WalkOnSpotNormalEast
    Delay8 4
    WalkOnSpotNormalNorth
    EndMovement

JubilifeCity_Movement_PlayerWatchLookerLeave:
    Delay8
    WalkOnSpotNormalEast
    Delay8 3
    WalkOnSpotNormalNorth
    EndMovement

JubilifeCity_Movement_LookerLeaveFistArrival:
    WalkFastEast 3
    WalkOnSpotFastWest
    Delay8
    WalkSlowNorth
    WalkFastNorth 7
    EndMovement

JubilifeCity_Movement_CounterpartWalkToTrainersSchool:
    WalkNormalSouth
    WalkNormalWest 2
    EndMovement

JubilifeCity_Movement_PlayerWatchCounterpartWalkToTrainersSchool:
    Delay4
    WalkOnSpotNormalWest
    EndMovement

JubilifeCity_Movement_CounterpartWalkBackFromTrainersSchool:
    WalkNormalNorth
    WalkNormalEast 2
    EndMovement

JubilifeCity_Movement_1380:
    WalkNormalSouth 9
    EndMovement

JubilifeCity_Movement_PlayerWatchCounterpartLeave:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_1394:
    WalkOnSpotNormalWest
    EndMovement

JubilifeCity_Movement_139C:
    WalkNormalWest
    EndMovement

JubilifeCity_Movement_PlayerWalkToGrunt:
    WalkNormalWest
    WalkOnSpotNormalNorth
    EndMovement

JubilifeCity_Movement_13B0:
    WalkOnSpotNormalEast
    EndMovement

JubilifeCity_Movement_Grunt1Leave:
    WalkFastNorth 9
    EndMovement

JubilifeCity_Movement_Grunt2Leave:
    WalkFastNorth 10
    EndMovement

JubilifeCity_Movement_13C8:
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_CounterpartWalkToPlayerAfterGalacticBattle:
    WalkNormalWest
    WalkNormalSouth
    EndMovement

JubilifeCity_Movement_13DC:
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_CounterpartWalkNorthX173:
    WalkNormalEast
    WalkNormalNorth 18
    EndMovement

JubilifeCity_Movement_PlayerWalkNorthX173:
    WalkNormalNorth
    WalkNormalEast
    WalkNormalNorth 17
    EndMovement

JubilifeCity_Movement_1400:
    WalkNormalNorth 18
    EndMovement

JubilifeCity_Movement_1408:
    WalkNormalNorth 18
    EndMovement

JubilifeCity_Movement_CounterpartWalkNorthX175:
    WalkNormalWest
    WalkNormalNorth 18
    EndMovement

JubilifeCity_Movement_PlayerWalkNorthX175:
    WalkNormalNorth
    WalkNormalWest
    WalkNormalNorth 17
    EndMovement

JubilifeCity_Movement_142C:
    WalkNormalEast
    WalkNormalSouth 9
    EndMovement

JubilifeCity_Movement_1438:
    WalkNormalSouth 9
    EndMovement

JubilifeCity_Movement_1440:
    Delay8
    WalkOnSpotNormalEast
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

JubilifeCity_Movement_CollectorWalkToPlayer:
    WalkNormalNorth 8
    EndMovement

JubilifeCity_Movement_CollectorLeave:
    WalkNormalSouth 8
    EndMovement
