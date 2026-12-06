#include "macros/scrcmd.inc"
#include "constants/items.h"
#include "res/text/bank/pokemon_day_care.h"


    ScriptEntry PokemonDayCare_OnTransition
    ScriptEntry PokemonDayCare_GymGuide
    ScriptEntry PokemonDayCare_BgSign
    ScriptEntry PokemonDayCare_Cowgirl
    ScriptEntry PokemonDayCare_Farmer
    ScriptEntryEnd

PokemonDayCare_OnTransition:
    End

PokemonDayCare_GymGuide:
    End

PokemonDayCare_Farmer:
PokemonDayCare_BerryFarmer:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    ShowMoney 20, 2
    Message PokemonDayCare_Text_BerryFarmerIntro
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PokemonDayCare_BerryPurchaseDeclined
    GoToIfNotEnoughMoney 5000, PokemonDayCare_BerriesCannotAfford
    GoToIfCannotFitItem ITEM_POMEG_BERRY, 15, VAR_RESULT, PokemonDayCare_BagFull
    GoToIfCannotFitItem ITEM_KELPSY_BERRY, 15, VAR_RESULT, PokemonDayCare_BagFull
    GoToIfCannotFitItem ITEM_QUALOT_BERRY, 15, VAR_RESULT, PokemonDayCare_BagFull
    GoToIfCannotFitItem ITEM_HONDEW_BERRY, 15, VAR_RESULT, PokemonDayCare_BagFull
    GoToIfCannotFitItem ITEM_GREPA_BERRY, 15, VAR_RESULT, PokemonDayCare_BagFull
    GoToIfCannotFitItem ITEM_TAMATO_BERRY, 15, VAR_RESULT, PokemonDayCare_BagFull
    RemoveMoney 5000
    AddToGameRecord RECORD_MONEY_SPENT, 5000
    AddItem ITEM_POMEG_BERRY, 15, VAR_RESULT
    AddItem ITEM_KELPSY_BERRY, 15, VAR_RESULT
    AddItem ITEM_QUALOT_BERRY, 15, VAR_RESULT
    AddItem ITEM_HONDEW_BERRY, 15, VAR_RESULT
    AddItem ITEM_GREPA_BERRY, 15, VAR_RESULT
    AddItem ITEM_TAMATO_BERRY, 15, VAR_RESULT
    PlaySE SEQ_SE_DP_REGI_sseq
    UpdateMoneyDisplay
    Message PokemonDayCare_Text_BerriesGiven
    GoTo PokemonDayCare_Close

PokemonDayCare_BerriesCannotAfford:
    Message PokemonDayCare_Text_BerriesCannotAfford
    GoTo PokemonDayCare_Close

PokemonDayCare_BagFull:
    CallCommonScript CommonScript_BagIsFull
    GoTo PokemonDayCare_Close

PokemonDayCare_BerryPurchaseDeclined:
    Message PokemonDayCare_Text_BerryPurchaseDeclined
    GoTo PokemonDayCare_Close

PokemonDayCare_Cowgirl:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_UNK_0x0A12, PokemonDayCare_TrainingMenu
    Message PokemonDayCare_Text_TrainingIntro
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PokemonDayCare_TrainingDeclined
    GoToIfCannotFitItem ITEM_POWER_WEIGHT, 1, VAR_RESULT, PokemonDayCare_BagFull
    GoToIfCannotFitItem ITEM_POWER_BRACER, 1, VAR_RESULT, PokemonDayCare_BagFull
    GoToIfCannotFitItem ITEM_POWER_BELT, 1, VAR_RESULT, PokemonDayCare_BagFull
    GoToIfCannotFitItem ITEM_POWER_LENS, 1, VAR_RESULT, PokemonDayCare_BagFull
    GoToIfCannotFitItem ITEM_POWER_BAND, 1, VAR_RESULT, PokemonDayCare_BagFull
    GoToIfCannotFitItem ITEM_POWER_ANKLET, 1, VAR_RESULT, PokemonDayCare_BagFull
    SetFlag FLAG_UNK_0x0A12
    AddItem ITEM_POWER_WEIGHT, 1, VAR_RESULT
    AddItem ITEM_POWER_BRACER, 1, VAR_RESULT
    AddItem ITEM_POWER_BELT, 1, VAR_RESULT
    AddItem ITEM_POWER_LENS, 1, VAR_RESULT
    AddItem ITEM_POWER_BAND, 1, VAR_RESULT
    AddItem ITEM_POWER_ANKLET, 1, VAR_RESULT
    Message PokemonDayCare_Text_TrainingItemsGiven

PokemonDayCare_TrainingMenu:
    Message PokemonDayCare_Text_ChooseTraining
    InitLocalTextMenu 1, 1, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm PokemonDayCare_Text_ExperienceTraining, 0
    AddMenuEntryImm PokemonDayCare_Text_HPTraining, 1
    AddMenuEntryImm PokemonDayCare_Text_AttackTraining, 2
    AddMenuEntryImm PokemonDayCare_Text_DefenseTraining, 3
    AddMenuEntryImm PokemonDayCare_Text_SpAtkTraining, 4
    AddMenuEntryImm PokemonDayCare_Text_SpDefTraining, 5
    AddMenuEntryImm PokemonDayCare_Text_SpeedTraining, 6
    AddMenuEntryImm PokemonDayCare_Text_CancelTraining, 7
    ShowMenu
    SetVar VAR_0x8005, VAR_RESULT
    GoToIfEq VAR_0x8005, 0, PokemonDayCare_ExperienceMenu
    GoToIfEq VAR_0x8005, 7, PokemonDayCare_TrainingDeclined
    SetVar VAR_0x8004, TRAINER_RENEGADE_0996_TRAYNEE
    GoToIfEq VAR_0x8005, 1, PokemonDayCare_ChooseStatEffort
    GoToIfEq VAR_0x8005, 2, PokemonDayCare_SetAttackTrainer
    GoToIfEq VAR_0x8005, 3, PokemonDayCare_SetDefenseTrainer
    GoToIfEq VAR_0x8005, 4, PokemonDayCare_SetSpAtkTrainer
    GoToIfEq VAR_0x8005, 5, PokemonDayCare_SetSpDefTrainer
    GoToIfEq VAR_0x8005, 6, PokemonDayCare_SetSpeedTrainer
    End

PokemonDayCare_SetAttackTrainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_0999_TRAYNEE
    GoTo PokemonDayCare_ChooseStatEffort
PokemonDayCare_SetDefenseTrainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_1002_TRAYNEE
    GoTo PokemonDayCare_ChooseStatEffort
PokemonDayCare_SetSpAtkTrainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_1005_TRAYNEE
    GoTo PokemonDayCare_ChooseStatEffort
PokemonDayCare_SetSpDefTrainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_1008_TRAYNEE
    GoTo PokemonDayCare_ChooseStatEffort
PokemonDayCare_SetSpeedTrainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_1011_TRAYNEE

PokemonDayCare_ChooseStatEffort:
    Message PokemonDayCare_Text_ChooseEffort
    InitLocalTextMenu 1, 1, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm PokemonDayCare_Text_LowEffort, 0
    AddMenuEntryImm PokemonDayCare_Text_MediumEffort, 1
    AddMenuEntryImm PokemonDayCare_Text_HighEffort, 2
    ShowMenu
    AddVar VAR_0x8004, VAR_RESULT
    GoTo PokemonDayCare_StartTraining

PokemonDayCare_ExperienceMenu:
    Message PokemonDayCare_Text_ChooseTrainingLevel
    InitLocalTextMenu 1, 1, 0, VAR_RESULT
    SetMenuXOriginToRight
    AddMenuEntryImm PokemonDayCare_Text_Level25Training, 0
    AddMenuEntryImm PokemonDayCare_Text_Level35Training, 1
    AddMenuEntryImm PokemonDayCare_Text_Level45Training, 2
    AddMenuEntryImm PokemonDayCare_Text_Level55Training, 3
    AddMenuEntryImm PokemonDayCare_Text_Level65Training, 4
    AddMenuEntryImm PokemonDayCare_Text_Level75Training, 5
    AddMenuEntryImm PokemonDayCare_Text_Level85Training, 6
    ShowMenu
    SetVar VAR_0x8005, VAR_RESULT
    SetVar VAR_0x8004, TRAINER_RENEGADE_1014_TRAYNEE
    GoToIfEq VAR_0x8005, 0, PokemonDayCare_StartTraining
    GoToIfUnset FLAG_DEFEATED_TRAINER_LEADER_MAYLENE, PokemonDayCare_TrainingLocked
    GoToIfEq VAR_0x8005, 1, PokemonDayCare_SetLevel35Trainer
    GoToIfUnset FLAG_FIRST_ARRIVAL_CELESTIC_TOWN, PokemonDayCare_TrainingLocked
    GoToIfEq VAR_0x8005, 2, PokemonDayCare_SetLevel45Trainer
    GoToIfUnset FLAG_DEFEATED_TRAINER_LEADER_CANDICE, PokemonDayCare_TrainingLocked
    GoToIfEq VAR_0x8005, 3, PokemonDayCare_SetLevel55Trainer
    GoToIfUnset FLAG_DEFEATED_TRAINER_MARLEY_VICTORY_ROAD, PokemonDayCare_TrainingLocked
    GoToIfEq VAR_0x8005, 4, PokemonDayCare_SetLevel65Trainer
    GoToIfUnset FLAG_GAME_COMPLETED, PokemonDayCare_TrainingLocked
    GoToIfEq VAR_0x8005, 5, PokemonDayCare_SetLevel75Trainer
    GoToIfUnset FLAG_ARRESTED_CHARON_STARK_MOUNTAIN, PokemonDayCare_TrainingLocked
    GoToIfEq VAR_0x8005, 6, PokemonDayCare_SetLevel85Trainer
    GoTo PokemonDayCare_TrainingLocked

PokemonDayCare_SetLevel35Trainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_1015_TRAYNEE
    GoTo PokemonDayCare_StartTraining
PokemonDayCare_SetLevel45Trainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_1016_TRAYNEE
    GoTo PokemonDayCare_StartTraining
PokemonDayCare_SetLevel55Trainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_1017_TRAYNEE
    GoTo PokemonDayCare_StartTraining
PokemonDayCare_SetLevel65Trainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_1018_TRAYNEE
    GoTo PokemonDayCare_StartTraining
PokemonDayCare_SetLevel75Trainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_1019_TRAYNEE
    GoTo PokemonDayCare_StartTraining
PokemonDayCare_SetLevel85Trainer:
    SetVar VAR_0x8004, TRAINER_RENEGADE_1020_TRAYNEE

PokemonDayCare_StartTraining:
    Message PokemonDayCare_Text_TrainingStarted
    CloseMessage
    StartTrainerBattle VAR_0x8004
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonDayCare_TrainingLost
    Message PokemonDayCare_Text_TrainingWon
    GoTo PokemonDayCare_Close
PokemonDayCare_TrainingLost:
    Message PokemonDayCare_Text_TrainingLost
    GoTo PokemonDayCare_Close
PokemonDayCare_TrainingLocked:
    Message PokemonDayCare_Text_TrainingLocked
    GoTo PokemonDayCare_Close
PokemonDayCare_TrainingDeclined:
    Message PokemonDayCare_Text_TrainingDeclined

PokemonDayCare_Close:
    WaitButton
    CloseMessage
    HideMoney
    ReleaseAll
    End

PokemonDayCare_BgSign:
    EventMessage PokemonDayCare_Text_PokemonGrowsWithYou
    End

    .balign 4, 0
