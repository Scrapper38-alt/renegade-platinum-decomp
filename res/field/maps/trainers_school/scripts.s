#include "macros/scrcmd.inc"
#include "res/text/bank/trainers_school.h"
#include "res/text/bank/menu_entries.h"
#include "res/field/maps/locals/trainers_school.h"
#include "res/text/bank/special_met_location_names.h"

    ScriptEntry TrainersSchool_Rival
    ScriptEntry TrainersSchool_AceTrainerF
    ScriptEntry TrainersSchool_Dummy3
    ScriptEntry TrainersSchool_Youngster1
    ScriptEntry TrainersSchool_Youngster2
    ScriptEntry TrainersSchool_Lass
    ScriptEntry TrainersSchool_Dummy7
    ScriptEntry TrainersSchool_Dummy8
    ScriptEntry TrainersSchool_SchoolKidHarrison
    ScriptEntry TrainersSchool_SchoolKidChristine
    ScriptEntry TrainersSchool_Blackboard
    ScriptEntry TrainersSchool_Book
    ScriptEntry TrainersSchool_Cowgirl
    ScriptEntry TrainersSchool_HiddenPowerTeller
    ScriptEntryEnd


TrainersSchool_Rival:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    BufferRivalName 1
    Message MenuEntries_Text_Status_Poisoned
    PlayFanfare SEQ_FANFA4_sseq
    BufferPlayerName 0
    Message MenuEntries_Text_Status_Paralyzed
    WaitFanfare
    RemoveItem ITEM_PARCEL, 1, VAR_RESULT
    BufferPlayerName 0
    BufferRivalName 1
    Message MenuEntries_Text_Status_Asleep
    SetVarFromValue VAR_0x8004, 0x01BA
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    BufferRivalName 1
    Message MenuEntries_Text_Status_Burned
    CloseMessage
    GetPlayerDir VAR_RESULT
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, TrainersSchool_Script_026C
    GoToIfEq VAR_0x8008, 2, TrainersSchool_Script_0284
    GoTo TrainersSchool_Script_029C

    NPCMessage MenuEntries_Text_Status_Frozen
    End

TrainersSchool_AceTrainerF:
    NPCMessage MenuEntries_Text_Status_Frozen
    End

TrainersSchool_Dummy3:
    End

TrainersSchool_Youngster1:
    NPCMessage TrainersSchool_Text_LearnedAboutPokemonTypes
    End

TrainersSchool_Youngster2:
    NPCMessage TrainersSchool_Text_WroteAnEssay
    End

TrainersSchool_Lass:
    NPCMessage TrainersSchool_Text_PokemonUseItems
    End

TrainersSchool_Dummy7:
    End

TrainersSchool_Dummy8:
    End

TrainersSchool_SchoolKidHarrison:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_TRAINERS_SCHOOL_POTION, TrainersSchool_Script_02B4
    GoToIfSet FLAG_DEFEATED_TRAINERS_SCHOOL_SCHOOL_KID_HARRISON, TrainersSchool_TryGivePotion
    Message TrainersSchool_Text_CanWeBattleYou
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, TrainersSchool_BattleSchoolKidHarrison
    GoToIfEq VAR_RESULT, 1, TrainersSchool_Script_02FE
    End

TrainersSchool_SchoolKidChristine:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINERS_SCHOOL_SCHOOL_KID_CHRISTINE, TrainersSchool_Script_0309
    Message TrainersSchool_Text_MayWeBattle
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, TrainersSchool_BattleSchoolKidChristine
    GoToIfEq VAR_RESULT, 1, TrainersSchool_Script_033D
    End

TrainersSchool_Blackboard:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message TrainersSchool_Text_BlackboardListsStatusChanges
    GoTo TrainersSchool_Script_0348

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message TrainersSchool_Text_NotebookFilledWithWriting
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Book:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message TrainersSchool_Text_NotebookFilledWithWriting
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Cowgirl:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_RIVAL_ROUTE_201_PIPLUP, TrainersSchool_Script_03BB
    Message TrainersSchool_Text_CowgirlEggIntro
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, TrainersSchool_Script_03C6
    GetPartyCount VAR_RESULT
    CompareVarToValue VAR_RESULT, 6
    GoToIf 4, TrainersSchool_Script_03D1
    Call TrainersSchool_Script_03DC
    End

TrainersSchool_HiddenPowerTeller:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message TrainersSchool_Text_HiddenPowerExplanation
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, TrainersSchool_Script_0550
    GoTo TrainersSchool_Script_0559

    ApplyMovement LOCALID_RIVAL, TrainersSchool_Movement_RivalLeaveNorth
    ApplyMovement LOCALID_PLAYER, TrainersSchool_Movement_PlayerWatchRivalLeaveNorth
    WaitMovement
    GoTo TrainersSchool_RivalEnd

    ApplyMovement LOCALID_RIVAL, TrainersSchool_Movement_RivalLeaveWestEast
    ApplyMovement LOCALID_PLAYER, TrainersSchool_Movement_PlayerWatchRivalLeaveWestEast
    WaitMovement
    GoTo TrainersSchool_RivalEnd

    ApplyMovement LOCALID_RIVAL, TrainersSchool_Movement_RivalLeaveWestEast
    ApplyMovement LOCALID_PLAYER, TrainersSchool_Movement_PlayerWatchRivalLeaveWestEast
    WaitMovement
    GoTo TrainersSchool_RivalEnd

    Message TrainersSchool_Text_PotionRestoresHP
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Script_026C:
    ApplyMovement LOCALID_RIVAL, TrainersSchool_Movement_RivalLeaveNorth
    ApplyMovement LOCALID_PLAYER, TrainersSchool_Movement_PlayerWatchRivalLeaveNorth
    WaitMovement
    GoTo TrainersSchool_RivalEnd

TrainersSchool_Script_0284:
    ApplyMovement LOCALID_RIVAL, TrainersSchool_Movement_RivalLeaveWestEast
    ApplyMovement LOCALID_PLAYER, TrainersSchool_Movement_PlayerWatchRivalLeaveWestEast
    WaitMovement
    GoTo TrainersSchool_RivalEnd

TrainersSchool_Script_029C:
    ApplyMovement LOCALID_RIVAL, TrainersSchool_Movement_RivalLeaveWestEast
    ApplyMovement LOCALID_PLAYER, TrainersSchool_Movement_PlayerWatchRivalLeaveWestEast
    WaitMovement
    GoTo TrainersSchool_RivalEnd

TrainersSchool_Script_02B4:
    Message TrainersSchool_Text_PotionRestoresHP
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_TryGivePotion:
    GoToIfSet FLAG_DEFEATED_TRAINERS_SCHOOL_SCHOOL_KID_CHRISTINE, TrainersSchool_Script_05F3
    Message TrainersSchool_Text_HardToWin
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_BattleSchoolKidHarrison:
    Message TrainersSchool_Text_GoMyPokemonGo
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, 0x0183, TrainersSchool_Script_0625
    GoToIfEq VAR_RESULT, 0x0186, TrainersSchool_Script_0631
    GoTo TrainersSchool_Script_063D

TrainersSchool_Script_02FE:
    Message TrainersSchool_Text_ButBattlingIsTheBest
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Script_0309:
    Message TrainersSchool_Text_CouldHaveDoneBetter
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_BattleSchoolKidChristine:
    Message TrainersSchool_Text_TryThingsILearned
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, 0x0183, TrainersSchool_Script_0649
    GoToIfEq VAR_RESULT, 0x0186, TrainersSchool_Script_0655
    GoTo TrainersSchool_Script_0661

TrainersSchool_Script_033D:
    Message TrainersSchool_Text_DontBeShy
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Script_0348:
    Message TrainersSchool_Text_ReadAboutWhichStatus
    InitGlobalTextMenu 7, 2, 0, 0x800C, 1
    AddMenuEntryImm 0, 0
    AddMenuEntryImm 1, 1
    AddMenuEntryImm 2, 2
    AddMenuEntryImm 3, 3
    AddMenuEntryImm 4, 4
    AddMenuEntryImm 5, 5
    ShowMenuMultiColumn 2
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, TrainersSchool_Script_066D
    GoToIfEq VAR_0x8008, 1, TrainersSchool_Script_0676
    GoToIfEq VAR_0x8008, 2, TrainersSchool_Script_067F
    GoToIfEq VAR_0x8008, 3, TrainersSchool_Script_0688
    GoToIfEq VAR_0x8008, 4, TrainersSchool_Script_0691
    GoTo TrainersSchool_Script_069A

TrainersSchool_Script_03BB:
    Message TrainersSchool_Text_CowgirlEggAlreadyReceived
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Script_03C6:
    Message TrainersSchool_Text_CowgirlEggDeclined
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Script_03D1:
    Message TrainersSchool_Text_CowgirlEggPartyFull
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Script_03DC:
    Message TrainersSchool_Text_CowgirlEggAccepted
    BufferPlayerName 0
    Message TrainersSchool_Text_CowgirlEggReceived
    PlayFanfare SEQ_FANFA4_sseq
    WaitFanfare
    Message TrainersSchool_Text_CowgirlEggAlreadyReceived
    WaitButton
    CloseMessage
    GetRandom VAR_RESULT, 18
    SetVarFromValue VAR_0x8004, 172
    GoToIfEq VAR_RESULT, 0, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 173
    GoToIfEq VAR_RESULT, 1, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 174
    GoToIfEq VAR_RESULT, 2, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 175
    GoToIfEq VAR_RESULT, 3, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 236
    GoToIfEq VAR_RESULT, 4, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 238
    GoToIfEq VAR_RESULT, 5, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 239
    GoToIfEq VAR_RESULT, 6, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 240
    GoToIfEq VAR_RESULT, 7, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 0x012A
    GoToIfEq VAR_RESULT, 8, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 0x0168
    GoToIfEq VAR_RESULT, 9, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 0x0196
    GoToIfEq VAR_RESULT, 10, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 0x01B1
    GoToIfEq VAR_RESULT, 11, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 0x01B6
    GoToIfEq VAR_RESULT, 12, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 0x01B7
    GoToIfEq VAR_RESULT, 13, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 0x01B8
    GoToIfEq VAR_RESULT, 14, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 0x01BE
    GoToIfEq VAR_RESULT, 15, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 0x01BF
    GoToIfEq VAR_RESULT, 16, TrainersSchool_Script_06A0
    SetVarFromValue VAR_0x8004, 0x01CA
    GoToIfEq VAR_RESULT, 17, TrainersSchool_Script_06A0
    End

TrainersSchool_Script_0550:
    Message TrainersSchool_Text_AskHiddenPowerType
    GoTo TrainersSchool_Script_06AC

TrainersSchool_Script_0559:
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_0x8000
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoToIfEq VAR_0x8000, 255, TrainersSchool_Script_0550
    GetPartyMonSpecies 0x8000, VAR_0x8001
    GoToIfEq VAR_0x8001, 0, TrainersSchool_Script_06B4
    CalcHiddenPowerType 0x8000, VAR_0x8004
    CompareVarToValue VAR_0x8004, 0xFFFF
    GoToIf 1, TrainersSchool_Script_06BD
    CheckPartyMonHasMove VAR_RESULT, 237, 0x8000
    GoToIfEq VAR_RESULT, 0, TrainersSchool_Script_06C6
    BufferTypeName 0, 0x8004
    Message TrainersSchool_Text_HiddenPowerIsType
    GoTo TrainersSchool_Script_06AC

TrainersSchool_RivalEnd:
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_RIVAL
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    SetVarFromValue VAR_POKETCH_CAMPAIGN_STATE, 1
    SetFlag FLAG_TALKED_TO_TRAINERS_SCHOOL_RIVAL
    ClearFlag FLAG_HIDE_JUBILIFE_CITY_POKETCH_CO_PRESIDENT
    ClearFlag FLAG_HIDE_JUBILIFE_CITY_CLOWNS_1_AND_2
    ReleaseAll
    End

TrainersSchool_Script_05F3:
    Message TrainersSchool_Text_UseThisPotion
    SetVarFromValue VAR_0x8004, 0x0151
    SetVarFromValue VAR_0x8005, 99
    CanFitItem 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, TrainersSchool_Script_06D4
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_TRAINERS_SCHOOL_POTION
    GoTo TrainersSchool_Script_02B4

TrainersSchool_Script_0625:
    StartTrainerBattle 0x0156, 0
    GoTo TrainersSchool_CheckWonBattleHarrison

TrainersSchool_Script_0631:
    StartTrainerBattle 0x0156, 0
    GoTo TrainersSchool_CheckWonBattleHarrison

TrainersSchool_Script_063D:
    StartTrainerBattle 0x0156, 0
    GoTo TrainersSchool_CheckWonBattleHarrison

TrainersSchool_Script_0649:
    StartTrainerBattle 0x0159, 0
    GoTo TrainersSchool_CheckWonBattleChristine

TrainersSchool_Script_0655:
    StartTrainerBattle 0x0159, 0
    GoTo TrainersSchool_CheckWonBattleChristine

TrainersSchool_Script_0661:
    StartTrainerBattle 0x0159, 0
    GoTo TrainersSchool_CheckWonBattleChristine

TrainersSchool_Script_066D:
    Message TrainersSchool_Text_StatusPoisoned
    GoTo TrainersSchool_Script_0348

TrainersSchool_Script_0676:
    Message TrainersSchool_Text_StatusParalyzed
    GoTo TrainersSchool_Script_0348

TrainersSchool_Script_067F:
    Message TrainersSchool_Text_StatusAsleep
    GoTo TrainersSchool_Script_0348

TrainersSchool_Script_0688:
    Message TrainersSchool_Text_StatusBurned
    GoTo TrainersSchool_Script_0348

TrainersSchool_Script_0691:
    Message TrainersSchool_Text_StatusFrozen
    GoTo TrainersSchool_Script_0348

TrainersSchool_Script_069A:
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Script_06A0:
    GiveEgg 0x8004, 0
    GoTo TrainersSchool_Script_0738

TrainersSchool_Script_06AC:
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Script_06B4:
    Message TrainersSchool_Text_EggCannotLearnHiddenPower
    GoTo TrainersSchool_Script_06AC

TrainersSchool_Script_06BD:
    Message TrainersSchool_Text_PokemonCannotLearnHiddenPower
    GoTo TrainersSchool_Script_06AC

TrainersSchool_Script_06C6:
    BufferTypeName 0, 0x8004
    Message TrainersSchool_Text_HiddenPowerWouldBeType
    GoTo TrainersSchool_Script_06AC

TrainersSchool_Script_06D4:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

TrainersSchool_CheckWonBattleHarrison:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, TrainersSchool_Script_0740
    SetFlag FLAG_DEFEATED_TRAINERS_SCHOOL_SCHOOL_KID_HARRISON
    GoToIfSet FLAG_DEFEATED_TRAINERS_SCHOOL_SCHOOL_KID_CHRISTINE, TrainersSchool_Script_05F3
    GoToIfUnset FLAG_DEFEATED_TRAINERS_SCHOOL_SCHOOL_KID_CHRISTINE, TrainersSchool_Script_0746
    End

TrainersSchool_CheckWonBattleChristine:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, TrainersSchool_Script_0751
    SetFlag FLAG_DEFEATED_TRAINERS_SCHOOL_SCHOOL_KID_CHRISTINE
    GoToIfSet FLAG_DEFEATED_TRAINERS_SCHOOL_SCHOOL_KID_HARRISON, TrainersSchool_DefeatedChristineAndHarrison
    GoToIfUnset FLAG_DEFEATED_TRAINERS_SCHOOL_SCHOOL_KID_HARRISON, TrainersSchool_Script_076D
    End

TrainersSchool_Script_0738:
    SetFlag FLAG_DEFEATED_TRAINER_RIVAL_ROUTE_201_PIPLUP
    ReleaseAll
    End

TrainersSchool_Script_0740:
    BlackOutFromBattle
    ReleaseAll
    End

TrainersSchool_Script_0746:
    Message TrainersSchool_Text_HardToWin
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Script_0751:
    BlackOutFromBattle
    ReleaseAll
    End

TrainersSchool_DefeatedChristineAndHarrison:
    GoToIfSet FLAG_RECEIVED_TRAINERS_SCHOOL_POTION, TrainersSchool_Script_076D
    Message TrainersSchool_Text_TalkToMyFriend
    WaitButton
    CloseMessage
    ReleaseAll
    End

TrainersSchool_Script_076D:
    Message TrainersSchool_Text_CouldHaveDoneBetter
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0


TrainersSchool_Movement_RivalLeaveNorth:
    WalkFastEast
    WalkFastSouth 8
    WalkOnSpotFastSouth
    EndMovement

TrainersSchool_Movement_PlayerWatchRivalLeaveNorth:
    Delay8
    WalkOnSpotNormalEast
    WalkOnSpotNormalSouth
    EndMovement

TrainersSchool_Movement_RivalLeaveWestEast:
    WalkFastSouth 4
    WalkFastEast
    WalkFastSouth 4
    WalkOnSpotFastSouth
    EndMovement

TrainersSchool_Movement_PlayerWatchRivalLeaveWestEast:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement
