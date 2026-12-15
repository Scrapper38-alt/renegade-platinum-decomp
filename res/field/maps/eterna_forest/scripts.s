#include "macros/scrcmd.inc"
#include "res/text/bank/eterna_forest.h"
#include "res/field/maps/locals/eterna_forest.h"

    ScriptEntry EternaForest_CoordEvent_CherylStartFollowing
    ScriptEntry EternaForest_CoordEvent_PlayerLeaveCheryl
    ScriptEntry EternaForest_CoordEvent_CherylLeavePlayer
    ScriptEntry EternaForest_Dummy4
    ScriptEntry EternaForest_Dummy5
    ScriptEntry EternaForest_BugCatcher
    ScriptEntry EternaForest_Gardenia
    ScriptEntry EternaForest_SignboardEternaForest
    ScriptEntry EternaForest_TrainerTipsSignpost
    ScriptEntry EternaForest_MossRock
    ScriptEntry EternaForest_OnTransition
    ScriptEntry EternaForest_OnFrame_CherylOldChateauCutscene
    ScriptEntry EternaForest_CherylFearAtChateau
    ScriptEntry EternaForest_CherylChallengeAndLeave
    ScriptEntry EternaForest_PortalFalkner
    ScriptEntry EternaForest_CelebiPortal
    ScriptEntry EternaForest_PortalBugsy
    ScriptEntry EternaForest_PortalWhitney
    ScriptEntry EternaForest_PortalMorty
    ScriptEntry EternaForest_PortalChuck
    ScriptEntry EternaForest_PortalJasmine
    ScriptEntry EternaForest_PortalPryce
    ScriptEntry EternaForest_PortalClair
    ScriptEntryEnd


EternaForest_OnTransition:
    CheckFlag FLAG_TRAVELED_WITH_CHERYL
    GoToIf 0, EternaForest_Script_1ECD
    End

EternaForest_CoordEvent_CherylStartFollowing:
    LockAll
    SetPlayerBike 0
    GetPlayerMapPos 0x8004, 0x8005
    CompareVarToValue VAR_0x8004, 28
    GoToIf 1, EternaForest_Script_1ED5
    CompareVarToValue VAR_0x8004, 29
    GoToIf 1, EternaForest_Script_1EE5
    End

EternaForest_CoordEvent_PlayerLeaveCheryl:
    LockAll
    ClearHasPartner
    SetMovementType LOCALID_CHERYL, MOVEMENT_TYPE_LOOK_SOUTH
    SetObjectFlagIsPersistent LOCALID_CHERYL, 0
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_235C
    WaitMovement
    Message EternaForest_Text_IllWaitHereForYouThen
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CompareVarToValue VAR_0x8004, 28
    GoToIf 1, EternaForest_Script_1EF5
    CompareVarToValue VAR_0x8004, 29
    GoToIf 1, EternaForest_Script_1F05
    End

EternaForest_CoordEvent_CherylLeavePlayer:
    LockAll
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2364
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_236C
    WaitMovement
    BufferPlayerName 0
    Message EternaForest_Text_ThankYouSoMuch
    SetVarFromValue VAR_0x8004, 0x0162
    SetVarFromValue VAR_0x8005, 99
    CanFitItem 0x8004, 0x8005, VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_1F15
    GoTo EternaForest_Script_1F64
    LockAll
    BufferPlayerName 0
    ReleaseAll
    End

EternaForest_Dummy4:
    LockAll
    BufferPlayerName 0
    ReleaseAll
    End

EternaForest_Dummy5:
    LockAll
    BufferPlayerName 0
    ReleaseAll
    End

EternaForest_BugCatcher:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message EternaForest_Text_ImSearchingForBugPokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaForest_Gardenia:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message EternaForest_Text_WereYouIngriguedByRumors
    CloseMessage
    ApplyMovement LOCALID_GARDENIA, EternaForest_Movement_2378
    WaitMovement
    Message EternaForest_Text_GhostPokemonOfOldChateau
    FacePlayer
    Message EternaForest_Text_GoodLuckWithInvestigation
    CloseMessage
    GetPlayerDir VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_1F71
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1F81
    CompareVarToValue VAR_RESULT, 2
    GoToIf 1, EternaForest_Script_1F91
    CompareVarToValue VAR_RESULT, 3
    GoToIf 1, EternaForest_Script_1FA1
    End

EternaForest_SignboardEternaForest:
    DrawSignpostInstantMessage EternaForest_Text_SignEternaForest, SIGNPOST_TYPE_LANDMARK, 0, VAR_RESULT
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

EternaForest_TrainerTipsSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage EternaForest_Text_TrainerTipsItemsOnGround, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

EternaForest_MossRock:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckFlag FLAG_DEFEATED_TRAINER_RENEGADE_0982_AARON
    GoToIf 1, EternaForest_Script_1FB1
    Message EternaForest_Text_Imported_030
    SetVarFromValue VAR_0x8004, 85
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_RENEGADE_0982_AARON
    ReleaseAll
    End

EternaForest_OnFrame_CherylOldChateauCutscene:
    LockAll
    SetVarFromValue VAR_ETERNA_FOREST_CHERYL_OLD_CHATEAU_CUTSCENE_STATE, 2
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2380
    WaitMovement
    Message EternaForest_Text_OldChateauAhead
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaForest_CherylFearAtChateau:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayCry SPECIES_ROTOM, 0
    Message EternaForest_Text_Imported_017
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2388
    WaitMovement
    GetPlayerDir VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_1FBC
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FBC
    CompareVarToValue VAR_RESULT, 2
    GoToIf 1, EternaForest_Script_1FCC
    CompareVarToValue VAR_RESULT, 3
    GoToIf 1, EternaForest_Script_1FE4
    End

EternaForest_CherylChallengeAndLeave:
    LockAll
    Message EternaForest_Text_Imported_029
    CloseMessage
    FadeScreen 6, 6, 0, 0x7FFF
    WaitFadeScreen
    ClearFlag FLAG_UNK_0x0A1E
    ClearFlag FLAG_UNK_0x0A1F
    ClearFlag FLAG_UNK_0x0A20
    ClearFlag FLAG_UNK_0x0A21
    ClearFlag FLAG_UNK_0x0A22
    ClearFlag FLAG_UNK_0x0A23
    ClearFlag FLAG_UNK_0x0A24
    ClearFlag FLAG_UNK_0x0A25
    AddObject LOCALID_CELEBI_PORTAL_FALKNER
    AddObject LOCALID_CELEBI_PORTAL
    AddObject LOCALID_CELEBI_PORTAL_BUGSY
    AddObject LOCALID_CELEBI_PORTAL_WHITNEY
    AddObject LOCALID_CELEBI_PORTAL_MORTY
    AddObject LOCALID_CELEBI_PORTAL_CHUCK
    AddObject LOCALID_CELEBI_PORTAL_JASMINE
    AddObject LOCALID_CELEBI_PORTAL_PRYCE
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 74, 33
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 6, 1, 0x7FFF
    WaitFadeScreen
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2390
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_019
    CloseMessage
    WaitCry
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_23A0
    WaitMovement
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetVarFromValue VAR_SIZE_CONTEST_RECORD, 2
    ReleaseAll
    End

EternaForest_PortalFalkner:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0405, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_FALKNER
    SetFlag FLAG_UNK_0x0A1E
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 74, 32
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0406, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL
    SetFlag FLAG_UNK_0x0A1F
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 65, 34
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0407, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_BUGSY
    SetFlag FLAG_UNK_0x0A20
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 82, 46
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0408, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_WHITNEY
    SetFlag FLAG_UNK_0x0A21
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 81, 72
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0409, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_MORTY
    SetFlag FLAG_UNK_0x0A22
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 53, 60
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040A, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CHUCK
    SetFlag FLAG_UNK_0x0A23
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 41, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040B, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_JASMINE
    SetFlag FLAG_UNK_0x0A24
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 29, 64
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040C, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_PRYCE
    SetFlag FLAG_UNK_0x0A25
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 23, 68
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_027
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    CloseMessage
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CLAIR
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 70, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    Call EternaForest_Script_209F
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Call EternaForest_Script_20BF
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_019
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_CELEBI, 40
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    CheckDidNotCapture VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_20EC
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetFlag FLAG_UNK_0x0A3B
    ReleaseAll
    End

EternaForest_CelebiPortal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0406, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL
    SetFlag FLAG_UNK_0x0A1F
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 65, 34
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0407, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_BUGSY
    SetFlag FLAG_UNK_0x0A20
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 82, 46
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0408, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_WHITNEY
    SetFlag FLAG_UNK_0x0A21
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 81, 72
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0409, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_MORTY
    SetFlag FLAG_UNK_0x0A22
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 53, 60
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040A, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CHUCK
    SetFlag FLAG_UNK_0x0A23
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 41, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040B, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_JASMINE
    SetFlag FLAG_UNK_0x0A24
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 29, 64
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040C, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_PRYCE
    SetFlag FLAG_UNK_0x0A25
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 23, 68
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_027
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    CloseMessage
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CLAIR
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 70, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    Call EternaForest_Script_209F
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Call EternaForest_Script_20BF
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_019
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_CELEBI, 40
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    CheckDidNotCapture VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_20EC
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetFlag FLAG_UNK_0x0A3B
    ReleaseAll
    End

EternaForest_PortalBugsy:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0407, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_BUGSY
    SetFlag FLAG_UNK_0x0A20
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 82, 46
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0408, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_WHITNEY
    SetFlag FLAG_UNK_0x0A21
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 81, 72
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0409, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_MORTY
    SetFlag FLAG_UNK_0x0A22
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 53, 60
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040A, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CHUCK
    SetFlag FLAG_UNK_0x0A23
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 41, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040B, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_JASMINE
    SetFlag FLAG_UNK_0x0A24
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 29, 64
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040C, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_PRYCE
    SetFlag FLAG_UNK_0x0A25
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 23, 68
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_027
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    CloseMessage
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CLAIR
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 70, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    Call EternaForest_Script_209F
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Call EternaForest_Script_20BF
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_019
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_CELEBI, 40
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    CheckDidNotCapture VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_20EC
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetFlag FLAG_UNK_0x0A3B
    ReleaseAll
    End

EternaForest_PortalWhitney:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0408, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_WHITNEY
    SetFlag FLAG_UNK_0x0A21
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 81, 72
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0409, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_MORTY
    SetFlag FLAG_UNK_0x0A22
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 53, 60
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040A, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CHUCK
    SetFlag FLAG_UNK_0x0A23
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 41, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040B, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_JASMINE
    SetFlag FLAG_UNK_0x0A24
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 29, 64
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040C, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_PRYCE
    SetFlag FLAG_UNK_0x0A25
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 23, 68
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_027
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    CloseMessage
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CLAIR
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 70, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    Call EternaForest_Script_209F
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Call EternaForest_Script_20BF
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_019
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_CELEBI, 40
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    CheckDidNotCapture VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_20EC
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetFlag FLAG_UNK_0x0A3B
    ReleaseAll
    End

EternaForest_PortalMorty:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x0409, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_MORTY
    SetFlag FLAG_UNK_0x0A22
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 53, 60
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040A, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CHUCK
    SetFlag FLAG_UNK_0x0A23
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 41, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040B, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_JASMINE
    SetFlag FLAG_UNK_0x0A24
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 29, 64
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040C, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_PRYCE
    SetFlag FLAG_UNK_0x0A25
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 23, 68
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_027
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    CloseMessage
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CLAIR
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 70, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    Call EternaForest_Script_209F
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Call EternaForest_Script_20BF
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_019
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_CELEBI, 40
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    CheckDidNotCapture VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_20EC
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetFlag FLAG_UNK_0x0A3B
    ReleaseAll
    End

EternaForest_PortalChuck:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040A, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CHUCK
    SetFlag FLAG_UNK_0x0A23
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 41, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040B, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_JASMINE
    SetFlag FLAG_UNK_0x0A24
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 29, 64
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040C, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_PRYCE
    SetFlag FLAG_UNK_0x0A25
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 23, 68
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_027
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    CloseMessage
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CLAIR
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 70, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    Call EternaForest_Script_209F
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Call EternaForest_Script_20BF
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_019
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_CELEBI, 40
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    CheckDidNotCapture VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_20EC
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetFlag FLAG_UNK_0x0A3B
    ReleaseAll
    End

EternaForest_PortalJasmine:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040B, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_JASMINE
    SetFlag FLAG_UNK_0x0A24
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 29, 64
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040C, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_PRYCE
    SetFlag FLAG_UNK_0x0A25
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 23, 68
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_027
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    CloseMessage
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CLAIR
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 70, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    Call EternaForest_Script_209F
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Call EternaForest_Script_20BF
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_019
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_CELEBI, 40
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    CheckDidNotCapture VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_20EC
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetFlag FLAG_UNK_0x0A3B
    ReleaseAll
    End

EternaForest_PortalPryce:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_020
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    Message EternaForest_Text_Imported_021
    CloseMessage
    StartTrainerBattle 0x040C, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_PRYCE
    SetFlag FLAG_UNK_0x0A25
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 23, 68
    AddObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_2388
    WaitMovement
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_024
    CloseMessage
    WaitCry
    FadeScreen 6, 1, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_UNUSED_WOMAN_2
    FadeScreen 6, 1, 1, 0x7FFF
    WaitFadeScreen
    GoTo EternaForest_Script_2008
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_027
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    CloseMessage
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CLAIR
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 70, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    Call EternaForest_Script_209F
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Call EternaForest_Script_20BF
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_019
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_CELEBI, 40
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    CheckDidNotCapture VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_20EC
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetFlag FLAG_UNK_0x0A3B
    ReleaseAll
    End

EternaForest_PortalClair:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaForest_Text_Imported_027
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_1FFC
    CloseMessage
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    RemoveObject LOCALID_CELEBI_PORTAL_CLAIR
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetObjectEventPos LOCALID_UNUSED_WOMAN_2, 70, 58
    AddObject LOCALID_UNUSED_WOMAN_2
    Call EternaForest_Script_209F
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Call EternaForest_Script_20BF
    PlayCry SPECIES_CELEBI, 0
    Message EternaForest_Text_Imported_019
    CloseMessage
    WaitCry
    StartLegendaryBattle SPECIES_CELEBI, 40
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    CheckDidNotCapture VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_20EC
    RemoveObject LOCALID_UNUSED_WOMAN_2
    SetFlag FLAG_UNK_0x0A3B
    ReleaseAll
    End

EternaForest_Script_1ECD:
    SetVarFromValue VAR_ETERNA_FOREST_FOLLOWER_CHERYL_STATE, 0
    End

EternaForest_Script_1ED5:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_23A8
    WaitMovement
    GoTo EternaForest_Script_2121

EternaForest_Script_1EE5:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_23B0
    WaitMovement
    GoTo EternaForest_Script_2121

EternaForest_Script_1EF5:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_23C0
    WaitMovement
    GoTo EternaForest_Script_216B

EternaForest_Script_1F05:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_23CC
    WaitMovement
    GoTo EternaForest_Script_216B

EternaForest_Script_1F15:
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CompareVarToValue VAR_0x8005, 34
    GoToIf 1, EternaForest_Script_2175
    CompareVarToValue VAR_0x8005, 35
    GoToIf 1, EternaForest_Script_218D
    CompareVarToValue VAR_0x8005, 36
    GoToIf 1, EternaForest_Script_21A5
    CompareVarToValue VAR_0x8005, 37
    GoToIf 1, EternaForest_Script_21BD
    CompareVarToValue VAR_0x8005, 38
    GoToIf 1, EternaForest_Script_21D5
    GoTo EternaForest_Script_21ED

EternaForest_Script_1F64:
    Message EternaForest_Text_TokenOfAppreciation
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    GoTo EternaForest_Script_1F15

EternaForest_Script_1F71:
    ApplyMovement LOCALID_GARDENIA, EternaForest_Movement_23DC
    WaitMovement
    GoTo EternaForest_Script_2205

EternaForest_Script_1F81:
    ApplyMovement LOCALID_GARDENIA, EternaForest_Movement_23EC
    WaitMovement
    GoTo EternaForest_Script_2205

EternaForest_Script_1F91:
    ApplyMovement LOCALID_GARDENIA, EternaForest_Movement_23EC
    WaitMovement
    GoTo EternaForest_Script_2205

EternaForest_Script_1FA1:
    ApplyMovement LOCALID_GARDENIA, EternaForest_Movement_23EC
    WaitMovement
    GoTo EternaForest_Script_2205

EternaForest_Script_1FB1:
    Message EternaForest_Text_RockIsCoveredInMoss
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaForest_Script_1FBC:
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_23F8
    WaitMovement
    GoTo EternaForest_Script_220D

EternaForest_Script_1FCC:
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_2400
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2408
    WaitMovement
    GoTo EternaForest_Script_220D

EternaForest_Script_1FE4:
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_2408
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2400
    WaitMovement
    GoTo EternaForest_Script_220D

EternaForest_Script_1FFC:
    CloseMessage
    ReleaseAll
    End

EternaForest_Script_2002:
    BlackOutFromBattle
    ReleaseAll
    End

EternaForest_Script_2008:
    CheckFlag FLAG_UNK_0x0A1E
    GoToIf 0, EternaForest_Script_225C
    CheckFlag FLAG_UNK_0x0A1F
    GoToIf 0, EternaForest_Script_225C
    CheckFlag FLAG_UNK_0x0A20
    GoToIf 0, EternaForest_Script_225C
    CheckFlag FLAG_UNK_0x0A21
    GoToIf 0, EternaForest_Script_225C
    CheckFlag FLAG_UNK_0x0A22
    GoToIf 0, EternaForest_Script_225C
    CheckFlag FLAG_UNK_0x0A23
    GoToIf 0, EternaForest_Script_225C
    CheckFlag FLAG_UNK_0x0A24
    GoToIf 0, EternaForest_Script_225C
    CheckFlag FLAG_UNK_0x0A25
    GoToIf 0, EternaForest_Script_225C
    WaitTime 15, VAR_RESULT
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    PlayCry SPECIES_CELEBI, 0
    WaitCry
    ClearFlag FLAG_UNK_0x0A3B
    AddObject LOCALID_CELEBI_PORTAL_CLAIR
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    WaitTime 15, VAR_RESULT
    Message EternaForest_Text_Imported_025
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaForest_Script_209F:
    GetPlayerDir VAR_RESULT
    CompareVarToValue VAR_RESULT, 2
    CallIf 1, EternaForest_Script_2260
    CompareVarToValue VAR_RESULT, 3
    CallIf 1, EternaForest_Script_226C
    Return

EternaForest_Script_20BF:
    GetPlayerDir VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    CallIf 1, EternaForest_Script_2278
    CompareVarToValue VAR_RESULT, 2
    CallIf 1, EternaForest_Script_2284
    CompareVarToValue VAR_RESULT, 3
    CallIf 1, EternaForest_Script_2290
    Return

EternaForest_Script_20EC:
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    ClearFlag FLAG_UNK_0x0A3B
    RemoveObject LOCALID_UNUSED_WOMAN_2
    AddObject LOCALID_CELEBI_PORTAL_CLAIR
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    WaitTime 15, VAR_RESULT
    Message EternaForest_Text_Imported_028
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaForest_Script_2121:
    CheckFlag FLAG_TALKED_TO_ETERNA_FOREST_CHERYL
    CallIf 0, EternaForest_Script_229C
    CheckFlag FLAG_TALKED_TO_ETERNA_FOREST_CHERYL
    CallIf 1, EternaForest_Script_22C5
    BufferPlayerName 0
    PlayFanfare SEQ_GONIN_sseq
    Message EternaForest_Text_PlayerDecidedToGoWithCheryl
    WaitFanfare
    SetFlag FLAG_TALKED_TO_ETERNA_FOREST_CHERYL
    SetVarFromValue VAR_ETERNA_FOREST_FOLLOWER_CHERYL_STATE, 1
    Message EternaForest_Text_IllKeepPokemonHealthy
    WaitButton
    CloseMessage
    SetVarFromValue VAR_PARTNER_TRAINER_ID, 0x0260
    SetHasPartner
    SetMovementType LOCALID_CHERYL, MOVEMENT_TYPE_FOLLOW_PLAYER
    SetObjectFlagIsPersistent LOCALID_CHERYL, 1
    ReleaseAll
    End

EternaForest_Script_216B:
    SetVarFromValue VAR_ETERNA_FOREST_FOLLOWER_CHERYL_STATE, 0
    ReleaseAll
    End

EternaForest_Script_2175:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2410
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_241C
    WaitMovement
    GoTo EternaForest_Script_22CD

EternaForest_Script_218D:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2430
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_243C
    WaitMovement
    GoTo EternaForest_Script_22CD

EternaForest_Script_21A5:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2450
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_245C
    WaitMovement
    GoTo EternaForest_Script_22CD

EternaForest_Script_21BD:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2470
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_247C
    WaitMovement
    GoTo EternaForest_Script_22CD

EternaForest_Script_21D5:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2490
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_249C
    WaitMovement
    GoTo EternaForest_Script_22CD

EternaForest_Script_21ED:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_24B0
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_24BC
    WaitMovement
    GoTo EternaForest_Script_22CD

EternaForest_Script_2205:
    RemoveObject LOCALID_GARDENIA
    ReleaseAll
    End

EternaForest_Script_220D:
    BufferPlayerName 0
    Message EternaForest_Text_Imported_018
    CloseMessage
    ClearHasPartner
    SetMovementType LOCALID_CHERYL, MOVEMENT_TYPE_LOOK_SOUTH
    SetObjectFlagIsPersistent LOCALID_CHERYL, 0
    GetPlayerDir VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2302
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaForest_Script_2302
    CompareVarToValue VAR_RESULT, 2
    GoToIf 1, EternaForest_Script_231A
    CompareVarToValue VAR_RESULT, 3
    GoToIf 1, EternaForest_Script_2332
    End

EternaForest_Script_225C:
    ReleaseAll
    End

EternaForest_Script_2260:
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_24D0
    WaitMovement
    Return

EternaForest_Script_226C:
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_24D8
    WaitMovement
    Return

EternaForest_Script_2278:
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_24E0
    WaitMovement
    Return

EternaForest_Script_2284:
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_24E8
    WaitMovement
    Return

EternaForest_Script_2290:
    ApplyMovement LOCALID_UNUSED_WOMAN_2, EternaForest_Movement_24F0
    WaitMovement
    Return

EternaForest_Script_229C:
    BufferPlayerName 0
    Message EternaForest_Text_Imported_016
    CloseMessage
    StartTrainerBattle 0x0428, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, EternaForest_Script_2002
    HealParty
    BufferPlayerName 0
    Message EternaForest_Text_MayIGoWithYou
    Return

EternaForest_Script_22C5:
    BufferPlayerName 0
    Message EternaForest_Text_LetsGetThroughForestTogether
    Return

EternaForest_Script_22CD:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_24F8
    WaitMovement
    Message EternaForest_Text_ImSureWellMeetAgain
    CloseMessage
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2500
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    ClearHasPartner
    RemoveObject LOCALID_CHERYL
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    SetFlag FLAG_TRAVELED_WITH_CHERYL
    SetVarFromValue VAR_ETERNA_FOREST_FOLLOWER_CHERYL_STATE, 2
    ReleaseAll
    End

EternaForest_Script_2302:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_250C
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_2518
    WaitMovement
    GoTo EternaForest_Script_234A

EternaForest_Script_231A:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_2520
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_2518
    WaitMovement
    GoTo EternaForest_Script_234A

EternaForest_Script_2332:
    ApplyMovement LOCALID_CHERYL, EternaForest_Movement_252C
    ApplyMovement LOCALID_PLAYER, EternaForest_Movement_2518
    WaitMovement
    GoTo EternaForest_Script_234A

EternaForest_Script_234A:
    SetHasPartner
    SetMovementType LOCALID_CHERYL, MOVEMENT_TYPE_FOLLOW_PLAYER
    SetObjectFlagIsPersistent LOCALID_CHERYL, 1
    ReleaseAll
    End

    .balign 4, 0


EternaForest_Movement_235C:
    WalkOnSpotNormalSouth
    EndMovement

EternaForest_Movement_2364:
    WalkOnSpotNormalEast
    EndMovement

EternaForest_Movement_236C:
    Delay8 3
    WalkOnSpotNormalWest
    EndMovement

EternaForest_Movement_2378:
    WalkOnSpotNormalNorth
    EndMovement

EternaForest_Movement_2380:
    WalkOnSpotNormalNorth
    EndMovement

EternaForest_Movement_2388:
    EmoteExclamationMark
    EndMovement

EternaForest_Movement_2390:
    WalkNormalSouth 3
    WalkOnSpotNormalEast
    EmoteExclamationMark
    EndMovement

EternaForest_Movement_23A0:
    WalkFastNorth 3
    EndMovement

EternaForest_Movement_23A8:
    WalkNormalSouth
    EndMovement

EternaForest_Movement_23B0:
    WalkNormalSouth
    WalkNormalEast
    WalkOnSpotNormalSouth
    EndMovement

EternaForest_Movement_23C0:
    WalkNormalNorth 2
    WalkOnSpotNormalSouth
    EndMovement

EternaForest_Movement_23CC:
    WalkNormalNorth 2
    WalkNormalWest
    WalkOnSpotNormalSouth
    EndMovement

EternaForest_Movement_23DC:
    WalkNormalWest
    WalkNormalSouth 2
    WalkNormalEast 10
    EndMovement

EternaForest_Movement_23EC:
    WalkNormalSouth 2
    WalkNormalEast 9
    EndMovement

EternaForest_Movement_23F8:
    WalkOnSpotNormalSouth
    EndMovement

EternaForest_Movement_2400:
    WalkOnSpotNormalEast
    EndMovement

EternaForest_Movement_2408:
    WalkOnSpotNormalWest
    EndMovement

EternaForest_Movement_2410:
    WalkNormalSouth 2
    WalkNormalEast 5
    EndMovement

EternaForest_Movement_241C:
    Delay8 2
    WalkOnSpotNormalSouth
    Delay8
    WalkOnSpotNormalEast
    EndMovement

EternaForest_Movement_2430:
    WalkNormalSouth
    WalkNormalEast 5
    EndMovement

EternaForest_Movement_243C:
    Delay8
    WalkOnSpotNormalSouth
    Delay8
    WalkOnSpotNormalEast
    EndMovement

EternaForest_Movement_2450:
    WalkNormalSouth
    WalkNormalEast 5
    EndMovement

EternaForest_Movement_245C:
    Delay8
    WalkOnSpotNormalSouth
    Delay8
    WalkOnSpotNormalEast
    EndMovement

EternaForest_Movement_2470:
    WalkNormalNorth
    WalkNormalEast 5
    EndMovement

EternaForest_Movement_247C:
    Delay8
    WalkOnSpotNormalNorth
    Delay8
    WalkOnSpotNormalEast
    EndMovement

EternaForest_Movement_2490:
    WalkNormalNorth
    WalkNormalEast 5
    EndMovement

EternaForest_Movement_249C:
    Delay8
    WalkOnSpotNormalNorth
    Delay8
    WalkOnSpotNormalEast
    EndMovement

EternaForest_Movement_24B0:
    WalkNormalNorth 2
    WalkNormalEast 5
    EndMovement

EternaForest_Movement_24BC:
    Delay8 2
    WalkOnSpotNormalNorth
    Delay8
    WalkOnSpotNormalEast
    EndMovement

EternaForest_Movement_24D0:
    FaceEast
    EndMovement

EternaForest_Movement_24D8:
    FaceWest
    EndMovement

EternaForest_Movement_24E0:
    JumpOnSpotFastSouth 2
    EndMovement

EternaForest_Movement_24E8:
    JumpOnSpotFastEast 2
    EndMovement

EternaForest_Movement_24F0:
    JumpOnSpotFastWest 2
    EndMovement

EternaForest_Movement_24F8:
    WalkOnSpotNormalWest
    EndMovement

EternaForest_Movement_2500:
    Delay8
    WalkOnSpotNormalEast
    EndMovement

EternaForest_Movement_250C:
    WalkNormalNorth
    WalkNormalSouth
    EndMovement

EternaForest_Movement_2518:
    WalkNormalSouth 2
    EndMovement

EternaForest_Movement_2520:
    WalkNormalEast
    WalkNormalSouth
    EndMovement

EternaForest_Movement_252C:
    WalkNormalWest
    WalkNormalSouth
    EndMovement
