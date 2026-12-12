#include "macros/scrcmd.inc"
#include "constants/renegade_platinum.h"
#include "res/text/bank/grand_lake_valor_lakefront_west_house.h"


    ScriptEntry GrandLakeValorLakefrontWestHouse_GameDirector
    ScriptEntry GrandLakeValorLakefrontWestHouse_Dray
    ScriptEntryEnd

GrandLakeValorLakefrontWestHouse_GameDirector:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_MAP_LOCAL_0x01, GrandLakeValorLakefrontWestHouse_StoriesAreUnique
    CheckLocalDexCompleted VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, GrandLakeValorLakefrontWestHouse_ImTheGameDirector
    GoToIfUnset FLAG_RECEIVED_LOCAL_DEX_DIPLOMA, GrandLakeValorLakefrontWestHouse_ShowLocalDexDiploma
    CheckNationalDexCompleted VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, GrandLakeValorLakefrontWestHouse_ShowLocalDexDiploma
    GoTo GrandLakeValorLakefrontWestHouse_ShowNationalDexDiploma

GrandLakeValorLakefrontWestHouse_DrayBeforeChampionUnused:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RP_DRAY_DEFEATED, GrandLakeValorLakefrontWestHouse_DrayRepeat
    GoToIfSet FLAG_GAME_COMPLETED, GrandLakeValorLakefrontWestHouse_DrayChallenge
    Message GrandLakeValorLakefrontWestHouse_Text_Imported_004
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeValorLakefrontWestHouse_Dray:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RP_DRAY_DEFEATED, GrandLakeValorLakefrontWestHouse_DrayRepeat
    GoToIfSet FLAG_GAME_COMPLETED, GrandLakeValorLakefrontWestHouse_DrayChallenge
    Message GrandLakeValorLakefrontWestHouse_Text_Imported_004
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeValorLakefrontWestHouse_StoriesAreUnique:
    Message GrandLakeValorLakefrontWestHouse_Text_StoriesAreUnique
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeValorLakefrontWestHouse_ImTheGameDirector:
    Message GrandLakeValorLakefrontWestHouse_Text_ImTheGameDirector
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeValorLakefrontWestHouse_ShowLocalDexDiploma:
    CallIfUnset FLAG_RECEIVED_LOCAL_DEX_DIPLOMA, GrandLakeValorLakefrontWestHouse_IncrementScoreLocalDexDiplomaReceived
    SetFlag FLAG_RECEIVED_LOCAL_DEX_DIPLOMA
    SetFlag FLAG_MAP_LOCAL_0x01
    Message GrandLakeValorLakefrontWestHouse_Text_SeenEverySinnohPokemon
    PlayFanfare SEQ_FANFA4_sseq
    WaitFanfare
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    ShowDiplomaSinnoh
    ReturnToField
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End

GrandLakeValorLakefrontWestHouse_ShowNationalDexDiploma:
    CallIfUnset FLAG_RECEIVED_NATIONAL_DEX_DIPLOMA, GrandLakeValorLakefrontWestHouse_IncrementScoreNationalDexDiplomaReceived
    SetFlag FLAG_RECEIVED_NATIONAL_DEX_DIPLOMA
    SetFlag FLAG_MAP_LOCAL_0x01
    Message GrandLakeValorLakefrontWestHouse_Text_ObtainedEveryPokemon
    PlayFanfare SEQ_FANFA4_sseq
    WaitFanfare
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    ShowDiplomaNationalDex
    ReturnToField
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End

GrandLakeValorLakefrontWestHouse_IncrementScoreLocalDexDiplomaReceived:
    IncrementTrainerScore2 TRAINER_SCORE_EVENT_LOCAL_DEX_DIPLOMA_RECEIVED
    Return

GrandLakeValorLakefrontWestHouse_IncrementScoreNationalDexDiplomaReceived:
    IncrementTrainerScore2 TRAINER_SCORE_EVENT_NATIONAL_DEX_DIPLOMA_RECEIVED
    Return

GrandLakeValorLakefrontWestHouse_DrayChallenge:
    Message GrandLakeValorLakefrontWestHouse_Text_Imported_005
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, GrandLakeValorLakefrontWestHouse_DrayDeclined
    Message GrandLakeValorLakefrontWestHouse_Text_Imported_007
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1053_DRAY
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, GrandLakeValorLakefrontWestHouse_DrayLost
    Message GrandLakeValorLakefrontWestHouse_Text_Imported_008
    WaitButton
    CloseMessage
    SetFlag FLAG_RP_DRAY_DEFEATED
    ReleaseAll
    End

GrandLakeValorLakefrontWestHouse_DrayDeclined:
    Message GrandLakeValorLakefrontWestHouse_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeValorLakefrontWestHouse_DrayLost:
    BlackOutFromBattle
    ReleaseAll
    End

GrandLakeValorLakefrontWestHouse_DrayRepeat:
    Message GrandLakeValorLakefrontWestHouse_Text_Imported_009
    WaitButton
    CloseMessage
    ReleaseAll
    End
