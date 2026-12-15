#include "macros/scrcmd.inc"
#include "res/text/bank/pokemon_mansion.h"
#include "res/field/maps/locals/pokemon_mansion.h"

    ScriptEntry PokemonMansion_OnTransition
    ScriptEntry PokemonMansion_MaidOffice
    ScriptEntry PokemonMansion_MaidTrophyGarden
    ScriptEntry PokemonMansion_MaidWest
    ScriptEntry PokemonMansion_MaidFarEast
    ScriptEntry PokemonMansion_MaidEast
    ScriptEntry PokemonMansion_GruntAfterClefairyEscapes
    ScriptEntry PokemonMansion_GruntBlocksTrophyGarden
    ScriptEntry PokemonMansion_Clefairy
    ScriptEntry PokemonMansion_BarryTurnTarget
    ScriptEntry PokemonMansion_GruntBattleOne
    ScriptEntry PokemonMansion_GruntBattleTwo
    ScriptEntry PokemonMansion_GruntBattleThree
    ScriptEntry PokemonMansion_GruntBattleFour
    ScriptEntry PokemonMansion_RivalDoesNotUnderstand
    ScriptEntry PokemonMansion_Happiny
    ScriptEntry PokemonMansion_GalacticInvasion
    ScriptEntryEnd


PokemonMansion_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_POKEMON_MANSION
    SetFlag FLAG_HIDE_POKEMON_MANSION_FIVE_MAID_KNOCKOUT_MAID
    SetFlag FLAG_HIDE_POKEMON_MANSION_FIVE_MAID_KNOCKOUT_BOSS
    GoToIfUnset FLAG_DAILY_SET_FIVE_MAID_KNOCKOUT_TURN_TARGET, PokemonMansion_InitFiveMaidKnockoutChallenge
    End

PokemonMansion_MaidOffice:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonMansion_Text_MrBacklotOffice
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_MAID_OFFICE, PokemonMansion_Movement_0DA4
    WaitMovement
    ReleaseAll
    End

PokemonMansion_MaidTrophyGarden:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonMansion_Text_ThisWayTrophyGarden
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_MAID_TROPHY_GARDEN, PokemonMansion_Movement_0DAC
    WaitMovement
    ReleaseAll
    End

PokemonMansion_MaidWest:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckTrainerFlag 0x037C
    GoToIf 1, PokemonMansion_Script_096F
    CheckTrainerFlag 0x037D
    GoToIf 1, PokemonMansion_Script_096F
    GetPlayerDir VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0978
    GoToIfEq VAR_0x800C, 1, PokemonMansion_Script_0990
    GoTo PokemonMansion_Script_09A8

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonMansion_Text_StrictlyOffLimits
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_MAID_FAR_EAST, PokemonMansion_Movement_MaidFarEastFaceWest
    WaitMovement
    ReleaseAll
    End

PokemonMansion_MaidFarEast:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonMansion_Text_StrictlyOffLimits
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_MAID_FAR_EAST, PokemonMansion_Movement_MaidFarEastFaceWest
    WaitMovement
    ReleaseAll
    End

PokemonMansion_MaidEast:
    NPCMessage PokemonMansion_Text_BookTugsAttention
    End

PokemonMansion_GruntAfterClefairyEscapes:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DEFEATED_TRAINER_LEADER_FANTINA_REMATCH, PokemonMansion_Script_0C3D
    GetPlayerDir VAR_0x800C
    CallIfEq VAR_0x800C, 0, PokemonMansion_Script_0C46
    CallIfEq VAR_0x800C, 1, PokemonMansion_Script_0C5A
    SetVarFromValue VAR_TOTAL_TURNS_LAST_BATTLE, 0
    SetVarFromValue VAR_0x8005, 0
    SetVarFromValue VAR_0x8004, 6
    Message PokemonMansion_Text_Imported_030
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, 1, PokemonMansion_Script_0C6E
    PlayFanfare SEQ_EYE_GINGA_sseq
    Message PokemonMansion_Text_Imported_032
    CloseMessage
    StartTrainerBattle 0x03B8, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0C77
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    ApplyMovement LOCALID_GRUNT_WEST, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    ApplyMovement LOCALID_GRUNT_WEST, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    BufferNumber 1, 0x8005
    Message PokemonMansion_Text_RivalAsksAboutTurnCount
    CloseMessage
    StartTrainerBattle 0x03B9, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0C77
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    ApplyMovement LOCALID_GRUNT_WEST, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    ApplyMovement LOCALID_GRUNT_WEST, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    BufferNumber 1, 0x8005
    Message PokemonMansion_Text_RivalChecksTurnCount
    CloseMessage
    StartTrainerBattle 0x03BA, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0C77
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    BufferNumber 1, 0x8005
    Message PokemonMansion_Text_Imported_033
    CompareVarToVar 0x8005, 0x8004
    GoToIf 5, PokemonMansion_Script_0C7F
    Message PokemonMansion_Text_Imported_035
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_GRUNT_WEST, PokemonMansion_Movement_0DD4
    WaitMovement
    ApplyMovement LOCALID_GRUNT_WEST, PokemonMansion_Movement_0DE0
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_0DE0
    WaitMovement
    RemoveObject LOCALID_CLEFAIRY_HIDDEN
    SetObjectEventPos LOCALID_CLEFAIRY_HIDDEN, 1, 7
    AddObject 19
    LockObject LOCALID_CLEFAIRY_HIDDEN
    PlayCry SPECIES_CLEFAIRY, 0
    Message PokemonMansion_Text_ClefairyCry
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_CLEFAIRY_HIDDEN, PokemonMansion_Movement_0DF0
    WaitMovement
    ApplyMovement LOCALID_GRUNT_WEST, PokemonMansion_Movement_0DFC
    WaitMovement
    Message PokemonMansion_Text_GruntAfterClefairyEscapes
    CloseMessage
    ApplyMovement LOCALID_GRUNT_WEST, PokemonMansion_Movement_0E04
    WaitMovement
    SetFlag FLAG_DEFEATED_TRAINER_LEADER_FANTINA_REMATCH
    ClearFlag FLAG_UNK_0x09FC
    AddObject 14
    RemoveObject LOCALID_CLEFAIRY_HIDDEN
    ReleaseAll
    End

PokemonMansion_GruntBlocksTrophyGarden:
    NPCMessage PokemonMansion_Text_GruntBlocksTrophyGarden
    End

PokemonMansion_Clefairy:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    PlayCry SPECIES_CLEFAIRY, 0
    Message PokemonMansion_Text_ClefairyCryAgain
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansion_BarryTurnTarget:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferRivalName 0
    Message PokemonMansion_Text_RivalBragsAboutTurnTarget
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansion_GruntBattleOne:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayFanfare SEQ_EYE_GINGA_sseq
    Message PokemonMansion_Text_GruntBattleIntro
    CloseMessage
    StartTrainerBattle 0x03BB, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0C77
    Message PokemonMansion_Text_GruntDefeatApology
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_GRUNT_SOUTHWEST
    SetFlag FLAG_UNK_0x0A01
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    RemoveObject LOCALID_CLEFAIRY_HIDDEN_2
    SetObjectEventPos LOCALID_CLEFAIRY_HIDDEN_2, 5, 6
    AddObject 21
    LockObject LOCALID_CLEFAIRY_HIDDEN_2
    PlayCry SPECIES_CLEFAIRY, 0
    Message PokemonMansion_Text_ClefairyCry
    WaitCry
    CloseMessage
    GetPlayerDir VAR_0x800C
    CallIfEq VAR_0x800C, 0, PokemonMansion_Script_0C88
    CallIfEq VAR_0x800C, 1, PokemonMansion_Script_0C88
    CallIfEq VAR_0x800C, 2, PokemonMansion_Script_0C94
    CallIfEq VAR_0x800C, 3, PokemonMansion_Script_0C88
    ClearFlag FLAG_UNK_0x09FD
    AddObject 15
    RemoveObject LOCALID_CLEFAIRY_HIDDEN_2
    ReleaseAll
    End

PokemonMansion_GruntBattleTwo:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayFanfare SEQ_EYE_GINGA_sseq
    Message PokemonMansion_Text_SaturnThreatensPlayer
    CloseMessage
    StartTrainerBattle 0x03BC, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0C77
    Message PokemonMansion_Text_SaturnDefeated
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_GRUNT_SOUTHEAST
    SetFlag FLAG_UNK_0x0A02
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    RemoveObject LOCALID_CLEFAIRY_HIDDEN_2
    SetObjectEventPos LOCALID_CLEFAIRY_HIDDEN_2, 13, 6
    AddObject 21
    LockObject LOCALID_CLEFAIRY_HIDDEN_2
    PlayCry SPECIES_CLEFAIRY, 0
    Message PokemonMansion_Text_ClefairyCry
    WaitCry
    CloseMessage
    GetPlayerDir VAR_0x800C
    CallIfEq VAR_0x800C, 0, PokemonMansion_Script_0C88
    CallIfEq VAR_0x800C, 1, PokemonMansion_Script_0C88
    CallIfEq VAR_0x800C, 2, PokemonMansion_Script_0C94
    CallIfEq VAR_0x800C, 3, PokemonMansion_Script_0C88
    ClearFlag FLAG_UNK_0x09FE
    AddObject 16
    RemoveObject LOCALID_CLEFAIRY_HIDDEN_2
    ReleaseAll
    End

PokemonMansion_GruntBattleThree:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayFanfare SEQ_EYE_GINGA_sseq
    Message PokemonMansion_Text_MaidBlocksOffice
    CloseMessage
    StartTrainerBattle 0x03BD, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0C77
    Message PokemonMansion_Text_MaidLetsPlayerPass
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_GRUNT_CENTER
    SetFlag FLAG_UNK_0x0A03
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    RemoveObject LOCALID_HAPPINY_HIDDEN
    SetObjectEventPos LOCALID_HAPPINY_HIDDEN, 21, 6
    AddObject 22
    LockObject LOCALID_HAPPINY_HIDDEN
    PlayCry SPECIES_HAPPINY, 0
    Message PokemonMansion_Text_HappinyCry
    WaitCry
    CloseMessage
    GetPlayerDir VAR_0x800C
    CallIfEq VAR_0x800C, 0, PokemonMansion_Script_0CA0
    CallIfEq VAR_0x800C, 1, PokemonMansion_Script_0CA0
    CallIfEq VAR_0x800C, 2, PokemonMansion_Script_0CAC
    CallIfEq VAR_0x800C, 3, PokemonMansion_Script_0CA0
    ClearFlag FLAG_UNK_0x09FF
    AddObject 17
    RemoveObject LOCALID_HAPPINY_HIDDEN
    ReleaseAll
    End

PokemonMansion_GruntBattleFour:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayFanfare SEQ_EYE_GINGA_sseq
    Message PokemonMansion_Text_GruntComplainsAboutEgg
    CloseMessage
    StartTrainerBattle 0x03BE, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0C77
    Message PokemonMansion_Text_GruntAfterLosingEgg
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_GRUNT_NORTHEAST
    SetFlag FLAG_UNK_0x0A04
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    RemoveObject LOCALID_CLEFAIRY_HIDDEN_2
    SetObjectEventPos LOCALID_CLEFAIRY_HIDDEN_2, 48, 6
    AddObject 21
    LockObject LOCALID_CLEFAIRY_HIDDEN_2
    PlayCry SPECIES_CLEFAIRY, 0
    Message PokemonMansion_Text_ClefairyCry
    WaitCry
    CloseMessage
    GetPlayerDir VAR_0x800C
    CallIfEq VAR_0x800C, 0, PokemonMansion_Script_0CB8
    CallIfEq VAR_0x800C, 1, PokemonMansion_Script_0CB8
    CallIfEq VAR_0x800C, 2, PokemonMansion_Script_0CB8
    CallIfEq VAR_0x800C, 3, PokemonMansion_Script_0CC4
    ClearFlag FLAG_UNK_0x0A00
    AddObject 18
    RemoveObject LOCALID_CLEFAIRY_HIDDEN_2
    ReleaseAll
    End

PokemonMansion_RivalDoesNotUnderstand:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message PokemonMansion_Text_RivalDoesNotUnderstand
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansion_Happiny:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet FLAG_UNK_0x09FC, PokemonMansion_Script_0CD0
    GoToIfSet FLAG_UNK_0x09FD, PokemonMansion_Script_0CD0
    GoToIfSet FLAG_UNK_0x09FE, PokemonMansion_Script_0CD0
    GoToIfSet FLAG_UNK_0x0A00, PokemonMansion_Script_0CD0
    PlayCry SPECIES_HAPPINY, 0
    Message PokemonMansion_Text_HappinyDirectsClefairy
    WaitCry
    CloseMessage
    PlayCry SPECIES_CLEFAIRY, 0
    Message PokemonMansion_Text_ClefairyCryAtTeleport
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_CLEFAIRY_1, PokemonMansion_Movement_0E10
    ApplyMovement LOCALID_CLEFAIRY_2, PokemonMansion_Movement_0E24
    ApplyMovement LOCALID_CLEFAIRY_3, PokemonMansion_Movement_0E38
    ApplyMovement LOCALID_CLEFAIRY_4, PokemonMansion_Movement_0E38
    WaitMovement
    PlayCry SPECIES_HAPPINY, 0
    Message PokemonMansion_Text_HappinyWagsFinger
    WaitCry
    CloseMessage
    PlayCry SPECIES_CLEFAIRY, 0
    Message PokemonMansion_Text_ClefairyCryAtTeleport
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_CLEFAIRY_1, PokemonMansion_Movement_0E10
    ApplyMovement LOCALID_CLEFAIRY_2, PokemonMansion_Movement_0E24
    ApplyMovement LOCALID_CLEFAIRY_3, PokemonMansion_Movement_0E38
    ApplyMovement LOCALID_CLEFAIRY_4, PokemonMansion_Movement_0E38
    WaitMovement
    Message PokemonMansion_Text_ClefairyMetronomeAndTeleport
    CloseMessage
    ApplyMovement LOCALID_GRUNT_TROPHY_GARDEN, PokemonMansion_Movement_0E4C
    WaitMovement
    PlaySE SEQ_SE_DP_TELE_sseq
    ApplyMovement LOCALID_GRUNT_TROPHY_GARDEN, PokemonMansion_Movement_GruntStepAside
    WaitMovement
    RemoveObject LOCALID_GRUNT_TROPHY_GARDEN
    WaitTime 15, VAR_0x800C
    PlayCry SPECIES_CLEFAIRY, 0
    Message PokemonMansion_Text_ClefairyCryAtTeleport
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_CLEFAIRY_1, PokemonMansion_Movement_0E10
    ApplyMovement LOCALID_CLEFAIRY_2, PokemonMansion_Movement_0E24
    ApplyMovement LOCALID_CLEFAIRY_3, PokemonMansion_Movement_0E38
    ApplyMovement LOCALID_HAPPINY, PokemonMansion_Movement_0E38
    ApplyMovement LOCALID_CLEFAIRY_4, PokemonMansion_Movement_0E38
    ApplyMovement LOCALID_CLEFAIRY_1, PokemonMansion_Movement_Clefairy1Leave
    ApplyMovement LOCALID_CLEFAIRY_3, PokemonMansion_Movement_Clefairy3Leave
    ApplyMovement LOCALID_CLEFAIRY_2, PokemonMansion_Movement_Clefairy2Leave
    ApplyMovement LOCALID_CLEFAIRY_4, PokemonMansion_Movement_Clefairy4Leave
    WaitMovement
    ApplyMovement LOCALID_HAPPINY, PokemonMansion_Movement_HappinyTurnPlayer
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_0ED8
    WaitMovement
    Message PokemonMansion_Text_HappinyOffersGift
    SetVarFromValue VAR_0x8004, 231
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    PlayCry SPECIES_HAPPINY, 0
    Message PokemonMansion_Text_HappinyCry
    CloseMessage
    WaitCry
    ApplyMovement LOCALID_HAPPINY, PokemonMansion_Movement_HappinyExit
    WaitMovement
    RemoveObject LOCALID_CLEFAIRY_1
    RemoveObject LOCALID_CLEFAIRY_2
    RemoveObject LOCALID_CLEFAIRY_3
    RemoveObject LOCALID_HAPPINY
    RemoveObject LOCALID_CLEFAIRY_4
    SetFlag FLAG_UNK_0x09FC
    SetFlag FLAG_UNK_0x09FD
    SetFlag FLAG_UNK_0x09FE
    SetFlag FLAG_UNK_0x09FF
    SetFlag FLAG_UNK_0x0A00
    SetFlag FLAG_UNK_0x0A05
    ReleaseAll
    End

PokemonMansion_GalacticInvasion:
    LockAll
    RemoveObject LOCALID_BARRY_HIDDEN
    SetObjectEventPos LOCALID_BARRY_HIDDEN, 42, 7
    AddObject 23
    LockObject LOCALID_BARRY_HIDDEN
    BufferRivalName 0
    BufferPlayerName 1
    Message PokemonMansion_Text_RivalBattleBark
    CloseMessage
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_0E4C
    WaitMovement
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_BarryAppears
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerTurnNorth
    WaitMovement
    Message PokemonMansion_Text_RivalChecksForMoreGrunts
    CloseMessage
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_SATURN
    SetObjectEventPos LOCALID_SATURN, 33, 3
    AddObject 24
    LockObject LOCALID_SATURN
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_SATURN, PokemonMansion_Movement_0E4C
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_0F00
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_0F00
    WaitMovement
    Message PokemonMansion_Text_SaturnArrives
    CloseMessage
    ApplyMovement LOCALID_SATURN, PokemonMansion_Movement_SaturnStepSouth
    WaitMovement
    Message PokemonMansion_Text_SaturnOrdersBacklotAlong
    CloseMessage
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_GENTLEMAN
    SetObjectEventPos LOCALID_GENTLEMAN, 33, 3
    AddObject 25
    LockObject LOCALID_GENTLEMAN
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    Message PokemonMansion_Text_BacklotMournsMansion
    CloseMessage
    ApplyMovement LOCALID_SATURN, PokemonMansion_Movement_0F14
    ApplyMovement LOCALID_GENTLEMAN, PokemonMansion_Movement_0F14
    WaitMovement
    Message PokemonMansion_Text_SaturnRecognizesPlayer
    CloseMessage
    ApplyMovement LOCALID_SATURN, PokemonMansion_Movement_0F00
    WaitMovement
    Message PokemonMansion_Text_SaturnOrdersBacklotToFight
    Message PokemonMansion_Text_BacklotReluctantlyAgrees
    CloseMessage
    ApplyMovement LOCALID_SATURN, PokemonMansion_Movement_SaturnOnSpotSouth
    ApplyMovement LOCALID_GENTLEMAN, PokemonMansion_Movement_BacklotMoveEast
    WaitMovement
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_0F30
    WaitMovement
    Message PokemonMansion_Text_RivalOffersToTeamUp
    CloseMessage
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_0F38
    WaitMovement
    Call PokemonMansion_Script_0CE3
    StartTagBattle 0x8004, 0x03BF, 0x03C0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0D15
    Message PokemonMansion_Text_SaturnRetreats
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_SATURN
    SetFlag FLAG_UNK_0x0A01
    SetFlag FLAG_UNK_0x0A02
    SetFlag FLAG_UNK_0x0A03
    SetFlag FLAG_UNK_0x0A04
    SetFlag FLAG_UNK_0x0A05
    SetFlag FLAG_DEFEATED_TRAINER_LEADER_GARDENIA_REMATCH
    SetFlag FLAG_DEFEATED_TRAINER_LEADER_ROARK_REMATCH
    SetFlag FLAG_DEFEATED_TRAINER_LEADER_WAKE_REMATCH
    SetFlag FLAG_DEFEATED_TRAINER_LEADER_FANTINA_REMATCH
    SetFlag FLAG_UNK_0x09FA
    ClearFlag FLAG_UNK_0x09F9
    SetVarFromValue VAR_UNUSED_0x40AF, 1
    SetVarFromValue VAR_UNUSED_0x40A2, 1
    SetVarFromValue VAR_UNUSED_0x408F, 1
    SetVarFromValue VAR_UNK_0x4072, 1
    RemoveObject LOCALID_BARRY
    RemoveObject LOCALID_GRUNT_EAST
    RemoveObject LOCALID_GRUNT_WEST
    AddObject 2
    AddObject 3
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_0F40
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_0F48
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message PokemonMansion_Text_RivalRunsToSolaceon
    CloseMessage
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_BarryLeaveMap
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_BARRY_HIDDEN
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    ApplyMovement LOCALID_GENTLEMAN, PokemonMansion_Movement_BacklotAfterBattle
    WaitMovement
    Message PokemonMansion_Text_BacklotRewardsPlayerWithEgg
    CloseMessage
    ApplyMovement LOCALID_GENTLEMAN, PokemonMansion_Movement_BacklotExit
    WaitMovement
    RemoveObject LOCALID_GENTLEMAN
    ReleaseAll
    End

PokemonMansion_InitFiveMaidKnockoutChallenge:
    GetRandom VAR_FIVE_MAID_KNOCKOUT_TURN_TARGET, 5
    AddVar VAR_FIVE_MAID_KNOCKOUT_TURN_TARGET, 5
    SetFlag FLAG_DAILY_SET_FIVE_MAID_KNOCKOUT_TURN_TARGET
    ClearTrainerFlag 0x037C
    ClearTrainerFlag 0x037D
    End

PokemonMansion_Script_096F:
    Message PokemonMansion_Text_VisitAgainTomorrow
    GoTo PokemonMansion_Script_0D1B

PokemonMansion_Script_0978:
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_0F74
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerGetInPositionNorth
    WaitMovement
    GoTo PokemonMansion_Script_09A8

PokemonMansion_Script_0990:
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_0F8C
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerGetInPositionSouth
    WaitMovement
    GoTo PokemonMansion_Script_09A8

PokemonMansion_Script_09A8:
    CallIfUnset FLAG_STARTED_FIVE_MAID_KNOCKOUT_CHALLENGE, PokemonMansion_ExplainChallenge
    CallIfSet FLAG_STARTED_FIVE_MAID_KNOCKOUT_CHALLENGE, PokemonMansion_Script_0D30
    SetFlag FLAG_STARTED_FIVE_MAID_KNOCKOUT_CHALLENGE
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, 1, PokemonMansion_Script_0D3A
    SetTrainerFlag 0x037C
    SetTrainerFlag 0x037D
    Message PokemonMansion_Text_OurFirstMaid
    CloseMessage
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveAside
    WaitMovement
    SetVarFromValue VAR_TOTAL_TURNS_LAST_BATTLE, 0
    SetVarFromValue VAR_0x8005, 0
    ClearFlag FLAG_HIDE_POKEMON_MANSION_FIVE_MAID_KNOCKOUT_MAID
    AddObject 5
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    Message PokemonMansion_Text_Maid1Intro
    CloseMessage
    StartTrainerBattle 0x0381, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0D43
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    Message PokemonMansion_Text_Maid1Defeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    Message PokemonMansion_Text_Maid2Intro
    CloseMessage
    StartTrainerBattle 0x0382, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0D43
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    Message PokemonMansion_Text_Maid2Defeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    Message PokemonMansion_Text_Maid3Intro
    CloseMessage
    StartTrainerBattle 0x0383, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0D43
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    Message PokemonMansion_Text_Maid3Defeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    Message PokemonMansion_Text_Maid4Intro
    CloseMessage
    StartTrainerBattle 0x0384, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0D43
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    Message PokemonMansion_Text_Maid4Defeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveBackInPlace
    WaitMovement
    BufferNumber 0, 0x404C
    BufferNumber 1, 0x8005
    Message PokemonMansion_Text_DefeatedFourMaids
    CloseMessage
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveAside
    WaitMovement
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    Message PokemonMansion_Text_Maid5Intro
    CloseMessage
    StartTrainerBattle 0x0385, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0D43
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    Message PokemonMansion_Text_Maid5Defeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    RemoveObject LOCALID_FIVE_MAID_KNOCKOUT_MAID
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveBackInPlace
    WaitMovement
    BufferNumber 0, 0x404C
    BufferNumber 1, 0x8005
    Message PokemonMansion_Text_TargetedTurnsYourTurns
    CompareVarToVar 0x8005, 0x404C
    GoToIf 5, PokemonMansion_FailedChallenge
    GetRandom VAR_0x8006, 2
    CallIfEq VAR_0x8006, 0, PokemonMansion_SetOpponentLiam
    CallIfEq VAR_0x8006, 1, PokemonMansion_SetOpponentCeleste
    CloseMessage
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveAside
    WaitMovement
    ClearFlag FLAG_HIDE_POKEMON_MANSION_FIVE_MAID_KNOCKOUT_BOSS
    AddObject 4
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_BOSS, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    CallIfEq VAR_0x8006, 0, PokemonMansion_Script_0D81
    CallIfEq VAR_0x8006, 1, PokemonMansion_Script_0D86
    CloseMessage
    StartTrainerBattle 0x8007, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, PokemonMansion_Script_0D43
    SetTrainerFlag 0x037C
    SetTrainerFlag 0x037D
    CallIfEq VAR_0x8006, 0, PokemonMansion_Script_0D8B
    CallIfEq VAR_0x8006, 1, PokemonMansion_Script_0D90
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_BOSS, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    RemoveObject LOCALID_FIVE_MAID_KNOCKOUT_BOSS
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveBackInPlace
    WaitMovement
    CallIfEq VAR_0x8006, 0, PokemonMansion_Script_0D95
    CallIfEq VAR_0x8006, 1, PokemonMansion_Script_0D9A
    GoTo PokemonMansion_Script_096F

PokemonMansion_Script_0C3D:
    Message PokemonMansion_Text_GruntAfterClefairyEscaped
    GoTo PokemonMansion_Script_0D1B

PokemonMansion_Script_0C46:
    ApplyMovement LOCALID_GRUNT_WEST, PokemonMansion_Movement_0F74
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerGetInPositionNorth
    WaitMovement
    Return

PokemonMansion_Script_0C5A:
    ApplyMovement LOCALID_GRUNT_WEST, PokemonMansion_Movement_0F8C
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerGetInPositionSouth
    WaitMovement
    Return

PokemonMansion_Script_0C6E:
    Message PokemonMansion_Text_Imported_031
    GoTo PokemonMansion_Script_0D1B

PokemonMansion_Script_0C77:
    WaitFanfare
    BlackOutFromBattle
    ReleaseAll
    End

PokemonMansion_Script_0C7F:
    Message PokemonMansion_Text_Imported_034
    GoTo PokemonMansion_Script_0D1B

PokemonMansion_Script_0C88:
    ApplyMovement LOCALID_CLEFAIRY_HIDDEN_2, PokemonMansion_Movement_0FBC
    WaitMovement
    Return

PokemonMansion_Script_0C94:
    ApplyMovement LOCALID_CLEFAIRY_HIDDEN_2, PokemonMansion_Movement_0FCC
    WaitMovement
    Return

PokemonMansion_Script_0CA0:
    ApplyMovement LOCALID_HAPPINY_HIDDEN, PokemonMansion_Movement_0FBC
    WaitMovement
    Return

PokemonMansion_Script_0CAC:
    ApplyMovement LOCALID_HAPPINY_HIDDEN, PokemonMansion_Movement_0FCC
    WaitMovement
    Return

PokemonMansion_Script_0CB8:
    ApplyMovement LOCALID_CLEFAIRY_HIDDEN_2, PokemonMansion_Movement_0FD8
    WaitMovement
    Return

PokemonMansion_Script_0CC4:
    ApplyMovement LOCALID_CLEFAIRY_HIDDEN_2, PokemonMansion_Movement_0FE8
    WaitMovement
    Return

PokemonMansion_Script_0CD0:
    PlayCry SPECIES_HAPPINY, 0
    Message PokemonMansion_Text_HappinyWaitsForClefairy
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansion_Script_0CE3:
    GetPlayerStarterSpecies VAR_0x800C
    SetVarFromValue VAR_0x8004, 0x01D8
    GoToIfEq VAR_0x800C, 0x0186, PokemonMansion_Script_0D9F
    SetVarFromValue VAR_0x8004, 0x01D7
    GoToIfEq VAR_0x800C, 0x0183, PokemonMansion_Script_0D9F
    SetVarFromValue VAR_0x8004, 0x01D6
    Return

PokemonMansion_Script_0D15:
    BlackOutFromBattle
    ReleaseAll
    End

PokemonMansion_Script_0D1B:
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansion_ExplainChallenge:
    Message PokemonMansion_Text_ChallengeFiveMaids
    BufferNumber 0, 0x404C
    Message PokemonMansion_Text_TargetedTurnsIsThis
    Return

PokemonMansion_Script_0D30:
    BufferNumber 0, 0x404C
    Message PokemonMansion_Text_TargetedTurnsIsThis
    Return

PokemonMansion_Script_0D3A:
    Message PokemonMansion_Text_HowDisappointing
    GoTo PokemonMansion_Script_0D1B

PokemonMansion_Script_0D43:
    BlackOutFromBattle
    ReleaseAll
    End

PokemonMansion_FailedChallenge:
    Message PokemonMansion_Text_PlentyToBeProud
    Message PokemonMansion_Text_VisitAgainTomorrow
    GoTo PokemonMansion_Script_0D1B

PokemonMansion_SetOpponentLiam:
    SetVarFromValue VAR_0x8007, 0x037C
    SetVarFromValue VAR_OBJ_GFX_ID_0, 62
    BufferTrainerName 2, 0x8007
    Message PokemonMansion_Text_HitTargetBattleLiam
    Return

PokemonMansion_SetOpponentCeleste:
    SetVarFromValue VAR_0x8007, 0x037D
    SetVarFromValue VAR_OBJ_GFX_ID_0, 63
    BufferTrainerName 2, 0x8007
    Message PokemonMansion_Text_HitTargetBattleCeleste
    Return

PokemonMansion_Script_0D81:
    Message PokemonMansion_Text_LiamIntro
    Return

PokemonMansion_Script_0D86:
    Message PokemonMansion_Text_CelesteIntro
    Return

PokemonMansion_Script_0D8B:
    Message PokemonMansion_Text_LiamDefeat
    Return

PokemonMansion_Script_0D90:
    Message PokemonMansion_Text_CelesteDefeat
    Return

PokemonMansion_Script_0D95:
    Message PokemonMansion_Text_TriumphedOverLiam
    Return

PokemonMansion_Script_0D9A:
    Message PokemonMansion_Text_TriumphedOverCeleste
    Return

PokemonMansion_Script_0D9F:
    Return

    .balign 4, 0


PokemonMansion_Movement_0DA4:
    FaceSouth
    EndMovement

PokemonMansion_Movement_0DAC:
    FaceSouth
    EndMovement

PokemonMansion_Movement_MaidFarEastFaceWest:
    FaceWest
    EndMovement

PokemonMansion_Movement_KnockoutTrainerLeave:
    WalkOnSpotNormalWest
    SetInvisible
    EndMovement

PokemonMansion_Movement_KnockoutTrainerEnter:
    SetVisible
    WalkOnSpotNormalEast
    EndMovement

PokemonMansion_Movement_0DD4:
    WalkOnSpotNormalWest
    EmoteExclamationMark
    EndMovement

PokemonMansion_Movement_0DE0:
    LockDir
    WalkNormalEast
    UnlockDir
    EndMovement

PokemonMansion_Movement_0DF0:
    WalkFastSouth
    WalkFastEast 12
    EndMovement

PokemonMansion_Movement_0DFC:
    WalkOnSpotNormalEast
    EndMovement

PokemonMansion_Movement_0E04:
    WalkNormalWest
    WalkOnSpotNormalEast
    EndMovement

PokemonMansion_Movement_0E10:
    FaceSouth 4
    FaceWest 4
    FaceNorth 4
    FaceEast 4
    EndMovement

PokemonMansion_Movement_0E24:
    FaceSouth 4
    FaceEast 4
    FaceNorth 4
    FaceWest 4
    EndMovement

PokemonMansion_Movement_0E38:
    FaceWest 4
    FaceSouth 4
    FaceEast 4
    FaceNorth 4
    EndMovement

PokemonMansion_Movement_0E4C:
    EmoteExclamationMark
    EndMovement

PokemonMansion_Movement_GruntStepAside:
    FaceWest
    FaceNorth
    FaceEast
    FaceSouth
    FaceWest
    FaceNorth
    FaceEast
    FaceSouth
    FaceWest
    FaceNorth
    FaceEast
    FaceSouth
    FaceWest
    FaceNorth
    FaceEast
    FaceSouth
    EndMovement

PokemonMansion_Movement_Clefairy1Leave:
    WalkFastSouth 4
    WalkFastWest 10
    EndMovement

PokemonMansion_Movement_Clefairy3Leave:
    WalkFastSouth 3
    WalkFastWest 10
    EndMovement

PokemonMansion_Movement_Clefairy2Leave:
    WalkFastSouth 4
    WalkFastEast 10
    EndMovement

PokemonMansion_Movement_Clefairy4Leave:
    WalkFastSouth 3
    WalkFastEast 10
    EndMovement

PokemonMansion_Movement_HappinyTurnPlayer:
    WalkFastWest
    WalkFastSouth
    WalkOnSpotNormalEast
    EndMovement

PokemonMansion_Movement_0ED8:
    WalkOnSpotNormalWest
    EndMovement

PokemonMansion_Movement_HappinyExit:
    WalkFastSouth 2
    WalkFastWest 10
    EndMovement

PokemonMansion_Movement_BarryAppears:
    WalkFastWest 8
    EndMovement

PokemonMansion_Movement_PlayerTurnNorth:
    WalkNormalSouth 4
    WalkOnSpotNormalEast
    EndMovement

PokemonMansion_Movement_0F00:
    WalkOnSpotNormalNorth
    EndMovement

PokemonMansion_Movement_SaturnStepSouth:
    WalkNormalSouth
    WalkOnSpotNormalNorth
    EndMovement

PokemonMansion_Movement_0F14:
    WalkNormalSouth 2
    EndMovement

PokemonMansion_Movement_SaturnOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

PokemonMansion_Movement_BacklotMoveEast:
    WalkNormalEast
    WalkNormalSouth
    EndMovement

PokemonMansion_Movement_0F30:
    WalkOnSpotNormalWest
    EndMovement

PokemonMansion_Movement_0F38:
    WalkOnSpotNormalNorth
    EndMovement

PokemonMansion_Movement_0F40:
    WalkOnSpotNormalEast
    EndMovement

PokemonMansion_Movement_0F48:
    WalkOnSpotNormalWest
    EndMovement

PokemonMansion_Movement_BarryLeaveMap:
    WalkFastSouth 2
    WalkFastWest
    WalkFastSouth 7
    EndMovement

PokemonMansion_Movement_BacklotAfterBattle:
    WalkNormalSouth
    WalkOnSpotNormalWest
    EndMovement

PokemonMansion_Movement_BacklotExit:
    WalkNormalEast 10
    EndMovement

PokemonMansion_Movement_0F74:
    WalkOnSpotNormalEast
    EndMovement

PokemonMansion_Movement_PlayerGetInPositionNorth:
    WalkNormalEast
    WalkNormalNorth
    WalkOnSpotNormalWest
    EndMovement

PokemonMansion_Movement_0F8C:
    WalkOnSpotNormalEast
    EndMovement

PokemonMansion_Movement_PlayerGetInPositionSouth:
    WalkNormalEast
    WalkNormalSouth
    WalkOnSpotNormalWest
    EndMovement

PokemonMansion_Movement_MaidFarWestMoveAside:
    WalkNormalNorth
    WalkOnSpotNormalSouth
    EndMovement

PokemonMansion_Movement_MaidFarWestMoveBackInPlace:
    WalkNormalSouth
    WalkOnSpotNormalEast
    EndMovement

PokemonMansion_Movement_0FBC:
    WalkFastEast 2
    WalkFastSouth
    WalkFastEast 10
    EndMovement

PokemonMansion_Movement_0FCC:
    WalkFastSouth
    WalkFastEast 12
    EndMovement

PokemonMansion_Movement_0FD8:
    WalkFastWest 2
    WalkFastSouth
    WalkFastWest 10
    EndMovement

PokemonMansion_Movement_0FE8:
    WalkFastSouth
    WalkFastWest 12
    EndMovement
