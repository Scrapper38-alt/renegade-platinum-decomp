#include "macros/scrcmd.inc"
#include "generated/distribution_events.h"
#include "generated/hidden_locations.h"
#include "res/text/bank/route_224.h"
#include "res/field/maps/locals/route_224.h"

    ScriptEntry Route224_OnTransition
    ScriptEntry Route224_OnResume
    ScriptEntry Route224_Tablet
    ScriptEntry Route224_ProfOak
    ScriptEntry Route224_CoordEvent_Marley
    ScriptEntry Route224_Marley
    ScriptEntry Route224_Nurse
    ScriptEntry Route224_CounterpartDispatch
    ScriptEntry Route224_Counterpart
    ScriptEntryEnd


Route224_OnTransition:
    CompareVarToValue VAR_SHAYMIN_EVENT_STATE, 1
    CallIf 1, Route224_Script_02AB
    CheckFlag FLAG_WROTE_ON_ROUTE_224_TABLET
    GoToIf 1, Route224_Script_02B9
    CheckItem ITEM_OAKS_LETTER, 1, VAR_MAP_LOCAL_0x00
    CompareVarToValue VAR_MAP_LOCAL_0x00, 0
    GoToIf 1, Route224_Script_02B9
    ClearFlag FLAG_HIDE_ROUTE_224_PROF_OAK
    End

Route224_OnResume:
    GetPlayerGender VAR_MAP_LOCAL_0x00
    CompareVarToValue VAR_MAP_LOCAL_0x00, 0
    CallIf 1, Route224_Script_02BB
    CompareVarToValue VAR_MAP_LOCAL_0x00, 1
    CallIf 1, Route224_Script_02C3
    CheckFlag FLAG_WROTE_ON_ROUTE_224_TABLET
    GoToIf 1, Route224_Script_02CB
    CompareVarToValue VAR_ROUTE_224_PROF_OAK_STATE, 1
    CallIf 1, Route224_Script_02CD
    End

Route224_Tablet:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_WROTE_ON_ROUTE_224_TABLET
    GoToIf 1, Route224_Script_02D5
    Message Route224_Text_SurfaceIsUnmarked
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_ProfOak:
    CheckFlag FLAG_WROTE_ON_ROUTE_224_TABLET
    GoToIf 1, Route224_Script_02E3
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    SetVarFromValue VAR_ROUTE_224_PROF_OAK_STATE, 1
    BufferPlayerName 0
    GetPlayerGender VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_02F6
    Message Route224_Text_ExamineTabletMale
    CloseMessage
    Call Route224_Script_02FF
    BufferPlayerName 0
    Message Route224_Text_SayThanksToWhom
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    OpenShayminTabletNamingScreen VAR_RESULT
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_0331
    BufferPlayerName 0
    BufferTabletName 1
    Message Route224_Text_ExpressThanksToName
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_033C
    Call Route224_Script_0408
    WaitTime 15, VAR_RESULT
    FadeOutBGM 0, 10
    FadeScreen 6, 6, 0, 0x7FFF
    WaitFadeScreen
    SetHiddenLocation 3, 1
    SetPlayerVolume 0
    Warp 0x018F, 0x038C, 0x01EC, 0
    WaitTime 15, VAR_RESULT
    FadeScreen 6, 6, 1, 0x7FFF
    WaitFadeScreen
    Call Route224_Script_041C
    CompareVarToValue VAR_SHAYMIN_EVENT_STATE, 2
    CallIf 5, Route224_Script_048B
    CompareVarToValue VAR_SHAYMIN_EVENT_STATE, 2
    CallIf 1, Route224_Script_0490
    WaitButton
    CloseMessage
    SetPlayerVolume 127
    FadeInBGM 10
    SetFlag FLAG_WROTE_ON_ROUTE_224_TABLET
    SetFlag FLAG_HIDE_ROUTE_224_PROF_OAK
    SetFlag FLAG_HIDE_ROUTE_224_MARLEY
    SetVarFromValue VAR_ROUTE_224_PROF_OAK_STATE, 0
    ReleaseAll
    End

Route224_CoordEvent_Marley:
    LockAll
    ClearFlag FLAG_HIDE_ROUTE_224_MARLEY
    GetPlayerMapPos 0x8004, 0x8005
    CompareVarToValue VAR_0x8005, 0x01F0
    GoToIf 1, Route224_Script_04B4
    CompareVarToValue VAR_0x8005, 0x01F1
    GoToIf 1, Route224_Script_04D4
    CompareVarToValue VAR_0x8005, 0x01F2
    GoToIf 1, Route224_Script_04F4
    End

Route224_Marley:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_WROTE_ON_ROUTE_224_TABLET
    GoToIf 1, Route224_Script_0514
    Message Route224_Text_ThatStoneTablet
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_MARLEY, Route224_Movement_0954
    WaitMovement
    ReleaseAll
    End

Route224_Nurse:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route224_Text_Imported_013
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    Message Route224_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_CounterpartDispatch:
    GetPlayerGender VAR_MAP_LOCAL_0x00
    CompareVarToValue VAR_MAP_LOCAL_0x00, 0
    GoToIf 1, Route224_Script_051F
    CompareVarToValue VAR_MAP_LOCAL_0x00, 1
    GoToIf 1, Route224_Script_0530
    End

Route224_Counterpart:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_DEFEATED_TRAINER_POKE_KID_ARIEL_REMATCH_3
    GoToIf 1, Route224_Script_0541
    Message Route224_Text_Imported_027
    GetPartyCount VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_054C
    GoTo Route224_Script_0574
    SetVarFromValue VAR_SHAYMIN_EVENT_STATE, 2
    SetVarFromValue VAR_ROUTE_224_STATE, 1
    Return

Route224_Script_02AB:
    SetVarFromValue VAR_SHAYMIN_EVENT_STATE, 2
    SetVarFromValue VAR_ROUTE_224_STATE, 1
    Return

Route224_Script_02B9:
    End

Route224_Script_02BB:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 97
    Return

Route224_Script_02C3:
    SetVarFromValue VAR_OBJ_GFX_ID_0, 0
    Return

Route224_Script_02CB:
    End

Route224_Script_02CD:
    ScrCmd_18C LOCALID_PROF_OAK, DIR_NORTH
    Return

Route224_Script_02D5:
    BufferTabletName 1
    Message Route224_Text_NameWhomIThank
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_Script_02E3:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route224_Text_WhatWasThatPokemon2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_Script_02F6:
    Message Route224_Text_ExamineTabletFemale
    GoTo Route224_Script_057F

Route224_Script_02FF:
    GetPlayerMapPos 0x8000, 0x8001
    SetVarFromVar VAR_0x8008, 0x8000
    CompareVarToValue VAR_0x8008, 0x038D
    GoToIf 1, Route224_Script_065B
    CompareVarToValue VAR_0x8008, 0x038E
    GoToIf 1, Route224_Script_066F
    ApplyMovement LOCALID_PLAYER, Route224_Movement_095C
    WaitMovement
    Return

Route224_Script_0331:
    Message Route224_Text_NotSuggestingNoOne
    CloseMessage
    GoTo Route224_Script_033C

Route224_Script_033C:
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    OpenShayminTabletNamingScreen VAR_RESULT
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_0331
    BufferPlayerName 0
    BufferTabletName 1
    Message Route224_Text_ExpressThanksToName
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_033C
    Call Route224_Script_0408
    WaitTime 15, VAR_RESULT
    FadeOutBGM 0, 10
    FadeScreen 6, 6, 0, 0x7FFF
    WaitFadeScreen
    SetHiddenLocation 3, 1
    SetPlayerVolume 0
    Warp 0x018F, 0x038C, 0x01EC, 0
    WaitTime 15, VAR_RESULT
    FadeScreen 6, 6, 1, 0x7FFF
    WaitFadeScreen
    Call Route224_Script_041C
    CompareVarToValue VAR_SHAYMIN_EVENT_STATE, 2
    CallIf 5, Route224_Script_048B
    CompareVarToValue VAR_SHAYMIN_EVENT_STATE, 2
    CallIf 1, Route224_Script_0490
    WaitButton
    CloseMessage
    SetPlayerVolume 127
    FadeInBGM 10
    SetFlag FLAG_WROTE_ON_ROUTE_224_TABLET
    SetFlag FLAG_HIDE_ROUTE_224_PROF_OAK
    SetFlag FLAG_HIDE_ROUTE_224_MARLEY
    SetVarFromValue VAR_ROUTE_224_PROF_OAK_STATE, 0
    ReleaseAll
    End

Route224_Script_0408:
    ApplyMovement LOCALID_PLAYER, Route224_Movement_096C
    ApplyMovement LOCALID_PROF_OAK, Route224_Movement_096C
    WaitMovement
    Return

Route224_Script_041C:
    ApplyMovement LOCALID_PROF_OAK, Route224_Movement_0974
    ApplyMovement LOCALID_PLAYER, Route224_Movement_09A0
    ApplyMovement LOCALID_SHAYMIN, Route224_Movement_09DC
    WaitMovement
    PlayCry SPECIES_SHAYMIN, 0
    WaitCry
    CompareVarToValue VAR_SHAYMIN_EVENT_STATE, 2
    CallIf 1, Route224_Script_0683
    ApplyMovement LOCALID_PROF_OAK, Route224_Movement_09E4
    ApplyMovement LOCALID_SHAYMIN, Route224_Movement_09F4
    ApplyMovement LOCALID_PLAYER, Route224_Movement_0A04
    WaitMovement
    ApplyMovement LOCALID_SHAYMIN, Route224_Movement_0A18
    WaitMovement
    SetFlag FLAG_HIDE_ROUTE_224_SHAYMIN
    RemoveObject LOCALID_SHAYMIN
    PlayCry SPECIES_SHAYMIN, 0
    WaitCry
    ApplyMovement LOCALID_PROF_OAK, Route224_Movement_0A28
    WaitMovement
    Return

Route224_Script_048B:
    Message Route224_Text_WhatWasThatPokemon2
    Return

Route224_Script_0490:
    Message Route224_Text_WhatWasThatPokemon
    CloseMessage
    ApplyMovement LOCALID_MARLEY, Route224_Movement_0A30
    WaitMovement
    ApplyMovement LOCALID_PLAYER, Route224_Movement_0A38
    WaitMovement
    WaitTime 15, VAR_RESULT
    Message Route224_Text_ThankYou
    Return

Route224_Script_04B4:
    SetObjectEventPos LOCALID_MARLEY, 0x0386, 0x01F8
    AddObject LOCALID_MARLEY
    LockObject LOCALID_MARLEY
    ApplyMovement LOCALID_MARLEY, Route224_Movement_0A40
    WaitMovement
    GoTo Route224_Script_068D

Route224_Script_04D4:
    SetObjectEventPos LOCALID_MARLEY, 0x0386, 0x01F9
    AddObject LOCALID_MARLEY
    LockObject LOCALID_MARLEY
    ApplyMovement LOCALID_MARLEY, Route224_Movement_0A4C
    WaitMovement
    GoTo Route224_Script_068D

Route224_Script_04F4:
    SetObjectEventPos LOCALID_MARLEY, 0x0386, 0x01FA
    AddObject LOCALID_MARLEY
    LockObject LOCALID_MARLEY
    ApplyMovement LOCALID_MARLEY, Route224_Movement_0A58
    WaitMovement
    GoTo Route224_Script_068D

Route224_Script_0514:
    Message Route224_Text_ThankYouToo
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_Script_051F:
    CheckFlag FLAG_DEFEATED_TRAINER_ELITE_FOUR_LUCIAN_REMATCH
    GoToIf 1, Route224_Script_06CB
    GoTo Route224_Script_0717

Route224_Script_0530:
    CheckFlag FLAG_DEFEATED_TRAINER_ELITE_FOUR_LUCIAN_REMATCH
    GoToIf 1, Route224_Script_0740
    GoTo Route224_Script_078C

Route224_Script_0541:
    Message Route224_Text_Imported_033
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_Script_054C:
    GetPartyMonType 0x8004, 0x8005, 0
    CompareVarToValue VAR_0x8004, 2
    GoToIf 1, Route224_Script_07B5
    CompareVarToValue VAR_0x8005, 2
    GoToIf 1, Route224_Script_07B5
    GoTo Route224_Script_0574

Route224_Script_0574:
    Message Route224_Text_Imported_028
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_Script_057F:
    CloseMessage
    Call Route224_Script_02FF
    BufferPlayerName 0
    Message Route224_Text_SayThanksToWhom
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    OpenShayminTabletNamingScreen VAR_RESULT
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_0331
    BufferPlayerName 0
    BufferTabletName 1
    Message Route224_Text_ExpressThanksToName
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_033C
    Call Route224_Script_0408
    WaitTime 15, VAR_RESULT
    FadeOutBGM 0, 10
    FadeScreen 6, 6, 0, 0x7FFF
    WaitFadeScreen
    SetHiddenLocation 3, 1
    SetPlayerVolume 0
    Warp 0x018F, 0x038C, 0x01EC, 0
    WaitTime 15, VAR_RESULT
    FadeScreen 6, 6, 1, 0x7FFF
    WaitFadeScreen
    Call Route224_Script_041C
    CompareVarToValue VAR_SHAYMIN_EVENT_STATE, 2
    CallIf 5, Route224_Script_048B
    CompareVarToValue VAR_SHAYMIN_EVENT_STATE, 2
    CallIf 1, Route224_Script_0490
    WaitButton
    CloseMessage
    SetPlayerVolume 127
    FadeInBGM 10
    SetFlag FLAG_WROTE_ON_ROUTE_224_TABLET
    SetFlag FLAG_HIDE_ROUTE_224_PROF_OAK
    SetFlag FLAG_HIDE_ROUTE_224_MARLEY
    SetVarFromValue VAR_ROUTE_224_PROF_OAK_STATE, 0
    ReleaseAll
    End

Route224_Script_065B:
    ApplyMovement LOCALID_PLAYER, Route224_Movement_0A64
    ApplyMovement LOCALID_PROF_OAK, Route224_Movement_0A78
    WaitMovement
    Return

Route224_Script_066F:
    ApplyMovement LOCALID_PLAYER, Route224_Movement_0A84
    ApplyMovement LOCALID_PROF_OAK, Route224_Movement_0A9C
    WaitMovement
    Return

Route224_Script_0683:
    ApplyMovement LOCALID_MARLEY, Route224_Movement_0AB0
    Return

Route224_Script_068D:
    ApplyMovement LOCALID_PLAYER, Route224_Movement_0ABC
    WaitMovement
    Message Route224_Text_PokemonThatConveysGratitude
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    CompareVarToValue VAR_0x8005, 0x01F0
    GoToIf 1, Route224_Script_0802
    CompareVarToValue VAR_0x8005, 0x01F1
    GoToIf 1, Route224_Script_081A
    CompareVarToValue VAR_0x8005, 0x01F2
    GoToIf 1, Route224_Script_0832
    End

Route224_Script_06CB:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Route224_Text_Imported_019
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_084A
    Message Route224_Text_Imported_020
    CloseMessage
    Call Route224_Script_0855
    StartTrainerBattle 0x8004, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Route224_Script_0887
    Message Route224_Text_Imported_025
    CloseMessage
    GoTo Route224_Script_088D

Route224_Script_0717:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message Route224_Text_Imported_015
    CloseMessage
    FacePlayer
    ApplyMovement LOCALID_COUNTERPART, Route224_Movement_0AC4
    WaitMovement
    Message Route224_Text_Imported_017
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_ELITE_FOUR_LUCIAN_REMATCH
    ReleaseAll
    End

Route224_Script_0740:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message Route224_Text_Imported_022
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_08A4
    Message Route224_Text_Imported_023
    CloseMessage
    Call Route224_Script_08AF
    StartTrainerBattle 0x8004, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Route224_Script_0887
    Message Route224_Text_Imported_026
    CloseMessage
    GoTo Route224_Script_088D

Route224_Script_078C:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message Route224_Text_Imported_016
    CloseMessage
    FacePlayer
    ApplyMovement LOCALID_COUNTERPART, Route224_Movement_0AC4
    WaitMovement
    Message Route224_Text_Imported_018
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_ELITE_FOUR_LUCIAN_REMATCH
    ReleaseAll
    End

Route224_Script_07B5:
    Message Route224_Text_Imported_029
    ShowYesNoMenu VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, Route224_Script_08E1
    Message Route224_Text_Imported_030
    CloseMessage
    StartTrainerBattle 0x041C, 0
    CheckWonBattle VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Route224_Script_08EC
    Message Route224_Text_Imported_031
    SetVarFromValue VAR_0x8004, 0x0132
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_DEFEATED_TRAINER_CAMERAMAN_TEVIN_REMATCH_4
    GoTo Route224_Script_0541

Route224_Script_0802:
    ApplyMovement LOCALID_MARLEY, Route224_Movement_0ACC
    ApplyMovement LOCALID_PLAYER, Route224_Movement_0ADC
    WaitMovement
    GoTo Route224_Script_0907

Route224_Script_081A:
    ApplyMovement LOCALID_MARLEY, Route224_Movement_0AF0
    ApplyMovement LOCALID_PLAYER, Route224_Movement_0B00
    WaitMovement
    GoTo Route224_Script_0907

Route224_Script_0832:
    ApplyMovement LOCALID_MARLEY, Route224_Movement_0B14
    ApplyMovement LOCALID_PLAYER, Route224_Movement_0B24
    WaitMovement
    GoTo Route224_Script_0907

Route224_Script_084A:
    Message Route224_Text_Imported_021
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_Script_0855:
    GetPlayerStarterSpecies VAR_RESULT
    SetVarFromValue VAR_0x8004, 0x03CF
    CompareVarToValue VAR_RESULT, 0x0186
    GoToIf 1, Route224_Script_091E
    SetVarFromValue VAR_0x8004, 0x03D0
    CompareVarToValue VAR_RESULT, 0x0189
    GoToIf 1, Route224_Script_091E
    SetVarFromValue VAR_0x8004, 0x03D1
    Return

Route224_Script_0887:
    BlackOutFromBattle
    ReleaseAll
    End

Route224_Script_088D:
    GetPlayerDir VAR_RESULT
    CompareVarToValue VAR_RESULT, 0
    GoToIf 1, Route224_Script_0920
    GoTo Route224_Script_0930

Route224_Script_08A4:
    Message Route224_Text_Imported_024
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_Script_08AF:
    GetPlayerStarterSpecies VAR_RESULT
    SetVarFromValue VAR_0x8004, 0x03D2
    CompareVarToValue VAR_RESULT, 0x0186
    GoToIf 1, Route224_Script_091E
    SetVarFromValue VAR_0x8004, 0x03D3
    CompareVarToValue VAR_RESULT, 0x0189
    GoToIf 1, Route224_Script_091E
    SetVarFromValue VAR_0x8004, 0x03D4
    Return

Route224_Script_08E1:
    Message Route224_Text_Imported_034
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_Script_08EC:
    ReturnToField
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message Route224_Text_Imported_032
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_Script_0907:
    SetVarFromValue VAR_SHAYMIN_EVENT_STATE, 2
    SetVarFromValue VAR_ROUTE_224_STATE, 2
    Message Route224_Text_ThatStoneTablet
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route224_Script_091E:
    Return

Route224_Script_0920:
    ApplyMovement LOCALID_COUNTERPART, Route224_Movement_0B30
    WaitMovement
    GoTo Route224_Script_0940

Route224_Script_0930:
    ApplyMovement LOCALID_COUNTERPART, Route224_Movement_0B44
    WaitMovement
    GoTo Route224_Script_0940

Route224_Script_0940:
    RemoveObject LOCALID_COUNTERPART
    SetFlag FLAG_UNK_0x0A12
    SetVarFromValue VAR_SPIRITOMB_COUNTER, 1
    ReleaseAll
    End

    .balign 4, 0


Route224_Movement_0954:
    FaceNorth
    EndMovement

Route224_Movement_095C:
    FaceNorth
    Delay16
    FaceEast
    EndMovement

Route224_Movement_096C:
    FaceNorth
    EndMovement

Route224_Movement_0974:
    FaceSouth
    Delay16
    FaceEast
    Delay16
    FaceSouth
    Delay16
    FaceWest
    Delay16
    FaceNorth
    Delay16
    EndMovement

Route224_Movement_09A0:
    FaceWest
    Delay16
    FaceSouth
    Delay16
    FaceEast
    Delay16
    FaceSouth
    Delay16
    FaceWest
    Delay16
    FaceNorth
    Delay16
    FaceSouth
    Delay16
    EndMovement

Route224_Movement_09DC:
    WalkNormalSouth 12
    EndMovement

Route224_Movement_09E4:
    FaceEast
    EmoteExclamationMark
    Delay16
    EndMovement

Route224_Movement_09F4:
    FaceWest
    EmoteExclamationMark
    Delay16
    EndMovement

Route224_Movement_0A04:
    Delay16
    FaceEast
    EmoteExclamationMark
    Delay16
    EndMovement

Route224_Movement_0A18:
    FaceNorth
    Delay16
    WalkSlightlyFastNorth 12
    EndMovement

Route224_Movement_0A28:
    FaceWest
    EndMovement

Route224_Movement_0A30:
    WalkOnSpotNormalEast
    EndMovement

Route224_Movement_0A38:
    WalkOnSpotNormalWest
    EndMovement

Route224_Movement_0A40:
    WalkNormalNorth 8
    WalkOnSpotNormalEast
    EndMovement

Route224_Movement_0A4C:
    WalkNormalNorth 8
    WalkOnSpotNormalEast
    EndMovement

Route224_Movement_0A58:
    WalkNormalNorth 8
    WalkOnSpotNormalEast
    EndMovement

Route224_Movement_0A64:
    WalkNormalWest
    WalkNormalNorth
    Delay16
    FaceEast
    EndMovement

Route224_Movement_0A78:
    Delay8
    FaceWest
    EndMovement

Route224_Movement_0A84:
    WalkNormalSouth
    WalkNormalWest 2
    WalkNormalNorth
    Delay16
    FaceEast
    EndMovement

Route224_Movement_0A9C:
    Delay8
    FaceSouth
    Delay8 2
    FaceWest
    EndMovement

Route224_Movement_0AB0:
    FaceEast
    EmoteExclamationMark
    EndMovement

Route224_Movement_0ABC:
    WalkOnSpotNormalWest
    EndMovement

Route224_Movement_0AC4:
    EmoteExclamationMark
    EndMovement

Route224_Movement_0ACC:
    WalkNormalSouth
    WalkNormalEast 5
    WalkNormalNorth 4
    EndMovement

Route224_Movement_0ADC:
    Delay8 2
    WalkOnSpotNormalEast
    Delay8 4
    WalkOnSpotNormalNorth
    EndMovement

Route224_Movement_0AF0:
    WalkNormalNorth
    WalkNormalEast 5
    WalkNormalNorth 3
    EndMovement

Route224_Movement_0B00:
    Delay8 2
    WalkOnSpotNormalEast
    Delay8 3
    WalkOnSpotNormalNorth
    EndMovement

Route224_Movement_0B14:
    WalkNormalNorth 2
    WalkNormalEast 5
    WalkNormalNorth 3
    EndMovement

Route224_Movement_0B24:
    Delay8 2
    WalkOnSpotNormalNorth
    EndMovement

Route224_Movement_0B30:
    WalkNormalWest
    WalkNormalSouth 3
    WalkNormalWest 4
    WalkNormalSouth 5
    EndMovement

Route224_Movement_0B44:
    WalkNormalSouth 3
    WalkNormalWest 5
    WalkNormalSouth 5
    EndMovement
