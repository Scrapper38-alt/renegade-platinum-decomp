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
    CallIfSet FLAG_STORED_POKEMON_AT_DAY_CARE, PokemonDayCare_Script_00FD
    End

PokemonDayCare_GymGuide:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckPoketchAppRegistered 8, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PokemonDayCare_Script_0103
    Message PokemonDayCare_Text_SharePoketchApp
    SetVarFromValue VAR_0x8004, 8
    CallCommonScript CommonScript_ObtainPoketchApp
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonDayCare_BgSign:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message PokemonDayCare_Text_PokemonGrowsWithYou
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonDayCare_Cowgirl:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    GoToIfSet FLAG_DEFEATED_TRAINER_INTERVIEWERS_ROXY_AND_OLI, PokemonDayCare_Script_010E
    Message PokemonDayCare_Text_TrainingIntro
    SetVarFromValue VAR_0x8005, 1
    SetVarFromValue VAR_0x8004, 0x0121
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 0x0122
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 0x0123
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 0x0124
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 0x0125
    CallCommonScript CommonScript_AddItemQuantity
    SetVarFromValue VAR_0x8004, 0x0126
    CallCommonScript CommonScript_AddItemQuantity
    Message PokemonDayCare_Text_TrainingItemsGiven
    WaitButton
    CloseMessage
    SetFlag FLAG_DEFEATED_TRAINER_INTERVIEWERS_ROXY_AND_OLI
    ReleaseAll
    End

PokemonDayCare_Farmer:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonDayCare_Text_BerryFarmerIntro
    ShowMoney 20, 2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PokemonDayCare_Script_01AA
    HideMoney
    Message PokemonDayCare_Text_BerryPurchaseDeclined
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonDayCare_Script_00FD:
    ClearFlag FLAG_HIDE_DAY_CARE_GYM_GUIDE
    Return

PokemonDayCare_Script_0103:
    Message PokemonDayCare_Text_CheckOnDayCarePokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonDayCare_Script_010E:
    Message PokemonDayCare_Text_ChooseTraining
    InitLocalTextMenu 31, 1, 0, VAR_RESULT, 1
    SetMenuXOriginSide 1
    AddMenuEntryImm 6, 0
    AddMenuEntryImm 7, 1
    AddMenuEntryImm 8, 2
    AddMenuEntryImm 9, 3
    AddMenuEntryImm 10, 4
    AddMenuEntryImm 11, 5
    AddMenuEntryImm 12, 6
    AddMenuEntryImm 13, 7
    ShowMenu
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, PokemonDayCare_Script_01D1
    GoToIfEq VAR_0x8008, 1, PokemonDayCare_Script_026D
    GoToIfEq VAR_0x8008, 2, PokemonDayCare_Script_026D
    GoToIfEq VAR_0x8008, 3, PokemonDayCare_Script_026D
    GoToIfEq VAR_0x8008, 4, PokemonDayCare_Script_026D
    GoToIfEq VAR_0x8008, 5, PokemonDayCare_Script_026D
    GoToIfEq VAR_0x8008, 6, PokemonDayCare_Script_026D
    Message PokemonDayCare_Text_TrainingDeclined
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonDayCare_Script_01AA:
    CheckMoney VAR_RESULT, 0x1388
    GoToIfEq VAR_RESULT, 0, PokemonDayCare_Script_02CB
    SetVarFromValue VAR_0x8006, 0x1388
    SetVarFromValue VAR_0x8005, 15
    GoTo PokemonDayCare_Script_02D8

PokemonDayCare_Script_01D1:
    Message PokemonDayCare_Text_ChooseTrainingLevel
    InitLocalTextMenu 31, 1, 0, VAR_RESULT, 1
    SetMenuXOriginSide 1
    AddMenuEntryImm 23, 0
    AddMenuEntryImm 24, 1
    AddMenuEntryImm 25, 2
    AddMenuEntryImm 26, 3
    AddMenuEntryImm 27, 4
    AddMenuEntryImm 28, 5
    AddMenuEntryImm 29, 6
    AddMenuEntryImm 13, 7
    ShowMenu
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, PokemonDayCare_Script_0339
    GoToIfEq VAR_0x8008, 1, PokemonDayCare_Script_0339
    GoToIfEq VAR_0x8008, 2, PokemonDayCare_Script_0339
    GoToIfEq VAR_0x8008, 3, PokemonDayCare_Script_0339
    GoToIfEq VAR_0x8008, 4, PokemonDayCare_Script_0339
    GoToIfEq VAR_0x8008, 5, PokemonDayCare_Script_0339
    GoToIfEq VAR_0x8008, 6, PokemonDayCare_Script_0339
    Message PokemonDayCare_Text_TrainingDeclined
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonDayCare_Script_026D:
    SetVarFromVar VAR_0x8001, 0x8008
    Message PokemonDayCare_Text_ChooseEffort
    InitLocalTextMenu 31, 9, 0, VAR_RESULT, 1
    SetMenuXOriginSide 1
    AddMenuEntryImm 18, 2
    AddMenuEntryImm 17, 1
    AddMenuEntryImm 16, 0
    AddMenuEntryImm 13, 7
    ShowMenu
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0, PokemonDayCare_Script_036E
    GoToIfEq VAR_0x8008, 1, PokemonDayCare_Script_036E
    GoToIfEq VAR_0x8008, 2, PokemonDayCare_Script_036E
    Message PokemonDayCare_Text_TrainingDeclined
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonDayCare_Script_02CB:
    Message PokemonDayCare_Text_BerriesCannotAfford
    WaitButton
    CloseMessage
    HideMoney
    ReleaseAll
    End

PokemonDayCare_Script_02D8:
    SetVarFromValue VAR_0x8004, 169
    AddToGameRecord 35, 0x8006
    RemoveMoney2 VAR_0x8006
    UpdateMoneyDisplay
    PlaySE SEQ_SE_DP_REGI_sseq
    WaitSE SEQ_SE_DP_REGI_sseq
    Message PokemonDayCare_Text_BerriesGiven
    SetVarFromValue VAR_0x8004, 169
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    SetVarFromValue VAR_0x8004, 170
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    SetVarFromValue VAR_0x8004, 171
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    SetVarFromValue VAR_0x8004, 172
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    SetVarFromValue VAR_0x8004, 173
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    SetVarFromValue VAR_0x8004, 174
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    HideMoney
    ReleaseAll
    End

PokemonDayCare_Script_0339:
    SetVarFromVar VAR_0x8002, 0x8008
    Call PokemonDayCare_Script_038C
    Message PokemonDayCare_Text_TrainingStarted
    CloseMessage
    StartTrainerBattle 0x8004, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PokemonDayCare_Script_0413
    Message PokemonDayCare_Text_TrainingWon
    WaitButton
    CloseMessage
    HealParty
    ReleaseAll
    End

PokemonDayCare_Script_036E:
    SetVarFromVar VAR_0x8002, 0x8008
    Message PokemonDayCare_Text_TrainingStarted
    CloseMessage
    Call PokemonDayCare_Script_0430
    Message PokemonDayCare_Text_TrainingWon
    WaitButton
    CloseMessage
    HealParty
    ReleaseAll
    End

PokemonDayCare_Script_038C:
    SetVarFromValue VAR_0x8004, 0x03F6
    GoToIfEq VAR_0x8002, 0, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03F7
    GoToIfEq VAR_0x8002, 1, PokemonDayCare_Script_0451
    SetVarFromValue VAR_0x8004, 0x03F8
    GoToIfEq VAR_0x8002, 2, PokemonDayCare_Script_046A
    SetVarFromValue VAR_0x8004, 0x03F9
    GoToIfEq VAR_0x8002, 3, PokemonDayCare_Script_047D
    SetVarFromValue VAR_0x8004, 0x03FA
    GoToIfEq VAR_0x8002, 4, PokemonDayCare_Script_0496
    SetVarFromValue VAR_0x8004, 0x03FB
    GoToIfEq VAR_0x8002, 5, PokemonDayCare_Script_04A7
    SetVarFromValue VAR_0x8004, 0x03FC
    GoToIfEq VAR_0x8002, 6, PokemonDayCare_Script_04B8
    Return

PokemonDayCare_Script_0413:
    ReturnToField
    LockAll
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message PokemonDayCare_Text_TrainingLost
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonDayCare_Script_0430:
    Call PokemonDayCare_Script_04C9
    StartTrainerBattle 0x8004, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PokemonDayCare_Script_0413
    Return

PokemonDayCare_Script_044F:
    Return

PokemonDayCare_Script_0451:
    CheckBadgeAcquired BADGE_ID_COBBLE, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PokemonDayCare_Script_0519
    GoTo PokemonDayCare_Script_044F

PokemonDayCare_Script_046A:
    GoToIfEq VAR_UNUSED_0x406D, 0, PokemonDayCare_Script_0519
    GoTo PokemonDayCare_Script_044F

PokemonDayCare_Script_047D:
    CheckBadgeAcquired BADGE_ID_ICICLE, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PokemonDayCare_Script_0519
    GoTo PokemonDayCare_Script_044F

PokemonDayCare_Script_0496:
    GoToIfUnset FLAG_UNK_0x0A12, PokemonDayCare_Script_0519
    GoTo PokemonDayCare_Script_044F

PokemonDayCare_Script_04A7:
    GoToIfUnset FLAG_GAME_COMPLETED, PokemonDayCare_Script_0519
    GoTo PokemonDayCare_Script_044F

PokemonDayCare_Script_04B8:
    GoToIfUnset FLAG_ARRESTED_CHARON_STARK_MOUNTAIN, PokemonDayCare_Script_0519
    GoTo PokemonDayCare_Script_044F

PokemonDayCare_Script_04C9:
    GoToIfEq VAR_0x8001, 1, PokemonDayCare_Script_0524
    GoToIfEq VAR_0x8001, 2, PokemonDayCare_Script_0552
    GoToIfEq VAR_0x8001, 3, PokemonDayCare_Script_0580
    GoToIfEq VAR_0x8001, 4, PokemonDayCare_Script_05AE
    GoToIfEq VAR_0x8001, 5, PokemonDayCare_Script_05DC
    GoToIfEq VAR_0x8001, 6, PokemonDayCare_Script_060A
    Return

PokemonDayCare_Script_0519:
    Message PokemonDayCare_Text_TrainingLocked
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonDayCare_Script_0524:
    SetVarFromValue VAR_0x8004, 0x03E4
    GoToIfEq VAR_0x8002, 0, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03E5
    GoToIfEq VAR_0x8002, 1, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03E6
    Return

PokemonDayCare_Script_0552:
    SetVarFromValue VAR_0x8004, 0x03E7
    GoToIfEq VAR_0x8002, 0, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03E8
    GoToIfEq VAR_0x8002, 1, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03E9
    Return

PokemonDayCare_Script_0580:
    SetVarFromValue VAR_0x8004, 0x03EA
    GoToIfEq VAR_0x8002, 0, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03EB
    GoToIfEq VAR_0x8002, 1, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03EC
    Return

PokemonDayCare_Script_05AE:
    SetVarFromValue VAR_0x8004, 0x03ED
    GoToIfEq VAR_0x8002, 0, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03EE
    GoToIfEq VAR_0x8002, 1, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03EF
    Return

PokemonDayCare_Script_05DC:
    SetVarFromValue VAR_0x8004, 0x03F0
    GoToIfEq VAR_0x8002, 0, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03F1
    GoToIfEq VAR_0x8002, 1, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03F2
    Return

PokemonDayCare_Script_060A:
    SetVarFromValue VAR_0x8004, 0x03F3
    GoToIfEq VAR_0x8002, 0, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03F4
    GoToIfEq VAR_0x8002, 1, PokemonDayCare_Script_044F
    SetVarFromValue VAR_0x8004, 0x03F5
    Return
