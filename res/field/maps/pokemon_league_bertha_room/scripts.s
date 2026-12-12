#include "macros/scrcmd.inc"
#include "res/text/bank/pokemon_league_bertha_room.h"
#include "res/field/maps/locals/pokemon_league_bertha_room.h"


    ScriptEntry PokemonLeagueBerthaRoom_Bertha
    ScriptEntry PokemonLeagueBerthaRoom_OnFrame_EnterRoom
    ScriptEntryEnd

PokemonLeagueBerthaRoom_Bertha:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_BERTHA, PokemonLeagueBerthaRoom_BerthaPostBattle
    PlayTrainerEncounterBGM TRAINER_ELITE_FOUR_BERTHA
    CallIfUnset FLAG_UNK_0x0A0A, PokemonLeagueBerthaRoom_BerthaIntro
    CallIfSet FLAG_UNK_0x0A0A, PokemonLeagueBerthaRoom_BerthaGameCompletedIntro
    CloseMessage
    CallIfUnset FLAG_ARRESTED_CHARON_STARK_MOUNTAIN, PokemonLeagueBerthaRoom_StartBerthaBattle
    CallIfSet FLAG_ARRESTED_CHARON_STARK_MOUNTAIN, PokemonLeagueBerthaRoom_StartBerthaRematchBattle
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonLeagueBerthaRoom_BlackOut
    SetFlag FLAG_DEFEATED_BERTHA
    PlaySE SEQ_SE_DP_KI_GASYAN_sseq
    RemoveObject LOCALID_EXIT_DOOR
    CallIfUnset FLAG_ARRESTED_CHARON_STARK_MOUNTAIN, PokemonLeagueBerthaRoom_CreateJournalEventDefeatedBertha
    CallIfSet FLAG_ARRESTED_CHARON_STARK_MOUNTAIN, PokemonLeagueBerthaRoom_CreateJournalEventDefeatedRematchBertha
    Message PokemonLeagueBerthaRoom_Text_BerthaDefeat
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeagueBerthaRoom_OnFrame_EnterRoom:
    LockAll
    ApplyMovement LOCALID_PLAYER, PokemonLeagueBerthaRoom_Movement_PlayerEnterRoom
    WaitMovement
    PlaySE SEQ_SE_DP_KI_GASYAN_sseq
    ClearFlag FLAG_HIDE_POKEMON_LEAGUE_BERTHA_ROOM_ENTRANCE_DOOR
    AddObject LOCALID_ENTRANCE_DOOR
    SetVar VAR_MAP_LOCAL_0x01, 1
    ReleaseAll
    End

PokemonLeagueBerthaRoom_BerthaPostBattle:
    Message PokemonLeagueBerthaRoom_Text_BerthaPostBattle
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonLeagueBerthaRoom_BerthaIntro:
    Message PokemonLeagueBerthaRoom_Text_BerthaIntro
    Return

PokemonLeagueBerthaRoom_BerthaGameCompletedIntro:
    Message PokemonLeagueBerthaRoom_Text_Imported_003
    Return

PokemonLeagueBerthaRoom_StartBerthaBattle:
    Call PokemonLeagueBerthaRoom_ChooseBerthaTrainer
    StartTrainerBattle VAR_0x8004
    Return

PokemonLeagueBerthaRoom_StartBerthaRematchBattle:
    StartTrainerBattle TRAINER_ELITE_FOUR_BERTHA_REMATCH
    Return

PokemonLeagueBerthaRoom_BlackOut:
    BlackOutFromBattle
    ReleaseAll
    End

PokemonLeagueBerthaRoom_CreateJournalEventDefeatedBertha:
    CreateJournalEvent LOCATION_EVENT_BEAT_ELITE_FOUR_MEMBER, TRAINER_ELITE_FOUR_BERTHA
    Return

PokemonLeagueBerthaRoom_CreateJournalEventDefeatedRematchBertha:
    CreateJournalEvent LOCATION_EVENT_BEAT_ELITE_FOUR_MEMBER, TRAINER_ELITE_FOUR_BERTHA_REMATCH
    Return

PokemonLeagueBerthaRoom_ChooseBerthaTrainer:
    GetRandom VAR_RESULT, 4
    SetVar VAR_0x8004, TRAINER_ELITE_FOUR_BERTHA
    GoToIfEq VAR_RESULT, 0, PokemonLeagueBerthaRoom_ChooseBerthaTrainerReturn
    SetVar VAR_0x8004, TRAINER_RENEGADE_0984_BERTHA
    GoToIfEq VAR_RESULT, 1, PokemonLeagueBerthaRoom_ChooseBerthaTrainerReturn
    SetVar VAR_0x8004, TRAINER_RENEGADE_0985_BERTHA
    GoToIfEq VAR_RESULT, 2, PokemonLeagueBerthaRoom_ChooseBerthaTrainerReturn
    SetVar VAR_0x8004, TRAINER_RENEGADE_0986_BERTHA
    Return

PokemonLeagueBerthaRoom_ChooseBerthaTrainerReturn:
    Return

    .balign 4, 0
PokemonLeagueBerthaRoom_Movement_PlayerEnterRoom:
    WalkNormalNorth 2
    EndMovement
