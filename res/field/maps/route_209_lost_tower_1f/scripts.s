#include "macros/scrcmd.inc"
#include "res/text/bank/route_209_lost_tower_1f.h"


    ScriptEntry Route209LostTower1F_OnTransition
    ScriptEntry Route209LostTower1F_PokemonBreederF1
    ScriptEntry Route209LostTower1F_PokemonBreederF2
    ScriptEntry Route209LostTower1F_ScientistF
    ScriptEntry Route209LostTower1F_GhostMaster
    ScriptEntryEnd

Route209LostTower1F_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_LOST_TOWER
    End

Route209LostTower1F_PokemonBreederF1:
    NPCMessage Route209LostTower1F_Text_ThisIsWhereSpiritsRest
    End

Route209LostTower1F_PokemonBreederF2:
    NPCMessage Route209LostTower1F_Text_ThisIsTheLostTower
    End

    .balign 4, 0

Route209LostTower1F_ScientistF:
    NPCMessage Route209LostTower1F_Text_Imported_003
    End

Route209LostTower1F_GhostMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfDefeated TRAINER_RENEGADE_1037_ROSS, Route209LostTower1F_GhostMasterRepeat
    Message Route209LostTower1F_Text_Imported_004
    WaitButton
    Message Route209LostTower1F_Text_Imported_005
    CloseMessage
    GetPartyCount VAR_RESULT
    GoToIfNe VAR_RESULT, 1, Route209LostTower1F_GhostMasterInvalidParty
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_GHOST, Route209LostTower1F_GhostMasterReady
    GoToIfEq VAR_0x8005, TYPE_GHOST, Route209LostTower1F_GhostMasterReady

Route209LostTower1F_GhostMasterInvalidParty:
    Message Route209LostTower1F_Text_Imported_011
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route209LostTower1F_GhostMasterReady:
    Message Route209LostTower1F_Text_Imported_006
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route209LostTower1F_GhostMasterDeclined
    CloseMessage
    Message Route209LostTower1F_Text_Imported_007
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1037_ROSS
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route209LostTower1F_GhostMasterLost
    Message Route209LostTower1F_Text_Imported_008
    SetVar VAR_0x8004, ITEM_SPOOKY_PLATE
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route209LostTower1F_GhostMasterBagFull
    CallCommonScript CommonScript_AddItemQuantity
    SetTrainerFlag TRAINER_RENEGADE_1037_ROSS
    WaitButton
    GoTo Route209LostTower1F_GhostMasterEnd

Route209LostTower1F_GhostMasterRepeat:
    Message Route209LostTower1F_Text_Imported_010
    WaitButton
    GoTo Route209LostTower1F_GhostMasterEnd

Route209LostTower1F_GhostMasterDeclined:
    Message Route209LostTower1F_Text_Imported_011
    WaitButton
    GoTo Route209LostTower1F_GhostMasterEnd

Route209LostTower1F_GhostMasterLost:
    Message Route209LostTower1F_Text_Imported_009
    WaitButton
    BlackOutFromBattle
    GoTo Route209LostTower1F_GhostMasterEnd

Route209LostTower1F_GhostMasterBagFull:
    CallCommonScript CommonScript_BagIsFull

Route209LostTower1F_GhostMasterEnd:
    CloseMessage
    ReleaseAll
    End
