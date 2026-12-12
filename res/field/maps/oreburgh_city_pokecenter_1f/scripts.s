#include "macros/scrcmd.inc"
#include "res/text/bank/menu_entries.h"
#include "res/text/bank/oreburgh_city_pokecenter_1f.h"
#include "res/field/maps/locals/oreburgh_city_pokecenter_1f.h"


    ScriptEntry OreburghCityPokecenter1F_Nurse
    ScriptEntry OreburghCityPokecenter1F_NinjaBoy
    ScriptEntry OreburghCityPokecenter1F_AceTrainerF
    ScriptEntry OreburghCityPokecenter1F_Psychic
    ScriptEntry OreburghCityPokecenter1F_Gentleman
    ScriptEntry OreburghCityPokecenter1F_KidWithNDSWest
    ScriptEntry OreburghCityPokecenter1F_KidWithNDSEast
    ScriptEntry OreburghCityPokecenter1F_Interviewer
    ScriptEntry OreburghCityPokecenter1F_Cameraman
    ScriptEntryEnd

OreburghCityPokecenter1F_Nurse:
    SetVar VAR_0x8007, LOCALID_OREBURGH_NURSE
    CallCommonScript CommonScript_PokecenterNurse
    End

OreburghCityPokecenter1F_NinjaBoy:
    NPCMessage OreburghCityPokecenter1F_Text_IGotAPalPadDownstairs
    End

OreburghCityPokecenter1F_AceTrainerF:
    NPCMessage OreburghCityPokecenter1F_Text_SwitchOnThePC
    End

OreburghCityPokecenter1F_Psychic:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_CHOSE_UNION_ROOM_APPEARANCE, OreburghCityPokecenter1F_WhatKindOfTrainerDoYouLike
    Message OreburghCityPokecenter1F_Text_TellMeFavoriteKindOfTrainer
    GoTo OreburghCityPokecenter1F_BeWhichKindOfTrainer

OreburghCityPokecenter1F_WhatKindOfTrainerDoYouLike:
    BufferTrainerClassFromAppearance 0
    Message OreburghCityPokecenter1F_Text_WhatKindOfTrainerDoYouLike
    GoTo OreburghCityPokecenter1F_BeWhichKindOfTrainer

OreburghCityPokecenter1F_BeWhichKindOfTrainer:
    Message OreburghCityPokecenter1F_Text_BeWhichKindOfTrainer
    LoadTrainerAppearances
    InitGlobalTextMenu 1, 1, 0, VAR_RESULT
    AddMenuEntryImm MenuEntries_Text_TrainerAppearanceVariant1, 0
    AddMenuEntryImm MenuEntries_Text_TrainerAppearanceVariant2, 1
    AddMenuEntryImm MenuEntries_Text_TrainerAppearanceVariant3, 2
    AddMenuEntryImm MenuEntries_Text_TrainerAppearanceVariant4, 3
    AddMenuEntryImm MenuEntries_Text_TrainerAppearancesExit, 4
    ShowMenu
    SetVar VAR_0x8004, VAR_RESULT
    SetVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 4, OreburghCityPokecenter1F_IllJustTalkToYouLater
    GoToIfEq VAR_0x8008, -2, OreburghCityPokecenter1F_IllJustTalkToYouLater
    GetTrainerInfoTrainerClass VAR_0x8004, VAR_0x8005
    BufferTrainerClassNameWithArticle 0, VAR_0x8005
    CapitalizeFirstLetter 0
    Message OreburghCityPokecenter1F_Text_IsThisWhatYouWantToBe
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityPokecenter1F_SetTrainerClass
    GoTo OreburghCityPokecenter1F_BeWhichKindOfTrainer

OreburghCityPokecenter1F_IllJustTalkToYouLater:
    Message OreburghCityPokecenter1F_Text_IllJustTalkToYouLater
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCityPokecenter1F_SetTrainerClass:
    BufferTrainerClassNameWithArticle 0, VAR_0x8005
    Message OreburghCityPokecenter1F_Text_SoThisIsWhatYouLike
    SetFlag FLAG_CHOSE_UNION_ROOM_APPEARANCE
    CalculateTrainerInfoAppearance VAR_0x8004, VAR_0x8005
    SetTrainerInfoAppearance VAR_0x8005
    GoTo OreburghCityPokecenter1F_IllJustTalkToYouLater

OreburghCityPokecenter1F_Gentleman:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_GAME_COMPLETED, OreburghCityPokecenter1F_WhatOrWhoIsTeamGalactic
    Message OreburghCityPokecenter1F_Text_TeamGalacticIsAMystery
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCityPokecenter1F_WhatOrWhoIsTeamGalactic:
    Message OreburghCityPokecenter1F_Text_WhatOrWhoIsTeamGalactic
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCityPokecenter1F_KidWithNDSWest:
    NPCMessage OreburghCityPokecenter1F_Text_CaptureBattleVideoUsingVsRecorder
    End

OreburghCityPokecenter1F_KidWithNDSEast:
    NPCMessage OreburghCityPokecenter1F_Text_CoolYouHaveAVsRecorder
    End

OreburghCityPokecenter1F_Cameraman:
    NPCMessage OreburghCityPokecenter1F_Text_CameramanIntro
    End

OreburghCityPokecenter1F_Interviewer:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    GoToIfSet 0x0907, OreburghCityPokecenter1F_GiveMudkip
    GoToIfSet 0x0906, OreburghCityPokecenter1F_GiveTorchic
    GoToIfSet 0x08C4, OreburghCityPokecenter1F_GiveTreecko
    Message OreburghCityPokecenter1F_Text_InterviewerOffer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityPokecenter1F_InterviewAccepted
    Message OreburghCityPokecenter1F_Text_InterviewDeclined
    GoTo OreburghCityPokecenter1F_InterviewEnd

OreburghCityPokecenter1F_InterviewAccepted:
    PlayFanfare SEQ_SLOT_ATARI_sseq
    Message OreburghCityPokecenter1F_Text_InterviewAccepted
    Message OreburghCityPokecenter1F_Text_QuestionFallarbor
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, OreburghCityPokecenter1F_WrongAnswer
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    Message OreburghCityPokecenter1F_Text_QuestionReporters
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityPokecenter1F_WrongAnswer
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    Message OreburghCityPokecenter1F_Text_QuestionLisia
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityPokecenter1F_WrongAnswer
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    PlayFanfare SEQ_SLOT_OOATARI_sseq
    Message OreburghCityPokecenter1F_Text_QuestionHome
    ShowYesNoMenu VAR_RESULT
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    CallIfEq VAR_RESULT, MENU_YES, OreburghCityPokecenter1F_YesTown
    CallIfEq VAR_RESULT, MENU_NO, OreburghCityPokecenter1F_NoTown
    Message OreburghCityPokecenter1F_Text_QuestionBattle
    ShowYesNoMenu VAR_RESULT
    Message OreburghCityPokecenter1F_Text_BattleStart
    CloseMessage
    WaitFanfare
    StartTrainerBattle TRAINER_RENEGADE_0934_HELEN
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghCityPokecenter1F_InterviewBlackout
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    Message OreburghCityPokecenter1F_Text_InterviewWon
    WaitButton
    CloseMessage
    SetFlag 0x08C4
    ReleaseAll
    End

OreburghCityPokecenter1F_InterviewBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

OreburghCityPokecenter1F_WrongAnswer:
    WaitFanfare
    PlaySE SEQ_SE_DP_BOX03_sseq
    WaitSE SEQ_SE_DP_BOX03_sseq
    Message OreburghCityPokecenter1F_Text_WrongAnswer
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCityPokecenter1F_GiveTreecko:
    Message OreburghCityPokecenter1F_Text_GiftIntro
    Message OreburghCityPokecenter1F_Text_TreeckoPokedex
    GetPartyCount VAR_0x8000
    GoToIfGe VAR_0x8000, 6, OreburghCityPokecenter1F_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message OreburghCityPokecenter1F_Text_ReceivedTreecko
    WaitFanfare
    GivePokemon SPECIES_TREECKO, 10, ITEM_MIRACLE_SEED, VAR_RESULT
    GoTo OreburghCityPokecenter1F_AskNicknameTreecko

OreburghCityPokecenter1F_GiveTorchic:
    GetPartyCount VAR_0x8000
    Message OreburghCityPokecenter1F_Text_TorchicPokedex
    GoToIfGe VAR_0x8000, 6, OreburghCityPokecenter1F_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message OreburghCityPokecenter1F_Text_ReceivedTorchic
    WaitFanfare
    GivePokemon SPECIES_TORCHIC, 10, ITEM_CHARCOAL, VAR_RESULT
    GoTo OreburghCityPokecenter1F_AskNicknameTorchic

OreburghCityPokecenter1F_GiveMudkip:
    GetPartyCount VAR_0x8000
    Message OreburghCityPokecenter1F_Text_MudkipPokedex
    GoToIfGe VAR_0x8000, 6, OreburghCityPokecenter1F_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message OreburghCityPokecenter1F_Text_ReceivedMudkip
    WaitFanfare
    GivePokemon SPECIES_MUDKIP, 10, ITEM_MYSTIC_WATER, VAR_RESULT
    GoTo OreburghCityPokecenter1F_AskNicknameMudkip

OreburghCityPokecenter1F_AskNicknameTreecko:
    Message OreburghCityPokecenter1F_Text_AskNicknameTreecko
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityPokecenter1F_NicknameTreecko
    CloseMessage
    GoTo OreburghCityPokecenter1F_AfterNicknameTreecko
OreburghCityPokecenter1F_NicknameTreecko:
    CloseMessage
    Call OreburghCityPokecenter1F_NicknamePokemon
OreburghCityPokecenter1F_AfterNicknameTreecko:
    SetFlag 0x0906
    GoTo OreburghCityPokecenter1F_GiveTorchic

OreburghCityPokecenter1F_AskNicknameTorchic:
    Message OreburghCityPokecenter1F_Text_AskNicknameTorchic
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityPokecenter1F_NicknameTorchic
    CloseMessage
    GoTo OreburghCityPokecenter1F_AfterNicknameTorchic
OreburghCityPokecenter1F_NicknameTorchic:
    CloseMessage
    Call OreburghCityPokecenter1F_NicknamePokemon
OreburghCityPokecenter1F_AfterNicknameTorchic:
    SetFlag 0x0907
    GoTo OreburghCityPokecenter1F_GiveMudkip

OreburghCityPokecenter1F_AskNicknameMudkip:
    Message OreburghCityPokecenter1F_Text_AskNicknameMudkip
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityPokecenter1F_NicknameMudkip
    CloseMessage
    GoTo OreburghCityPokecenter1F_AfterNicknameMudkip
OreburghCityPokecenter1F_NicknameMudkip:
    CloseMessage
    Call OreburghCityPokecenter1F_NicknamePokemon
OreburghCityPokecenter1F_AfterNicknameMudkip:
    GoTo OreburghCityPokecenter1F_FinishStarterGifts

OreburghCityPokecenter1F_NicknamePokemon:
    GetPartyCount VAR_0x8001
    SubVar VAR_0x8001, 1
    FadeScreenOut
    WaitFadeScreen
    OpenPokemonNamingScreen VAR_0x8001, VAR_RESULT
    CallIfNe VAR_RESULT, 1, OreburghCityPokecenter1F_RecordNickname
    FadeScreenIn
    WaitFadeScreen
    Return

OreburghCityPokecenter1F_RecordNickname:
    IncrementGameRecord RECORD_POKEMON_NICKNAMED
    Return

OreburghCityPokecenter1F_FinishStarterGifts:
    Message OreburghCityPokecenter1F_Text_CameramanFarewell
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    SetFlag FLAG_UNK_0x0A14
    RemoveObject LOCALID_OREBURGH_REPORTER
    RemoveObject LOCALID_OREBURGH_CAMERAMAN
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End

OreburghCityPokecenter1F_PartyFull:
    Message OreburghCityPokecenter1F_Text_PartyFull
OreburghCityPokecenter1F_InterviewEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCityPokecenter1F_YesTown:
    Message OreburghCityPokecenter1F_Text_AnswerYesTown
    Return

OreburghCityPokecenter1F_NoTown:
    Message OreburghCityPokecenter1F_Text_AnswerNoTown
    Return

    .balign 4, 0
