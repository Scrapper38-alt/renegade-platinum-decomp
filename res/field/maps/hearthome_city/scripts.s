#include "macros/scrcmd.inc"
#include "res/text/bank/hearthome_city.h"
#include "res/field/maps/locals/hearthome_city.h"
#include "generated/goods.h"

    ScriptEntry HearthomeCity_OnTransition
    ScriptEntry HearthomeCity_PokefanM2
    ScriptEntry HearthomeCity_Hiker2
    ScriptEntry HearthomeCity_Hiker3
    ScriptEntry HearthomeCity_PokefanM1
    ScriptEntry HearthomeCity_PokemonBreederM1
    ScriptEntry HearthomeCity_BattleGirl1
    ScriptEntry HearthomeCity_BattleGirl2
    ScriptEntry HearthomeCity_Hiker1
    ScriptEntry HearthomeCity_Pachirisu
    ScriptEntry HearthomeCity_Fisherman
    ScriptEntry HearthomeCity_PokemonBreederF1
    ScriptEntry HearthomeCity_PokefanF
    ScriptEntry HearthomeCity_BabyInPram1
    ScriptEntry HearthomeCity_MrGoods
    ScriptEntry HearthomeCity_Artist
    ScriptEntry HearthomeCity_PokemonBreederM2
    ScriptEntry HearthomeCity_BabyInPram2
    ScriptEntry HearthomeCity_BlackBelt1
    ScriptEntry HearthomeCity_PokemonBreederF2
    ScriptEntry HearthomeCity_CoordEvent_BunearyAndKeira
    ScriptEntry HearthomeCity_MapSignpost
    ScriptEntry HearthomeCity_GymSignpost
    ScriptEntry HearthomeCity_SignboardPokemonContestHall
    ScriptEntry HearthomeCity_SignboardPokemonFanClub
    ScriptEntry HearthomeCity_ArrowSignpostWest
    ScriptEntry HearthomeCity_ArrowSignpostEast
    ScriptEntry HearthomeCity_SignboardAmitySquareWestGate
    ScriptEntry HearthomeCity_SignboardAmitySquareEastGate
    ScriptEntry HearthomeCity_SignboardPoffinHouse
    ScriptEntry HearthomeCity_GymGuide
    ScriptEntry HearthomeCity_BlackBelt2
    ScriptEntryEnd


HearthomeCity_OnTransition:
    End

HearthomeCity_PokefanM2:
    NPCMessage HearthomeCity_Text_FoundAnEggAtDayCare
    End

HearthomeCity_Hiker2:
    NPCMessage HearthomeCity_Text_EggsInJohtoToo
    End

HearthomeCity_Hiker3:
    NPCMessage HearthomeCity_Text_SometimesEggsAtDayCare
    End

HearthomeCity_PokefanM1:
    NPCMessage HearthomeCity_Text_EitherTheGymOrAContest
    End

HearthomeCity_PokemonBreederM1:
    NPCMessage HearthomeCity_Text_PeopleUnburdenThemselves
    End

HearthomeCity_BattleGirl1:
    NPCMessage HearthomeCity_Text_ICantDecideWhatAccessories
    End

HearthomeCity_BattleGirl2:
    NPCMessage HearthomeCity_Text_UsedFireStoneToEvolve
    End

HearthomeCity_Hiker1:
    NPCMessage HearthomeCity_Text_StrollWithPachirisu
    End

HearthomeCity_Pachirisu:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    WaitSE SE_CONFIRM_sseq_3
    PlayCry SPECIES_PACHIRISU, 0
    Message HearthomeCity_Text_PachirisuCryKyukyuuh
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Fisherman:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_MAP_LOCAL_0x01, HearthomeCity_Script_045C
    Message HearthomeCity_Text_ShowYouToContestHall
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, HearthomeCity_Script_0467
    Message HearthomeCity_Text_PleaseFollowMe
    CloseMessage
    WaitTime 15, VAR_RESULT
    GetPlayerDir VAR_0x8004
    GoToIfEq VAR_0x8004, 0, HearthomeCity_Script_0472
    GoToIfEq VAR_0x8004, 1, HearthomeCity_Script_048A
    GoToIfEq VAR_0x8004, 2, HearthomeCity_Script_04A2
    GoToIfEq VAR_0x8004, 3, HearthomeCity_Script_04BA
    End

HearthomeCity_PokemonBreederF1:
    NPCMessage HearthomeCity_Text_INoticeThingsLikeStairs
    End

HearthomeCity_PokefanF:
    NPCMessage HearthomeCity_Text_HowManyPokemonAreThere
    End

HearthomeCity_BabyInPram1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message HearthomeCity_Text_Apapapu
    WaitButton
    CloseMessage
    ReleaseAll
    End

HearthomeCity_MrGoods:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message HearthomeCity_Text_TheyCallMeMrGoods
    Message HearthomeCity_Text_Hmhmhmhm
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_GLOBE, HearthomeCity_Script_04E1
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_GYM_STATUE, HearthomeCity_Script_04E1
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_CUTE_CUP, HearthomeCity_Script_04E1
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_COOL_CUP, HearthomeCity_Script_04E1
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_BEAUTY_CUP, HearthomeCity_Script_04E1
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_TOUGH_CUP, HearthomeCity_Script_04E1
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_CLEVER_CUP, HearthomeCity_Script_04E1
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_BLUE_CRYSTAL, HearthomeCity_Script_04E1
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_PINK_CRYSTAL, HearthomeCity_Script_04E1
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_RED_CRYSTAL, HearthomeCity_Script_04E1
    GoToIfUnset FLAG_RECEIVED_HEARTHOME_CITY_YELLOW_CRYSTAL, HearthomeCity_Script_04E1
    SetFlag FLAG_RECEIVED_ALL_HEARTHOME_CITY_GOODS
    GoTo HearthomeCity_Script_081D

    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_GLOBE, HearthomeCity_Script_0529
    GoToIfUnset FLAG_CONNECTED_TO_WIFI, HearthomeCity_Script_0529
    Message HearthomeCity_Text_YourAdventureHasGoneGlobal
    SetVarFromValue VAR_0x8004, 46
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_GLOBE
    CloseMessage
    ReleaseAll
    End

HearthomeCity_PokemonBreederM2:
    NPCMessage HearthomeCity_Text_WhatWillMyChildBefriend
    End

HearthomeCity_BabyInPram2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message HearthomeCity_Text_PapaMama
    WaitButton
    CloseMessage
    ReleaseAll
    End

HearthomeCity_BlackBelt1:
    NPCMessage HearthomeCity_Text_ILivedInTotalSeclusion
    End

HearthomeCity_PokemonBreederF2:
    NPCMessage HearthomeCity_Text_IdLikeToLiveInHearthome
    End

HearthomeCity_CoordEvent_BunearyAndKeira:
    LockAll
    ApplyMovement LOCALID_PLAYER, HearthomeCity_Movement_PlayerExclamationMark
    WaitMovement
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x02D5, HearthomeCity_SetBunearyAndKeiraPositionsZ725
    GoToIfEq VAR_0x8005, 0x02D6, HearthomeCity_SetBunearyAndKeiraPositionsZ726
    GoToIfEq VAR_0x8005, 0x02D7, HearthomeCity_SetBunearyAndKeiraPositionsZ727
    GoToIfEq VAR_0x8005, 0x02D8, HearthomeCity_SetBunearyAndKeiraPositionsZ728
    GoToIfEq VAR_0x8005, 0x02D9, HearthomeCity_SetBunearyAndKeiraPositionsZ729
    End

HearthomeCity_MapSignpost:
    DrawSignpostInstantMessage HearthomeCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

HearthomeCity_GymSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage HearthomeCity_Text_SignPokemonGym, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

HearthomeCity_SignboardPokemonContestHall:
    ShowLandmarkSign HearthomeCity_Text_SignPokemonContestHall
    End

HearthomeCity_SignboardPokemonFanClub:
    ShowLandmarkSign HearthomeCity_Text_SignPokemonFanClub
    End

HearthomeCity_ArrowSignpostWest:
    ShowArrowSign HearthomeCity_Text_SignRt208Rt212
    End

HearthomeCity_ArrowSignpostEast:
    ShowArrowSign HearthomeCity_Text_SignRt209SolaceonTown
    End

HearthomeCity_SignboardAmitySquareWestGate:
    ShowLandmarkSign HearthomeCity_Text_SignAmitySquareWestGate
    End

HearthomeCity_SignboardAmitySquareEastGate:
    ShowLandmarkSign HearthomeCity_Text_SignAmitySquareEastGate
    End

HearthomeCity_SignboardPoffinHouse:
    ShowLandmarkSign HearthomeCity_Text_SignPoffinHouse
    End

HearthomeCity_GymGuide:
    NPCMessage HearthomeCity_Text_ComeBackAnotherTime
    End

HearthomeCity_Artist:
    NPCMessage HearthomeCity_Text_ThisPlaceIsBeautiful
    End

HearthomeCity_BlackBelt2:
    NPCMessage HearthomeCity_Text_UsedVsSeekerALot
    End

HearthomeCity_Script_045C:
    Message HearthomeCity_Text_ItMakesMeHappy
    WaitButton
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_0467:
    Message HearthomeCity_Text_IDoApologize
    WaitButton
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_0472:
    ApplyMovement LOCALID_FISHERMAN, HearthomeCity_Movement_FishermanWalkToContestHallNorthSouthWest
    ApplyMovement LOCALID_PLAYER, HearthomeCity_Movement_PlayerWalkToContestHallNorth
    WaitMovement
    GoTo HearthomeCity_ThisIsTheContestHall

HearthomeCity_Script_048A:
    ApplyMovement LOCALID_FISHERMAN, HearthomeCity_Movement_FishermanWalkToContestHallNorthSouthWest
    ApplyMovement LOCALID_PLAYER, HearthomeCity_Movement_PlayerWalkToContestHallSouth
    WaitMovement
    GoTo HearthomeCity_ThisIsTheContestHall

HearthomeCity_Script_04A2:
    ApplyMovement LOCALID_FISHERMAN, HearthomeCity_Movement_FishermanWalkToContestHallNorthSouthWest
    ApplyMovement LOCALID_PLAYER, HearthomeCity_Movement_PlayerWalkToContestHallWest
    WaitMovement
    GoTo HearthomeCity_ThisIsTheContestHall

HearthomeCity_Script_04BA:
    ApplyMovement LOCALID_FISHERMAN, HearthomeCity_Movement_FishermanWalkToContestHallEast
    ApplyMovement LOCALID_PLAYER, HearthomeCity_Movement_PlayerWalkToContestHallEast
    WaitMovement
    GoTo HearthomeCity_ThisIsTheContestHall

HearthomeCity_ThisIsTheContestHall:
    SetFlag FLAG_MAP_LOCAL_0x01
    Message HearthomeCity_Text_ThisIsTheContestHall
    WaitButton
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_04E1:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_GLOBE, HearthomeCity_Script_0529
    GoToIfUnset FLAG_CONNECTED_TO_WIFI, HearthomeCity_Script_0529
    Message HearthomeCity_Text_YourAdventureHasGoneGlobal
    SetVarFromValue VAR_0x8004, 46
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_GLOBE
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_0529:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_GYM_STATUE, HearthomeCity_Script_0577
    CountBadgesAcquired VAR_RESULT
    CompareVarToValue VAR_RESULT, 8
    GoToIf 0, HearthomeCity_Script_0577
    Message HearthomeCity_Text_ConqueredAllGyms
    SetVarFromValue VAR_0x8004, 47
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_GYM_STATUE
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_0577:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_CUTE_CUP, HearthomeCity_Script_05BF
    GoToIfUnset FLAG_CONTEST_MASTER_CUTE, HearthomeCity_Script_05BF
    Message HearthomeCity_Text_ConqueredMasterRankCuteContest
    SetVarFromValue VAR_0x8004, 72
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_CUTE_CUP
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_05BF:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_COOL_CUP, HearthomeCity_Script_0607
    GoToIfUnset FLAG_CONTEST_MASTER_COOL, HearthomeCity_Script_0607
    Message HearthomeCity_Text_ConqueredMasterRankCoolContest
    SetVarFromValue VAR_0x8004, 73
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_COOL_CUP
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_0607:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_BEAUTY_CUP, HearthomeCity_Script_064F
    GoToIfUnset FLAG_CONTEST_MASTER_BEAUTY, HearthomeCity_Script_064F
    Message HearthomeCity_Text_ConqueredMasterRankBeautyContest
    SetVarFromValue VAR_0x8004, 74
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_BEAUTY_CUP
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_064F:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_TOUGH_CUP, HearthomeCity_Script_0697
    GoToIfUnset FLAG_CONTEST_MASTER_TOUGH, HearthomeCity_Script_0697
    Message HearthomeCity_Text_ConqueredMasterRankToughContest
    SetVarFromValue VAR_0x8004, 75
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_TOUGH_CUP
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_0697:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_CLEVER_CUP, HearthomeCity_Script_06DF
    GoToIfUnset FLAG_CONTEST_MASTER_SMART, HearthomeCity_Script_06DF
    Message HearthomeCity_Text_ConqueredMasterRankSmartContest
    SetVarFromValue VAR_0x8004, 76
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_CLEVER_CUP
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_06DF:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_BLUE_CRYSTAL, HearthomeCity_Script_072D
    GetUndergroundTalkCounter VAR_RESULT
    CompareVarToValue VAR_RESULT, 100
    GoToIf 0, HearthomeCity_Script_072D
    Message HearthomeCity_Text_YouveMetManyPeopleUnderground
    SetVarFromValue VAR_0x8004, 77
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_BLUE_CRYSTAL
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_072D:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_PINK_CRYSTAL, HearthomeCity_Script_077B
    GetUndergroundItemsGivenAway VAR_RESULT
    CompareVarToValue VAR_RESULT, 100
    GoToIf 0, HearthomeCity_Script_077B
    Message HearthomeCity_Text_YouveGivenAwayManyItemsUnderground
    SetVarFromValue VAR_0x8004, 78
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_PINK_CRYSTAL
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_077B:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_RED_CRYSTAL, HearthomeCity_Script_07C9
    GetUndergroundFossilsUnearthed VAR_RESULT
    CompareVarToValue VAR_RESULT, 100
    GoToIf 0, HearthomeCity_Script_07C9
    Message HearthomeCity_Text_YouveDugUpManyFossilsUnderground
    SetVarFromValue VAR_0x8004, 79
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_RED_CRYSTAL
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_07C9:
    GoToIfSet FLAG_RECEIVED_HEARTHOME_CITY_YELLOW_CRYSTAL, HearthomeCity_Script_0817
    GetUndergroundTrapsSet VAR_RESULT
    CompareVarToValue VAR_RESULT, 100
    GoToIf 0, HearthomeCity_Script_0817
    Message HearthomeCity_Text_YouveSetManyTrapsUnderground
    SetVarFromValue VAR_0x8004, 80
    SetVarFromValue VAR_0x8005, 1
    CheckHasRoomForGoodsInPC 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, HearthomeCity_Script_0828
    CallCommonScript CommonScript_SendToUndergroundPC
    SetFlag FLAG_RECEIVED_HEARTHOME_CITY_YELLOW_CRYSTAL
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_0817:
    GoTo HearthomeCity_Script_0833

HearthomeCity_Script_081D:
    Message HearthomeCity_Text_TalkToMeSomeOtherTime
    WaitButton
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_0828:
    Message HearthomeCity_Text_YourUndergroundPCIsFull
    WaitButton
    CloseMessage
    ReleaseAll
    End

HearthomeCity_Script_0833:
    Message HearthomeCity_Text_TalkToMeSomeOtherTime2
    WaitButton
    CloseMessage
    ReleaseAll
    End

HearthomeCity_SetBunearyAndKeiraPositionsZ725:
    SetObjectEventPos LOCALID_KEIRA, 0x01D7, 0x02D5
    SetObjectEventPos LOCALID_BUNEARY, 0x01D7, 0x02D5
    GoTo HearthomeCity_Script_08AC

HearthomeCity_SetBunearyAndKeiraPositionsZ726:
    SetObjectEventPos LOCALID_KEIRA, 0x01D7, 0x02D6
    SetObjectEventPos LOCALID_BUNEARY, 0x01D7, 0x02D6
    GoTo HearthomeCity_Script_08AC

HearthomeCity_SetBunearyAndKeiraPositionsZ727:
    SetObjectEventPos LOCALID_KEIRA, 0x01D7, 0x02D7
    SetObjectEventPos LOCALID_BUNEARY, 0x01D7, 0x02D7
    GoTo HearthomeCity_Script_08AC

HearthomeCity_SetBunearyAndKeiraPositionsZ728:
    SetObjectEventPos LOCALID_KEIRA, 0x01D7, 0x02D8
    SetObjectEventPos LOCALID_BUNEARY, 0x01D7, 0x02D8
    GoTo HearthomeCity_Script_08AC

HearthomeCity_SetBunearyAndKeiraPositionsZ729:
    SetObjectEventPos LOCALID_KEIRA, 0x01D7, 0x02D9
    SetObjectEventPos LOCALID_BUNEARY, 0x01D7, 0x02D9
    GoTo HearthomeCity_Script_08AC

HearthomeCity_Script_08AC:
    ClearFlag FLAG_HIDE_HEARTHOME_CITY_KEIRA
    ClearFlag FLAG_HIDE_HEARTHOME_CITY_BUNEARY
    AddObject 32
    AddObject 31
    ApplyMovement LOCALID_BUNEARY, HearthomeCity_Movement_BunearyEnter
    WaitMovement
    PlayCry SPECIES_HAPPINY, 0
    WaitCry
    ApplyMovement LOCALID_KEIRA, HearthomeCity_Movement_KeiraEnter
    WaitMovement
    Message HearthomeCity_Text_ThankGoodnessYoureHere
    Message HearthomeCity_Text_BackIntoThePokeBall
    PlayCry SPECIES_HAPPINY, 0
    WaitCry
    RemoveObject LOCALID_BUNEARY
    Message HearthomeCity_Text_ImKeira
    CloseMessage
    ApplyMovement LOCALID_KEIRA, HearthomeCity_Movement_KeiraLeave
    WaitMovement
    RemoveObject LOCALID_KEIRA
    SetVarFromValue VAR_HEARTHOME_CITY_STATE, 1
    ReleaseAll
    End

    .balign 4, 0


HearthomeCity_Movement_FishermanWalkToContestHallNorthSouthWest:
    WalkNormalWest 20
    WalkNormalNorth 13
    WalkNormalEast 12
    WalkNormalNorth 4
    WalkOnSpotNormalSouth
    EndMovement

HearthomeCity_Movement_FishermanWalkToContestHallEast:
    WalkNormalNorth
    WalkNormalWest 2
    WalkNormalSouth
    WalkNormalWest 18
    WalkNormalNorth 13
    WalkNormalEast 12
    WalkNormalNorth 4
    WalkOnSpotNormalSouth
    EndMovement

HearthomeCity_Movement_PlayerWalkToContestHallNorth:
    WalkNormalNorth
    WalkNormalWest 20
    WalkNormalNorth 13
    WalkNormalEast 12
    WalkNormalNorth 3
    EndMovement

HearthomeCity_Movement_PlayerWalkToContestHallSouth:
    WalkNormalSouth
    WalkNormalWest 20
    WalkNormalNorth 13
    WalkNormalEast 12
    WalkNormalNorth 3
    EndMovement

HearthomeCity_Movement_PlayerWalkToContestHallWest:
    WalkNormalWest
    WalkNormalWest 20
    WalkNormalNorth 13
    WalkNormalEast 12
    WalkNormalNorth 3
    EndMovement

HearthomeCity_Movement_PlayerWalkToContestHallEast:
    Delay8 2
    Delay4
    WalkOnSpotNormalWest
    WalkNormalWest 19
    WalkNormalNorth 13
    WalkNormalEast 12
    WalkNormalNorth 3
    EndMovement

HearthomeCity_Movement_PlayerExclamationMark:
    EmoteExclamationMark
    EndMovement

HearthomeCity_Movement_BunearyEnter:
    WalkFastWest 9
    EndMovement

HearthomeCity_Movement_KeiraEnter:
    WalkFastWest 8
    EndMovement

HearthomeCity_Movement_KeiraLeave:
    WalkNormalEast 8
    EndMovement
