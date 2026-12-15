#include "macros/scrcmd.inc"
#include "generated/distribution_events.h"
#include "res/text/bank/spear_pillar.h"
#include "res/field/maps/locals/spear_pillar.h"
#include "constants/versions.h"

    ScriptEntry SpearPillar_OnTransition
    ScriptEntry SpearPillar_OnLoad
    ScriptEntry SpearPillar_CoordEvent_Grunts
    ScriptEntry SpearPillar_Cyrus
    ScriptEntry SpearPillar_CoordEvent_MarsJupiter
    ScriptEntry SpearPillar_Grunts
    ScriptEntry SpearPillar_Jupiter
    ScriptEntry SpearPillar_Mars
    ScriptEntry SpearPillar_TryUseAzureFlute
    ScriptEntryEnd


SpearPillar_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_SPEAR_PILLAR
    Call SpearPillar_TryHideRival
    Call SpearPillar_Script_0395
    GetPlayerGender VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, SpearPillar_Script_03B6
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, SpearPillar_Script_03BE
    End

SpearPillar_OnLoad:
    End

SpearPillar_CoordEvent_Grunts:
    LockAll
    ApplyMovement LOCALID_GRUNT_F, SpearPillar_Movement_0750
    ApplyMovement LOCALID_GRUNT_M, SpearPillar_Movement_0758
    WaitMovement
    CheckHasTwoAliveMons VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 5, SpearPillar_BattleGrunts
    GoTo SpearPillar_GruntsOnlyOnePokemon

    NPCMessage SpearPillar_Text_WeLetYouPass
    End

SpearPillar_Grunts:
    NPCMessage SpearPillar_Text_WeLetYouPass
    End

SpearPillar_Jupiter:
    NPCMessage SpearPillar_Text_BeQuietAndWatch
    End

SpearPillar_Mars:
    NPCMessage SpearPillar_Text_SurprisedYouMadeIt
    End

SpearPillar_CoordEvent_MarsJupiter:
    LockAll
    Call SpearPillar_Script_040F
    Message SpearPillar_Text_GoThroughMeFirst
    Message SpearPillar_Text_IllBeNext
    CloseMessage
    Call SpearPillar_RivalEnter
    BufferRivalName 0
    Message SpearPillar_Text_DontPartyWithoutMe
    Message SpearPillar_Text_Huh
    Message SpearPillar_Text_ImHereForRevenge
    Message SpearPillar_Text_LetsBattleTwoOnTwo
    CloseMessage
    Call SpearPillar_SetRivalPartnerTeam
    StartTagBattle 0x8004, 0x0210, 0x0197
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, SpearPillar_BlackOutMarsJupiter
    Call SpearPillar_Script_04BB
    BufferRivalName 0
    BufferPlayerName 1
    Message SpearPillar_Text_IllHelpYou
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    Message SpearPillar_Text_FullyHealedPokemon
    Message SpearPillar_Text_ItsYourShowNow
    CloseMessage
    ScrCmd_18C LOCALID_PLAYER, DIR_SOUTH
    ApplyMovement LOCALID_RIVAL, SpearPillar_Movement_RivalLeave
    WaitMovement
    RemoveObject LOCALID_RIVAL
    SetVarFromValue VAR_SPEAR_PILLAR_STATE, 2
    GoTo SpearPillar_Script_04F0

    ApplyMovement LOCALID_PLAYER, SpearPillar_Movement_PlayerWalkOnSpotNorth
    WaitMovement
    GetPlayerMapPos 0x8000, 0x8001
    AddFreeCamera 0x8000, 0x8001
    Call SpearPillar_Script_054D
    WaitMovement
    SetVarFromValue VAR_0x8005, 13
    SetVarFromValue VAR_0x8006, 68
    Call SpearPillar_SetMessageVar
    MessageVar 0x8004
    CloseMessage
    FadeOutBGM 0, 30
    ScrCmd_20D 0, 0x800C
    WaitTime 10, VAR_RESULT
    PlaySE SEQ_SE_PL_KUSARI_sseq
    WaitTime 20, VAR_RESULT
    PlayMusic SEQ_THE_EVENT02_sseq
    SetSubScene63
    GoTo SpearPillar_Script_05C8

    GoToIfSet FLAG_CAUGHT_ARCEUS, SpearPillar_Script_0745
    BufferPlayerName 0
    Message SpearPillar_Text_Imported_079
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SpearPillar_Script_0618
    BufferPlayerName 0
    Message SpearPillar_Text_Imported_080
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlayMusic SEQ_FUE_sseq
    WaitTime 0x021C, VAR_RESULT
    GetPlayerMapPos 0x8004, 0x8005
    FadeScreen 6, 6, 0, 0x7FFF
    WaitFadeScreen
    Warp 0x01FE, 0x8004, 0x8005, 0
    FadeScreen 6, 6, 1, 0x7FFF
    WaitFadeScreen
    Message SpearPillar_Text_Imported_081
    WaitButton
    CloseMessage
    ReleaseAll
    End

SpearPillar_Cyrus:
    ApplyMovement LOCALID_PLAYER, SpearPillar_Movement_PlayerWalkOnSpotNorth
    WaitMovement
    GetPlayerMapPos 0x8000, 0x8001
    AddFreeCamera 0x8000, 0x8001
    Call SpearPillar_Script_054D
    WaitMovement
    SetVarFromValue VAR_0x8005, 13
    SetVarFromValue VAR_0x8006, 68
    Call SpearPillar_SetMessageVar
    MessageVar 0x8004
    CloseMessage
    FadeOutBGM 0, 30
    ScrCmd_20D 0, 0x800C
    WaitTime 10, VAR_RESULT
    PlaySE SEQ_SE_PL_KUSARI_sseq
    WaitTime 20, VAR_RESULT
    PlayMusic SEQ_THE_EVENT02_sseq
    SetSubScene63
    GoTo SpearPillar_Script_05C8

    GoToIfSet FLAG_CAUGHT_ARCEUS, SpearPillar_Script_0745
    BufferPlayerName 0
    Message SpearPillar_Text_Imported_079
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SpearPillar_Script_0618
    BufferPlayerName 0
    Message SpearPillar_Text_Imported_080
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlayMusic SEQ_FUE_sseq
    WaitTime 0x021C, VAR_RESULT
    GetPlayerMapPos 0x8004, 0x8005
    FadeScreen 6, 6, 0, 0x7FFF
    WaitFadeScreen
    Warp 0x01FE, 0x8004, 0x8005, 0
    FadeScreen 6, 6, 1, 0x7FFF
    WaitFadeScreen
    Message SpearPillar_Text_Imported_081
    WaitButton
    CloseMessage
    ReleaseAll
    End

SpearPillar_TryUseAzureFlute:
    GoToIfSet FLAG_CAUGHT_ARCEUS, SpearPillar_Script_0745
    BufferPlayerName 0
    Message SpearPillar_Text_Imported_079
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SpearPillar_Script_0618
    BufferPlayerName 0
    Message SpearPillar_Text_Imported_080
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlayMusic SEQ_FUE_sseq
    WaitTime 0x021C, VAR_RESULT
    GetPlayerMapPos 0x8004, 0x8005
    FadeScreen 6, 6, 0, 0x7FFF
    WaitFadeScreen
    Warp 0x01FE, 0x8004, 0x8005, 0
    FadeScreen 6, 6, 1, 0x7FFF
    WaitFadeScreen
    Message SpearPillar_Text_Imported_081
    WaitButton
    CloseMessage
    ReleaseAll
    End

SpearPillar_TryHideRival:
    Dummy1F9 0x4098
    GoToIfEq VAR_SPEAR_PILLAR_STATE, 0, SpearPillar_Script_061E
    GoToIfEq VAR_SPEAR_PILLAR_STATE, 1, SpearPillar_Script_061E
    GoToIfEq VAR_SPEAR_PILLAR_STATE, 2, SpearPillar_Script_061E
    GoToIfEq VAR_SPEAR_PILLAR_STATE, 3, SpearPillar_Script_061E
    Return

SpearPillar_Script_0395:
    CheckItem ITEM_AZURE_FLUTE, 1, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, SpearPillar_Script_0624
    SetVarFromValue VAR_HALL_OF_ORIGIN_STATE, 1
    GoTo SpearPillar_Script_0624

SpearPillar_Script_03B6:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 97
    End

SpearPillar_Script_03BE:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 0
    End

SpearPillar_BattleGrunts:
    Call SpearPillar_StartBattleGrunts
    GoToIfEq VAR_RESULT, 0, SpearPillar_Script_0637
    SetVarFromValue VAR_SPEAR_PILLAR_STATE, 1
    Message SpearPillar_Text_WeLetYouPass
    WaitButton
    CloseMessage
    ReleaseAll
    End

SpearPillar_GruntsOnlyOnePokemon:
    Message SpearPillar_Text_OnlyOnePokemon
    CloseMessage
    ApplyMovement LOCALID_PLAYER, SpearPillar_Movement_PlayerWalkSouth
    WaitMovement
    ApplyMovement LOCALID_GRUNT_F, SpearPillar_Movement_077C
    ApplyMovement LOCALID_GRUNT_M, SpearPillar_Movement_0784
    WaitMovement
    ReleaseAll
    End

SpearPillar_Script_040F:
    GetPlayerMapPos 0x8004, 0x8005
    SetVarFromVar VAR_0x8008, 0x8004
    GoToIfEq VAR_0x8008, 30, SpearPillar_MarsJupiterWalkToPlayerX30
    GoToIfEq VAR_0x8008, 31, SpearPillar_Script_0657
    GoToIfEq VAR_0x8008, 32, SpearPillar_Script_0671
    Return

SpearPillar_RivalEnter:
    ClearFlag FLAG_HIDE_SPEAR_PILLAR_RIVAL
    GetPlayerMapPos 0x8004, 0x8005
    SetVarFromVar VAR_0x8008, 0x8004
    GoToIfEq VAR_0x8008, 30, SpearPillar_RivalEnterX30
    GoToIfEq VAR_0x8008, 31, SpearPillar_RivalEnterX31
    GoToIfEq VAR_0x8008, 32, SpearPillar_RivalEnterX32
    Return

SpearPillar_SetRivalPartnerTeam:
    GetPlayerStarterSpecies VAR_RESULT
    SetVarFromValue VAR_0x8004, 0x026C
    GoToIfEq VAR_RESULT, 0x0186, SpearPillar_Script_06E5
    SetVarFromValue VAR_0x8004, 0x026B
    GoToIfEq VAR_RESULT, 0x0183, SpearPillar_Script_06E5
    SetVarFromValue VAR_0x8004, 0x025F
    Return

SpearPillar_BlackOutMarsJupiter:
    SetVarFromValue VAR_SPEAR_PILLAR_STATE, 1
    BlackOutFromBattle
    ReleaseAll
    End

SpearPillar_Script_04BB:
    GetPlayerMapPos 0x8004, 0x8005
    SetVarFromVar VAR_0x8008, 0x8004
    GoToIfEq VAR_0x8008, 30, SpearPillar_PlayerRivalFaceEachOtherX30
    GoToIfEq VAR_0x8008, 31, SpearPillar_Script_06F5
    GoToIfEq VAR_0x8008, 32, SpearPillar_Script_0703
    Return

SpearPillar_Script_04F0:
    ApplyMovement LOCALID_PLAYER, SpearPillar_Movement_PlayerWalkOnSpotNorth
    WaitMovement
    GetPlayerMapPos 0x8000, 0x8001
    AddFreeCamera 0x8000, 0x8001
    Call SpearPillar_Script_054D
    WaitMovement
    SetVarFromValue VAR_0x8005, 13
    SetVarFromValue VAR_0x8006, 68
    Call SpearPillar_SetMessageVar
    MessageVar 0x8004
    CloseMessage
    FadeOutBGM 0, 30
    ScrCmd_20D 0, 0x800C
    WaitTime 10, VAR_RESULT
    PlaySE SEQ_SE_PL_KUSARI_sseq
    WaitTime 20, VAR_RESULT
    PlayMusic SEQ_THE_EVENT02_sseq
    SetSubScene63
    GoTo SpearPillar_Script_05C8

SpearPillar_Script_054D:
    GetPlayerMapPos 0x8004, 0x8005
    SetVarFromVar VAR_0x8008, 0x8004
    GoToIfEq VAR_0x8008, 29, SpearPillar_Script_0711
    GoToIfEq VAR_0x8008, 30, SpearPillar_Script_071B
    GoToIfEq VAR_0x8008, 31, SpearPillar_Script_0725
    GoToIfEq VAR_0x8008, 32, SpearPillar_Script_072F
    GoToIfEq VAR_0x8008, 33, SpearPillar_Script_0739
    Return

SpearPillar_SetMessageVar:
    GetGameVersion VAR_RESULT
    SetVarFromVar VAR_0x8004, 0x8005
    GoToIfEq VAR_RESULT, 10, SpearPillar_Script_0743
    GoToIfEq VAR_RESULT, 12, SpearPillar_Script_0743
    SetVarFromVar VAR_0x8004, 0x8006
    Return

SpearPillar_Script_05C8:
    ScrCmd_20D 1, 0x800C
    GoToIfEq VAR_RESULT, 0, SpearPillar_Script_05C8
    ScrCmd_2FB
    SetFlag FLAG_HIDE_SPEAR_PILLAR_GRUNTS
    SetFlag FLAG_HIDE_SPEAR_PILLAR_MARS_JUPITER
    SetFlag FLAG_HIDE_SPEAR_PILLAR_CYRUS
    SetVarFromValue VAR_SPEAR_PILLAR_STATE, 3
    SetFlag FLAG_UNLOCKED_VS_SEEKER_LVL_3
    ClearFlag FLAG_HIDE_SPEAR_PILLAR_DISTORTED_TEAM_GALACTIC
    SetFlag FLAG_SPEAR_PILLAR_IS_DISTORTED
    SetVarFromValue VAR_SPEAR_PILLAR_DISTORTED_STATE, 1
    SetSpeciesSeen SPECIES_DIALGA
    SetSpeciesSeen SPECIES_PALKIA
    RestoreCamera
    Warp 221, 30, 30, 0
    End

SpearPillar_Script_0618:
    CloseMessage
    ReleaseAll
    End

SpearPillar_Script_061E:
    SetFlag FLAG_HIDE_SPEAR_PILLAR_RIVAL
    Return

SpearPillar_Script_0624:
    Return

SpearPillar_StartBattleGrunts:
    Message SpearPillar_Text_TakeYouDown
    CloseMessage
    StartTrainerBattle 0x0209, 0x020F
    CheckWonBattle VAR_RESULT
    Return

SpearPillar_Script_0637:
    BlackOutFromBattle
    ReleaseAll
    End

SpearPillar_MarsJupiterWalkToPlayerX30:
    ScrCmd_18C LOCALID_PLAYER, DIR_WEST
    ApplyMovement LOCALID_JUPITER, SpearPillar_Movement_078C
    ApplyMovement LOCALID_MARS, SpearPillar_Movement_0794
    WaitMovement
    Return

SpearPillar_Script_0657:
    ScrCmd_18C LOCALID_PLAYER, DIR_EAST
    ApplyMovement LOCALID_JUPITER, SpearPillar_Movement_079C
    ApplyMovement LOCALID_MARS, SpearPillar_Movement_07A4
    WaitMovement
    Return

SpearPillar_Script_0671:
    ScrCmd_18C LOCALID_PLAYER, DIR_EAST
    ApplyMovement LOCALID_JUPITER, SpearPillar_Movement_JupiterWalkEast
    ApplyMovement LOCALID_MARS, SpearPillar_Movement_07B4
    WaitMovement
    Return

SpearPillar_RivalEnterX30:
    SetObjectEventPos LOCALID_RIVAL, 31, 40
    AddObject LOCALID_RIVAL
    ApplyMovement LOCALID_RIVAL, SpearPillar_Movement_RivalEnter
    WaitMovement
    ScrCmd_18C LOCALID_RIVAL, DIR_EAST
    Return

SpearPillar_RivalEnterX31:
    SetObjectEventPos LOCALID_RIVAL, 30, 40
    AddObject LOCALID_RIVAL
    ApplyMovement LOCALID_RIVAL, SpearPillar_Movement_RivalEnter
    WaitMovement
    ScrCmd_18C LOCALID_RIVAL, DIR_WEST
    Return

SpearPillar_RivalEnterX32:
    SetObjectEventPos LOCALID_RIVAL, 31, 40
    AddObject LOCALID_RIVAL
    ApplyMovement LOCALID_RIVAL, SpearPillar_Movement_RivalEnter
    WaitMovement
    ScrCmd_18C LOCALID_RIVAL, DIR_WEST
    Return

SpearPillar_Script_06E5:
    Return

SpearPillar_PlayerRivalFaceEachOtherX30:
    ScrCmd_18C LOCALID_PLAYER, DIR_EAST
    ScrCmd_18C LOCALID_RIVAL, DIR_WEST
    Return

SpearPillar_Script_06F5:
    ScrCmd_18C LOCALID_PLAYER, DIR_WEST
    ScrCmd_18C LOCALID_RIVAL, DIR_EAST
    Return

SpearPillar_Script_0703:
    ScrCmd_18C LOCALID_PLAYER, DIR_WEST
    ScrCmd_18C LOCALID_RIVAL, DIR_EAST
    Return

SpearPillar_Script_0711:
    ApplyMovement LOCALID_CAMERA, SpearPillar_Movement_CameraMoveToCyrusX29
    Return

SpearPillar_Script_071B:
    ApplyMovement LOCALID_CAMERA, SpearPillar_Movement_CameraMoveToCyrusX30
    Return

SpearPillar_Script_0725:
    ApplyMovement LOCALID_CAMERA, SpearPillar_Movement_CameraMoveToCyrusX31
    Return

SpearPillar_Script_072F:
    ApplyMovement LOCALID_CAMERA, SpearPillar_Movement_CameraMoveToCyrusX32
    Return

SpearPillar_Script_0739:
    ApplyMovement LOCALID_CAMERA, SpearPillar_Movement_CameraMoveToCyrusX33
    Return

SpearPillar_Script_0743:
    Return

SpearPillar_Script_0745:
    Message SpearPillar_Text_Imported_078
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0


SpearPillar_Movement_0750:
    WalkOnSpotNormalEast
    EndMovement

SpearPillar_Movement_0758:
    WalkOnSpotNormalWest
    EndMovement

SpearPillar_Movement_RivalLeave:
    WalkFastSouth 8
    EndMovement

SpearPillar_Movement_PlayerWalkOnSpotNorth:
    WalkOnSpotNormalNorth
    EndMovement

SpearPillar_Movement_PlayerWalkSouth:
    Delay4 5
    WalkNormalSouth
    EndMovement

SpearPillar_Movement_077C:
    WalkOnSpotNormalSouth
    EndMovement

SpearPillar_Movement_0784:
    WalkOnSpotNormalSouth
    EndMovement

SpearPillar_Movement_078C:
    WalkOnSpotNormalEast
    EndMovement

SpearPillar_Movement_0794:
    WalkNormalWest
    EndMovement

SpearPillar_Movement_079C:
    WalkOnSpotNormalEast
    EndMovement

SpearPillar_Movement_07A4:
    WalkNormalWest
    EndMovement

SpearPillar_Movement_JupiterWalkEast:
    WalkNormalEast
    EndMovement

SpearPillar_Movement_07B4:
    WalkOnSpotNormalWest
    EndMovement

SpearPillar_Movement_RivalEnter:
    Delay4 2
    WalkFastNorth 8
    EndMovement

SpearPillar_Movement_CameraMoveToCyrusX29:
    Delay8
    WalkNormalNorth 6
    WalkNormalEast 2
    EndMovement

SpearPillar_Movement_CameraMoveToCyrusX30:
    Delay8
    WalkNormalNorth 6
    WalkNormalEast
    EndMovement

SpearPillar_Movement_CameraMoveToCyrusX31:
    Delay8
    WalkNormalNorth 6
    EndMovement

SpearPillar_Movement_CameraMoveToCyrusX32:
    Delay8
    WalkNormalNorth 6
    WalkNormalWest
    EndMovement

SpearPillar_Movement_CameraMoveToCyrusX33:
    Delay8
    WalkNormalNorth 6
    WalkNormalWest 2
    EndMovement
