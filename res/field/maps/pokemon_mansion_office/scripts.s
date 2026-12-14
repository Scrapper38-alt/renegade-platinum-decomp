#include "macros/scrcmd.inc"
#include "res/text/bank/pokemon_mansion_office.h"
#include "res/field/maps/locals/pokemon_mansion_office.h"


    ScriptEntry PokemonMansionOffice_OnTransition
    ScriptEntry PokemonMansionOffice_MrBacklot
    ScriptEntry PokemonMansionOffice_OldMan
    ScriptEntry PokemonMansionOffice_Policeman
    ScriptEntry PokemonMansionOffice_CoordEvent_BlockStatue
    ScriptEntry PokemonMansionOffice_Statue
    ScriptEntry PokemonMansionOffice_Book
    ScriptEntry PokemonMansionOffice_Maid
    ScriptEntryEnd

PokemonMansionOffice_OnTransition:
    GetHour VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, PokemonMansionOffice_SetBlockStatue
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, PokemonMansionOffice_SetBlockStatue
    GoToIfLe VAR_MAP_LOCAL_0x00, 5, PokemonMansionOffice_SetDontBlockStatue
    GoTo PokemonMansionOffice_SetBlockStatue

PokemonMansionOffice_MrBacklotUnusedCopy:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x2526, PokemonMansionOffice_BacklotDailyDialogue
    Message PokemonMansionOffice_Text_Imported_028
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansionOffice_MrBacklot:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x2526, PokemonMansionOffice_BacklotDailyDialogue
    Message PokemonMansionOffice_Text_Imported_028
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansionOffice_OldMan:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonMansionOffice_Text_MasterIsWonderful
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansionOffice_Policeman:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonMansionOffice_Text_LookDontTouchStatue
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_MAID, PokemonMansionOffice_Movement_PolicemanFaceSouth
    WaitMovement
    ReleaseAll
    End

PokemonMansionOffice_CoordEvent_BlockStatue:
    LockAll
    ApplyMovement LOCALID_MAID, PokemonMansionOffice_Movement_PolicemanFaceWest
    WaitMovement
    Message PokemonMansionOffice_Text_SorryDontTouchStatue
    CloseMessage
    ApplyMovement LOCALID_PLAYER, PokemonMansionOffice_Movement_PlayerWalkBackFromStatue
    ApplyMovement LOCALID_MAID, PokemonMansionOffice_Movement_PolicemanFaceSouth
    WaitMovement
    ReleaseAll
    End

PokemonMansionOffice_Statue:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message PokemonMansionOffice_Text_ExpensivePokemonStatue
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansionOffice_Book:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message PokemonMansionOffice_Text_WouldYouReadBook
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, PokemonMansionOffice_ReadBook
    GoToIfEq VAR_RESULT, MENU_NO, PokemonMansionOffice_PutBookBack
    End

PokemonMansionOffice_Maid:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_UNK_0x09F9, PokemonMansionOffice_MaidThanks
    Message PokemonMansionOffice_Text_Imported_023
    GetPartyCount VAR_RESULT
    GoToIfGe VAR_RESULT, 6, PokemonMansionOffice_MaidPartyFull
    BufferPlayerName 0
    PlayFanfare 0x0486
    Message PokemonMansionOffice_Text_Imported_024
    WaitFanfare
    GiveEgg SPECIES_MANAPHY, 6
    Message PokemonMansionOffice_Text_Imported_025
    CloseMessage
    GetPlayerDir VAR_RESULT
    CallIfEq VAR_RESULT, 0, PokemonMansionOffice_MaidMovement1
    CallIfEq VAR_RESULT, 1, PokemonMansionOffice_MaidMovement2
    CallIfEq VAR_RESULT, 2, PokemonMansionOffice_MaidMovement2
    CallIfEq VAR_RESULT, 3, PokemonMansionOffice_MaidMovement2
    SetFlag FLAG_UNK_0x0A06
    PlaySE 0x0603
    RemoveObject LOCALID_MAID
    WaitSE 0x0603
    ReleaseAll
    End

PokemonMansionOffice_SetBlockStatue:
    ClearFlag FLAG_HIDE_POKEMON_MANSION_OFFICE_POLICEMAN
    SetVar VAR_POKEMON_MANSION_OFFICE_BLOCK_STATUE_STATE, 0
    End

PokemonMansionOffice_SetDontBlockStatue:
    SetFlag FLAG_HIDE_POKEMON_MANSION_OFFICE_POLICEMAN
    SetVar VAR_POKEMON_MANSION_OFFICE_BLOCK_STATUE_STATE, 1
    End

PokemonMansionOffice_BacklotDailyDialogue:
    Message PokemonMansionOffice_Text_Imported_029
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansionOffice_ReadBook:
    Message PokemonMansionOffice_Text_ManaphyInfo
    GoToIfSet FLAG_SKIP_POKEMON_MANSION_OFFICE_BOOK_SEEN_MANAPHY_CHECK, PokemonMansionOffice_PutBookBack
    CheckHasSeenSpecies SPECIES_MANAPHY, VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, PokemonMansionOffice_AlreadySawManaphy
    DrawPokemonPreview SPECIES_MANAPHY, GENDER_MALE
    WaitABPress
    RemovePokemonPreview
    SetFlag FLAG_SKIP_POKEMON_MANSION_OFFICE_BOOK_SEEN_MANAPHY_CHECK
    Message PokemonMansionOffice_Text_ManaphyAddedToPokedex
    GoTo PokemonMansionOffice_BookEnd

PokemonMansionOffice_PutBookBack:
    BufferPlayerName 0
    Message PokemonMansionOffice_Text_PlayerPutBookBack
    GoTo PokemonMansionOffice_BookEnd

PokemonMansionOffice_MaidThanks:
    Message PokemonMansionOffice_Text_Imported_027
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansionOffice_MaidPartyFull:
    Message PokemonMansionOffice_Text_Imported_026
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansionOffice_MaidMovement1:
    ApplyMovement LOCALID_MAID, PokemonMansionOffice_Movement_MaidEggGift1
    WaitMovement
    Return

PokemonMansionOffice_MaidMovement2:
    ApplyMovement LOCALID_MAID, PokemonMansionOffice_Movement_MaidEggGift2
    WaitMovement
    Return

PokemonMansionOffice_AlreadySawManaphy:
    SetFlag FLAG_SKIP_POKEMON_MANSION_OFFICE_BOOK_SEEN_MANAPHY_CHECK
    GoTo PokemonMansionOffice_PutBookBack

PokemonMansionOffice_BookEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
PokemonMansionOffice_Movement_PolicemanFaceSouth:
    FaceSouth
    EndMovement

    .balign 4, 0
PokemonMansionOffice_Movement_PolicemanFaceWest:
    FaceWest
    EndMovement

    .balign 4, 0
PokemonMansionOffice_Movement_PlayerWalkBackFromStatue:
    WalkNormalSouth
    FaceNorth
    EndMovement

    .balign 4, 0
PokemonMansionOffice_Movement_MaidEggGift1:
    WalkNormalEast
    WalkNormalSouth 2
    WalkNormalWest 2
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
PokemonMansionOffice_Movement_MaidEggGift2:
    WalkNormalSouth
    WalkNormalWest
    WalkNormalSouth
    EndMovement
