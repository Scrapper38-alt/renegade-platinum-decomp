#include "macros/scrcmd.inc"
#include "res/text/bank/grand_lake_route_213_lobby.h"
#include "res/field/maps/locals/grand_lake_route_213_lobby.h"


    ScriptEntry GrandLakeRoute213Lobby_OnTransition
    ScriptEntry GrandLakeRoute213Lobby_Policeman
    ScriptEntry GrandLakeRoute213Lobby_AceTrainerF
    ScriptEntry GrandLakeRoute213Lobby_Looker
    ScriptEntry GrandLakeRoute213Lobby_BlackBelt
    ScriptEntry GrandLakeRoute213Lobby_Hiker
    ScriptEntryEnd

GrandLakeRoute213Lobby_OnTransition:
    End

GrandLakeRoute213Lobby_Policeman:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message GrandLakeRoute213Lobby_Text_YouMayRest
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn
    WaitFadeScreen
    Message GrandLakeRoute213Lobby_Text_RestoredYourPokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeRoute213Lobby_AceTrainerF:
    NPCMessage GrandLakeRoute213Lobby_Text_HotelIsSoRomantic
    End

GrandLakeRoute213Lobby_Looker:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet FLAG_TALKED_TO_GRAND_LAKE_ROUTE_213_LOBBY_LOOKER, GrandLakeRoute213Lobby_IWillSearchInside
    SetFlag FLAG_TALKED_TO_GRAND_LAKE_ROUTE_213_LOBBY_LOOKER
    FacePlayer
    Message GrandLakeRoute213Lobby_Text_GoSearchOutside
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeRoute213Lobby_BlackBelt:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckFlag 0x08FF
    GoToIf 1, GrandLakeRoute213Lobby_BlackBeltRepeat
    Message GrandLakeRoute213Lobby_Text_Imported_006
    CloseMessage
    FacePlayer
    Message GrandLakeRoute213Lobby_Text_Imported_007
    SetVar VAR_0x8004, ITEM_ELECTIRIZER
    SetVar VAR_0x8005, 1
    CallCommonScript 2044
    SetFlag 0x08FF
    Message GrandLakeRoute213Lobby_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeRoute213Lobby_Hiker:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckFlag 0x0900
    GoToIf 1, GrandLakeRoute213Lobby_HikerRepeat
    Message GrandLakeRoute213Lobby_Text_Imported_010
    CloseMessage
    FacePlayer
    Message GrandLakeRoute213Lobby_Text_Imported_011
    SetVar VAR_0x8004, ITEM_MAGMARIZER
    SetVar VAR_0x8005, 1
    CallCommonScript 2044
    SetFlag 0x0900
    Message GrandLakeRoute213Lobby_Text_Imported_012
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeRoute213Lobby_IWillSearchInside:
    ApplyMovement LOCALID_LOOKER, GrandLakeRoute213Lobby_Movement_LookerFaceEast
    WaitMovement
    Message GrandLakeRoute213Lobby_Text_BraggingIsNotNecessary
    FacePlayer
    Message GrandLakeRoute213Lobby_Text_IWillSearchInside
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeRoute213Lobby_BlackBeltRepeat:
    Message GrandLakeRoute213Lobby_Text_Imported_009
    WaitButton
    CloseMessage
    ReleaseAll
    End

GrandLakeRoute213Lobby_HikerRepeat:
    Message GrandLakeRoute213Lobby_Text_Imported_013
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
GrandLakeRoute213Lobby_Movement_LookerFaceEast:
    FaceEast
    EndMovement
