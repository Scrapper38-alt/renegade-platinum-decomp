#include "macros/scrcmd.inc"
#include "res/field/maps/locals/old_chateau_dining_area.h"
#include "res/text/bank/jubilife_city.h"


    ScriptEntry OldChateauDiningArea_OnTransition
    ScriptEntry OldChateauDiningArea_OnFrame_OldManLeave
    ScriptEntry OldChateauDiningArea_GhostMaid
    ScriptEntry OldChateauDiningArea_GhostOldMan1
    ScriptEntry OldChateauDiningArea_GhostOldMan2
    ScriptEntryEnd

OldChateauDiningArea_OnTransition:
    CheckShouldShowGhost 10, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, OldChateauDiningArea_ShowOldMan
    SetFlag FLAG_HIDE_OLD_CHATEAU_DINING_AREA_OLD_MAN
    End

OldChateauDiningArea_OnFrame_OldManLeave:
    LockAll
    ApplyMovement LOCALID_PLAYER, OldChateauDiningArea_Movement_PlayerWatchOldManLeave
    ApplyMovement LOCALID_OLD_MAN, OldChateauDiningArea_Movement_OldManLeave
    WaitMovement
    SetFlag FLAG_HIDE_OLD_CHATEAU_DINING_AREA_OLD_MAN
    RemoveObject LOCALID_OLD_MAN
    SetVar VAR_OLD_CHATEAU_DINING_AREA_OLD_MAN_STATE, 0
    ReleaseAll
    End

OldChateauDiningArea_GhostMaid:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message JubilifeCity_Text_Imported_112
    CloseMessage
    ApplyMovement LOCALID_GHOST_MAID, OldChateauDiningArea_Movement_GhostMaid
    WaitMovement
    FacePlayer
    CheckItem ITEM_OLD_GATEAU, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, OldChateauDiningArea_MissingOldGateau
    Message JubilifeCity_Text_Imported_113
    WaitButton
    CloseMessage
    ReleaseAll
    End

OldChateauDiningArea_GhostOldMan1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message JubilifeCity_Text_Imported_108
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_GHOST_OLD_MAN_1, OldChateauDiningArea_Movement_GhostOldMan1
    WaitMovement
    ReleaseAll
    End

OldChateauDiningArea_GhostOldMan2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message JubilifeCity_Text_Imported_109
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_GHOST_OLD_MAN_2, OldChateauDiningArea_Movement_GhostOldMan2
    WaitMovement
    ReleaseAll
    End

OldChateauDiningArea_ShowOldMan:
    ClearFlag FLAG_HIDE_OLD_CHATEAU_DINING_AREA_OLD_MAN
    SetVar VAR_OLD_CHATEAU_DINING_AREA_OLD_MAN_STATE, 1
    End

OldChateauDiningArea_MissingOldGateau:
    Message JubilifeCity_Text_Imported_114
    SetVar VAR_0x8004, ITEM_OLD_GATEAU
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message JubilifeCity_Text_Imported_115
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
OldChateauDiningArea_Movement_PlayerWatchOldManLeave:
    WalkNormalNorth
    Delay32
    FaceWest
    EndMovement

    .balign 4, 0
OldChateauDiningArea_Movement_OldManLeave:
    Delay8
    FaceWest
    Delay16
    PauseAnimation
    WalkNormalWest 10
    ResumeAnimation
    SetInvisible
    EndMovement

    .balign 4, 0
OldChateauDiningArea_Movement_GhostMaid:
    FaceNorth
    FaceWest
    FaceEast
    FaceSouth
    FaceWest
    FaceNorth
    FaceEast
    FaceSouth
    EndMovement

    .balign 4, 0
OldChateauDiningArea_Movement_GhostOldMan1:
    FaceNorth
    FaceWest
    FaceEast
    FaceSouth
    FaceWest
    FaceNorth
    FaceEast
    FaceSouth
    FaceWest
    FaceEast
    FaceSouth
    FaceWest
    FaceNorth
    FaceEast
    FaceSouth
    FaceWest
    EndMovement

    .balign 4, 0
OldChateauDiningArea_Movement_GhostOldMan2:
    FaceNorth
    FaceWest
    FaceEast
    FaceSouth
    FaceWest
    FaceNorth
    FaceEast
    FaceSouth
    FaceWest
    FaceEast
    FaceSouth
    FaceWest
    FaceNorth
    FaceEast
    FaceSouth
    FaceEast
    EndMovement
