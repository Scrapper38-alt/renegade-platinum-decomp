#include "macros/scrcmd.inc"
#include "res/text/bank/sunyshore_city.h"
#include "res/field/maps/locals/sunyshore_city.h"

    ScriptEntry SunyshoreCity_OnFrame_Flint
    ScriptEntry SunyshoreCity_Dummy2
    ScriptEntry SunyshoreCity_Sailor2
    ScriptEntry SunyshoreCity_Sailor1
    ScriptEntry SunyshoreCity_Worker
    ScriptEntry SunyshoreCity_PokefanF
    ScriptEntry SunyshoreCity_PokemonBreederF
    ScriptEntry SunyshoreCity_CoordEvent_RivalAndJasmine
    ScriptEntry SunyshoreCity_Jasmine
    ScriptEntry SunyshoreCity_MapSignpost
    ScriptEntry SunyshoreCity_GymSignpost
    ScriptEntry SunyshoreCity_SignboardVistaLighthouse
    ScriptEntry SunyshoreCity_SignboardSunyshoreMarket
    ScriptEntry SunyshoreCity_SignboardJuliasHouse
    ScriptEntry SunyshoreCity_SignboardBlank
    ScriptEntry SunyshoreCity_SignboardPokemonRock
    ScriptEntry SunyshoreCity_SealMerchant_Unused
    ScriptEntry SunyshoreCity_Flint
    ScriptEntry SunyshoreCity_OnTransition
    ScriptEntry SunyshoreCity_Dahlia
    ScriptEntryEnd


SunyshoreCity_OnTransition:
    CallIfEq VAR_SANDGEM_TOWN_LAB_STATE, 2, SunyshoreCity_HideSandgemTownLabCounterpart
    CallIfEq VAR_SANDGEM_TOWN_LAB_STATE, 3, SunyshoreCity_HideSandgemTownLabCounterpart
    GoToIfEq VAR_SUNYSHORE_CITY_STATE, 0, SunyshoreCity_SetFlintPositionAtGate
    End

SunyshoreCity_CoordEvent_RivalAndJasmine:
    LockAll
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineNoticePlayer
    WaitMovement
    ClearFlag FLAG_HIDE_SUNYSHORE_CITY_RIVAL
    AddObject 20
    LockObject LOCALID_RIVAL
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8004, 0x0355, SunyshoreCity_Script_038F
    GoToIfEq VAR_0x8004, 0x0356, SunyshoreCity_Script_03A7
    GoToIfEq VAR_0x8004, 0x0357, SunyshoreCity_Script_03BF
    GoToIfEq VAR_0x8004, 0x0358, SunyshoreCity_Script_03D7
    GoToIfEq VAR_0x8004, 0x0359, SunyshoreCity_Script_03EF
    End

SunyshoreCity_Jasmine:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_SUNYSHORE_CITY_HM07, SunyshoreCity_Script_0407
    Message SunyshoreCity_Text_FeelAtHome
    CheckBadgeAcquired BADGE_ID_BEACON, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, SunyshoreCity_Script_0412
    GoTo SunyshoreCity_Script_0407

    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x0316, SunyshoreCity_Script_041D
    GoToIfEq VAR_0x8005, 0x0317, SunyshoreCity_Script_042D
    End

SunyshoreCity_OnFrame_Flint:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x0316, SunyshoreCity_Script_041D
    GoToIfEq VAR_0x8005, 0x0317, SunyshoreCity_Script_042D
    End

SunyshoreCity_Dummy2:
    NPCMessage SunyshoreCity_Text_Dummy14
    End

SunyshoreCity_Sailor2:
    NPCMessage SunyshoreCity_Text_PeopleAndPokemonAdapt
    End

SunyshoreCity_Sailor1:
    NPCMessage SunyshoreCity_Text_ThatGiantRock
    End

SunyshoreCity_Worker:
    NPCMessage SunyshoreCity_Text_GymUsesTooMuchElectricity
    End

SunyshoreCity_PokefanF:
    NPCMessage SunyshoreCity_Text_CityUsesALotOfElectricity
    End

SunyshoreCity_PokemonBreederF:
    NPCMessage SunyshoreCity_Text_MajorPortTown
    End

SunyshoreCity_MapSignpost:
    DrawSignpostInstantMessage SunyshoreCity_Text_MapSign, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

SunyshoreCity_GymSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage SunyshoreCity_Text_SignPokemonGym, VAR_RESULT
    CallCommonScript CommonScript_HandleSignpostInput
    End

SunyshoreCity_SignboardVistaLighthouse:
    ShowLandmarkSign SunyshoreCity_Text_SignVistaLighthouse
    End

SunyshoreCity_SignboardSunyshoreMarket:
    ShowLandmarkSign SunyshoreCity_Text_SignSunyshoreMarket
    End

SunyshoreCity_SignboardJuliasHouse:
    ShowLandmarkSign SunyshoreCity_Text_SignJuliasHouse
    End

SunyshoreCity_SignboardBlank:
    ShowLandmarkSign SunyshoreCity_Text_SignBlank
    End

SunyshoreCity_SignboardPokemonRock:
    ShowLandmarkSign SunyshoreCity_Text_SignPokemonRock
    End

SunyshoreCity_SealMerchant_Unused:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CallCommonScript CommonScript_VendorGreetingGeneric
    CloseMessageWithoutErasing
    GetDayOfWeek VAR_RESULT
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, SunyshoreCity_Script_043D
    GoToIfEq VAR_0x8008, 1, SunyshoreCity_Script_0447
    GoToIfEq VAR_0x8008, 2, SunyshoreCity_Script_0451
    GoToIfEq VAR_0x8008, 3, SunyshoreCity_Script_045B
    GoToIfEq VAR_0x8008, 4, SunyshoreCity_Script_0465
    GoToIfEq VAR_0x8008, 5, SunyshoreCity_Script_046F
    GoToIfEq VAR_0x8008, 6, SunyshoreCity_Script_0479
    End

SunyshoreCity_Flint:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_VOLKNER_RETURNED_TO_GYM, SunyshoreCity_Script_0483
    Message SunyshoreCity_Text_VolknerNotBackYet
    WaitButton
    CloseMessage
    ReleaseAll
    End

SunyshoreCity_Dahlia:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message SunyshoreCity_Text_Imported_031
    CheckBadgeAcquired BADGE_ID_BEACON, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, SunyshoreCity_Script_04E3
    Message SunyshoreCity_Text_Imported_033
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SunyshoreCity_Script_04EE
    Message SunyshoreCity_Text_Imported_035
    CloseMessage
    StartTrainerBattle 0x03CD, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, SunyshoreCity_Script_04F9
    Message SunyshoreCity_Text_Imported_036
    CloseMessage
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SunyshoreCity_Script_04FF
    GoTo SunyshoreCity_Script_050F

    SetFlag FLAG_HIDE_SANDGEM_TOWN_LAB_COUNTERPART
    SetVarFromValue VAR_SANDGEM_TOWN_LAB_STATE, 4
    Return

SunyshoreCity_HideSandgemTownLabCounterpart:
    SetFlag FLAG_HIDE_SANDGEM_TOWN_LAB_COUNTERPART
    SetVarFromValue VAR_SANDGEM_TOWN_LAB_STATE, 4
    Return

SunyshoreCity_SetFlintPositionAtGate:
    SetObjectEventPos LOCALID_FLINT, 0x0349, 0x0316
    SetObjectEventMovementType LOCALID_FLINT, MOVEMENT_TYPE_LOOK_WEST
    SetObjectEventDir LOCALID_FLINT, DIR_WEST
    End

SunyshoreCity_Script_038F:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalEnterX853
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchRivalEnterWest
    WaitMovement
    GoTo SunyshoreCity_Script_051F

SunyshoreCity_Script_03A7:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalEnterX854
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchRivalEnterWest
    WaitMovement
    GoTo SunyshoreCity_Script_051F

SunyshoreCity_Script_03BF:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalEnterX855
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_089C
    WaitMovement
    GoTo SunyshoreCity_Script_051F

SunyshoreCity_Script_03D7:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalEnterX856
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchRivalEnterEast
    WaitMovement
    GoTo SunyshoreCity_Script_051F

SunyshoreCity_Script_03EF:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalEnterX857
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchRivalEnterEast
    WaitMovement
    GoTo SunyshoreCity_Script_051F

SunyshoreCity_Script_0407:
    Message SunyshoreCity_Text_ICameToGetStronger
    WaitButton
    CloseMessage
    ReleaseAll
    End

SunyshoreCity_Script_0412:
    Message SunyshoreCity_Text_ForcedToTurnBack
    WaitButton
    CloseMessage
    ReleaseAll
    End

SunyshoreCity_Script_041D:
    ApplyMovement LOCALID_FLINT, SunyshoreCity_Movement_FlintWalkToPlayerZ790
    WaitMovement
    GoTo SunyshoreCity_Script_0661

SunyshoreCity_Script_042D:
    ApplyMovement LOCALID_FLINT, SunyshoreCity_Movement_FlintWalkToPlayerZ791
    WaitMovement
    GoTo SunyshoreCity_Script_0661

SunyshoreCity_Script_043D:
    PokeMartSeal 0
    GoTo SunyshoreCity_Script_06C5

SunyshoreCity_Script_0447:
    PokeMartSeal 1
    GoTo SunyshoreCity_Script_06C5

SunyshoreCity_Script_0451:
    PokeMartSeal 2
    GoTo SunyshoreCity_Script_06C5

SunyshoreCity_Script_045B:
    PokeMartSeal 3
    GoTo SunyshoreCity_Script_06C5

SunyshoreCity_Script_0465:
    PokeMartSeal 4
    GoTo SunyshoreCity_Script_06C5

SunyshoreCity_Script_046F:
    PokeMartSeal 5
    GoTo SunyshoreCity_Script_06C5

SunyshoreCity_Script_0479:
    PokeMartSeal 6
    GoTo SunyshoreCity_Script_06C5

SunyshoreCity_Script_0483:
    Message SunyshoreCity_Text_Imported_028
    CloseMessage
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_FLINT, SunyshoreCity_Movement_0900
    WaitMovement
    Message SunyshoreCity_Text_Imported_030
    SetVarFromValue VAR_0x8004, 0x0179
    SetVarFromValue VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    Message SunyshoreCity_Text_Imported_029
    CloseMessage
    WaitTime 15, VAR_RESULT
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, 0, SunyshoreCity_Script_06C9
    GoToIfEq VAR_RESULT, 2, SunyshoreCity_Script_06E1
    GoToIfEq VAR_RESULT, 3, SunyshoreCity_Script_06F9
    End

SunyshoreCity_Script_04E3:
    Message SunyshoreCity_Text_Imported_032
    WaitButton
    CloseMessage
    ReleaseAll
    End

SunyshoreCity_Script_04EE:
    Message SunyshoreCity_Text_Imported_034
    WaitButton
    CloseMessage
    ReleaseAll
    End

SunyshoreCity_Script_04F9:
    BlackOutFromBattle
    ReleaseAll
    End

SunyshoreCity_Script_04FF:
    ApplyMovement LOCALID_DAHLIA, SunyshoreCity_Movement_0908
    WaitMovement
    GoTo SunyshoreCity_Script_0711

SunyshoreCity_Script_050F:
    ApplyMovement LOCALID_DAHLIA, SunyshoreCity_Movement_0954
    WaitMovement
    GoTo SunyshoreCity_Script_0711

SunyshoreCity_Script_051F:
    BufferRivalName 0
    BufferPlayerName 1
    Message SunyshoreCity_Text_YouGotAllBadges
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalWalkOnSpotSouth
    WaitMovement
    Message SunyshoreCity_Text_YouWatchMe
    CallIfEq VAR_0x8004, 0x0355, SunyshoreCity_Script_071D
    CallIfEq VAR_0x8004, 0x0356, SunyshoreCity_Script_0729
    CallIfEq VAR_0x8004, 0x0357, SunyshoreCity_Script_0735
    CallIfEq VAR_0x8004, 0x0358, SunyshoreCity_Script_0741
    CallIfEq VAR_0x8004, 0x0359, SunyshoreCity_Script_074D
    Message SunyshoreCity_Text_HurryToPokemonLeague
    CloseMessage
    CallIfEq VAR_0x8004, 0x0355, SunyshoreCity_Script_0759
    CallIfEq VAR_0x8004, 0x0356, SunyshoreCity_Script_076D
    CallIfEq VAR_0x8004, 0x0357, SunyshoreCity_Script_0781
    CallIfEq VAR_0x8004, 0x0358, SunyshoreCity_Script_078D
    CallIfEq VAR_0x8004, 0x0359, SunyshoreCity_Script_07A1
    RemoveObject LOCALID_RIVAL
    CallIfEq VAR_0x8004, 0x0355, SunyshoreCity_Script_07B5
    CallIfEq VAR_0x8004, 0x0356, SunyshoreCity_Script_07C1
    CallIfEq VAR_0x8004, 0x0357, SunyshoreCity_Script_07CD
    CallIfEq VAR_0x8004, 0x0358, SunyshoreCity_Script_07D9
    CallIfEq VAR_0x8004, 0x0359, SunyshoreCity_Script_07E5
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWalkOnSpotNorth
    WaitMovement
    Message SunyshoreCity_Text_HaveThisAsMyThanks
    Call SunyshoreCity_Script_07F1
    CloseMessage
    CallIfEq VAR_0x8004, 0x0355, SunyshoreCity_Script_080D
    CallIfEq VAR_0x8004, 0x0356, SunyshoreCity_Script_0819
    CallIfEq VAR_0x8004, 0x0357, SunyshoreCity_Script_0825
    CallIfEq VAR_0x8004, 0x0358, SunyshoreCity_Script_0831
    CallIfEq VAR_0x8004, 0x0359, SunyshoreCity_Script_083D
    SetVarFromValue VAR_SUNYSHORE_CITY_STATE, 3
    ReleaseAll
    End

SunyshoreCity_Script_0661:
    Message SunyshoreCity_Text_TheNamesFlint
    CloseMessage
    ApplyMovement LOCALID_FLINT, SunyshoreCity_Movement_09B0
    WaitMovement
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_FLINT, SunyshoreCity_Movement_FlintWalkOnSpotNormalWest
    WaitMovement
    Message SunyshoreCity_Text_GiveVolknerHotBattle
    CloseMessage
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_FLINT, SunyshoreCity_Movement_FlintLeave
    WaitMovement
    RemoveObject LOCALID_FLINT
    WaitTime 1, VAR_RESULT
    SetObjectEventPos LOCALID_FLINT, 0x034D, 0x02EC
    SetObjectEventMovementType LOCALID_FLINT, MOVEMENT_TYPE_LOOK_SOUTH
    SetObjectEventDir LOCALID_FLINT, DIR_SOUTH
    ClearFlag FLAG_HIDE_SUNYSHORE_CITY_FLINT
    AddObject 18
    SetVarFromValue VAR_SUNYSHORE_CITY_STATE, 1
    ReleaseAll
    End

SunyshoreCity_Script_06C5:
    ReleaseAll
    End

SunyshoreCity_Script_06C9:
    ApplyMovement LOCALID_FLINT, SunyshoreCity_Movement_FlintLeaveNorth
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchFlintLeaveNorthEast
    WaitMovement
    GoTo SunyshoreCity_Script_0849

SunyshoreCity_Script_06E1:
    ApplyMovement LOCALID_FLINT, SunyshoreCity_Movement_FlintLeaveWestEast
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchFlintLeaveWest
    WaitMovement
    GoTo SunyshoreCity_Script_0849

SunyshoreCity_Script_06F9:
    ApplyMovement LOCALID_FLINT, SunyshoreCity_Movement_FlintLeaveWestEast
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchFlintLeaveNorthEast
    WaitMovement
    GoTo SunyshoreCity_Script_0849

SunyshoreCity_Script_0711:
    RemoveObject LOCALID_DAHLIA
    SetFlag FLAG_UNK_0x0A11
    ReleaseAll
    End

SunyshoreCity_Script_071D:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalWalkOnSpotWest
    WaitMovement
    Return

SunyshoreCity_Script_0729:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalWalkOnSpotWest
    WaitMovement
    Return

SunyshoreCity_Script_0735:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalWalkOnSpotNorth
    WaitMovement
    Return

SunyshoreCity_Script_0741:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalWalkOnSpotEast
    WaitMovement
    Return

SunyshoreCity_Script_074D:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_RivalWalkOnSpotEast
    WaitMovement
    Return

SunyshoreCity_Script_0759:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_0A18
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchRivalLeave
    WaitMovement
    Return

SunyshoreCity_Script_076D:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_0A2C
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchRivalLeave
    WaitMovement
    Return

SunyshoreCity_Script_0781:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_0A34
    WaitMovement
    Return

SunyshoreCity_Script_078D:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_0A3C
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchRivalLeave
    WaitMovement
    Return

SunyshoreCity_Script_07A1:
    ApplyMovement LOCALID_RIVAL, SunyshoreCity_Movement_0A44
    ApplyMovement LOCALID_PLAYER, SunyshoreCity_Movement_PlayerWatchRivalLeave
    WaitMovement
    Return

SunyshoreCity_Script_07B5:
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineWalkToPlayerX853
    WaitMovement
    Return

SunyshoreCity_Script_07C1:
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineWalkToPlayerX854
    WaitMovement
    Return

SunyshoreCity_Script_07CD:
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineWalkToPlayerX855
    WaitMovement
    Return

SunyshoreCity_Script_07D9:
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineWalkToPlayerX856
    WaitMovement
    Return

SunyshoreCity_Script_07E5:
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineWalkToPlayerX857
    WaitMovement
    Return

SunyshoreCity_Script_07F1:
    Message SunyshoreCity_Text_ThisIsntMuchBut
    SetVarFromValue VAR_0x8004, 233
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_SUNYSHORE_CITY_HM07
    Message SunyshoreCity_Text_ThatHMContainsWaterfall
    Return

SunyshoreCity_Script_080D:
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineLeaveX853
    WaitMovement
    Return

SunyshoreCity_Script_0819:
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineLeaveX854
    WaitMovement
    Return

SunyshoreCity_Script_0825:
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineLeaveX855
    WaitMovement
    Return

SunyshoreCity_Script_0831:
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineLeaveX856
    WaitMovement
    Return

SunyshoreCity_Script_083D:
    ApplyMovement LOCALID_JASMINE, SunyshoreCity_Movement_JasmineLeaveX857
    WaitMovement
    Return

SunyshoreCity_Script_0849:
    RemoveObject LOCALID_FLINT
    ReleaseAll
    End

    .balign 4, 0


SunyshoreCity_Movement_JasmineNoticePlayer:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement

SunyshoreCity_Movement_RivalEnterX853:
    Delay8
    WalkFastNorth 4
    WalkFastWest
    EndMovement

SunyshoreCity_Movement_PlayerWatchRivalEnterWest:
    WalkOnSpotNormalSouth
    Delay8
    WalkOnSpotNormalEast
    EndMovement

SunyshoreCity_Movement_RivalEnterX854:
    Delay8
    WalkFastNorth 4
    WalkOnSpotFastWest
    EndMovement

SunyshoreCity_Movement_RivalEnterX855:
    Delay8
    WalkFastNorth 3
    EndMovement

SunyshoreCity_Movement_089C:
    WalkOnSpotNormalSouth
    EndMovement

SunyshoreCity_Movement_RivalEnterX856:
    Delay8
    WalkFastNorth 4
    WalkOnSpotFastEast
    EndMovement

SunyshoreCity_Movement_PlayerWatchRivalEnterEast:
    WalkOnSpotNormalSouth
    Delay8 2
    WalkOnSpotNormalWest
    EndMovement

SunyshoreCity_Movement_RivalEnterX857:
    Delay8
    WalkFastNorth 4
    WalkFastEast
    EndMovement

SunyshoreCity_Movement_FlintWalkToPlayerZ790:
    WalkNormalWest 3
    WalkOnSpotNormalWest
    EmoteExclamationMark
    WalkNormalWest 5
    EndMovement

SunyshoreCity_Movement_FlintWalkToPlayerZ791:
    WalkNormalSouth
    WalkNormalWest 3
    WalkOnSpotNormalWest
    EmoteExclamationMark
    WalkNormalWest 5
    EndMovement

SunyshoreCity_Movement_0900:
    EmoteExclamationMark
    EndMovement

SunyshoreCity_Movement_0908:
    WalkNormalWest 2
    WalkNormalNorth 2
    WalkNormalWest
    FaceSouth 2
    FaceEast 2
    FaceNorth 2
    FaceWest 2
    WalkNormalWest 3
    WalkNormalSouth 5
    FaceEast 2
    FaceNorth 2
    FaceWest 2
    FaceSouth 2
    FaceEast 2
    FaceNorth 2
    FaceWest 2
    FaceSouth 2
    WalkNormalSouth 6
    EndMovement

SunyshoreCity_Movement_0954:
    WalkNormalNorth 2
    WalkNormalWest 2
    WalkNormalWest
    FaceSouth 2
    FaceEast 2
    FaceNorth 2
    FaceWest 2
    WalkNormalWest 3
    WalkNormalSouth 5
    FaceEast 2
    FaceNorth 2
    FaceWest 2
    FaceSouth 2
    FaceEast 2
    FaceNorth 2
    FaceWest 2
    FaceSouth 2
    WalkNormalSouth 6
    EndMovement

SunyshoreCity_Movement_RivalWalkOnSpotSouth:
    WalkOnSpotFastSouth
    EndMovement

SunyshoreCity_Movement_PlayerWalkOnSpotNorth:
    WalkOnSpotNormalNorth
    EndMovement

SunyshoreCity_Movement_09B0:
    WalkOnSpotNormalSouth
    EndMovement

SunyshoreCity_Movement_FlintWalkOnSpotNormalWest:
    WalkOnSpotNormalWest
    EndMovement

SunyshoreCity_Movement_FlintLeave:
    WalkNormalEast 9
    EndMovement

SunyshoreCity_Movement_FlintLeaveNorth:
    WalkNormalEast
    WalkNormalSouth 2
    WalkNormalEast 8
    EndMovement

SunyshoreCity_Movement_PlayerWatchFlintLeaveNorthEast:
    Delay8
    FaceEast
    EndMovement

SunyshoreCity_Movement_FlintLeaveWestEast:
    WalkNormalSouth 2
    WalkNormalEast 9
    EndMovement

SunyshoreCity_Movement_PlayerWatchFlintLeaveWest:
    Delay8
    WalkOnSpotNormalSouth
    WalkOnSpotNormalEast
    EndMovement

SunyshoreCity_Movement_RivalWalkOnSpotWest:
    WalkOnSpotFastWest
    EndMovement

SunyshoreCity_Movement_RivalWalkOnSpotNorth:
    WalkOnSpotFastNorth
    EndMovement

SunyshoreCity_Movement_RivalWalkOnSpotEast:
    WalkOnSpotFastEast
    EndMovement

SunyshoreCity_Movement_0A18:
    WalkFastSouth 8
    EndMovement

SunyshoreCity_Movement_PlayerWatchRivalLeave:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

SunyshoreCity_Movement_0A2C:
    WalkFastSouth 8
    EndMovement

SunyshoreCity_Movement_0A34:
    WalkFastSouth 8
    EndMovement

SunyshoreCity_Movement_0A3C:
    WalkFastSouth 8
    EndMovement

SunyshoreCity_Movement_0A44:
    WalkFastSouth 8
    EndMovement

SunyshoreCity_Movement_JasmineWalkToPlayerX853:
    WalkNormalWest 4
    WalkNormalSouth
    EndMovement

SunyshoreCity_Movement_JasmineWalkToPlayerX854:
    WalkNormalWest 3
    WalkNormalSouth
    EndMovement

SunyshoreCity_Movement_JasmineWalkToPlayerX855:
    WalkNormalWest 2
    WalkNormalSouth
    EndMovement

SunyshoreCity_Movement_JasmineWalkToPlayerX856:
    WalkNormalWest
    WalkNormalSouth
    EndMovement

SunyshoreCity_Movement_JasmineWalkToPlayerX857:
    WalkNormalSouth
    EndMovement

SunyshoreCity_Movement_JasmineLeaveX853:
    WalkNormalNorth
    WalkNormalEast 4
    WalkOnSpotNormalSouth
    EndMovement

SunyshoreCity_Movement_JasmineLeaveX854:
    WalkNormalNorth
    WalkNormalEast 3
    WalkOnSpotNormalSouth
    EndMovement

SunyshoreCity_Movement_JasmineLeaveX855:
    WalkNormalNorth
    WalkNormalEast 2
    WalkOnSpotNormalSouth
    EndMovement

SunyshoreCity_Movement_JasmineLeaveX856:
    WalkNormalNorth
    WalkNormalEast
    WalkOnSpotNormalSouth
    EndMovement

SunyshoreCity_Movement_JasmineLeaveX857:
    WalkNormalNorth
    WalkOnSpotNormalSouth
    EndMovement
