#include "macros/scrcmd.inc"
#include "res/text/bank/route_217_northeast_house.h"
#include "res/field/maps/locals/route_217_northeast_house.h"


    ScriptEntry Route217NortheastHouse_PokemonBreederF
    ScriptEntryEnd

Route217NortheastHouse_PokemonBreederF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet 0x08D3, Route217NortheastHouse_DarkraiDream
    Message Route217NortheastHouse_Text_Imported_002
    WaitButton
    CloseMessage
    CheckItem ITEM_LUNAR_WING, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route217NortheastHouse_NoLunarWing
    WaitTime 15, VAR_RESULT
    BufferPlayerName 0
    Message Route217NortheastHouse_Text_Imported_003
    Message Route217NortheastHouse_Text_Imported_004
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    CloseMessage
    FacePlayer
    ApplyMovement LOCALID_POKEMON_BREEDER_F, Route217NortheastHouse_Movement_Wake
    WaitMovement
    Message Route217NortheastHouse_Text_Imported_005
    SetVar VAR_0x8004, ITEM_MEMBER_CARD
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message Route217NortheastHouse_Text_Imported_006
    WaitButton
    CloseMessage
    SetFlag 0x08D3
    ReleaseAll
    End

Route217NortheastHouse_NoLunarWing:
    ReleaseAll
    End

Route217NortheastHouse_DarkraiDream:
    FacePlayer
    Message Route217NortheastHouse_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
Route217NortheastHouse_Movement_Wake:
    EmoteExclamationMark
    EndMovement
