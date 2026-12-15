#include "macros/scrcmd.inc"
#include "res/text/bank/battleground.h"
#include "res/field/maps/locals/battleground.h"

#define LOCAL_FLAG_DECLINED_BATTLE_TRAINER_1 FLAG_MAP_LOCAL_0x01
#define LOCAL_FLAG_DECLINED_BATTLE_TRAINER_2 FLAG_MAP_LOCAL_0x02
#define LOCAL_FLAG_DECLINED_BATTLE_TRAINER_3 FLAG_MAP_LOCAL_0x03
#define LOCAL_FLAG_DECLINED_BATTLE_TRAINER_4 FLAG_MAP_LOCAL_0x04
#define FLAG_DEFEATED_BATTLEGROUND_TRAINER_1 FLAG_MAP_LOCAL_0x05
#define FLAG_DEFEATED_BATTLEGROUND_TRAINER_2 FLAG_MAP_LOCAL_0x06
#define FLAG_DEFEATED_BATTLEGROUND_TRAINER_3 FLAG_MAP_LOCAL_0x07
#define FLAG_DEFEATED_BATTLEGROUND_TRAINER_4 FLAG_MAP_LOCAL_0x08
#define FLAG_BATTLEGROUND_INVITATION_GIVEN 0x08D8

    ScriptEntry Battleground_ExpertM
    ScriptEntry Battleground_StaticRoark
    ScriptEntry Battleground_OnFrame_Welcome
    ScriptEntry Battleground_OnTransition
    ScriptEntry Battleground_StaticGardenia
    ScriptEntry Battleground_StaticFantina
    ScriptEntry Battleground_StaticMaylene
    ScriptEntry Battleground_StaticWake
    ScriptEntry Battleground_StaticByron
    ScriptEntry Battleground_StaticCandice
    ScriptEntry Battleground_StaticVolkner
    ScriptEntry Battleground_StaticCheryl
    ScriptEntry Battleground_StaticMira
    ScriptEntry Battleground_StaticRiley
    ScriptEntry Battleground_StaticMarley
    ScriptEntry Battleground_StaticBuck
    ScriptEntry Battleground_RivalChallenge
    ScriptEntry Battleground_OddInvitationNurse
    ScriptEntry Battleground_BattleMarathon
    ScriptEntry Battleground_ChampionChallenge
    ScriptEntryEnd


Battleground_OnTransition:
    End

Battleground_ExpertM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_BATTLED_STARK_MOUNTAIN_ROOM_3_HEATRAN
    GoToIf 1, Battleground_Script_06E7
    Message Battleground_Text_TalkAboutStarkMountain
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticRoark:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Battleground_Text_RoarkAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_06F2
    Message Battleground_Text_RoarkIntro
    CloseMessage
    StartTrainerBattle 0x035A, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_RoarkDefeatByronPresent
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_OnFrame_Welcome:
    LockAll
    SetVarFromValue VAR_BATTLEGROUND_STATE, 1
    ApplyMovement LOCALID_EXPERT_M, Battleground_Movement_096C
    WaitMovement
    ApplyMovement LOCALID_PLAYER, Battleground_Movement_0974
    WaitMovement
    Message Battleground_Text_WelcomeToBattleground
    WaitButton
    CloseMessage
    SetFlag FLAG_TALKED_TO_BATTLEGROUND_BUCK
    SetFlag FLAG_BUCK_LEFT_BATTLEGROUND
    SetFlag FLAG_HIDE_BATTLEGROUND_BUCK
    ReleaseAll
    End

Battleground_StaticGardenia:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Battleground_Text_GardeniaAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_0701
    Message Battleground_Text_GardeniaIntro
    CloseMessage
    StartTrainerBattle 0x0359, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_GardeniaDefeat2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticFantina:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Battleground_Text_FantinaAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_070A
    Message Battleground_Text_FantinaIntro
    CloseMessage
    StartTrainerBattle 0x035C, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_FantinaDefeat
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticMaylene:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Battleground_Text_MayleneAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_0713
    Message Battleground_Text_MayleneIntro
    CloseMessage
    StartTrainerBattle 0x0356, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_MayleneDefeat2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticWake:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Battleground_Text_WakeAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_071C
    Message Battleground_Text_WakeIntro
    CloseMessage
    StartTrainerBattle 0x035B, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_WakeDefeat2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticByron:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Battleground_Text_ByronAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_0725
    Message Battleground_Text_ByronIntro
    CloseMessage
    StartTrainerBattle 0x0358, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_ByronDefeat2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticCandice:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Battleground_Text_CandiceAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_072E
    Message Battleground_Text_CandiceIntro
    CloseMessage
    StartTrainerBattle 0x0355, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_CandiceDefeat2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticVolkner:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Battleground_Text_VolknerAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_0737
    Message Battleground_Text_VolknerIntro
    CloseMessage
    StartTrainerBattle 0x0357, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_VolknerDefeat2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticCheryl:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Battleground_Text_CherylAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_0740
    Message Battleground_Text_CherylIntro
    CloseMessage
    StartTrainerBattle 0x0361, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_CherylDefeat
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticMira:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Battleground_Text_MiraAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_0749
    Message Battleground_Text_MiraIntro
    CloseMessage
    StartTrainerBattle 0x0360, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_MiraDefeat2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticRiley:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Battleground_Text_RileyAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_0752
    Message Battleground_Text_RileyIntro
    CloseMessage
    StartTrainerBattle 0x035D, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_RileyDefeat2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticMarley:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Battleground_Text_MarleyAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_075B
    Message Battleground_Text_MarleyIntro
    CloseMessage
    StartTrainerBattle 0x035F, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_MarleyDefeat2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_StaticBuck:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Battleground_Text_BuckAskBattle
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_0764
    Message Battleground_Text_BuckIntro
    CloseMessage
    StartTrainerBattle 0x035E, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_BuckDefeat2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_RivalChallenge:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferRivalName 0
    BufferPlayerName 1
    Message Battleground_Text_RivalChallengeIntro
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_076D
    Message Battleground_Text_RivalChallengeReady
    CloseMessage
    Call Battleground_Script_0776
    StartTrainerBattle 0x8004, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_RivalChallengeWon
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_OddInvitationNurse:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_BATTLEGROUND_INVITATION_GIVEN
    GoToIf 1, Battleground_Script_07A8
    SetFlag FLAG_BATTLEGROUND_INVITATION_GIVEN
    Message Battleground_Text_OddInvitationIntro
    SetVarFromValue VAR_0x8004, 0x01CF
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message Battleground_Text_OddInvitationFarewell
    CloseMessage
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    WaitTime 15, VAR_RESULT
    Message Battleground_Text_NurseAfterInvitation
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_BattleMarathon:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Battleground_Text_MarathonOffer
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_07D8
    Message Battleground_Text_MarathonStarted
    CloseMessage
    SetVarFromValue VAR_0x8004, 0x035A
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0361
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0359
    Call Battleground_Script_07E1
    Call Battleground_Script_0801
    SetVarFromValue VAR_0x8004, 0x0424
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x035C
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0360
    Call Battleground_Script_07E1
    Call Battleground_Script_0801
    SetVarFromValue VAR_0x8004, 0x0356
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0425
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x035B
    Call Battleground_Script_07E1
    Call Battleground_Script_0801
    SetVarFromValue VAR_0x8004, 0x035D
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0358
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0426
    Call Battleground_Script_07E1
    Call Battleground_Script_0801
    SetVarFromValue VAR_0x8004, 0x0355
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x035F
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0357
    Call Battleground_Script_07E1
    Call Battleground_Script_0801
    SetVarFromValue VAR_0x8004, 0x035E
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    Call Battleground_Script_094B
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0427
    Call Battleground_Script_07E1
    Call Battleground_Script_0801
    Call Battleground_Script_0776
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0362
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0363
    Call Battleground_Script_07E1
    Call Battleground_Script_0801
    SetVarFromValue VAR_0x8004, 0x0364
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0365
    Call Battleground_Script_07E1
    Call Battleground_Script_07FA
    SetVarFromValue VAR_0x8004, 0x0366
    Call Battleground_Script_07E1
    HealParty
    Message Battleground_Text_MarathonCompleted
    SetVarFromValue VAR_0x8004, 1
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message Battleground_Text_MarathonAfterCompleted
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_ChampionChallenge:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    GetPlayerGender VAR_MAP_LOCAL_0x00
    CompareVarToValue VAR_MAP_LOCAL_0x00, 0
    GoToIf 1, Battleground_Script_082E
    CompareVarToValue VAR_MAP_LOCAL_0x00, 1
    GoToIf 1, Battleground_Script_086F
    End

Battleground_Script_06E7:
    Message Battleground_Text_MakeYourselfAtHome
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_Script_06F2:
    Message Battleground_Text_RoarkDeclinedBattle2
    GoTo Battleground_Script_08B0

Battleground_Script_06FB:
    BlackOutFromBattle
    ReleaseAll
    End

Battleground_Script_0701:
    Message Battleground_Text_GardeniaDeclinedBattle
    GoTo Battleground_Script_08B0

Battleground_Script_070A:
    Message Battleground_Text_FantinaDeclinedBattle
    GoTo Battleground_Script_08B0

Battleground_Script_0713:
    Message Battleground_Text_MayleneDeclinedBattle
    GoTo Battleground_Script_08B0

Battleground_Script_071C:
    Message Battleground_Text_WakeDeclinedBattle
    GoTo Battleground_Script_08B0

Battleground_Script_0725:
    Message Battleground_Text_ByronDeclinedBattle2
    GoTo Battleground_Script_08B0

Battleground_Script_072E:
    Message Battleground_Text_CandiceDeclinedBattle
    GoTo Battleground_Script_08B0

Battleground_Script_0737:
    Message Battleground_Text_VolknerDeclinedBattle
    GoTo Battleground_Script_08B0

Battleground_Script_0740:
    Message Battleground_Text_CherylDeclinedBattle
    GoTo Battleground_Script_08B0

Battleground_Script_0749:
    Message Battleground_Text_MiraDeclinedBattle
    GoTo Battleground_Script_08B0

Battleground_Script_0752:
    Message Battleground_Text_RileyDeclinedBattle2
    GoTo Battleground_Script_08B0

Battleground_Script_075B:
    Message Battleground_Text_MarleyDeclinedBattle
    GoTo Battleground_Script_08B0

Battleground_Script_0764:
    Message Battleground_Text_BuckDeclinedBattle
    GoTo Battleground_Script_08B0

Battleground_Script_076D:
    Message Battleground_Text_RivalChallengeDeclined
    GoTo Battleground_Script_08B0

Battleground_Script_0776:
    GetPlayerStarterSpecies VAR_RESULT
    SetVarFromValue VAR_0x8004, 0x0369
    CompareVarToValue VAR_RESULT, 0x0186
    GoToIf 1, Battleground_Script_08B8
    SetVarFromValue VAR_0x8004, 0x0367
    CompareVarToValue VAR_RESULT, 0x0189
    GoToIf 1, Battleground_Script_08B8
    SetVarFromValue VAR_0x8004, 0x0368
    Return

Battleground_Script_07A8:
    Message Battleground_Text_NurseHealingOffer
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    Message Battleground_Text_NurseHealingReminder
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_Script_07D8:
    Message Battleground_Text_MarathonDeclined
    GoTo Battleground_Script_08B0

Battleground_Script_07E1:
    StartTrainerBattle 0x8004, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_08BA
    Return

Battleground_Script_07FA:
    Message Battleground_Text_MarathonNextBattle
    CloseMessage
    Return

Battleground_Script_0801:
    Message Battleground_Text_MarathonHealing
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    Call Battleground_Script_07FA
    Return

Battleground_Script_082E:
    Message Battleground_Text_DawnChallengeIntro
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_08D5
    Message Battleground_Text_DawnChallengeAccepted
    CloseMessage
    Call Battleground_Script_08DE
    StartTrainerBattle 0x8004, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_DawnChallengeWon
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_Script_086F:
    Message Battleground_Text_LucasChallengeIntro
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Battleground_Script_0910
    Message Battleground_Text_LucasChallengeAccepted
    CloseMessage
    Call Battleground_Script_0919
    StartTrainerBattle 0x8004, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Battleground_Script_06FB
    Message Battleground_Text_LucasChallengeWon
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_Script_08B0:
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_Script_08B8:
    Return

Battleground_Script_08BA:
    ReturnToField
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message Battleground_Text_MarathonLost
    WaitButton
    CloseMessage
    ReleaseAll
    End

Battleground_Script_08D5:
    Message Battleground_Text_DawnChallengeDeclined
    GoTo Battleground_Script_08B0

Battleground_Script_08DE:
    GetPlayerStarterSpecies VAR_RESULT
    SetVarFromValue VAR_0x8004, 0x041E
    CompareVarToValue VAR_RESULT, 0x0186
    GoToIf 1, Battleground_Script_08B8
    SetVarFromValue VAR_0x8004, 0x041F
    CompareVarToValue VAR_RESULT, 0x0189
    GoToIf 1, Battleground_Script_08B8
    SetVarFromValue VAR_0x8004, 0x0420
    Return

Battleground_Script_0910:
    Message Battleground_Text_LucasChallengeDeclined
    GoTo Battleground_Script_08B0

Battleground_Script_0919:
    GetPlayerStarterSpecies VAR_RESULT
    SetVarFromValue VAR_0x8004, 0x0421
    CompareVarToValue VAR_RESULT, 0x0186
    GoToIf 1, Battleground_Script_08B8
    SetVarFromValue VAR_0x8004, 0x0422
    CompareVarToValue VAR_RESULT, 0x0189
    GoToIf 1, Battleground_Script_08B8
    SetVarFromValue VAR_0x8004, 0x0423
    Return

Battleground_Script_094B:
    GetPlayerGender VAR_MAP_LOCAL_0x00
    CompareVarToValue VAR_MAP_LOCAL_0x00, 0
    GoToIf 1, Battleground_Script_08DE
    CompareVarToValue VAR_MAP_LOCAL_0x00, 1
    GoToIf 1, Battleground_Script_0919
    Return

    .balign 4, 0


Battleground_Movement_096C:
    EmoteExclamationMark
    EndMovement

Battleground_Movement_0974:
    WalkNormalNorth 2
    WalkNormalEast 4
    EndMovement
