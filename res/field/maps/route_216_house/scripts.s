#include "macros/scrcmd.inc"
#include "res/text/bank/route_216_house.h"
#include "res/field/maps/locals/route_216_house.h"

#define FLAG_ROUTE_216_TM13_GIVEN FLAG_DEFEATED_TRAINER_RIVAL_ROUTE_201_TURTWIG

    ScriptEntry Route216House_Hiker
    ScriptEntry Route216House_SnowpointNPCF
    ScriptEntry Route216House_Bed
    ScriptEntry Route216House_IceBeamTrainer
    ScriptEntry Route216House_Gardenia
    ScriptEntryEnd

Route216House_Hiker:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route216House_Text_MakeYourselfAtHome
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, Route216House_HikerRest
    GoToIfEq VAR_RESULT, MENU_NO, Route216House_YouCanNapInBed
    End

Route216House_HikerRest:
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn
    WaitFadeScreen
    Message Route216House_Text_YourPokemonAreHealthy
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route216House_YouCanNapInBed:
    Message Route216House_Text_YouCanNapInBed
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route216House_SnowpointNPCF:
    NPCMessage Route216House_Text_IDontHaveThickFat
    End

Route216House_Bed:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message Route216House_Text_WantToRest
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, Route216House_RestInBed
    GoToIfEq VAR_RESULT, MENU_NO, Route216House_DontRestInBed
    End

Route216House_RestInBed:
    BufferPlayerName 0
    Message Route216House_Text_FellAsleepInBed
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn
    WaitFadeScreen
    BufferPlayerName 0
    Message Route216House_Text_BecameFullyHealed
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route216House_DontRestInBed:
    CloseMessage
    ReleaseAll
    End

Route216House_IceBeamTrainer:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_ROUTE_216_TM13_GIVEN, Route216House_IceBeamTrainerAlreadyGaveTM
    CheckBadgeAcquired 4, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route216House_IceBeamTrainerNotReady
    Message Route216House_Text_Imported_007
    SetVar VAR_0x8004, ITEM_TM13
    SetVar VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    Message Route216House_Text_Imported_009
    SetFlag FLAG_ROUTE_216_TM13_GIVEN
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route216House_IceBeamTrainerNotReady:
    Message Route216House_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route216House_IceBeamTrainerAlreadyGaveTM:
    Message Route216House_Text_Imported_010
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route216House_Gardenia:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message Route216House_Text_Imported_012
    WaitButton
    CloseMessage
    FacePlayer
    Message Route216House_Text_Imported_013
    WaitButton
    CloseMessage
    RemoveObject LOCALID_GARDENIA
    SetFlag FLAG_HIDE_ETERNA_CITY_GARDENIA
    ReleaseAll
    End

    .balign 4, 0
