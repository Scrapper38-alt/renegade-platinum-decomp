#include "macros/scrcmd.inc"
#include "res/text/bank/jubilife_city_pokecenter_1f.h"
#include "res/field/maps/locals/jubilife_city_pokecenter_1f.h"


    ScriptEntry JubilifeCityPokecenter1F_Nurse
    ScriptEntry JubilifeCityPokecenter1F_Twin
    ScriptEntry JubilifeCityPokecenter1F_SchoolKidM
    ScriptEntry JubilifeCityPokecenter1F_TrainerF
    ScriptEntry JubilifeCityPokecenter1F_Cameraman
    ScriptEntry JubilifeCityPokecenter1F_Interviewer
    ScriptEntry JubilifeCityPokecenter1F_MigrateSave
    ScriptEntryEnd

JubilifeCityPokecenter1F_Nurse:
    SetVar VAR_0x8007, LOCALID_JUBILIFE_NURSE
    CallCommonScript CommonScript_PokecenterNurse
    End

JubilifeCityPokecenter1F_Twin:
    NPCMessage JubilifeCityPokecenter1F_Text_StrengthsAndWeaknesses
    End

JubilifeCityPokecenter1F_SchoolKidM:
    NPCMessage JubilifeCityPokecenter1F_Text_ChatAndTradeInUnionRoom
    End

JubilifeCityPokecenter1F_TrainerF:
    NPCMessage JubilifeCityPokecenter1F_Text_CanStillCatchWithSixPokemon
    End

JubilifeCityPokecenter1F_Cameraman:
    NPCMessage JubilifeCityPokecenter1F_Text_CameramanIntro
    End

JubilifeCityPokecenter1F_Interviewer:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    GoToIfSet 0x0904, JubilifeCityPokecenter1F_GiveSquirtle
    GoToIfSet 0x0903, JubilifeCityPokecenter1F_GiveCharmander
    GoToIfSet 0x08C6, JubilifeCityPokecenter1F_GiveBulbasaur
    Message JubilifeCityPokecenter1F_Text_InterviewerOffer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, JubilifeCityPokecenter1F_InterviewAccepted
    Message JubilifeCityPokecenter1F_Text_InterviewDeclined
    GoTo JubilifeCityPokecenter1F_InterviewEnd

JubilifeCityPokecenter1F_InterviewAccepted:
    PlayFanfare SEQ_SLOT_ATARI_sseq
    Message JubilifeCityPokecenter1F_Text_InterviewAccepted
    Message JubilifeCityPokecenter1F_Text_QuestionPikachu
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, JubilifeCityPokecenter1F_WrongAnswer
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    Message JubilifeCityPokecenter1F_Text_QuestionSaffron
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, JubilifeCityPokecenter1F_WrongAnswer
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    Message JubilifeCityPokecenter1F_Text_QuestionOak
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, JubilifeCityPokecenter1F_WrongAnswer
    PlayFanfare SEQ_SLOT_OOATARI_sseq
    Message JubilifeCityPokecenter1F_Text_QuestionTower
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, JubilifeCityPokecenter1F_WrongAnswer
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    Message JubilifeCityPokecenter1F_Text_QuestionBattle
    ShowYesNoMenu VAR_RESULT
    Message JubilifeCityPokecenter1F_Text_BattleStart
    CloseMessage
    WaitFanfare
    StartTrainerBattle TRAINER_RENEGADE_1022_KAYLA
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, JubilifeCityPokecenter1F_InterviewBlackout
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    Message JubilifeCityPokecenter1F_Text_InterviewWon
    WaitButton
    CloseMessage
    SetFlag 0x08C6
    ReleaseAll
    End

JubilifeCityPokecenter1F_InterviewBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

JubilifeCityPokecenter1F_WrongAnswer:
    WaitFanfare
    PlaySE SEQ_SE_DP_BOX03_sseq
    WaitSE SEQ_SE_DP_BOX03_sseq
    Message JubilifeCityPokecenter1F_Text_WrongAnswer
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCityPokecenter1F_GiveBulbasaur:
    Message JubilifeCityPokecenter1F_Text_GiftIntro
    Message JubilifeCityPokecenter1F_Text_BulbasaurPokedex
    GetPartyCount VAR_0x8000
    GoToIfGe VAR_0x8000, 6, JubilifeCityPokecenter1F_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message JubilifeCityPokecenter1F_Text_ReceivedBulbasaur
    WaitFanfare
    GivePokemon SPECIES_BULBASAUR, 5, ITEM_MIRACLE_SEED, VAR_RESULT
    GoTo JubilifeCityPokecenter1F_AskNicknameBulbasaur

JubilifeCityPokecenter1F_GiveCharmander:
    GetPartyCount VAR_0x8000
    Message JubilifeCityPokecenter1F_Text_CharmanderPokedex
    GoToIfGe VAR_0x8000, 6, JubilifeCityPokecenter1F_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message JubilifeCityPokecenter1F_Text_ReceivedCharmander
    WaitFanfare
    GivePokemon SPECIES_CHARMANDER, 5, ITEM_CHARCOAL, VAR_RESULT
    GoTo JubilifeCityPokecenter1F_AskNicknameCharmander

JubilifeCityPokecenter1F_GiveSquirtle:
    GetPartyCount VAR_0x8000
    Message JubilifeCityPokecenter1F_Text_SquirtlePokedex
    GoToIfGe VAR_0x8000, 6, JubilifeCityPokecenter1F_PartyFull
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message JubilifeCityPokecenter1F_Text_ReceivedSquirtle
    WaitFanfare
    GivePokemon SPECIES_SQUIRTLE, 5, ITEM_MYSTIC_WATER, VAR_RESULT
    GoTo JubilifeCityPokecenter1F_AskNicknameSquirtle

JubilifeCityPokecenter1F_AskNicknameBulbasaur:
    Message JubilifeCityPokecenter1F_Text_AskNicknameBulbasaur
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, JubilifeCityPokecenter1F_NicknameBulbasaur
    CloseMessage
    GoTo JubilifeCityPokecenter1F_AfterNicknameBulbasaur
JubilifeCityPokecenter1F_NicknameBulbasaur:
    CloseMessage
    Call JubilifeCityPokecenter1F_NicknamePokemon
JubilifeCityPokecenter1F_AfterNicknameBulbasaur:
    SetFlag 0x0903
    GoTo JubilifeCityPokecenter1F_GiveCharmander

JubilifeCityPokecenter1F_AskNicknameCharmander:
    Message JubilifeCityPokecenter1F_Text_AskNicknameCharmander
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, JubilifeCityPokecenter1F_NicknameCharmander
    CloseMessage
    GoTo JubilifeCityPokecenter1F_AfterNicknameCharmander
JubilifeCityPokecenter1F_NicknameCharmander:
    CloseMessage
    Call JubilifeCityPokecenter1F_NicknamePokemon
JubilifeCityPokecenter1F_AfterNicknameCharmander:
    SetFlag 0x0904
    GoTo JubilifeCityPokecenter1F_GiveSquirtle

JubilifeCityPokecenter1F_AskNicknameSquirtle:
    Message JubilifeCityPokecenter1F_Text_AskNicknameSquirtle
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, JubilifeCityPokecenter1F_NicknameSquirtle
    CloseMessage
    GoTo JubilifeCityPokecenter1F_AfterNicknameSquirtle
JubilifeCityPokecenter1F_NicknameSquirtle:
    CloseMessage
    Call JubilifeCityPokecenter1F_NicknamePokemon
JubilifeCityPokecenter1F_AfterNicknameSquirtle:
    GoTo JubilifeCityPokecenter1F_FinishStarterGifts

JubilifeCityPokecenter1F_NicknamePokemon:
    GetPartyCount VAR_0x8001
    SubVar VAR_0x8001, 1
    FadeScreenOut
    WaitFadeScreen
    OpenPokemonNamingScreen VAR_0x8001, VAR_RESULT
    CallIfNe VAR_RESULT, 1, JubilifeCityPokecenter1F_RecordNickname
    FadeScreenIn
    WaitFadeScreen
    Return

JubilifeCityPokecenter1F_RecordNickname:
    IncrementGameRecord RECORD_POKEMON_NICKNAMED
    Return

JubilifeCityPokecenter1F_FinishStarterGifts:
    Message JubilifeCityPokecenter1F_Text_CameramanFarewell
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    SetFlag FLAG_UNK_0x0A16
    RemoveObject LOCALID_JUBILIFE_REPORTER
    RemoveObject LOCALID_JUBILIFE_CAMERAMAN
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End

JubilifeCityPokecenter1F_PartyFull:
    Message JubilifeCityPokecenter1F_Text_PartyFull
JubilifeCityPokecenter1F_InterviewEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

JubilifeCityPokecenter1F_MigrateSave:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message JubilifeCityPokecenter1F_Text_MigrationIntro
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Call JubilifeCityPokecenter1F_MigrationChecks
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Message JubilifeCityPokecenter1F_Text_MigrationDone
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_JUBILIFE_SAVE_MIGRATOR
    SetFlag FLAG_UNK_0x0A3E
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End

JubilifeCityPokecenter1F_MigrationChecks:
    CheckFlag 0x09F6
    CallIf 1, JubilifeCityPokecenter1F_Migration_03F3
    CheckFlag 0x00E0
    CallIf 1, JubilifeCityPokecenter1F_Migration_0401
    CheckFlag 0x00E4
    CallIf 1, JubilifeCityPokecenter1F_Migration_0409
    CheckItem 408, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    CallIf 1, JubilifeCityPokecenter1F_Migration_041D
    CheckFlag 0x09FA
    CallIf 1, JubilifeCityPokecenter1F_Migration_0425
    CheckFlag 0x09FB
    CallIf 1, JubilifeCityPokecenter1F_Migration_0433
    CheckItem 356, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    CallIf 1, JubilifeCityPokecenter1F_Migration_0441
    CheckFlag 0x0A08
    CallIf 1, JubilifeCityPokecenter1F_Migration_0449
    CheckFlag 0x0A0C
    CallIf 1, JubilifeCityPokecenter1F_Migration_0451
    CheckFlag 0x0A0F
    CallIf 1, JubilifeCityPokecenter1F_Migration_046E
    CheckFlag 0x0A10
    CallIf 1, JubilifeCityPokecenter1F_Migration_047C
    CheckFlag 0x0A12
    CallIf 1, JubilifeCityPokecenter1F_Migration_0484
    CheckFlag 0x0A18
    CallIf 1, JubilifeCityPokecenter1F_Migration_048C
    CheckFlag 0x0964
    CallIf 1, JubilifeCityPokecenter1F_Migration_0494
    CheckFlag 0x0A3D
    CallIf 1, JubilifeCityPokecenter1F_Migration_049C
    Return

JubilifeCityPokecenter1F_Migration_03F3:
    SetVar 0x40EC, 1
    SetVar 0x406D, 1
    Return

JubilifeCityPokecenter1F_Migration_0401:
    SetVar 0x40EA, 1
    Return

JubilifeCityPokecenter1F_Migration_0409:
    SetVar 0x40EA, 2
    SetVar 0x40D2, 2
    SetVar 0x40C9, 1
    Return

JubilifeCityPokecenter1F_Migration_041D:
    SetVar 0x40B3, 1
    Return

JubilifeCityPokecenter1F_Migration_0425:
    SetVar 0x40AF, 1
    SetVar 0x4072, 1
    Return

JubilifeCityPokecenter1F_Migration_0433:
    SetVar 0x40A2, 1
    SetVar 0x408F, 1
    Return

JubilifeCityPokecenter1F_Migration_0441:
    SetVar 0x406F, 1
    Return

JubilifeCityPokecenter1F_Migration_0449:
    SetVar 0x406E, 1
    Return

JubilifeCityPokecenter1F_Migration_0451:
    CheckItem 456, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, JubilifeCityPokecenter1F_Migration_End
    SetVar 0x406C, 1
    Return

JubilifeCityPokecenter1F_Migration_046E:
    SetVar 0x4064, 7
    SetVar 0x4054, 1
    Return

JubilifeCityPokecenter1F_Migration_047C:
    SetVar 0x4049, 1
    Return

JubilifeCityPokecenter1F_Migration_0484:
    SetVar 0x403E, 1
    Return

JubilifeCityPokecenter1F_Migration_048C:
    SetVar 0x403D, 1
    Return

JubilifeCityPokecenter1F_Migration_0494:
    SetVar 0x4036, 1
    Return

JubilifeCityPokecenter1F_Migration_049C:
    SetVar 0x4036, 6
    Return

JubilifeCityPokecenter1F_Migration_End:
    Return

    .balign 4, 0
