#include "macros/scrcmd.inc"
#include "generated/tutor_locations.h"
#include "res/text/bank/route_212_house.h"

    ScriptEntry Route212House_OnTransition
    ScriptEntry Route212House_LegacyTwin
    ScriptEntry Route212House_LegacyBeauty
    ScriptEntry Route212House_Diary
    ScriptEntry Route212House_TutorRoute212
    ScriptEntry Route212House_TutorSnowpoint
    ScriptEntry Route212House_TutorSurvival
    ScriptEntry Route212House_Beauty
    ScriptEntryEnd


Route212House_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_ROUTE_212_MOVE_TUTOR
    End

Route212House_LegacyTwin:
    NPCMessage Route212House_Text_DaddyCollectsShards
    End

Route212House_LegacyBeauty:
    NPCMessage Route212House_Text_DaddyLikesBlueShards
    End

Route212House_Diary:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message Route212House_Text_BlueShardsForMe
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212House_TutorRoute212:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route212House_Text_WantToTeachMove
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212House_Script_00F3
    GoToIfEq VAR_RESULT, 1, Route212House_Script_018F
    End

Route212House_TutorSnowpoint:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route212House_Text_SupportTutorIntro
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212House_Script_019A
    GoToIfEq VAR_RESULT, 1, Route212House_Script_0236
    End

Route212House_TutorSurvival:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route212House_Text_PowerTutorIntro
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212House_Script_0241
    GoToIfEq VAR_RESULT, 1, Route212House_Script_02EA
    End

Route212House_Beauty:
    NPCMessage Route212House_Text_ThreeTutorsMovedHere
    End

Route212House_Script_00F3:
    Message Route212House_Text_TeachWhichPokemon
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_0x8000
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoToIfEq VAR_0x8000, 255, Route212House_Script_018F
    GetPartyMonSpecies 0x8000, VAR_0x8001
    GoToIfEq VAR_0x8001, 0, Route212House_Script_02F5
    CheckHasLearnableTutorMoves 0x8000, 0, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212House_Script_0300
    BufferPartyMonNickname 0, 0x8000
    Message Route212House_Text_TeachWhichMove
    ShowMoveTutorMoveSelectionMenu 0x8000, 0, 0x800C
    SetVarFromVar VAR_0x8003, 0x800C
    CompareVarToValue VAR_0x8003, 0xFFFE
    GoToIf 1, Route212House_Script_018F
    GetPartyMonMoveCount VAR_RESULT, 0x8000
    SetVarFromVar VAR_0x8002, 0x800C
    GoToIfEq VAR_RESULT, 4, Route212House_Script_030B
    GoTo Route212House_TeachMove

Route212House_Script_018F:
    Message Route212House_Text_SeeYouThen
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212House_Script_019A:
    Message Route212House_Text_Imported22
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_0x8000
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoToIfEq VAR_0x8000, 255, Route212House_Script_0236
    GetPartyMonSpecies 0x8000, VAR_0x8001
    GoToIfEq VAR_0x8001, 0, Route212House_Script_03E2
    CheckHasLearnableTutorMoves 0x8000, 2, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212House_Script_03ED
    BufferPartyMonNickname 0, 0x8000
    Message Route212House_Text_Imported25
    ShowMoveTutorMoveSelectionMenu 0x8000, 2, 0x800C
    SetVarFromVar VAR_0x8003, 0x800C
    CompareVarToValue VAR_0x8003, 0xFFFE
    GoToIf 1, Route212House_Script_0236
    GetPartyMonMoveCount VAR_RESULT, 0x8000
    SetVarFromVar VAR_0x8002, 0x800C
    GoToIfEq VAR_RESULT, 4, Route212House_Script_03F8
    GoTo Route212House_Script_04B0

Route212House_Script_0236:
    Message Route212House_Text_Imported21
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212House_Script_0241:
    Message Route212House_Text_Imported39
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_0x8000
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoToIfEq VAR_0x8000, 255, Route212House_Script_02EA
    GetPartyMonSpecies 0x8000, VAR_0x8001
    GoToIfEq VAR_0x8001, 0, Route212House_Script_04CF
    CheckHasLearnableTutorMoves 0x8000, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212House_Script_04DA
    BufferPartyMonNickname 0, 0x8000
    Message Route212House_Text_Imported42
    ShowMoveTutorMoveSelectionMenu 0x8000, 1, 0x800C
    SetVarFromVar VAR_0x8003, 0x800C
    CompareVarToValue VAR_0x8003, 0xFFFE
    GoToIf 1, Route212House_Script_02EA
    GoToIfEq VAR_0x8003, 239, Route212House_Script_068B
    GetPartyMonMoveCount VAR_RESULT, 0x8000
    SetVarFromVar VAR_0x8002, 0x800C
    GoToIfEq VAR_RESULT, 4, Route212House_Script_04E5
    GoTo Route212House_Script_059D

Route212House_Script_02EA:
    Message Route212House_Text_Imported38
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212House_Script_02F5:
    Message Route212House_Text_CantTeachEgg
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212House_Script_0300:
    Message Route212House_Text_NoMovesToTeach
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212House_Script_030B:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_DeleteOlderMove
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route212House_StopTryingToTeachMove
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    CloseMessage
    OpenSummaryScreenTeachMove 0x8000, 0x8003
    GetSummarySelectedMoveSlot VAR_0x8002
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoToIfEq VAR_0x8002, 4, Route212House_StopTryingToTeachMove
    GetPartyMonMove VAR_RESULT, 0x8000, 0x8002
    BufferMoveName 1, 0x800C
    Message Route212House_Text_OKToForgetMove
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route212House_StopTryingToTeachMove
    BufferPartyMonNickname 0, 0x8000
    GetPartyMonMove VAR_RESULT, 0x8000, 0x8002
    BufferMoveName 1, 0x800C
    Message Route212House_Text_OneTwoThreePoof
    PlaySE SEQ_SE_DP_KON_sseq
    WaitSE SEQ_SE_DP_KON_sseq
    WaitTime 30, VAR_RESULT
    Message Route212House_Text_PokemonForgotMove
    WaitTime 32, VAR_RESULT
    PlayFanfare SEQ_FANFA1_sseq
    BufferMoveName 1, 0x8003
    Message Route212House_Text_PokemonLearnedMove2
    WaitFanfare
    WaitTime 16, VAR_RESULT
    GoTo Route212House_FinalizeMove

Route212House_TeachMove:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_PokemonLearnedMove
    PlayFanfare SEQ_FANFA1_sseq
    WaitFanfare
    WaitTime 16, VAR_RESULT
    GoTo Route212House_FinalizeMove

Route212House_Script_03E2:
    Message Route212House_Text_Imported36
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212House_Script_03ED:
    Message Route212House_Text_Imported23
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212House_Script_03F8:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_Imported29
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route212House_Script_05EE
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    CloseMessage
    OpenSummaryScreenTeachMove 0x8000, 0x8003
    GetSummarySelectedMoveSlot VAR_0x8002
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoToIfEq VAR_0x8002, 4, Route212House_Script_05EE
    GetPartyMonMove VAR_RESULT, 0x8000, 0x8002
    BufferMoveName 1, 0x800C
    Message Route212House_Text_Imported32
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route212House_Script_05EE
    BufferPartyMonNickname 0, 0x8000
    GetPartyMonMove VAR_RESULT, 0x8000, 0x8002
    BufferMoveName 1, 0x800C
    Message Route212House_Text_Imported33
    PlaySE SEQ_SE_DP_KON_sseq
    WaitSE SEQ_SE_DP_KON_sseq
    WaitTime 30, VAR_RESULT
    Message Route212House_Text_Imported34
    WaitTime 32, VAR_RESULT
    PlayFanfare SEQ_FANFA1_sseq
    BufferMoveName 1, 0x8003
    Message Route212House_Text_Imported35
    WaitFanfare
    WaitTime 16, VAR_RESULT
    GoTo Route212House_Script_0612

Route212House_Script_04B0:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_Imported28
    PlayFanfare SEQ_FANFA1_sseq
    WaitFanfare
    WaitTime 16, VAR_RESULT
    GoTo Route212House_Script_0612

Route212House_Script_04CF:
    Message Route212House_Text_Imported53
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212House_Script_04DA:
    Message Route212House_Text_Imported40
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route212House_Script_04E5:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_Imported46
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route212House_Script_0620
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    CloseMessage
    OpenSummaryScreenTeachMove 0x8000, 0x8003
    GetSummarySelectedMoveSlot VAR_0x8002
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoToIfEq VAR_0x8002, 4, Route212House_Script_0620
    GetPartyMonMove VAR_RESULT, 0x8000, 0x8002
    BufferMoveName 1, 0x800C
    Message Route212House_Text_Imported49
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route212House_Script_0620
    BufferPartyMonNickname 0, 0x8000
    GetPartyMonMove VAR_RESULT, 0x8000, 0x8002
    BufferMoveName 1, 0x800C
    Message Route212House_Text_Imported50
    PlaySE SEQ_SE_DP_KON_sseq
    WaitSE SEQ_SE_DP_KON_sseq
    WaitTime 30, VAR_RESULT
    Message Route212House_Text_Imported51
    WaitTime 32, VAR_RESULT
    PlayFanfare SEQ_FANFA1_sseq
    BufferMoveName 1, 0x8003
    Message Route212House_Text_Imported52
    WaitFanfare
    WaitTime 16, VAR_RESULT
    GoTo Route212House_Script_0644

Route212House_Script_059D:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_Imported45
    PlayFanfare SEQ_FANFA1_sseq
    WaitFanfare
    WaitTime 16, VAR_RESULT
    GoTo Route212House_Script_0644

Route212House_StopTryingToTeachMove:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_StopTryingToTeachMove
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212House_DidntLearnMove
    GoTo Route212House_Script_030B

Route212House_FinalizeMove:
    ResetMoveSlot 0x8000, 0x8002, 0x8003
    GoTo Route212House_Script_018F

Route212House_Script_05EE:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_Imported30
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212House_Script_0665
    GoTo Route212House_Script_03F8

Route212House_Script_0612:
    ResetMoveSlot 0x8000, 0x8002, 0x8003
    GoTo Route212House_Script_0236

Route212House_Script_0620:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_Imported47
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route212House_Script_0678
    GoTo Route212House_Script_04E5

Route212House_Script_0644:
    ResetMoveSlot 0x8000, 0x8002, 0x8003
    GoTo Route212House_Script_02EA

Route212House_DidntLearnMove:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_PokemonDidntLearnMove
    GoTo Route212House_Script_018F

Route212House_Script_0665:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_Imported31
    GoTo Route212House_Script_0236

Route212House_Script_0678:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8003
    Message Route212House_Text_Imported48
    GoTo Route212House_Script_02EA

Route212House_Script_068B:
    Message Route212House_Text_HurricaneUnavailable
    WaitButton
    CloseMessage
    ReleaseAll
    End
