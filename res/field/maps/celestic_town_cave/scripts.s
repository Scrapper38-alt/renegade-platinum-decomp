#include "macros/scrcmd.inc"
#include "res/text/bank/celestic_town_cave.h"
#include "res/field/maps/locals/celestic_town_cave.h"

    ScriptEntry CelesticTownCave_Painting
    ScriptEntry CelesticTownCave_Cyrus
    ScriptEntry CelesticTownCave_Elder
    ScriptEntry CelesticTownCave_DragonMaster
    ScriptEntryEnd


CelesticTownCave_Painting:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet FLAG_ARRESTED_CHARON_STARK_MOUNTAIN, CelesticTownCave_Script_023B
    GoTo CelesticTownCave_ExaminePainting

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message CelesticTownCave_Text_WellChallengeMe
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_Script_038B
    Message CelesticTownCave_Text_ErrorOfYourWays
    CloseMessage
    StartTrainerBattle 0x0391, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CelesticTownCave_Script_0396
    Call CelesticTownCave_Script_039C
    ReleaseAll
    End

CelesticTownCave_Cyrus:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message CelesticTownCave_Text_WellChallengeMe
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_Script_038B
    Message CelesticTownCave_Text_ErrorOfYourWays
    CloseMessage
    StartTrainerBattle 0x0391, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CelesticTownCave_Script_0396
    Call CelesticTownCave_Script_039C
    ReleaseAll
    End

CelesticTownCave_Elder:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message CelesticTownCave_Text_WeValueMemories
    WaitButton
    CloseMessage
    ReleaseAll
    End

CelesticTownCave_DragonMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_RIVAL_FIGHT_AREA_CHIMCHAR, CelesticTownCave_Script_07A6
    Message CelesticTownCave_Text_Imported_024
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_Script_07B1
    GoTo CelesticTownCave_Script_07D9

    GoToIfSet FLAG_TALKED_TO_CELESTIC_TOWN_CAVE_CYNTHIA, CelesticTownCave_ExaminePainting
    SetFlag FLAG_TALKED_TO_CELESTIC_TOWN_CAVE_CYNTHIA
    ClearFlag FLAG_HIDE_CELESTIC_TOWN_CAVE_CYNTHIA
    SetObjectEventPos LOCALID_CYNTHIA, 4, 11
    AddObject 2
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_045E
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_0474
    Message CelesticTownCave_Text_PaintingDescribedThisWay
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_048A
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_0496
    Message CelesticTownCave_Text_MayIContinue
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_Script_04A2
    CloseMessage
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_CynthiaWalkOnSpotNorth
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_PlayerDelayWalkOnSpotNorth
    WaitMovement
    WaitTime 15, VAR_RESULT
    Message CelesticTownCave_Text_OtherInterpretationContinueLonger
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_048A
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_0496
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_04AB
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_04B7
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_Script_04A2
    Message CelesticTownCave_Text_ThanksForListening
    CloseMessage
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_086C
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_CynthiaWalkSouth
    WaitMovement
    Message CelesticTownCave_Text_NotSureHowGiratinaFits
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_04C3
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_04D7
    Message CelesticTownCave_Text_MayISayLastBit
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_Script_04A2
    Message CelesticTownCave_Text_ThatsWhatIBelieve
    GoTo CelesticTownCave_CynthiaLeave

    GoToIfUnset FLAG_EXAMINED_CELESTIC_TOWN_CAVE_PAINTING, CelesticTownCave_Script_0515
    BufferPlayerName 0
    Message CelesticTownCave_Text_PlayerExaminedPainting
    WaitButton
    CloseMessage
    ReleaseAll
    End

CelesticTownCave_Script_023B:
    GoToIfSet FLAG_TALKED_TO_CELESTIC_TOWN_CAVE_CYNTHIA, CelesticTownCave_ExaminePainting
    SetFlag FLAG_TALKED_TO_CELESTIC_TOWN_CAVE_CYNTHIA
    ClearFlag FLAG_HIDE_CELESTIC_TOWN_CAVE_CYNTHIA
    SetObjectEventPos LOCALID_CYNTHIA, 4, 11
    AddObject 2
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_045E
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_0474
    Message CelesticTownCave_Text_PaintingDescribedThisWay
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_048A
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_0496
    Message CelesticTownCave_Text_MayIContinue
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_Script_04A2
    CloseMessage
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_CynthiaWalkOnSpotNorth
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_PlayerDelayWalkOnSpotNorth
    WaitMovement
    WaitTime 15, VAR_RESULT
    Message CelesticTownCave_Text_OtherInterpretationContinueLonger
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_048A
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_0496
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_04AB
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_04B7
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_Script_04A2
    Message CelesticTownCave_Text_ThanksForListening
    CloseMessage
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_086C
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_CynthiaWalkSouth
    WaitMovement
    Message CelesticTownCave_Text_NotSureHowGiratinaFits
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_04C3
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_04D7
    Message CelesticTownCave_Text_MayISayLastBit
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_Script_04A2
    Message CelesticTownCave_Text_ThatsWhatIBelieve
    GoTo CelesticTownCave_CynthiaLeave

CelesticTownCave_ExaminePainting:
    GoToIfUnset FLAG_EXAMINED_CELESTIC_TOWN_CAVE_PAINTING, CelesticTownCave_Script_0515
    BufferPlayerName 0
    Message CelesticTownCave_Text_PlayerExaminedPainting
    WaitButton
    CloseMessage
    ReleaseAll
    End

CelesticTownCave_Script_038B:
    Message CelesticTownCave_Text_YouChoseCoward
    WaitButton
    CloseMessage
    ReleaseAll
    End

CelesticTownCave_Script_0396:
    BlackOutFromBattle
    ReleaseAll
    End

CelesticTownCave_Script_039C:
    ClearFlag FLAG_HIDE_CELESTIC_TOWN_CYNTHIA
    SetVarFromValue VAR_CELESTIC_TOWN_STATE, 1
    Message CelesticTownCave_Text_Remarkable
    CloseMessage
    WaitTime 15, VAR_RESULT
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_CYRUS
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 8, CelesticTownCave_Script_05E5
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_05F9
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_061A
    CallIfEq VAR_0x8004, 11, CelesticTownCave_Script_063B
    Message CelesticTownCave_Text_YouShouldTakeThis
    SetVarFromValue VAR_0x8004, 0x01A6
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_HIDE_CELESTIC_TOWN_ELDER
    ClearFlag FLAG_HIDE_CELESTIC_TOWN_NORTH_HOUSE_ELDER
    SetFlag FLAG_DUMMY_0x098D
    Message CelesticTownCave_Text_SurfAcrossWater
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_064F
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_0663
    CallIfEq VAR_0x8004, 11, CelesticTownCave_Script_0677
    RemoveObject LOCALID_ELDER
    Return

CelesticTownCave_Script_045E:
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_0880
    WaitMovement
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0898
    WaitMovement
    Return

CelesticTownCave_Script_0474:
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_08A0
    WaitMovement
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_08B8
    WaitMovement
    Return

CelesticTownCave_Script_048A:
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_08C0
    WaitMovement
    Return

CelesticTownCave_Script_0496:
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_08C8
    WaitMovement
    Return

CelesticTownCave_Script_04A2:
    Message CelesticTownCave_Text_IGotCarriedAway
    GoTo CelesticTownCave_CynthiaLeave

CelesticTownCave_Script_04AB:
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0898
    WaitMovement
    Return

CelesticTownCave_Script_04B7:
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_08B8
    WaitMovement
    Return

CelesticTownCave_Script_04C3:
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_08D0
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_08DC
    WaitMovement
    Return

CelesticTownCave_Script_04D7:
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_08E8
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_08F4
    WaitMovement
    Return

CelesticTownCave_CynthiaLeave:
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_068B
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_069F
    RemoveObject LOCALID_CYNTHIA
    ReleaseAll
    End

CelesticTownCave_Script_0515:
    BufferPlayerName 0
    Message CelesticTownCave_Text_WhatsThisAbout
    CloseMessage
    SetFlag FLAG_EXAMINED_CELESTIC_TOWN_CAVE_PAINTING
    ClearFlag FLAG_HIDE_CELESTIC_TOWN_CAVE_ELDER
    SetObjectEventPos LOCALID_ELDER, 4, 11
    SetObjectEventDir LOCALID_ELDER, DIR_NORTH
    SetObjectEventMovementType LOCALID_ELDER, MOVEMENT_TYPE_LOOK_NORTH
    AddObject 0
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_06B3
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_06C9
    Message CelesticTownCave_Text_AncientLegendOfSinnoh
    Message CelesticTownCave_Text_IdLikeToKnowMore
    CloseMessage
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0900
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0908
    WaitMovement
    Message CelesticTownCave_Text_WhoMightYouBe
    CloseMessage
    SetFlag FLAG_HIDE_CELESTIC_TOWN_ELDER
    ClearFlag FLAG_HIDE_CELESTIC_TOWN_CAVE_CYRUS
    SetObjectEventPos LOCALID_CYRUS, 4, 11
    SetObjectEventDir LOCALID_CYRUS, DIR_NORTH
    SetObjectEventMovementType LOCALID_CYRUS, MOVEMENT_TYPE_LOOK_NORTH
    AddObject 1
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_06DF
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_06EB
    Message CelesticTownCave_Text_MyNameIsCyrus
    Message CelesticTownCave_Text_NotInterested
    Message CelesticTownCave_Text_ChallengeMe
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CelesticTownCave_BattleCyrus
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_DontBattleNow
    End

CelesticTownCave_Script_05E5:
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_PlayerWalkEast
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0918
    WaitMovement
    Return

CelesticTownCave_Script_05F9:
    GoToIfEq VAR_0x8005, 4, CelesticTownCave_Script_0746
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0920
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0918
    WaitMovement
    Return

CelesticTownCave_Script_061A:
    GoToIfEq VAR_0x8005, 4, CelesticTownCave_Script_075A
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0928
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0930
    WaitMovement
    Return

CelesticTownCave_Script_063B:
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_PlayerWalkWest
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0940
    WaitMovement
    Return

CelesticTownCave_Script_064F:
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0948
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0954
    WaitMovement
    Return

CelesticTownCave_Script_0663:
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0948
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_096C
    WaitMovement
    Return

CelesticTownCave_Script_0677:
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0948
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0984
    WaitMovement
    Return

CelesticTownCave_Script_068B:
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_099C
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_PlayerWatchCynthiaLeave
    WaitMovement
    Return

CelesticTownCave_Script_069F:
    ApplyMovement LOCALID_CYNTHIA, CelesticTownCave_Movement_09C0
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_PlayerWatchCynthiaLeave
    WaitMovement
    Return

CelesticTownCave_Script_06B3:
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_09D8
    WaitMovement
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_09F0
    WaitMovement
    Return

CelesticTownCave_Script_06C9:
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_09F8
    WaitMovement
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0A10
    WaitMovement
    Return

CelesticTownCave_Script_06DF:
    ApplyMovement LOCALID_CYRUS, CelesticTownCave_Movement_CyrusEnterX9
    WaitMovement
    Return

CelesticTownCave_Script_06EB:
    ApplyMovement LOCALID_CYRUS, CelesticTownCave_Movement_CyrusEnterX10
    WaitMovement
    Return

CelesticTownCave_BattleCyrus:
    Message CelesticTownCave_Text_ErrorOfYourWays
    CloseMessage
    StartTrainerBattle 0x0391, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CelesticTownCave_Script_0396
    Call CelesticTownCave_Script_039C
    ReleaseAll
    End

CelesticTownCave_DontBattleNow:
    Message CelesticTownCave_Text_YouChoseCoward2
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 9, CelesticTownCave_Script_076E
    CallIfEq VAR_0x8004, 10, CelesticTownCave_Script_078A
    ReleaseAll
    End

CelesticTownCave_Script_0746:
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0A48
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0918
    WaitMovement
    Return

CelesticTownCave_Script_075A:
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_0A54
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0930
    WaitMovement
    Return

CelesticTownCave_Script_076E:
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0A60
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_PlayerGetPushedX9
    ApplyMovement LOCALID_CYRUS, CelesticTownCave_Movement_CyrusPushPlayerX9
    WaitMovement
    Return

CelesticTownCave_Script_078A:
    ApplyMovement LOCALID_ELDER, CelesticTownCave_Movement_0A90
    ApplyMovement LOCALID_PLAYER, CelesticTownCave_Movement_PlayerGetPushedX10
    ApplyMovement LOCALID_CYRUS, CelesticTownCave_Movement_CyrusPushPlayerX10
    WaitMovement
    Return

CelesticTownCave_Script_07A6:
    Message CelesticTownCave_Text_Imported_030
    WaitButton
    CloseMessage
    ReleaseAll
    End

CelesticTownCave_Script_07B1:
    GetPartyMonType 0x8004, 0x8005, 0
    GoToIfEq VAR_0x8004, 16, CelesticTownCave_Script_07E4
    GoToIfEq VAR_0x8005, 16, CelesticTownCave_Script_07E4
    GoTo CelesticTownCave_Script_07D9

CelesticTownCave_Script_07D9:
    Message CelesticTownCave_Text_Imported_025
    WaitButton
    CloseMessage
    ReleaseAll
    End

CelesticTownCave_Script_07E4:
    Message CelesticTownCave_Text_Imported_026
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, CelesticTownCave_Script_0831
    Message CelesticTownCave_Text_Imported_027
    CloseMessage
    StartTrainerBattle 0x041A, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, CelesticTownCave_Script_083C
    Message CelesticTownCave_Text_Imported_028
    SetVarFromValue VAR_0x8004, 0x0137
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_DEFEATED_TRAINER_RIVAL_FIGHT_AREA_CHIMCHAR
    GoTo CelesticTownCave_Script_07A6

CelesticTownCave_Script_0831:
    Message CelesticTownCave_Text_MayISayLastBit
    WaitButton
    CloseMessage
    ReleaseAll
    End

CelesticTownCave_Script_083C:
    ReturnToField
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message CelesticTownCave_Text_Imported_029
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0


CelesticTownCave_Movement_CynthiaWalkOnSpotNorth:
    WalkOnSpotNormalNorth
    EndMovement

CelesticTownCave_Movement_PlayerDelayWalkOnSpotNorth:
    Delay8
    WalkOnSpotNormalNorth
    EndMovement

CelesticTownCave_Movement_086C:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

CelesticTownCave_Movement_CynthiaWalkSouth:
    WalkNormalSouth
    EndMovement

CelesticTownCave_Movement_0880:
    WalkNormalNorth 6
    WalkNormalEast
    WalkNormalNorth
    WalkNormalEast 5
    WalkNormalNorth
    EndMovement

CelesticTownCave_Movement_0898:
    WalkOnSpotNormalEast
    EndMovement

CelesticTownCave_Movement_08A0:
    WalkNormalNorth 6
    WalkNormalEast
    WalkNormalNorth
    WalkNormalEast 4
    WalkNormalNorth
    EndMovement

CelesticTownCave_Movement_08B8:
    WalkOnSpotNormalWest
    EndMovement

CelesticTownCave_Movement_08C0:
    WalkOnSpotNormalWest
    EndMovement

CelesticTownCave_Movement_08C8:
    WalkOnSpotNormalEast
    EndMovement

CelesticTownCave_Movement_08D0:
    WalkNormalNorth
    WalkOnSpotNormalWest
    EndMovement

CelesticTownCave_Movement_08DC:
    Delay8
    WalkOnSpotNormalEast
    EndMovement

CelesticTownCave_Movement_08E8:
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

CelesticTownCave_Movement_08F4:
    Delay8
    WalkOnSpotNormalWest
    EndMovement

CelesticTownCave_Movement_0900:
    WalkOnSpotNormalSouth
    EndMovement

CelesticTownCave_Movement_0908:
    WalkOnSpotNormalSouth
    EndMovement

CelesticTownCave_Movement_PlayerWalkEast:
    WalkNormalEast
    EndMovement

CelesticTownCave_Movement_0918:
    WalkOnSpotNormalWest
    EndMovement

CelesticTownCave_Movement_0920:
    WalkOnSpotNormalEast
    EndMovement

CelesticTownCave_Movement_0928:
    WalkOnSpotNormalWest
    EndMovement

CelesticTownCave_Movement_0930:
    WalkOnSpotNormalEast
    EndMovement

CelesticTownCave_Movement_PlayerWalkWest:
    WalkNormalWest
    EndMovement

CelesticTownCave_Movement_0940:
    WalkOnSpotNormalEast
    EndMovement

CelesticTownCave_Movement_0948:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

CelesticTownCave_Movement_0954:
    WalkNormalSouth
    WalkNormalWest 5
    WalkNormalSouth
    WalkNormalWest
    WalkNormalSouth 6
    EndMovement

CelesticTownCave_Movement_096C:
    WalkNormalSouth
    WalkNormalWest 4
    WalkNormalSouth
    WalkNormalWest
    WalkNormalSouth 6
    EndMovement

CelesticTownCave_Movement_0984:
    WalkNormalSouth
    WalkNormalWest 5
    WalkNormalSouth
    WalkNormalWest
    WalkNormalSouth 6
    EndMovement

CelesticTownCave_Movement_099C:
    WalkNormalSouth
    WalkNormalWest 5
    WalkNormalSouth
    WalkNormalWest
    WalkNormalSouth 6
    EndMovement

CelesticTownCave_Movement_PlayerWatchCynthiaLeave:
    Delay8 2
    FaceWest
    EndMovement

CelesticTownCave_Movement_09C0:
    WalkNormalSouth
    WalkNormalWest 4
    WalkNormalSouth
    WalkNormalWest
    WalkNormalSouth 6
    EndMovement

CelesticTownCave_Movement_09D8:
    WalkNormalNorth 6
    WalkNormalEast
    WalkNormalNorth
    WalkNormalEast 5
    WalkNormalNorth
    EndMovement

CelesticTownCave_Movement_09F0:
    WalkOnSpotNormalEast
    EndMovement

CelesticTownCave_Movement_09F8:
    WalkNormalNorth 6
    WalkNormalEast
    WalkNormalNorth
    WalkNormalEast 4
    WalkNormalNorth
    EndMovement

CelesticTownCave_Movement_0A10:
    WalkOnSpotNormalWest
    EndMovement

CelesticTownCave_Movement_CyrusEnterX9:
    WalkNormalNorth 6
    WalkNormalEast
    WalkNormalNorth
    WalkNormalEast 5
    WalkOnSpotNormalNorth
    EndMovement

CelesticTownCave_Movement_CyrusEnterX10:
    WalkNormalNorth 6
    WalkNormalEast
    WalkNormalNorth
    WalkNormalEast 4
    WalkOnSpotNormalNorth
    EndMovement

CelesticTownCave_Movement_0A48:
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

CelesticTownCave_Movement_0A54:
    WalkNormalNorth
    WalkOnSpotNormalWest
    EndMovement

CelesticTownCave_Movement_0A60:
    Delay8
    WalkOnSpotNormalWest
    EndMovement

CelesticTownCave_Movement_PlayerGetPushedX9:
    Delay8
    FaceEast
    LockDir
    WalkFastWest
    UnlockDir
    EndMovement

CelesticTownCave_Movement_CyrusPushPlayerX9:
    WalkNormalWest
    WalkNormalNorth
    EndMovement

CelesticTownCave_Movement_0A90:
    Delay8
    WalkOnSpotNormalEast
    EndMovement

CelesticTownCave_Movement_PlayerGetPushedX10:
    Delay8
    FaceWest
    LockDir
    WalkFastEast
    UnlockDir
    EndMovement

CelesticTownCave_Movement_CyrusPushPlayerX10:
    WalkNormalEast
    WalkNormalNorth
    EndMovement
