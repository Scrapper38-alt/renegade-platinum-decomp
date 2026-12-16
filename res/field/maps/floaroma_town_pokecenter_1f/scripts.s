#include "macros/scrcmd.inc"
#include "res/text/bank/floaroma_town_pokecenter_1f.h"
#include "res/field/maps/locals/floaroma_town_pokecenter_1f.h"

#define FLAG_FLOAROMA_INTERVIEW_WON 0x08C5
#define FLAG_FLOAROMA_CHIKORITA_RECEIVED 0x0901
#define FLAG_FLOAROMA_CYNDAQUIL_RECEIVED 0x0902


    ScriptEntry FloaromaTownPokecenter1F_Nurse
    ScriptEntry FloaromaTownPokecenter1F_PokefanM
    ScriptEntry FloaromaTownPokecenter1F_BattleGirl
    ScriptEntry FloaromaTownPokecenter1F_AceTrainerF
    ScriptEntry FloaromaTownPokecenter1F_Cameraman
    ScriptEntry FloaromaTownPokecenter1F_Interviewer
    ScriptEntryEnd

FloaromaTownPokecenter1F_Nurse:
    SetVar VAR_0x8007, LOCALID_FLOAROMA_NURSE
    CallCommonScript CommonScript_PokecenterNurse
    End

FloaromaTownPokecenter1F_PokefanM:
    NPCMessage FloaromaTownPokecenter1F_Text_WithPokemonSafeToTravelAlone
    End

FloaromaTownPokecenter1F_BattleGirl:
    NPCMessage FloaromaTownPokecenter1F_Text_MyPokemonsHPGotLow
    End

FloaromaTownPokecenter1F_AceTrainerF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfGe VAR_VALLEY_WINDWORKS_TEAM_GALACTIC_STATE, 2, FloaromaTownPokecenter1F_LongWayToEternaCity
    Message FloaromaTownPokecenter1F_Text_ProblemsWithElectricPower
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownPokecenter1F_Cameraman:
    NPCMessage FloaromaTownPokecenter1F_Text_CameramanIntro
    End

FloaromaTownPokecenter1F_Interviewer:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    GoToIfSet FLAG_FLOAROMA_CYNDAQUIL_RECEIVED, FloaromaTownPokecenter1F_GiveTotodile
    GoToIfSet FLAG_FLOAROMA_CHIKORITA_RECEIVED, FloaromaTownPokecenter1F_GiveCyndaquil
    GoToIfSet FLAG_FLOAROMA_INTERVIEW_WON, FloaromaTownPokecenter1F_GiveChikorita
    Message FloaromaTownPokecenter1F_Text_InterviewerOffer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_InterviewAccepted
    Message FloaromaTownPokecenter1F_Text_InterviewDeclined
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownPokecenter1F_LongWayToEternaCity:
    Message FloaromaTownPokecenter1F_Text_LongWayToEternaCity
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownPokecenter1F_GiveChikorita:
    Message FloaromaTownPokecenter1F_Text_StarterGiftIntro
    Message FloaromaTownPokecenter1F_Text_ChikoritaPokedex
    GetPartyCount VAR_RESULT
    GoToIfGe VAR_RESULT, 6, FloaromaTownPokecenter1F_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message FloaromaTownPokecenter1F_Text_ReceivedChikorita
    WaitFanfare
    GivePokemon SPECIES_CHIKORITA, 15, ITEM_MIRACLE_SEED, VAR_RESULT
    Message FloaromaTownPokecenter1F_Text_AskNicknameChikorita
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    CallIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_NicknamePokemon
    SetFlag FLAG_FLOAROMA_CHIKORITA_RECEIVED
    GoTo FloaromaTownPokecenter1F_GiveCyndaquil

FloaromaTownPokecenter1F_InterviewAccepted:
    PlayFanfare SEQ_SLOT_ATARI_sseq
    Message FloaromaTownPokecenter1F_Text_InterviewAccepted
    Message FloaromaTownPokecenter1F_Text_QuestionTohjoFalls
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_InterviewWrongAnswer
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    Message FloaromaTownPokecenter1F_Text_QuestionVioletBadge
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_InterviewWrongAnswer
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    Message FloaromaTownPokecenter1F_Text_QuestionOrangeApricorn
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_InterviewWrongAnswer
    PlayFanfare SEQ_SLOT_OOATARI_sseq
    Message FloaromaTownPokecenter1F_Text_CutToBattle
    CloseMessage
    WaitFanfare
    StartTrainerBattle TRAINER_RENEGADE_1021_JENNY
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, FloaromaTownPokecenter1F_InterviewBlackout
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    Message FloaromaTownPokecenter1F_Text_InterviewWon
    WaitButton
    CloseMessage
    SetFlag FLAG_FLOAROMA_INTERVIEW_WON
    ReleaseAll
    End

FloaromaTownPokecenter1F_PartyFull:
    Message FloaromaTownPokecenter1F_Text_PartyFull
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownPokecenter1F_NicknamePokemon:
    GetPartyCount 0x4000
    SubVar 0x4000, 1
    FadeScreenOut
    WaitFadeScreen
    OpenPokemonNamingScreen 0x4000, VAR_RESULT
    CallIfNe VAR_RESULT, 1, FloaromaTownPokecenter1F_RecordNickname
    FadeScreenIn
    WaitFadeScreen
    Return

FloaromaTownPokecenter1F_InterviewWrongAnswer:
    WaitFanfare
    PlaySE SEQ_SE_DP_BOX03_sseq
    WaitSE SEQ_SE_DP_BOX03_sseq
    Message FloaromaTownPokecenter1F_Text_InterviewWrongAnswer
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownPokecenter1F_InterviewBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

FloaromaTownPokecenter1F_RecordNickname:
    IncrementGameRecord RECORD_POKEMON_NICKNAMED
    Return

FloaromaTownPokecenter1F_GiveCyndaquil:
    Message FloaromaTownPokecenter1F_Text_CyndaquilPokedex
    GetPartyCount VAR_RESULT
    GoToIfGe VAR_RESULT, 6, FloaromaTownPokecenter1F_PartyFull
    PlayFanfare SEQ_FANFA4_sseq
    Message FloaromaTownPokecenter1F_Text_ReceivedCyndaquil
    WaitFanfare
    GivePokemon SPECIES_CYNDAQUIL, 15, ITEM_CHARCOAL, VAR_RESULT
    Message FloaromaTownPokecenter1F_Text_AskNicknameCyndaquil
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    CallIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_NicknamePokemon
    SetFlag FLAG_FLOAROMA_CYNDAQUIL_RECEIVED
    GoTo FloaromaTownPokecenter1F_GiveTotodile

FloaromaTownPokecenter1F_GiveTotodile:
    Message FloaromaTownPokecenter1F_Text_TotodilePokedex
    GetPartyCount VAR_RESULT
    GoToIfGe VAR_RESULT, 6, FloaromaTownPokecenter1F_PartyFull
    PlayFanfare SEQ_FANFA4_sseq
    Message FloaromaTownPokecenter1F_Text_ReceivedTotodile
    WaitFanfare
    GivePokemon SPECIES_TOTODILE, 15, ITEM_MYSTIC_WATER, VAR_RESULT
    Message FloaromaTownPokecenter1F_Text_AskNicknameTotodile
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    CallIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_NicknamePokemon
    Message FloaromaTownPokecenter1F_Text_CameramanFarewell
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    SetFlag FLAG_UNK_0x0A15
    RemoveObject LOCALID_FLOAROMA_REPORTER
    RemoveObject LOCALID_FLOAROMA_CAMERAMAN
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End
