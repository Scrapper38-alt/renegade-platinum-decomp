#include "macros/scrcmd.inc"
#include "res/text/bank/route_202.h"
#include "res/field/maps/locals/route_202.h"

    ScriptEntry Route202_OnTransition
    ScriptEntry Route202_Youngster
    ScriptEntry Route202_ArrowSignpostSandgemTown
    ScriptEntry Route202_ArrowSignpostJubilifeCity
    ScriptEntry Route202_TrainerTipsSignpost
    ScriptEntry Route202_CoordEvent_CatchingTutorial
    ScriptEntry Route202_Counterpart
    ScriptEntry Route202_BugMaster
    ScriptEntryEnd


Route202_OnTransition:
    CompareVarToValue VAR_ROUTE_202_STATE, 2
    CallIf 4, Route202_SetCounterpartPokeRadarPosition
    GetPlayerGender VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, Route202_Script_02A9
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, Route202_Script_02B1
    End

Route202_Youngster:
    NPCMessage Route202_Text_SomePokemonOnlyInTheMorning
    End

Route202_ArrowSignpostSandgemTown:
    ShowArrowSign Route202_Text_SignSandgemTown
    End

Route202_ArrowSignpostJubilifeCity:
    ShowArrowSign Route202_Text_SignJubilifeCity
    End

Route202_TrainerTipsSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage Route202_Text_TrainerTipsEarnExpPoints, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

Route202_CoordEvent_CatchingTutorial:
    LockAll
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartNoticePlayer
    ApplyMovement LOCALID_PLAYER, Route202_Movement_PlayerDelay
    WaitMovement
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x0339, Route202_Script_02B9
    GoToIfEq VAR_0x8005, 0x033A, Route202_Script_02C9
    GoToIfEq VAR_0x8005, 0x033B, Route202_Script_02D9
    GoToIfEq VAR_0x8005, 0x033C, Route202_Script_02E9
    GoToIfEq VAR_0x8005, 0x033D, Route202_Script_02F9
    End

Route202_Counterpart:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    GetPlayerDir VAR_0x8002
    GetPlayerGender VAR_0x8000
    CallIfEq VAR_0x8000, 0, Route202_Script_0309
    CallIfEq VAR_0x8000, 1, Route202_Script_030E
    CloseMessage
    PlayMusic SEQ_KUSAGASA_sseq
    AddCameraOverrideObject 189, 0x0332
    ApplyMovement LOCALID_CAMERA, Route202_Movement_CameraMoveEast
    WaitMovement
    RemoveCameraOverrideObject
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_07A4
    ApplyMovement LOCALID_PLAYER, Route202_Movement_07AC
    WaitMovement
    WaitTime 15, VAR_RESULT
    CallIfEq VAR_0x8000, 0, Route202_Script_0313
    CallIfEq VAR_0x8000, 1, Route202_Script_0318
    CloseMessage
    WaitTime 15, VAR_RESULT
    PlayDefaultMusic
    CallIfEq VAR_0x8002, 0, Route202_Script_031D
    CallIfEq VAR_0x8002, 1, Route202_Script_0331
    CallIfEq VAR_0x8002, 2, Route202_PlayerCounterpartFaceEachOtherWest
    CallIfEq VAR_0x8002, 3, Route202_Script_0351
    CallIfEq VAR_0x8000, 0, Route202_Script_035D
    CallIfEq VAR_0x8000, 1, Route202_Script_0362
    CloseMessage
    CallIfEq VAR_0x8002, 0, Route202_Script_0367
    CallIfEq VAR_0x8002, 1, Route202_Script_0373
    CallIfEq VAR_0x8002, 2, Route202_Script_037F
    CallIfEq VAR_0x8002, 3, Route202_Script_038B
    GoTo Route202_CounterpartPokeRadarEnd

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_REPORTER_KINSEY_REMATCH_3, Route202_Script_03A9
    Message Route202_Text_Imported_022
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route202_Script_03B4
    GoTo Route202_Script_03DC

    SetObjectEventPos LOCALID_COUNTERPART, 186, 0x0331
    SetObjectEventDir LOCALID_COUNTERPART, DIR_SOUTH
    SetObjectEventMovementType LOCALID_COUNTERPART, MOVEMENT_TYPE_LOOK_SOUTH
    Return

Route202_BugMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_REPORTER_KINSEY_REMATCH_3, Route202_Script_03A9
    Message Route202_Text_Imported_022
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route202_Script_03B4
    GoTo Route202_Script_03DC

    SetObjectEventPos LOCALID_COUNTERPART, 186, 0x0331
    SetObjectEventDir LOCALID_COUNTERPART, DIR_SOUTH
    SetObjectEventMovementType LOCALID_COUNTERPART, MOVEMENT_TYPE_LOOK_SOUTH
    Return

Route202_SetCounterpartPokeRadarPosition:
    SetObjectEventPos LOCALID_COUNTERPART, 186, 0x0331
    SetObjectEventDir LOCALID_COUNTERPART, DIR_SOUTH
    SetObjectEventMovementType LOCALID_COUNTERPART, MOVEMENT_TYPE_LOOK_SOUTH
    Return

Route202_Script_02A9:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 97
    End

Route202_Script_02B1:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 0
    End

Route202_Script_02B9:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartWalkToPlayerZ825
    WaitMovement
    GoTo Route202_CheckStartCatchingTutorial

Route202_Script_02C9:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartWalkToPlayerZ826
    WaitMovement
    GoTo Route202_CheckStartCatchingTutorial

Route202_Script_02D9:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartWalkToPlayerZ827
    WaitMovement
    GoTo Route202_CheckStartCatchingTutorial

Route202_Script_02E9:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartWalkToPlayerZ828
    WaitMovement
    GoTo Route202_CheckStartCatchingTutorial

Route202_Script_02F9:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartWalkToPlayerZ829
    WaitMovement
    GoTo Route202_CheckStartCatchingTutorial

Route202_Script_0309:
    Message Route202_Text_DawnLetMeShowPokeRadar
    Return

Route202_Script_030E:
    Message Route202_Text_LucasLetMeExplainPokeRadar
    Return

Route202_Script_0313:
    Message Route202_Text_DawnPokemonInPatchOfGrass
    Return

Route202_Script_0318:
    Message Route202_Text_LucasPokemonInPatchOfGrass
    Return

Route202_Script_031D:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_0800
    ApplyMovement LOCALID_PLAYER, Route202_Movement_0808
    WaitMovement
    Return

Route202_Script_0331:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_0810
    ApplyMovement LOCALID_PLAYER, Route202_Movement_0818
    WaitMovement
    Return

Route202_PlayerCounterpartFaceEachOtherWest:
    ApplyMovement LOCALID_PLAYER, Route202_Movement_0820
    WaitMovement
    Return

Route202_Script_0351:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_0828
    WaitMovement
    Return

Route202_Script_035D:
    Message Route202_Text_DawnItGetsInteresting
    Return

Route202_Script_0362:
    Message Route202_Text_LucasHeresTheStrangePart
    Return

Route202_Script_0367:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartLeavePokeRadarNorth
    WaitMovement
    Return

Route202_Script_0373:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartLeavePokeRadarSouthWestEast
    WaitMovement
    Return

Route202_Script_037F:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartLeavePokeRadarSouthWestEast
    WaitMovement
    Return

Route202_Script_038B:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartLeavePokeRadarSouthWestEast
    WaitMovement
    Return

Route202_CounterpartPokeRadarEnd:
    RemoveObject LOCALID_COUNTERPART
    ClearFlag FLAG_HIDE_SANDGEM_TOWN_COUNTERPART
    SetVarFromValue VAR_ROUTE_202_STATE, 3
    ReleaseAll
    End

Route202_Script_03A9:
    Message Route202_Text_Imported_028
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route202_Script_03B4:
    GetPartyMonType 0x8004, 0x8005, 0
    GoToIfEq VAR_0x8004, 6, Route202_Script_0412
    GoToIfEq VAR_0x8005, 6, Route202_Script_0412
    GoTo Route202_Script_03DC

Route202_Script_03DC:
    Message Route202_Text_Imported_023
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route202_CheckStartCatchingTutorial:
    GoToIfUnset FLAG_RECEIVED_PARCEL, Route202_TellYourFamily
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route202_DawnIllDemonstrateHowToCatch
    GoToIfEq VAR_RESULT, 1, Route202_LucasIllDemonstrateHowToCatch
    End

Route202_Script_0412:
    Message Route202_Text_Imported_024
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, Route202_Script_04A5
    Message Route202_Text_Imported_025
    CloseMessage
    StartTrainerBattle 0x040E, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route202_Script_04B0
    Message Route202_Text_Imported_026
    SetVarFromValue VAR_0x8004, 0x0134
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_DEFEATED_TRAINER_REPORTER_KINSEY_REMATCH_3
    GoTo Route202_Script_03A9

Route202_TellYourFamily:
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route202_Script_04CB
    GoToIfEq VAR_RESULT, 1, Route202_Script_04ED
    End

Route202_DawnIllDemonstrateHowToCatch:
    CallCommonScript CommonScript_SetCounterpartBGM
    BufferCounterpartName 0
    BufferPlayerName 1
    Message Route202_Text_DawnIllDemonstrateHowToCatch
    GoTo Route202_Script_050F

Route202_LucasIllDemonstrateHowToCatch:
    CallCommonScript CommonScript_SetCounterpartBGM
    BufferCounterpartName 0
    BufferPlayerName 1
    Message Route202_Text_LucasIllDemonstrateHowToCatch
    GoTo Route202_Script_050F

Route202_Script_04A5:
    Message Route202_Text_Imported_029
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route202_Script_04B0:
    ReturnToField
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message Route202_Text_Imported_027
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route202_Script_04CB:
    BufferCounterpartName 0
    BufferPlayerName 1
    CallIfUnset FLAG_TALKED_TO_ROUTE_202_COUNTERPART, Route202_Script_0551
    CallIfSet FLAG_TALKED_TO_ROUTE_202_COUNTERPART, Route202_Script_0556
    GoTo Route202_CloseMessageTellYourFamily

Route202_Script_04ED:
    BufferCounterpartName 0
    BufferPlayerName 1
    CallIfUnset FLAG_TALKED_TO_ROUTE_202_COUNTERPART, Route202_Script_05A0
    CallIfSet FLAG_TALKED_TO_ROUTE_202_COUNTERPART, Route202_Script_05A5
    GoTo Route202_CloseMessageTellYourFamily

Route202_Script_050F:
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route202_Script_05AA
    GoToIfEq VAR_RESULT, 1, Route202_Script_05D3
    End

Route202_Script_0551:
    Message Route202_Text_DawnDidYouTellYourFamily
    Return

Route202_Script_0556:
    Message Route202_Text_DawnGoTellYourFamily
    Return

Route202_CloseMessageTellYourFamily:
    CloseMessage
    GoToIfEq VAR_0x8005, 0x0339, Route202_Script_05FC
    GoToIfEq VAR_0x8005, 0x033A, Route202_Script_0614
    GoToIfEq VAR_0x8005, 0x033B, Route202_Script_062C
    GoToIfEq VAR_0x8005, 0x033C, Route202_Script_0644
    GoToIfEq VAR_0x8005, 0x033D, Route202_Script_065C
    End

Route202_Script_05A0:
    Message Route202_Text_LucasDidYouTellYourFamily
    Return

Route202_Script_05A5:
    Message Route202_Text_LucasGoTellYourFamily
    Return

Route202_Script_05AA:
    Message Route202_Text_Imported_020
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, 0x0183, Route202_Script_0674
    GoToIfEq VAR_RESULT, 0x0186, Route202_Script_0680
    GoTo Route202_Script_068C

Route202_Script_05D3:
    Message Route202_Text_Imported_021
    CloseMessage
    GetPlayerStarterSpecies VAR_RESULT
    GoToIfEq VAR_RESULT, 0x0183, Route202_Script_0698
    GoToIfEq VAR_RESULT, 0x0186, Route202_Script_06A4
    GoTo Route202_Script_06B0

Route202_Script_05FC:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartPushPlayerAndWalkBackZ825
    ApplyMovement LOCALID_PLAYER, Route202_Movement_PlayerStepBackEast
    WaitMovement
    GoTo Route202_TellYourFamilyEnd

Route202_Script_0614:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartPushPlayerAndWalkBackZ826
    ApplyMovement LOCALID_PLAYER, Route202_Movement_PlayerStepBackEast
    WaitMovement
    GoTo Route202_TellYourFamilyEnd

Route202_Script_062C:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartPushPlayerAndWalkBackZ827
    ApplyMovement LOCALID_PLAYER, Route202_Movement_PlayerStepBackEast
    WaitMovement
    GoTo Route202_TellYourFamilyEnd

Route202_Script_0644:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartPushPlayerAndWalkBackZ828
    ApplyMovement LOCALID_PLAYER, Route202_Movement_PlayerStepBackEast
    WaitMovement
    GoTo Route202_TellYourFamilyEnd

Route202_Script_065C:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartPushPlayerAndWalkBackZ829
    ApplyMovement LOCALID_PLAYER, Route202_Movement_PlayerStepBackEast
    WaitMovement
    GoTo Route202_TellYourFamilyEnd

Route202_Script_0674:
    StartTrainerBattle 0x03A0, 0
    GoTo Route202_Script_06CE

Route202_Script_0680:
    StartTrainerBattle 0x03A1, 0
    GoTo Route202_Script_06CE

Route202_Script_068C:
    StartTrainerBattle 0x03A2, 0
    GoTo Route202_Script_06CE

Route202_Script_0698:
    StartTrainerBattle 0x03A3, 0
    GoTo Route202_Script_06CE

Route202_Script_06A4:
    StartTrainerBattle 0x03A4, 0
    GoTo Route202_Script_06CE

Route202_Script_06B0:
    StartTrainerBattle 0x03A5, 0
    GoTo Route202_Script_06CE

Route202_TellYourFamilyEnd:
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_08BC
    WaitMovement
    SetFlag FLAG_TALKED_TO_ROUTE_202_COUNTERPART
    ReleaseAll
    End

Route202_Script_06CE:
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route202_Script_06E5
    GoTo Route202_Script_06EB

Route202_Script_06E5:
    BlackOutFromBattle
    ReleaseAll
    End

Route202_Script_06EB:
    BufferPlayerName 0
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route202_Script_070E
    GoToIfEq VAR_RESULT, 1, Route202_Script_0717
    End

Route202_Script_070E:
    Message Route202_Text_DawnIllGiveYouFivePokeBalls
    GoTo Route202_Script_0720

Route202_Script_0717:
    Message Route202_Text_LucasIllGiveYouFivePokeBalls
    GoTo Route202_Script_0720

Route202_Script_0720:
    SetVarFromValue VAR_0x8004, 4
    SetVarFromValue VAR_0x8005, 30
    CallCommonScript CommonScript_AddItemQuantity
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Route202_DawnLeave
    GoToIfEq VAR_RESULT, 1, Route202_Script_075C
    End

Route202_DawnLeave:
    BufferPlayerName 0
    Message Route202_Text_DawnByeNow
    GoTo Route202_CounterpartLeave

Route202_Script_075C:
    Message Route202_Text_LucasSeeYouAround
    GoTo Route202_CounterpartLeave

Route202_CounterpartLeave:
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, Route202_Movement_CounterpartLeaveCatchingTutorial
    WaitMovement
    RemoveObject LOCALID_COUNTERPART
    SetVarFromValue VAR_ROUTE_202_STATE, 1
    ReleaseAll
    End

    .balign 4, 0


Route202_Movement_CounterpartNoticePlayer:
    WalkOnSpotNormalEast
    EmoteExclamationMark
    Delay16
    EndMovement

Route202_Movement_PlayerDelay:
    Delay8
    FaceWest
    EndMovement

Route202_Movement_CameraMoveEast:
    WalkNormalEast
    EndMovement

Route202_Movement_07A4:
    FaceEast
    EndMovement

Route202_Movement_07AC:
    FaceEast
    EndMovement

Route202_Movement_CounterpartWalkToPlayerZ825:
    WalkNormalEast 4
    WalkNormalNorth 2
    WalkNormalEast
    EndMovement

Route202_Movement_CounterpartWalkToPlayerZ826:
    WalkNormalEast 4
    WalkNormalNorth
    WalkNormalEast
    EndMovement

Route202_Movement_CounterpartWalkToPlayerZ827:
    WalkNormalEast 4
    WalkNormalEast
    EndMovement

Route202_Movement_CounterpartWalkToPlayerZ828:
    WalkNormalEast 4
    WalkNormalSouth
    WalkNormalEast
    EndMovement

Route202_Movement_CounterpartWalkToPlayerZ829:
    WalkNormalEast 4
    WalkNormalSouth 2
    WalkNormalEast
    EndMovement

Route202_Movement_0800:
    WalkOnSpotNormalSouth
    EndMovement

Route202_Movement_0808:
    WalkOnSpotNormalNorth
    EndMovement

Route202_Movement_0810:
    WalkOnSpotNormalNorth
    EndMovement

Route202_Movement_0818:
    WalkOnSpotNormalSouth
    EndMovement

Route202_Movement_0820:
    WalkOnSpotNormalWest
    EndMovement

Route202_Movement_0828:
    WalkOnSpotNormalWest
    EndMovement

Route202_Movement_CounterpartLeavePokeRadarNorth:
    WalkNormalWest
    WalkNormalSouth 3
    WalkNormalWest 10
    EndMovement

Route202_Movement_CounterpartLeavePokeRadarSouthWestEast:
    WalkNormalSouth 3
    WalkNormalWest 10
    EndMovement

Route202_Movement_CounterpartPushPlayerAndWalkBackZ825:
    WalkNormalEast
    WalkNormalWest 4
    WalkNormalWest 2
    WalkNormalSouth 2
    EndMovement

Route202_Movement_PlayerStepBackEast:
    LockDir
    WalkNormalEast
    UnlockDir
    EndMovement

Route202_Movement_CounterpartPushPlayerAndWalkBackZ826:
    WalkNormalEast
    WalkNormalWest 4
    WalkNormalWest 2
    WalkNormalSouth
    EndMovement

Route202_Movement_CounterpartPushPlayerAndWalkBackZ827:
    WalkNormalEast
    WalkNormalWest 4
    WalkNormalWest 2
    EndMovement

Route202_Movement_CounterpartPushPlayerAndWalkBackZ828:
    WalkNormalEast
    WalkNormalWest 4
    WalkNormalWest 2
    WalkNormalNorth
    EndMovement

Route202_Movement_CounterpartPushPlayerAndWalkBackZ829:
    WalkNormalEast
    WalkNormalWest 4
    WalkNormalWest 2
    WalkNormalNorth 2
    EndMovement

Route202_Movement_08BC:
    WalkOnSpotNormalEast
    EndMovement

Route202_Movement_CounterpartLeaveCatchingTutorial:
    WalkNormalWest 12
    EndMovement
