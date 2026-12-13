#include "macros/scrcmd.inc"
#include "res/text/bank/solaceon_ruins_room_7.h"
#include "res/field/maps/locals/solaceon_ruins_room_7.h"


    ScriptEntry SolaceonRuinsRoom7_Inscription
    ScriptEntry SolaceonRuinsRoom7_JirachiSign
    ScriptEntry SolaceonRuinsRoom7_Jirachi
    ScriptEntryEnd

SolaceonRuinsRoom7_Inscription:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    MessageUnown SolaceonRuinsRoom7_Text_AllLivesTouchOtherLives
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiSign:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet 0x08DE, SolaceonRuinsRoom7_JirachiSignBlank
    GoToIfSet 0x08DD, SolaceonRuinsRoom7_JirachiSignRequest
    Message SolaceonRuinsRoom7_Text_Imported_007
    WaitButton
    CloseMessage
    GoToIfUnset 0x08DA, SolaceonRuinsRoom7_JirachiSignHint
    GoToIfUnset 0x08DB, SolaceonRuinsRoom7_JirachiSignHint
    GoToIfUnset 0x08DC, SolaceonRuinsRoom7_JirachiSignHint
    WaitTime 10, VAR_0x800C
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    PlayCry SPECIES_JIRACHI
    WaitCry
    ClearFlag FLAG_UNK_0x0A3C
    AddObject LOCALID_JIRACHI
    FadeScreen 6, 6, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_PLAYER, SolaceonRuinsRoom7_Movement_PlayerReact
    WaitMovement
    WaitTime 10, VAR_0x800C
    Message SolaceonRuinsRoom7_Text_Imported_013
    WaitButton
    CloseMessage
    SetFlag 0x08DD
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiSignRequest:
    Message SolaceonRuinsRoom7_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiSignHint:
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiSignBlank:
    Message SolaceonRuinsRoom7_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom7_Jirachi:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfUnset 0x08DD, SolaceonRuinsRoom7_JirachiSleeping
    CheckPartyHasSpecies VAR_RESULT, SPECIES_JIGGLYPUFF
    GoToIfEq VAR_RESULT, FALSE, SolaceonRuinsRoom7_JirachiSleeping
    Message SolaceonRuinsRoom7_Text_Imported_009
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, SolaceonRuinsRoom7_JirachiDeclined
    CloseMessage
    Message SolaceonRuinsRoom7_Text_Imported_004
    CloseMessage
    SetObjectEventPos LOCALID_JIGGLYPUFF, 5, 4
    PlayCry SPECIES_JIGGLYPUFF
    WaitCry
    Message SolaceonRuinsRoom7_Text_Imported_012
    WaitButton
    CloseMessage
    SetObjectEventPos LOCALID_JIGGLYPUFF, 999, 999
    PlayCry SPECIES_JIRACHI
    WaitCry
    Message SolaceonRuinsRoom7_Text_Imported_011
    WaitButton
    Message SolaceonRuinsRoom7_Text_Imported_010
    WaitButton
    Message SolaceonRuinsRoom7_Text_Imported_013
    WaitButton
    CloseMessage
    StartLegendaryBattle SPECIES_JIRACHI, 40
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, SolaceonRuinsRoom7_JirachiLost
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, SolaceonRuinsRoom7_JirachiEscaped
    SetFlag FLAG_UNK_0x0A3C
    SetFlag 0x08DE
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiSleeping:
    Message SolaceonRuinsRoom7_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiDeclined:
    Message SolaceonRuinsRoom7_Text_Imported_005
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiEscaped:
    Message SolaceonRuinsRoom7_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiLost:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
SolaceonRuinsRoom7_Movement_PlayerReact:
    EmoteExclamationMark
    EndMovement
