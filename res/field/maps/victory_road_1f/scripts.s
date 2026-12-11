#include "macros/scrcmd.inc"
#include "res/text/bank/victory_road_1f.h"


    ScriptEntry VictoryRoad_OnTransition
    ScriptEntry VictoryRoad_Collector
    ScriptEntry VictoryRoad_Route224Collector
    ScriptEntry VictoryRoad_Route224CoordEvent
    ScriptEntry VictoryRoad_Nurse
    ScriptEntryEnd

VictoryRoad_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_VICTORY_ROAD
    GoToIfUnset FLAG_GAME_COMPLETED, VictoryRoad_DontHideCollector
    GetNationalDexEnabled VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, FALSE, VictoryRoad_DontHideCollector
    SetFlag FLAG_HIDE_VICTORY_ROAD_1F_COLLECTOR
VictoryRoad_DontHideCollector:
    End

VictoryRoad_Collector:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_GAME_COMPLETED, VictoryRoad1F_YoullMeetManyPokemon
    Message VictoryRoad1F_Text_AimForPokemonLeague
    GoTo VictoryRoad1F_CollectorEnd
    End

VictoryRoad1F_YoullMeetManyPokemon:
    Message VictoryRoad1F_Text_YoullMeetManyPokemon
    GoTo VictoryRoad1F_CollectorEnd
    End

VictoryRoad1F_CollectorEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

VictoryRoad_Route224Collector:
    NPCMessage VictoryRoad1F_Text_Imported_013
    End

VictoryRoad_Route224CoordEvent:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    SetVar 0x403E, 1
    Message VictoryRoad1F_Text_Imported_014
    WaitButton
    CloseMessage
    ReleaseAll
    End

VictoryRoad_Nurse:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message VictoryRoad1F_Text_Imported_016
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_BLACK
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_BLACK
    WaitFadeScreen
    Message VictoryRoad1F_Text_Imported_017
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
