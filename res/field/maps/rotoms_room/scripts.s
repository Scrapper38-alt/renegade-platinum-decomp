#include "macros/scrcmd.inc"
#include "generated/distribution_events.h"
#include "constants/moves.h"
#include "res/text/bank/rotoms_room.h"
#include "res/field/maps/locals/rotoms_room.h"

#define LOCAL_VAR_PARTY_SLOT    VAR_0x8000
#define LOCAL_VAR_MOVE_TO_LEARN VAR_0x8001
#define LOCAL_VAR_ROTOM_FORM    VAR_0x8004

    ScriptEntry RotomsRoom_Microwave
    ScriptEntry RotomsRoom_Refrigerator
    ScriptEntry RotomsRoom_WashingMachine
    ScriptEntry RotomsRoom_Fan
    ScriptEntry RotomsRoom_LawnMower
    ScriptEntry RotomsRoom_MysteriousNotebook
    ScriptEntry RotomsRoom_OnTransition
    ScriptEntry RotomsRoom_OnResume
    ScriptEntry RotomsRoom_ApplianceSpot
    ScriptEntry RotomsRoom_OldNotebook
    ScriptEntry RotomsRoom_OnFrame_ProfRowan
    ScriptEntryEnd


RotomsRoom_OnResume:
    End

RotomsRoom_OnTransition:
    SetFlag FLAG_HIDE_ROTOMS_ROOM_MICROWAVE
    SetFlag FLAG_HIDE_ROTOMS_ROOM_WASHING_MACHINE
    SetFlag FLAG_HIDE_ROTOMS_ROOM_REFRIGERATOR
    SetFlag FLAG_HIDE_ROTOMS_ROOM_FAN
    SetFlag FLAG_HIDE_ROTOMS_ROOM_LAWN_MOWER
    GetRotomFormsInSave 0x4000, 0x4001, 0x4002, 0x4003, 0x4004
    CallIfEq VAR_MAP_LOCAL_0x00, 0, RotomsRoom_Script_03A2
    CallIfEq VAR_MAP_LOCAL_0x01, 0, RotomsRoom_Script_03A8
    CallIfEq VAR_MAP_LOCAL_0x02, 0, RotomsRoom_Script_03AE
    CallIfEq VAR_MAP_LOCAL_0x03, 0, RotomsRoom_Script_03B4
    CallIfEq VAR_MAP_LOCAL_0x04, 0, RotomsRoom_Script_03BA
    End

RotomsRoom_Microwave:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 1
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 3
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 2
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 4
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 5
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message RotomsRoom_Text_InformationAboutRotom
    WaitButton
    CloseMessage
    ReleaseAll
    End

RotomsRoom_Refrigerator:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 3
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 2
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 4
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 5
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message RotomsRoom_Text_InformationAboutRotom
    WaitButton
    CloseMessage
    ReleaseAll
    End

RotomsRoom_WashingMachine:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 2
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 4
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 5
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message RotomsRoom_Text_InformationAboutRotom
    WaitButton
    CloseMessage
    ReleaseAll
    End

RotomsRoom_Fan:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 4
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 5
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message RotomsRoom_Text_InformationAboutRotom
    WaitButton
    CloseMessage
    ReleaseAll
    End

RotomsRoom_LawnMower:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVarFromValue VAR_0x8004, 5
    GoTo RotomsRoom_Script_03C0

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message RotomsRoom_Text_InformationAboutRotom
    WaitButton
    CloseMessage
    ReleaseAll
    End

RotomsRoom_MysteriousNotebook:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message RotomsRoom_Text_InformationAboutRotom
    WaitButton
    CloseMessage
    ReleaseAll
    End

RotomsRoom_ApplianceSpot:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GetPartyRotomCountAndFirst 0x8003, 0x800C
    GoToIfEq VAR_0x8003, 0, RotomsRoom_Script_0453
    Message RotomsRoom_Text_RevertRotomToOriginalForm
    InitLocalTextMenu 31, 15, 0, VAR_RESULT, 1
    SetMenuXOriginSide 1
    AddMenuEntryImm 14, 0
    ShowMenu
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, RotomsRoom_GetRotomForRecall
    CloseMessage
    ReleaseAll
    End

RotomsRoom_OnFrame_ProfRowan:
    LockAll
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_PROF_ROWAN
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    AddObject LOCALID_PROF_ROWAN
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_PLAYER, RotomsRoom_Movement_PlayerNoticeRowan
    ApplyMovement LOCALID_PROF_ROWAN, RotomsRoom_Movement_RowanEnter
    WaitMovement
    BufferPlayerName 0
    Message RotomsRoom_Text_ImagineFindingYouHere
    CloseMessage
    GetPlayerMapPos 0x8006, 0x8007
    CompareVarToValue VAR_0x8006, 10
    CallIf 4, RotomsRoom_Script_047D
    CompareVarToValue VAR_0x8006, 4
    CallIf 3, RotomsRoom_Script_047F
    ApplyMovement LOCALID_PROF_ROWAN, RotomsRoom_Movement_RowanWalkAround
    WaitMovement
    Message RotomsRoom_Text_PokemonThatSlipsIntoAppliances
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, RotomsRoom_Movement_RowanWalkBack
    WaitMovement
    Message RotomsRoom_Text_RotomInterestingPokemon
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, RotomsRoom_Movement_RowanLeave
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_PROF_ROWAN
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    SetVarFromValue VAR_ROTOMS_ROOM_STATE, 2
    ReleaseAll
    End

RotomsRoom_OldNotebook:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message RotomsRoom_Text_ReadOldNotebook
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_0481
    Message RotomsRoom_Text_PokemonEmergedFromLawnMower
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_0481
    Message RotomsRoom_Text_PokemonHoveredInTheAir
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_0481
    Message RotomsRoom_Text_INameThisRotom
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_0481
    Message RotomsRoom_Text_AbilityToEnterMachinery
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_0481
    Message RotomsRoom_Text_RotomAndIBecameFriends
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_0481
    Message RotomsRoom_Text_FeelingOfMischief
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_0481
    Message RotomsRoom_Text_RotomDisappeared
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_0481
    Message RotomsRoom_Text_SearchForRotom
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_0481
    Message RotomsRoom_Text_NotebookEnds
    GoTo RotomsRoom_Script_0487

    ClearFlag FLAG_HIDE_ROTOMS_ROOM_MICROWAVE
    Return

RotomsRoom_Script_03A2:
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_MICROWAVE
    Return

RotomsRoom_Script_03A8:
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_WASHING_MACHINE
    Return

RotomsRoom_Script_03AE:
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_REFRIGERATOR
    Return

RotomsRoom_Script_03B4:
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_FAN
    Return

RotomsRoom_Script_03BA:
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_LAWN_MOWER
    Return

RotomsRoom_Script_03C0:
    CheckPartyHasSpecies VAR_RESULT, SPECIES_ROTOM
    GoToIfEq VAR_RESULT, 0, RotomsRoom_Script_048F
    CheckItem ITEM_SECRET_KEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, RotomsRoom_Script_048F
    CallIfEq VAR_0x8004, 1, RotomsRoom_Script_04D6
    CallIfEq VAR_0x8004, 3, RotomsRoom_Script_04DB
    CallIfEq VAR_0x8004, 2, RotomsRoom_Script_04E0
    CallIfEq VAR_0x8004, 4, RotomsRoom_Script_04E5
    CallIfEq VAR_0x8004, 5, RotomsRoom_Script_04EA
    GetPartyRotomCountAndFirst 0x8003, 0x800C
    CompareVarToValue VAR_0x8003, 1
    GoToIf 4, RotomsRoom_EnterMotorMenu
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_052E
    GoTo RotomsRoom_Script_0575

RotomsRoom_Script_0453:
    Message RotomsRoom_Text_ThereWasAnApplianceHere
    WaitButton
    CloseMessage
    ReleaseAll
    End

RotomsRoom_GetRotomForRecall:
    GetPartyRotomCountAndFirst 0x8003, 0x800C
    SetVarFromVar VAR_0x8000, 0x800C
    CompareVarToValue VAR_0x8003, 2
    GoToIf 4, RotomsRoom_Script_05CF
    GoTo RotomsRoom_Script_063A

RotomsRoom_Script_047D:
    Return

RotomsRoom_Script_047F:
    Return

RotomsRoom_Script_0481:
    CloseMessage
    ReleaseAll
    End

RotomsRoom_Script_0487:
    WaitButton
    CloseMessage
    ReleaseAll
    End

RotomsRoom_Script_048F:
    CallIfEq VAR_0x8004, 1, RotomsRoom_Script_06A7
    CallIfEq VAR_0x8004, 3, RotomsRoom_Script_06AC
    CallIfEq VAR_0x8004, 2, RotomsRoom_Script_06B1
    CallIfEq VAR_0x8004, 4, RotomsRoom_Script_06B6
    CallIfEq VAR_0x8004, 5, RotomsRoom_Script_06BB
    GoTo RotomsRoom_Script_06C0

RotomsRoom_Script_04D6:
    Message RotomsRoom_Text_AllowRotomEnterMicrowave
    Return

RotomsRoom_Script_04DB:
    Message RotomsRoom_Text_AllowRotomEnterRefrigerator
    Return

RotomsRoom_Script_04E0:
    Message RotomsRoom_Text_AllowRotomEnterWashingMachine
    Return

RotomsRoom_Script_04E5:
    Message RotomsRoom_Text_AllowRotomEnterFan
    Return

RotomsRoom_Script_04EA:
    Message RotomsRoom_Text_AllowRotomEnterLawnMower
    Return

RotomsRoom_EnterMotorMenu:
    InitLocalTextMenu 31, 11, 0, VAR_RESULT, 1
    SetMenuXOriginSide 1
    AddMenuEntryImm 15, 0
    AddMenuEntryImm 16, 1
    AddMenuEntryImm 14, 2
    ShowMenu
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, RotomsRoom_Script_0575
    GoToIfEq VAR_0x8008, 2, RotomsRoom_GetRotomForRecall
    GoTo RotomsRoom_Script_052E

RotomsRoom_Script_052E:
    CallIfEq VAR_0x8004, 1, RotomsRoom_Script_06C8
    CallIfEq VAR_0x8004, 3, RotomsRoom_Script_06CD
    CallIfEq VAR_0x8004, 2, RotomsRoom_Script_06D2
    CallIfEq VAR_0x8004, 4, RotomsRoom_Script_06D7
    CallIfEq VAR_0x8004, 5, RotomsRoom_Script_06DC
    GoTo RotomsRoom_Script_06C0

RotomsRoom_Script_0575:
    CallIfEq VAR_0x8004, 1, RotomsRoom_Script_06E1
    CallIfEq VAR_0x8004, 3, RotomsRoom_Script_06E9
    CallIfEq VAR_0x8004, 2, RotomsRoom_Script_06F1
    CallIfEq VAR_0x8004, 4, RotomsRoom_Script_06F9
    CallIfEq VAR_0x8004, 5, RotomsRoom_Script_0701
    CountRepeatedSpeciesInParty VAR_RESULT, SPECIES_ROTOM
    GoToIfEq VAR_RESULT, 1, RotomsRoom_GetRotomPartySlot
    GoTo RotomsRoom_Script_0715

RotomsRoom_Script_05CF:
    Message RotomsRoom_Text_ChooseWhichRotom
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    CloseMessage
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_0x8000
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoToIfEq VAR_0x8000, 255, RotomsRoom_Script_076D
    GetPartyMonSpecies 0x8000, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, RotomsRoom_Script_076F
    CompareVarToValue VAR_RESULT, 0x01DF
    GoToIf 5, RotomsRoom_Script_0778
    GetPartyMonForm2 0x8000, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, RotomsRoom_Script_0781
    GoTo RotomsRoom_Script_063A

RotomsRoom_Script_063A:
    BufferPartyMonNickname 0, 0x8000
    Message RotomsRoom_Text_PokemonEmergedFromTheMotor
    SetRotomForm 0x8000, 0, 0, 0
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    CloseMessage
    GetPartyMonForm2 0x8000, VAR_0x8004
    CallIfEq VAR_0x8004, 1, RotomsRoom_Script_078A
    CallIfEq VAR_0x8004, 4, RotomsRoom_Script_0794
    CallIfEq VAR_0x8004, 3, RotomsRoom_Script_079E
    CallIfEq VAR_0x8004, 2, RotomsRoom_Script_07A8
    CallIfEq VAR_0x8004, 5, RotomsRoom_Script_07B2
    GoTo RotomsRoom_WarpInPlace

RotomsRoom_Script_06A7:
    Message RotomsRoom_Text_ItsAMicrowave
    Return

RotomsRoom_Script_06AC:
    Message RotomsRoom_Text_ItsARefrigerator
    Return

RotomsRoom_Script_06B1:
    Message RotomsRoom_Text_ItsAWashingMachine
    Return

RotomsRoom_Script_06B6:
    Message RotomsRoom_Text_ItsAFan
    Return

RotomsRoom_Script_06BB:
    Message RotomsRoom_Text_ItsALawnMower
    Return

RotomsRoom_Script_06C0:
    WaitButton
    CloseMessage
    ReleaseAll
    End

RotomsRoom_Script_06C8:
    Message RotomsRoom_Text_RotomGaveUpEnteringMicrowave
    Return

RotomsRoom_Script_06CD:
    Message RotomsRoom_Text_RotomGaveUpEnteringRefrigerator
    Return

RotomsRoom_Script_06D2:
    Message RotomsRoom_Text_RotomGaveUpEnteringWashingMachine
    Return

RotomsRoom_Script_06D7:
    Message RotomsRoom_Text_RotomGaveUpEnteringFan
    Return

RotomsRoom_Script_06DC:
    Message RotomsRoom_Text_RotomGaveUpEnteringLawnMower
    Return

RotomsRoom_Script_06E1:
    SetVarFromValue VAR_0x8001, 0x013B
    Return

RotomsRoom_Script_06E9:
    SetVarFromValue VAR_0x8001, 59
    Return

RotomsRoom_Script_06F1:
    SetVarFromValue VAR_0x8001, 56
    Return

RotomsRoom_Script_06F9:
    SetVarFromValue VAR_0x8001, 0x0193
    Return

RotomsRoom_Script_0701:
    SetVarFromValue VAR_0x8001, 0x01B5
    Return

RotomsRoom_GetRotomPartySlot:
    FindPartySlotWithSpecies VAR_0x8000, SPECIES_ROTOM
    GoTo RotomsRoom_Script_07E0

RotomsRoom_Script_0715:
    Message RotomsRoom_Text_ChooseWhichRotom
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    CloseMessage
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_0x8000
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoToIfEq VAR_0x8000, 255, RotomsRoom_Script_052E
    GetPartyMonSpecies 0x8000, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, RotomsRoom_Script_076F
    CompareVarToValue VAR_RESULT, 0x01DF
    GoToIf 5, RotomsRoom_Script_0778
    GoTo RotomsRoom_Script_07E0

RotomsRoom_Script_076D:
    End

RotomsRoom_Script_076F:
    Message RotomsRoom_Text_EggCantEnter
    GoTo RotomsRoom_Script_06C0

RotomsRoom_Script_0778:
    Message RotomsRoom_Text_ThatPokemonCantEnter
    GoTo RotomsRoom_Script_06C0

RotomsRoom_Script_0781:
    Message RotomsRoom_Text_RotomHasntEnteredMotor
    GoTo RotomsRoom_Script_06C0

RotomsRoom_Script_078A:
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_MICROWAVE
    AddObject LOCALID_MICROWAVE
    Return

RotomsRoom_Script_0794:
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_FAN
    AddObject LOCALID_FAN
    Return

RotomsRoom_Script_079E:
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_REFRIGERATOR
    AddObject LOCALID_REFRIGERATOR
    Return

RotomsRoom_Script_07A8:
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_WASHING_MACHINE
    AddObject LOCALID_WASHING_MACHINE
    Return

RotomsRoom_Script_07B2:
    ClearFlag FLAG_HIDE_ROTOMS_ROOM_LAWN_MOWER
    AddObject LOCALID_LAWN_MOWER
    Return

RotomsRoom_WarpInPlace:
    GetPlayerMapPos 0x8006, 0x8007
    GetPlayerDir VAR_RESULT
    Warp 0x023B, 0x8006, 0x8007, 0x800C
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    End

RotomsRoom_Script_07E0:
    CheckPartyMonHasMove VAR_RESULT, 0x013B, 0x8000
    GoToIfEq VAR_RESULT, 1, RotomsRoom_SetVarMoveNone
    CheckPartyMonHasMove VAR_RESULT, 59, 0x8000
    GoToIfEq VAR_RESULT, 1, RotomsRoom_SetVarMoveNone
    CheckPartyMonHasMove VAR_RESULT, 56, 0x8000
    GoToIfEq VAR_RESULT, 1, RotomsRoom_SetVarMoveNone
    CheckPartyMonHasMove VAR_RESULT, 0x0193, 0x8000
    GoToIfEq VAR_RESULT, 1, RotomsRoom_SetVarMoveNone
    CheckPartyMonHasMove VAR_RESULT, 0x01B5, 0x8000
    GoToIfEq VAR_RESULT, 1, RotomsRoom_SetVarMoveNone
    GetPartyMonMoveCount VAR_RESULT, 0x8000
    SetVarFromVar VAR_0x8002, 0x800C
    GoToIfEq VAR_RESULT, 4, RotomsRoom_AskLearnMove
    GoTo RotomsRoom_PokemonEnteredMotor

RotomsRoom_SetVarMoveNone:
    SetVarFromValue VAR_0x8002, 0
    GoTo RotomsRoom_PokemonEnteredMotor

RotomsRoom_AskLearnMove:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8001
    Message RotomsRoom_Text_TryingToLearnMove
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_DidNotLearnMoveEmergedFromMotor
    GoTo RotomsRoom_Script_08B9

RotomsRoom_PokemonEnteredMotor:
    BufferPartyMonNickname 0, 0x8000
    Message RotomsRoom_Text_PokemonEnteredMotor
    GoTo RotomsRoom_Script_0953

RotomsRoom_DidNotLearnMoveEmergedFromMotor:
    BufferPartyMonNickname 0, 0x8000
    BufferMoveName 1, 0x8001
    Message RotomsRoom_Text_DidNotLearnMoveEmergedFromMotor
    GoTo RotomsRoom_Script_06C0

RotomsRoom_Script_08B9:
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    CloseMessage
    OpenSummaryScreenTeachMove 0x8000, 0x8001
    GetSummarySelectedMoveSlot VAR_0x8002
    ReturnToField
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GoToIfEq VAR_0x8002, 4, RotomsRoom_GiveUpLearningMove
    GetPartyMonMove VAR_RESULT, 0x8000, 0x8002
    BufferMoveName 1, 0x800C
    Message RotomsRoom_Text_TheMoveWillBeForgotten
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_DidNotLearnMoveEmergedFromMotor
    BufferPartyMonNickname 0, 0x8000
    GetPartyMonMove VAR_RESULT, 0x8000, 0x8002
    BufferMoveName 1, 0x800C
    Message RotomsRoom_Text_12andPoof
    PlaySE SEQ_SE_DP_KON_sseq
    WaitSE SEQ_SE_DP_KON_sseq
    WaitTime 30, VAR_RESULT
    Message RotomsRoom_Text_PokemonForgotMove
    WaitTime 32, VAR_RESULT
    PlayFanfare SEQ_FANFA1_sseq
    BufferMoveName 1, 0x8001
    Message RotomsRoom_Text_PokemonLearnedMove
    WaitFanfare
    WaitTime 16, VAR_RESULT
    GoTo RotomsRoom_Script_0953

RotomsRoom_Script_0953:
    SetRotomForm 0x8000, 0x8002, 0x8001, 0x8004
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    CloseMessage
    CallIfEq VAR_0x8004, 1, RotomsRoom_Script_09DC
    CallIfEq VAR_0x8004, 4, RotomsRoom_Script_09E2
    CallIfEq VAR_0x8004, 3, RotomsRoom_Script_09E8
    CallIfEq VAR_0x8004, 2, RotomsRoom_Script_09EE
    CallIfEq VAR_0x8004, 5, RotomsRoom_Script_09F4
    GoToIfUnset FLAG_USED_ROTOM_APPLIANCE, RotomsRoom_SetStateEnterProfRowan
    GoTo RotomsRoom_WarpInPlace

RotomsRoom_GiveUpLearningMove:
    BufferMoveName 1, 0x8001
    Message RotomsRoom_Text_GiveUpLearningMove
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, RotomsRoom_Script_08B9
    GoTo RotomsRoom_DidNotLearnMoveEmergedFromMotor

RotomsRoom_Script_09DC:
    RemoveObject LOCALID_MICROWAVE
    Return

RotomsRoom_Script_09E2:
    RemoveObject LOCALID_FAN
    Return

RotomsRoom_Script_09E8:
    RemoveObject LOCALID_REFRIGERATOR
    Return

RotomsRoom_Script_09EE:
    RemoveObject LOCALID_WASHING_MACHINE
    Return

RotomsRoom_Script_09F4:
    RemoveObject LOCALID_LAWN_MOWER
    Return

RotomsRoom_SetStateEnterProfRowan:
    SetFlag FLAG_USED_ROTOM_APPLIANCE
    SetVarFromValue VAR_ROTOMS_ROOM_STATE, 1
    GoTo RotomsRoom_WarpInPlace

    .balign 4, 0


RotomsRoom_Movement_PlayerNoticeRowan:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement

RotomsRoom_Movement_RowanEnter:
    WalkNormalNorth 2
    EndMovement

RotomsRoom_Movement_RowanWalkAround:
    WalkNormalWest 2
    WalkOnSpotNormalNorth
    Delay8 2
    WalkNormalEast 4
    WalkOnSpotNormalNorth
    EndMovement

RotomsRoom_Movement_RowanWalkBack:
    WalkNormalWest 2
    WalkOnSpotNormalNorth
    EndMovement

RotomsRoom_Movement_RowanLeave:
    WalkNormalSouth 2
    EndMovement
