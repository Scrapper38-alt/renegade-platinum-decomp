#include "macros/scrcmd.inc"
#include "res/text/bank/floaroma_town_pokecenter_1f.h"
#include "res/field/maps/locals/floaroma_town_pokecenter_1f.h"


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

FloaromaTownPokecenter1F_LongWayToEternaCity:
    Message FloaromaTownPokecenter1F_Text_LongWayToEternaCity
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
    GoToIfSet 0x0902, FloaromaTownPokecenter1F_GiveTotodile
    GoToIfSet 0x0901, FloaromaTownPokecenter1F_GiveCyndaquil
    GoToIfSet 0x08C5, FloaromaTownPokecenter1F_GiveChikorita
    Message FloaromaTownPokecenter1F_Text_InterviewerOffer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_InterviewAccepted
    Message FloaromaTownPokecenter1F_Text_InterviewDeclined
    GoTo FloaromaTownPokecenter1F_InterviewEnd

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
    SetFlag 0x08C5
    ReleaseAll
    End

FloaromaTownPokecenter1F_InterviewBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

FloaromaTownPokecenter1F_InterviewWrongAnswer:
    WaitFanfare
    PlaySE SEQ_SE_DP_BOX03_sseq
    WaitSE SEQ_SE_DP_BOX03_sseq
    Message FloaromaTownPokecenter1F_Text_InterviewWrongAnswer
    WaitButton
    CloseMessage
    ReleaseAll
    End

FloaromaTownPokecenter1F_GiveChikorita:
    Message FloaromaTownPokecenter1F_Text_StarterGiftIntro
    Message FloaromaTownPokecenter1F_Text_ChikoritaPokedex
    GetPartyCount VAR_0x8000
    GoToIfGe VAR_0x8000, 6, FloaromaTownPokecenter1F_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message FloaromaTownPokecenter1F_Text_ReceivedChikorita
    WaitFanfare
    GivePokemon SPECIES_CHIKORITA, 15, ITEM_MIRACLE_SEED, VAR_RESULT
    GoTo FloaromaTownPokecenter1F_AskNicknameChikorita

FloaromaTownPokecenter1F_GiveCyndaquil:
    GetPartyCount VAR_0x8000
    Message FloaromaTownPokecenter1F_Text_CyndaquilPokedex
    GoToIfGe VAR_0x8000, 6, FloaromaTownPokecenter1F_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message FloaromaTownPokecenter1F_Text_ReceivedCyndaquil
    WaitFanfare
    GivePokemon SPECIES_CYNDAQUIL, 15, ITEM_CHARCOAL, VAR_RESULT
    GoTo FloaromaTownPokecenter1F_AskNicknameCyndaquil

FloaromaTownPokecenter1F_GiveTotodile:
    GetPartyCount VAR_0x8000
    Message FloaromaTownPokecenter1F_Text_TotodilePokedex
    GoToIfGe VAR_0x8000, 6, FloaromaTownPokecenter1F_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message FloaromaTownPokecenter1F_Text_ReceivedTotodile
    WaitFanfare
    GivePokemon SPECIES_TOTODILE, 15, ITEM_MYSTIC_WATER, VAR_RESULT
    GoTo FloaromaTownPokecenter1F_AskNicknameTotodile

FloaromaTownPokecenter1F_AskNicknameChikorita:
    Message FloaromaTownPokecenter1F_Text_AskNicknameChikorita
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_NicknameChikorita
    CloseMessage
    GoTo FloaromaTownPokecenter1F_AfterNicknameChikorita
FloaromaTownPokecenter1F_NicknameChikorita:
    CloseMessage
    Call FloaromaTownPokecenter1F_NicknamePokemon
FloaromaTownPokecenter1F_AfterNicknameChikorita:
    SetFlag 0x0901
    GoTo FloaromaTownPokecenter1F_GiveCyndaquil

FloaromaTownPokecenter1F_AskNicknameCyndaquil:
    Message FloaromaTownPokecenter1F_Text_AskNicknameCyndaquil
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_NicknameCyndaquil
    CloseMessage
    GoTo FloaromaTownPokecenter1F_AfterNicknameCyndaquil
FloaromaTownPokecenter1F_NicknameCyndaquil:
    CloseMessage
    Call FloaromaTownPokecenter1F_NicknamePokemon
FloaromaTownPokecenter1F_AfterNicknameCyndaquil:
    SetFlag 0x0902
    GoTo FloaromaTownPokecenter1F_GiveTotodile

FloaromaTownPokecenter1F_AskNicknameTotodile:
    Message FloaromaTownPokecenter1F_Text_AskNicknameTotodile
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, FloaromaTownPokecenter1F_NicknameTotodile
    CloseMessage
    GoTo FloaromaTownPokecenter1F_AfterNicknameTotodile
FloaromaTownPokecenter1F_NicknameTotodile:
    CloseMessage
    Call FloaromaTownPokecenter1F_NicknamePokemon
FloaromaTownPokecenter1F_AfterNicknameTotodile:
    GoTo FloaromaTownPokecenter1F_FinishStarterGifts

FloaromaTownPokecenter1F_NicknamePokemon:
    GetPartyCount VAR_0x8001
    SubVar VAR_0x8001, 1
    FadeScreenOut
    WaitFadeScreen
    OpenPokemonNamingScreen VAR_0x8001, VAR_RESULT
    CallIfNe VAR_RESULT, 1, FloaromaTownPokecenter1F_RecordNickname
    FadeScreenIn
    WaitFadeScreen
    Return

FloaromaTownPokecenter1F_RecordNickname:
    IncrementGameRecord RECORD_POKEMON_NICKNAMED
    Return

FloaromaTownPokecenter1F_FinishStarterGifts:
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

FloaromaTownPokecenter1F_PartyFull:
    Message FloaromaTownPokecenter1F_Text_PartyFull
FloaromaTownPokecenter1F_InterviewEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
