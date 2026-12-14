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

SolaceonRuinsRoom7_Jirachi:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet 0x08D9, SolaceonRuinsRoom7_JirachiBattle
    CheckPartyHasSpecies VAR_RESULT, SPECIES_JIGGLYPUFF
    GoToIfEq VAR_RESULT, FALSE, SolaceonRuinsRoom7_JirachiSleeping
    Message SolaceonRuinsRoom7_Text_Imported_009
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, SolaceonRuinsRoom7_JirachiDeclined
    CloseMessage
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_JIGGLYPUFF
    SetObjectEventPos LOCALID_JIGGLYPUFF, 5, 6
    AddObject LOCALID_JIGGLYPUFF
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    PlayCry SPECIES_JIGGLYPUFF
    Message SolaceonRuinsRoom7_Text_Imported_012
    CloseMessage
    WaitCry
    PlayFanfare 0x0447
    ApplyMovement LOCALID_JIGGLYPUFF, SolaceonRuinsRoom7_Movement_JigglypuffSings
    WaitMovement
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_JIGGLYPUFF
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_JIRACHI, SolaceonRuinsRoom7_Movement_JirachiAppears
    WaitMovement
    Message SolaceonRuinsRoom7_Text_Imported_010
    CloseMessage
    WaitTime 15, VAR_0x800C
    WaitFanfare
    SetFlag 0x08D9
    FacePlayer
    ApplyMovement LOCALID_JIRACHI, SolaceonRuinsRoom7_Movement_PlayerReact
    WaitMovement
    GoTo SolaceonRuinsRoom7_JirachiBattle

SolaceonRuinsRoom7_JirachiSignBlankUnused:
    Message SolaceonRuinsRoom7_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiSignBlank:
    Message SolaceonRuinsRoom7_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiSignRequest:
    Message SolaceonRuinsRoom7_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiSignHint:
SolaceonRuinsRoom7_JirachiEscaped:
    ReleaseAll
    End

SolaceonRuinsRoom7_JirachiBattle:
    FacePlayer
    PlayCry SPECIES_JIRACHI
    Message SolaceonRuinsRoom7_Text_Imported_011
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_JIRACHI, 40
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, SolaceonRuinsRoom7_JirachiLost
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, SolaceonRuinsRoom7_JirachiEscaped
    RemoveObject LOCALID_JIRACHI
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

    .balign 4, 0
SolaceonRuinsRoom7_Movement_JigglypuffSings:
    WalkSlowWest 2
    JumpOnSpotFastNorth
    Delay8 2
    WalkSlowEast 4
    JumpOnSpotFastNorth
    Delay8 2
    WalkSlowWest 2
    JumpOnSpotFastNorth 2
    Delay8 2
    WalkOnSpotNormalWest
    WalkOnSpotNormalSouth
    WalkOnSpotNormalEast
    WalkOnSpotNormalNorth
    WalkOnSpotNormalWest
    WalkOnSpotNormalSouth
    WalkOnSpotNormalEast
    WalkOnSpotNormalNorth
    JumpOnSpotFastNorth 2
    Delay8 2
    EndMovement

    .balign 4, 0
SolaceonRuinsRoom7_Movement_JirachiAppears:
    JumpOnSpotFastSouth 2
    EndMovement
