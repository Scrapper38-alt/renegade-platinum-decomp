#include "macros/scrcmd.inc"
#include "res/text/bank/oreburgh_mine_b2f.h"
#include "res/field/maps/locals/oreburgh_mine_b2f.h"


    ScriptEntry OreburghMineB2F_Roark
    ScriptEntry OreburghMineB2F_Machop1
    ScriptEntry OreburghMineB2F_Machop3
    ScriptEntry OreburghMineB2F_Machop2
    ScriptEntry OreburghMineB2F_Worker
    ScriptEntryEnd

OreburghMineB2F_Roark:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoTo OreburghMineB2F_RoarkTurnBackEast

OreburghMineB2F_UnusedMachop:
    PokemonCryAndMessage SPECIES_MACHOP, OreburghMineB2F_Text_MachopCryMaaacho
    End

OreburghMineB2F_Machop1:
    PokemonCryAndMessage SPECIES_MACHOP, OreburghMineB2F_Text_MachopCryMaaacho
    End

OreburghMineB2F_Machop3:
    PokemonCryAndMessage SPECIES_MACHOP, OreburghMineB2F_Text_MachopCryChopChop
    End

OreburghMineB2F_Machop2:
    PokemonCryAndMessage SPECIES_MACHOP, OreburghMineB2F_Text_MachopCryChopmacho
    End

OreburghMineB2F_Worker:
    NPCMessage OreburghMineB2F_Text_IMetMachopOnRoute207
    End

OreburghMineB2F_RoarkTurnBackEast:
    ApplyMovement LOCALID_ROARK, OreburghMineB2F_Movement_RoarkTurnBackEast
    WaitMovement
    GoTo OreburghMineB2F_RoarkUseRockSmash

OreburghMineB2F_RoarkUseRockSmash:
    Message OreburghMineB2F_Text_StandBackAndWatch
    CloseMessage
    StartDestroyObstacleAnimation 2, VAR_0x8005
    WaitTime 10, VAR_RESULT
    RemoveObject LOCALID_ROCK_SMASH_1
OreburghMineB2F_WaitRockSmash:
    WaitTime 1, VAR_RESULT
    ApplyMovement LOCALID_ROARK, OreburghMineB2F_Movement_RoarkReactToStone
    WaitMovement
    GoToIfEq VAR_0x8005, 0, OreburghMineB2F_WaitForRockSmash
    FacePlayer
    Message OreburghMineB2F_Text_Imported_014
    GoTo OreburghMineB2F_EvolutionStoneQuiz

OreburghMineB2F_WaitForRockSmash:
    WaitTime 1, VAR_RESULT
    GoToIfEq VAR_0x8005, 0, OreburghMineB2F_WaitForRockSmash
    FacePlayer
    Message OreburghMineB2F_Text_Imported_014
    GoTo OreburghMineB2F_EvolutionStoneQuiz

OreburghMineB2F_EvolutionStoneQuiz:
    Message OreburghMineB2F_Text_Imported_020
    InitLocalTextMenu 31, 1, 0, VAR_RESULT
    SetMenuXOriginSide 1
    AddMenuEntryImm OreburghMineB2F_Text_Imported_006, 0
    AddMenuEntryImm OreburghMineB2F_Text_Imported_007, 1
    AddMenuEntryImm OreburghMineB2F_Text_Imported_008, 2
    AddMenuEntryImm OreburghMineB2F_Text_Imported_009, 3
    AddMenuEntryImm OreburghMineB2F_Text_Imported_010, 4
    AddMenuEntryImm OreburghMineB2F_Text_Imported_011, 5
    AddMenuEntryImm OreburghMineB2F_Text_Imported_012, 6
    AddMenuEntryImm OreburghMineB2F_Text_Imported_013, 7
    ShowMenu
    SetVarFromVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 0, OreburghMineB2F_GuessWaterStone
    GoToIfEq VAR_0x8008, 1, OreburghMineB2F_GuessThunderStone
    GoToIfEq VAR_0x8008, 2, OreburghMineB2F_GuessFireStone
    GoToIfEq VAR_0x8008, 3, OreburghMineB2F_GuessSunStone
    GoToIfEq VAR_0x8008, 4, OreburghMineB2F_GuessMoonStone
    GoToIfEq VAR_0x8008, 5, OreburghMineB2F_GuessLeafStone
    GoToIfEq VAR_0x8008, 6, OreburghMineB2F_GuessIceStone
    GoToIfEq VAR_0x8008, 7, OreburghMineB2F_DontKnowStone
    Message OreburghMineB2F_Text_Imported_019
    GoTo OreburghMineB2F_EvolutionStoneQuiz

OreburghMineB2F_GuessWaterStone:
    SetVar VAR_0x8004, ITEM_WATER_STONE
    GoTo OreburghMineB2F_ConfirmStoneGuess

OreburghMineB2F_GuessThunderStone:
    SetVar VAR_0x8004, ITEM_THUNDERSTONE
    GoTo OreburghMineB2F_ConfirmStoneGuess

OreburghMineB2F_GuessFireStone:
    SetVar VAR_0x8004, ITEM_FIRE_STONE
    GoTo OreburghMineB2F_ConfirmStoneGuess

OreburghMineB2F_GuessSunStone:
    SetVar VAR_0x8004, ITEM_SUN_STONE
    GoTo OreburghMineB2F_ConfirmStoneGuess

OreburghMineB2F_GuessMoonStone:
    SetVar VAR_0x8004, ITEM_MOON_STONE
    GoTo OreburghMineB2F_ConfirmStoneGuess

OreburghMineB2F_GuessLeafStone:
    SetVar VAR_0x8004, ITEM_LEAF_STONE
    GoTo OreburghMineB2F_ConfirmStoneGuess

OreburghMineB2F_GuessIceStone:
    SetVar VAR_0x8004, ITEM_ICE_STONE
    GoTo OreburghMineB2F_ConfirmStoneGuess

OreburghMineB2F_DontKnowStone:
    GetRandom VAR_RESULT, 7
    CallIfEq VAR_RESULT, 0, OreburghMineB2F_SetRandomSunStone
    CallIfEq VAR_RESULT, 1, OreburghMineB2F_SetRandomMoonStone
    CallIfEq VAR_RESULT, 2, OreburghMineB2F_SetRandomFireStone
    CallIfEq VAR_RESULT, 3, OreburghMineB2F_SetRandomThunderStone
    CallIfEq VAR_RESULT, 4, OreburghMineB2F_SetRandomWaterStone
    CallIfEq VAR_RESULT, 5, OreburghMineB2F_SetRandomLeafStone
    CallIfEq VAR_RESULT, 6, OreburghMineB2F_SetRandomIceStone
    BufferItemName 0, VAR_0x8004
    Message OreburghMineB2F_Text_Imported_017
    GoTo OreburghMineB2F_GiveEvolutionStone

OreburghMineB2F_GiveEvolutionStone:
    Message OreburghMineB2F_Text_Imported_018
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message OreburghMineB2F_Text_Imported_016
    CloseMessage
    ApplyMovement LOCALID_ROARK, OreburghMineB2F_Movement_RoarkLeave
    WaitMovement
    GoTo OreburghMineB2F_RemoveRoark

OreburghMineB2F_RemoveRoark:
    RemoveObject LOCALID_ROARK
    SetFlag FLAG_ROARK_RETURNED_TO_OREBURGH_GYM
    SetFlag FLAG_HIDE_OREBURGH_CITY_RIVAL
    ReleaseAll
    End

OreburghMineB2F_ConfirmStoneGuess:
    BufferItemName 0, VAR_0x8004
    Message OreburghMineB2F_Text_Imported_015
    GoTo OreburghMineB2F_GiveEvolutionStone

OreburghMineB2F_SetRandomSunStone:
    SetVar VAR_0x8004, ITEM_SUN_STONE
    Return

OreburghMineB2F_SetRandomMoonStone:
    SetVar VAR_0x8004, ITEM_MOON_STONE
    Return

OreburghMineB2F_SetRandomFireStone:
    SetVar VAR_0x8004, ITEM_FIRE_STONE
    Return

OreburghMineB2F_SetRandomThunderStone:
    SetVar VAR_0x8004, ITEM_THUNDERSTONE
    Return

OreburghMineB2F_SetRandomWaterStone:
    SetVar VAR_0x8004, ITEM_WATER_STONE
    Return

OreburghMineB2F_SetRandomLeafStone:
    SetVar VAR_0x8004, ITEM_LEAF_STONE
    Return

OreburghMineB2F_SetRandomIceStone:
    SetVar VAR_0x8004, ITEM_ICE_STONE
    Return

    .balign 4, 0
OreburghMineB2F_Movement_RoarkTurnBackEast:
    Delay8 2
    WalkOnSpotNormalEast
    Delay8 4
    EndMovement

    .balign 4, 0
OreburghMineB2F_Movement_RoarkReactToStone:
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
OreburghMineB2F_Movement_RoarkLeave:
    WalkNormalEast 10
    EndMovement
