#include "macros/scrcmd.inc"
#include "res/text/bank/jubilife_city.h"


    ScriptEntry Everywhere_Empty
    ScriptEntry Everywhere_CameraZoom
    ScriptEntry Everywhere_LookerTransition
    ScriptEntry Everywhere_SetGlobalState
    ScriptEntry Everywhere_Articuno
    ScriptEntry Everywhere_Moltres
    ScriptEntry Everywhere_Lugia
    ScriptEntry Everywhere_Looker
    ScriptEntry Everywhere_Kyogre
    ScriptEntryEnd

Everywhere_Empty:
    End

Everywhere_CameraZoom:
    LockAll
    ScrCmd_29F 1
    ReleaseAll
    End

Everywhere_LookerTransition:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message 3
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    Message 4
    WaitButton
    CloseMessage
    ReleaseAll
    End

Everywhere_SetGlobalState:
    SetFlag FLAG_UNK_0x0A10
    SetVar 0x4049, 1
    End

Everywhere_Articuno:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message 6
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, MENU_NO, Everywhere_CloseReleaseEnd
    FadeOutBGM 0, 10
    Message 7
    CloseMessage
    WaitTime 30, VAR_0x800C
    PlayCry SPECIES_ARTICUNO
    Message 5
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_ARTICUNO, 60
    ClearFlag 0x008E
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, FALSE, Everywhere_BlackOut
    CheckDidNotCapture VAR_0x800C
    GoToIfEq VAR_0x800C, TRUE, Everywhere_ReleaseEnd
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject 1
    SetFlag FLAG_UNK_0x0A29
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Message 10
    WaitButton
    CloseMessage
    ReleaseAll
    End

Everywhere_Moltres:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message 11
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, MENU_NO, Everywhere_CloseReleaseEnd
    FadeOutBGM 0, 10
    Message 7
    CloseMessage
    WaitTime 30, VAR_0x800C
    PlayCry SPECIES_MOLTRES
    Message 5
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_MOLTRES, 60
    ClearFlag 0x008E
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, FALSE, Everywhere_BlackOut
    CheckDidNotCapture VAR_0x800C
    GoToIfEq VAR_0x800C, TRUE, Everywhere_ReleaseEnd
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject 0
    SetFlag FLAG_UNK_0x0A2B
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Message 10
    WaitButton
    CloseMessage
    ReleaseAll
    End

Everywhere_Lugia:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message 12
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, MENU_NO, Everywhere_CloseReleaseEnd
    FadeOutBGM 0, 10
    Message 7
    CloseMessage
    WaitTime 30, VAR_0x800C
    CheckItem ITEM_POINT_CARD, 1, VAR_0x800C
    GoToIfEq VAR_0x800C, FALSE, Everywhere_NoItem
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    Message 19
    CloseMessage
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    PlayCry SPECIES_LUGIA
    Message 14
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_LUGIA, 70
    ClearFlag 0x008E
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, FALSE, Everywhere_BlackOut
    CheckDidNotCapture VAR_0x800C
    GoToIfEq VAR_0x800C, TRUE, Everywhere_ReleaseEnd
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject 10
    SetFlag FLAG_UNK_0x0A33
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Message 10
    WaitButton
    CloseMessage
    ReleaseAll
    End

Everywhere_Looker:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message 13
    WaitButton
    CloseMessage
    ReleaseAll
    End

Everywhere_Kyogre:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message 16
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, MENU_NO, Everywhere_CloseReleaseEnd
    FadeOutBGM 0, 10
    Message 7
    CloseMessage
    WaitTime 30, VAR_0x800C
    CheckItem ITEM_COUPON_2, 1, VAR_0x800C
    GoToIfEq VAR_0x800C, FALSE, Everywhere_NoItem
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    Message 17
    CloseMessage
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    PlayCry SPECIES_KYOGRE
    Message 15
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_KYOGRE, 70
    ClearFlag 0x008E
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, FALSE, Everywhere_BlackOut
    CheckDidNotCapture VAR_0x800C
    GoToIfEq VAR_0x800C, TRUE, Everywhere_ReleaseEnd
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject 24
    SetFlag FLAG_UNK_0x0A35
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Message 10
    WaitButton
    CloseMessage
    ReleaseAll
    End

Everywhere_CloseReleaseEnd:
    CloseMessage
    ReleaseAll
    End

Everywhere_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

Everywhere_ReleaseEnd:
    ReleaseAll
    End

Everywhere_NoItem:
    FadeOutBGM 100, 10
    Message 18
    WaitButton
    CloseMessage
    ReleaseAll
    End
