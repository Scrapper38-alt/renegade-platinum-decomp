#include "macros/scrcmd.inc"
#include "res/field/maps/locals/old_chateau_back_middle_east_room.h"


    ScriptEntry OldChateauBackMiddleEastRoom_OnTransition
    ScriptEntry OldChateauBackMiddleEastRoom_OnFrame_TwinLeave
    ScriptEntry OldChateauBackMiddleEastRoom_Ghost
    ScriptEntry OldChateauBackMiddleEastRoom_Gengar
    ScriptEntryEnd

OldChateauBackMiddleEastRoom_OnTransition:
    CheckShouldShowGhost 25, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, OldChateauBackMiddleEastRoom_ShowTwin
    SetFlag FLAG_HIDE_OLD_CHATEAU_BACK_MIDDLE_EAST_ROOM_TWIN
    End

OldChateauBackMiddleEastRoom_OnFrame_TwinLeave:
    LockAll
    ApplyMovement LOCALID_TWIN, OldChateauBackMiddleEastRoom_Movement_TwinLeave
    WaitMovement
    SetFlag FLAG_HIDE_OLD_CHATEAU_BACK_MIDDLE_EAST_ROOM_TWIN
    RemoveObject LOCALID_TWIN
    SetVar VAR_OLD_CHATEAU_BACK_MIDDLE_EAST_ROOM_TWIN_STATE, 0
    ReleaseAll
    End

OldChateauBackMiddleEastRoom_Ghost:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CompareVarToValue VAR_HIDDEN_LOCATION_NEW_MOON_ISLAND, 2
    GoToIf 1, OldChateauBackMiddleEastRoom_GhostRepeat
    Message 110
    WaitButton
    CloseMessage
    SetVar VAR_HIDDEN_LOCATION_NEW_MOON_ISLAND, 1
OldChateauBackMiddleEastRoom_GhostEnd:
    ReleaseAll
    End

OldChateauBackMiddleEastRoom_Gengar:
    LockAll
    FadeScreenOut FADE_SCREEN_SPEED_SLOW, COLOR_BLACK
    WaitFadeScreen
    WaitTime 15, VAR_RESULT
    PlayCry SPECIES_GENGAR
    WaitCry
    WaitTime 15, VAR_RESULT
    StartLegendaryBattle SPECIES_GENGAR, 20
    ClearFlag FLAG_MAP_LOCAL_REMOVE_OBJECT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OldChateauBackMiddleEastRoom_GengarBlackOut
    SetVar VAR_HIDDEN_LOCATION_NEW_MOON_ISLAND, 2
    ReleaseAll
    End

OldChateauBackMiddleEastRoom_ShowTwin:
    ClearFlag FLAG_HIDE_OLD_CHATEAU_BACK_MIDDLE_EAST_ROOM_TWIN
    SetVar VAR_OLD_CHATEAU_BACK_MIDDLE_EAST_ROOM_TWIN_STATE, 1
    End

OldChateauBackMiddleEastRoom_GhostRepeat:
    Message 111
    WaitButton
    CloseMessage
    ReleaseAll
    End

OldChateauBackMiddleEastRoom_GengarBlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
OldChateauBackMiddleEastRoom_Movement_TwinLeave:
    Delay16
    FaceSouth
    Delay16
    PauseAnimation
    WalkNormalSouth 2
    ResumeAnimation
    SetInvisible
    EndMovement
