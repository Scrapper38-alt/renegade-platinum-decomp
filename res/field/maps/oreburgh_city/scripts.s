#include "macros/scrcmd.inc"
#include "res/text/bank/oreburgh_city.h"
#include "res/field/maps/locals/oreburgh_city.h"

    ScriptEntry OreburghCity_Rival
    ScriptEntry OreburghCity_Youngster
    ScriptEntry OreburghCity_CoordEvent_Youngster
    ScriptEntry OreburghCity_CoordEvent_Rival
    ScriptEntry OreburghCity_Hiker
    ScriptEntry OreburghCity_Worker1
    ScriptEntry OreburghCity_Worker2
    ScriptEntry OreburghCity_Worker3
    ScriptEntry OreburghCity_Worker4
    ScriptEntry OreburghCity_BattleGirl1
    ScriptEntry OreburghCity_SchoolKidF
    ScriptEntry OreburghCity_Guitarist
    ScriptEntry OreburghCity_PokefanF
    ScriptEntry OreburghCity_Camper
    ScriptEntry OreburghCity_MapSignpost
    ScriptEntry OreburghCity_GymSignpost
    ScriptEntry OreburghCity_SignboardOreburghMiningMuseum
    ScriptEntry OreburghCity_SignboardOreburghMine
    ScriptEntry OreburghCity_Machop1
    ScriptEntry OreburghCity_BattleGirl2
    ScriptEntry OreburghCity_Machop3
    ScriptEntry OreburghCity_Machop2
    ScriptEntryEnd


OreburghCity_Rival:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_TALKED_TO_OREBURGH_CITY_RIVAL, OreburghCity_GymLeaderWentDownToTheMine
    BufferRivalName 0
    BufferPlayerName 1
    Message OreburghCity_Text_GymLeadersGoneOffToTheMine
    WaitButton
    SetFlag FLAG_TALKED_TO_OREBURGH_CITY_RIVAL
    CloseMessage
    ReleaseAll
    End

OreburghCity_Youngster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckBadgeAcquired BADGE_ID_COAL, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, OreburghCity_Script_0339
    GoToIfSet FLAG_ROARK_RETURNED_TO_OREBURGH_GYM, OreburghCity_Script_0344
    Message OreburghCity_Text_IsThatGuyYourFriend
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCity_CoordEvent_Rival:
    LockAll
    ClearFlag FLAG_HIDE_OREBURGH_CITY_RIVAL
    SetObjectEventMovementType LOCALID_RIVAL, MOVEMENT_TYPE_LOOK_WEST
    SetObjectEventDir LOCALID_RIVAL, DIR_WEST
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x02EC, OreburghCity_RivalRunIntoPlayerZ748
    GoToIfEq VAR_0x8005, 0x02ED, OreburghCity_RivalRunIntoPlayerZ749
    GoToIfEq VAR_0x8005, 0x02EE, OreburghCity_RivalRunIntoPlayerZ750
    GoTo OreburghCity_RivalRunIntoPlayerZ751

    NPCMessage OreburghCity_Text_UpAheadTheresAHugeMountain
    End

OreburghCity_Hiker:
    NPCMessage OreburghCity_Text_UpAheadTheresAHugeMountain
    End

OreburghCity_Worker1:
    NPCMessage OreburghCity_Text_TheseVentsExchangeAirDownBelow
    End

OreburghCity_Worker2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_OREBURGH_CITY_SUPER_POTION, OreburghCity_Script_03DF
    Message OreburghCity_Text_HereTakeOneOfThese
    SetVarFromValue VAR_0x8004, 26
    SetVarFromValue VAR_0x8005, 1
    CanFitItem 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, OreburghCity_Script_03EA
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_OREBURGH_CITY_SUPER_POTION
    GoTo OreburghCity_Script_03DF

    NPCMessage OreburghCity_Text_ThisPileIsCalledASlagHeap
    End

OreburghCity_Worker3:
    NPCMessage OreburghCity_Text_ThisPileIsCalledASlagHeap
    End

OreburghCity_Worker4:
    NPCMessage OreburghCity_Text_ChopChopAwayOnRocks
    End

OreburghCity_CoordEvent_Youngster:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x02EC, OreburghCity_Script_03F4
    GoToIfEq VAR_0x8005, 0x02ED, OreburghCity_Script_040C
    GoToIfEq VAR_0x8005, 0x02EE, OreburghCity_Script_0424
    GoTo OreburghCity_Script_043C

    NPCMessage OreburghCity_Text_Imported_049
    End

OreburghCity_BattleGirl1:
    NPCMessage OreburghCity_Text_Imported_049
    End

OreburghCity_SchoolKidF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_ROARK_RETURNED_TO_OREBURGH_GYM, OreburghCity_Script_0454
    Message OreburghCity_Text_GymLeaderWentOffToWork
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCity_Guitarist:
    NPCMessage OreburghCity_Text_HaveYouSeenTheVents
    End

OreburghCity_PokefanF:
    NPCMessage OreburghCity_Text_EveryonesProudOfTheMine
    End

OreburghCity_Camper:
    NPCMessage OreburghCity_Text_ImTheCenterOfAttention
    End

OreburghCity_MapSignpost:
    DrawSignpostInstantMessage OreburghCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

OreburghCity_GymSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage OreburghCity_Text_SignPokemonGym, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

OreburghCity_SignboardOreburghMiningMuseum:
    ShowLandmarkSign OreburghCity_Text_SignOreburghMiningMuseum
    End

OreburghCity_SignboardOreburghMine:
    ShowLandmarkSign OreburghCity_Text_SignOreburghMine
    End

OreburghCity_Machop1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    WaitSE SE_CONFIRM_sseq_3
    PlayCry SPECIES_MACHOP, 0
    Message OreburghCity_Text_MachopCryMachoChopo
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCity_BattleGirl2:
    NPCMessage OreburghCity_Text_ThatsWhatFossilsAre
    End

OreburghCity_Machop3:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    WaitSE SE_CONFIRM_sseq_3
    PlayCry SPECIES_MACHOP, 0
    Message OreburghCity_Text_MachopCryPigyooh
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCity_Machop2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    WaitSE SE_CONFIRM_sseq_3
    PlayCry SPECIES_MACHOP, 0
    Message OreburghCity_Text_MachopCryGwoohGogogooh
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCity_GymLeaderWentDownToTheMine:
    BufferRivalName 0
    Message OreburghCity_Text_GymLeaderWentDownToTheMine
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCity_Script_0339:
    Message OreburghCity_Text_CanISeeYourTrainerCase
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCity_Script_0344:
    Message OreburghCity_Text_TheGymLeadersWaitingForYou
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCity_RivalRunIntoPlayerZ748:
    SetObjectEventPos LOCALID_RIVAL, 0x010F, 0x02EC
    AddObject 3
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerGetPushedByRival
    ApplyMovement LOCALID_RIVAL, OreburghCity_Movement_RivalRunIntoPlayer
    WaitMovement
    GoTo OreburghCity_Script_045F

OreburghCity_RivalRunIntoPlayerZ749:
    SetObjectEventPos LOCALID_RIVAL, 0x010F, 0x02ED
    AddObject 3
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerGetPushedByRival
    ApplyMovement LOCALID_RIVAL, OreburghCity_Movement_RivalRunIntoPlayer
    WaitMovement
    GoTo OreburghCity_Script_045F

OreburghCity_RivalRunIntoPlayerZ750:
    SetObjectEventPos LOCALID_RIVAL, 0x010F, 0x02EE
    AddObject 3
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerGetPushedByRival
    ApplyMovement LOCALID_RIVAL, OreburghCity_Movement_RivalRunIntoPlayer
    WaitMovement
    GoTo OreburghCity_Script_045F

OreburghCity_RivalRunIntoPlayerZ751:
    SetObjectEventPos LOCALID_RIVAL, 0x010F, 0x02EF
    AddObject 3
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerGetPushedByRival
    ApplyMovement LOCALID_RIVAL, OreburghCity_Movement_RivalRunIntoPlayer
    WaitMovement
    GoTo OreburghCity_Script_045F

OreburghCity_Script_03DF:
    Message OreburghCity_Text_PutsASmileOnMyFace
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCity_Script_03EA:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

OreburghCity_Script_03F4:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerWalkOnSpotSouth
    ApplyMovement LOCALID_YOUNGSTER, OreburghCity_Movement_YoungsterWalkToPlayerZ748
    WaitMovement
    GoTo OreburghCity_Script_04C6

OreburghCity_Script_040C:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerWalkOnSpotSouth
    ApplyMovement LOCALID_YOUNGSTER, OreburghCity_Movement_YoungsterWalkToPlayerZ749
    WaitMovement
    GoTo OreburghCity_Script_04C6

OreburghCity_Script_0424:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerWalkOnSpotSouth
    ApplyMovement LOCALID_YOUNGSTER, OreburghCity_Movement_YoungsterWalkToPlayerZ750
    WaitMovement
    GoTo OreburghCity_Script_04C6

OreburghCity_Script_043C:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerWalkOnSpotSouth
    ApplyMovement LOCALID_YOUNGSTER, OreburghCity_Movement_YoungsterWalkToPlayerZ751
    WaitMovement
    GoTo OreburghCity_Script_04C6

OreburghCity_Script_0454:
    Message OreburghCity_Text_GymLeaderIsSafetySupervisor
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCity_Script_045F:
    PlaySE SEQ_SE_DP_WALL_HIT2_sseq
    Message OreburghCity_Text_BigThud
    CloseMessage
    CallCommonScript CommonScript_SetRivalBGM
    BufferRivalName 0
    BufferPlayerName 1
    Message OreburghCity_Text_EternaCityNextPlaceWithAGym
    CloseMessage
    ApplyMovement LOCALID_RIVAL, OreburghCity_Movement_RivalWalkOnSpotEast
    WaitMovement
    Message OreburghCity_Text_CantGoToRoute207WithoutBicycle
    ApplyMovement LOCALID_RIVAL, OreburghCity_Movement_RivalWalkOnSpotWest
    WaitMovement
    Message OreburghCity_Text_NextStopTheEternaGymBadge
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x02EC, OreburghCity_Script_051E
    GoToIfEq VAR_0x8005, 0x02ED, OreburghCity_Script_0536
    GoToIfEq VAR_0x8005, 0x02EE, OreburghCity_Script_054E
    GoTo OreburghCity_Script_0566

OreburghCity_Script_04C6:
    Message OreburghCity_Text_IllTakeYouToTheGym
    SetVarFromValue VAR_0x8004, 110
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message OreburghCity_Text_Imported_050
    CloseMessage
    CallCommonScript CommonScript_SetFollowMeBGM
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x02EC, OreburghCity_Script_057E
    GoToIfEq VAR_0x8005, 0x02ED, OreburghCity_Script_0596
    GoToIfEq VAR_0x8005, 0x02EE, OreburghCity_Script_05AE
    GoToIfEq VAR_0x8005, 0x02EF, OreburghCity_Script_05C6
    End

OreburghCity_Script_051E:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_0674
    ApplyMovement LOCALID_RIVAL, OreburghCity_Movement_RivalLeaveZ748
    WaitMovement
    GoTo OreburghCity_RemoveRival

OreburghCity_Script_0536:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_0690
    ApplyMovement LOCALID_RIVAL, OreburghCity_Movement_RivalLeaveZ749
    WaitMovement
    GoTo OreburghCity_RemoveRival

OreburghCity_Script_054E:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_06B4
    ApplyMovement LOCALID_RIVAL, OreburghCity_Movement_RivalLeaveZ750
    WaitMovement
    GoTo OreburghCity_RemoveRival

OreburghCity_Script_0566:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_06D0
    ApplyMovement LOCALID_RIVAL, OreburghCity_Movement_RivalLeaveZ751
    WaitMovement
    GoTo OreburghCity_RemoveRival

OreburghCity_Script_057E:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerWalkToTheGymZ748
    ApplyMovement LOCALID_YOUNGSTER, OreburghCity_Movement_YoungsterWalkToTheGymZ748
    WaitMovement
    GoTo OreburghCity_HuhTheresSomeoneThere

OreburghCity_Script_0596:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerWalkToTheGymZ749
    ApplyMovement LOCALID_YOUNGSTER, OreburghCity_Movement_YoungsterWalkToTheGymZ749
    WaitMovement
    GoTo OreburghCity_HuhTheresSomeoneThere

OreburghCity_Script_05AE:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerWalkToTheGymZ750
    ApplyMovement LOCALID_YOUNGSTER, OreburghCity_Movement_YoungsterWalkToTheGymZ750
    WaitMovement
    GoTo OreburghCity_HuhTheresSomeoneThere

OreburghCity_Script_05C6:
    ApplyMovement LOCALID_PLAYER, OreburghCity_Movement_PlayerWalkToTheGymZ751
    ApplyMovement LOCALID_YOUNGSTER, OreburghCity_Movement_YoungsterWalkToTheGymZ751
    WaitMovement
    GoTo OreburghCity_HuhTheresSomeoneThere

OreburghCity_RemoveRival:
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_RIVAL
    CallCommonScript CommonScript_FadeToDefaultMusic_2
    SetVarFromValue VAR_OREBURGH_CITY_STATE, 3
    ReleaseAll
    End

OreburghCity_HuhTheresSomeoneThere:
    Message OreburghCity_Text_HuhTheresSomeoneThere
    WaitButton
    CloseMessage
    CallCommonScript CommonScript_FadeToDefaultMusic_3
    SetVarFromValue VAR_OREBURGH_CITY_STATE, 1
    ReleaseAll
    End

    .balign 4, 0


OreburghCity_Movement_PlayerGetPushedByRival:
    Delay4 7
    LockDir
    WalkFastWest
    UnlockDir
    FaceEast
    EndMovement

OreburghCity_Movement_RivalRunIntoPlayer:
    WalkFastWest 9
    EndMovement

OreburghCity_Movement_PlayerWalkOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

OreburghCity_Movement_YoungsterWalkToPlayerZ748:
    EmoteExclamationMark
    WalkNormalNorth 3
    EndMovement

OreburghCity_Movement_YoungsterWalkToPlayerZ749:
    EmoteExclamationMark
    WalkNormalNorth 2
    EndMovement

OreburghCity_Movement_YoungsterWalkToPlayerZ750:
    EmoteExclamationMark
    WalkNormalNorth
    EndMovement

OreburghCity_Movement_YoungsterWalkToPlayerZ751:
    EmoteExclamationMark
    WalkOnSpotNormalNorth
    EndMovement

OreburghCity_Movement_RivalWalkOnSpotEast:
    WalkOnSpotNormalEast
    EndMovement

OreburghCity_Movement_RivalWalkOnSpotWest:
    WalkOnSpotNormalWest
    EndMovement

OreburghCity_Movement_0674:
    WalkOnSpotNormalSouth
    WalkOnSpotNormalWest
    EndMovement

OreburghCity_Movement_RivalLeaveZ748:
    WalkFastSouth
    WalkFastWest 4
    WalkOnSpotFastWest
    EndMovement

OreburghCity_Movement_0690:
    WalkOnSpotNormalSouth
    WalkOnSpotNormalWest
    EndMovement

OreburghCity_Movement_RivalLeaveZ749:
    WalkFastSouth
    WalkFastWest 3
    WalkFastNorth
    WalkFastWest
    WalkOnSpotFastWest
    EndMovement

OreburghCity_Movement_06B4:
    WalkOnSpotNormalNorth
    WalkOnSpotNormalWest
    EndMovement

OreburghCity_Movement_RivalLeaveZ750:
    WalkFastNorth
    WalkFastWest 4
    WalkOnSpotFastWest
    EndMovement

OreburghCity_Movement_06D0:
    WalkOnSpotNormalNorth
    WalkOnSpotNormalWest
    EndMovement

OreburghCity_Movement_RivalLeaveZ751:
    WalkFastNorth
    WalkFastWest 3
    WalkFastNorth
    WalkFastWest
    WalkOnSpotFastWest
    EndMovement

OreburghCity_Movement_PlayerWalkToTheGymZ748:
    WalkNormalSouth
    WalkNormalEast
    WalkNormalSouth 10
    WalkNormalEast 12
    EndMovement

OreburghCity_Movement_YoungsterWalkToTheGymZ748:
    WalkNormalEast
    WalkNormalSouth 10
    WalkNormalEast 13
    WalkOnSpotNormalWest
    EndMovement

OreburghCity_Movement_PlayerWalkToTheGymZ749:
    WalkNormalSouth
    WalkNormalEast
    WalkNormalSouth 9
    WalkNormalEast 12
    EndMovement

OreburghCity_Movement_YoungsterWalkToTheGymZ749:
    WalkNormalEast
    WalkNormalSouth 9
    WalkNormalEast 13
    WalkOnSpotNormalWest
    EndMovement

OreburghCity_Movement_PlayerWalkToTheGymZ750:
    WalkNormalSouth
    WalkNormalEast
    WalkNormalSouth 8
    WalkNormalEast 12
    EndMovement

OreburghCity_Movement_YoungsterWalkToTheGymZ750:
    WalkNormalEast
    WalkNormalSouth 8
    WalkNormalEast 13
    WalkOnSpotNormalWest
    EndMovement

OreburghCity_Movement_PlayerWalkToTheGymZ751:
    WalkNormalSouth
    WalkNormalEast
    WalkNormalSouth 7
    WalkNormalEast 12
    EndMovement

OreburghCity_Movement_YoungsterWalkToTheGymZ751:
    WalkNormalEast
    WalkNormalSouth 7
    WalkNormalEast 13
    WalkOnSpotNormalWest
    EndMovement
