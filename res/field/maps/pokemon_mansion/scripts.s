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

.macro PokemonMansion_GruntBattle trainer
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonMansion_Text_GruntBattleIntro
    CloseMessage
    StartTrainerBattle \trainer
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonMansion_GruntBattleLost\@
    SetTrainerFlag \trainer
    Message PokemonMansion_Text_GruntDefeatApology
    WaitButton
    CloseMessage
    ReleaseAll
    End
PokemonMansion_GruntBattleLost\@:
    BlackOutFromBattle
    ReleaseAll
    End
.endm

PokemonMansion_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_POKEMON_MANSION
    SetFlag FLAG_HIDE_POKEMON_MANSION_FIVE_MAID_KNOCKOUT_MAID
    SetFlag FLAG_HIDE_POKEMON_MANSION_FIVE_MAID_KNOCKOUT_BOSS
    GoToIfUnset FLAG_DAILY_SET_FIVE_MAID_KNOCKOUT_TURN_TARGET, PokemonMansion_InitFiveMaidKnockoutChallenge
    End

PokemonMansion_InitFiveMaidKnockoutChallenge:
    GetRandom VAR_FIVE_MAID_KNOCKOUT_TURN_TARGET, 5
    AddVar VAR_FIVE_MAID_KNOCKOUT_TURN_TARGET, 5
    SetFlag FLAG_DAILY_SET_FIVE_MAID_KNOCKOUT_TURN_TARGET
    ClearTrainerFlag TRAINER_RICH_BOY_LIAM
    ClearTrainerFlag TRAINER_LADY_CELESTE
    End

PokemonMansion_MaidOffice:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PokemonMansion_Text_MrBacklotOffice
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_MAID_OFFICE, PokemonMansion_Movement_MaidOfficeFaceSouth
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
    ApplyMovement LOCALID_MAID_TROPHY_GARDEN, PokemonMansion_Movement_MaidTrophyGardenFaceSouth
    WaitMovement
    ReleaseAll
    End

PokemonMansion_MaidWest:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfDefeated TRAINER_RICH_BOY_LIAM, PokemonMansion_VisitAgainTomorrow
    GoToIfDefeated TRAINER_LADY_CELESTE, PokemonMansion_VisitAgainTomorrow
    GetPlayerDir VAR_RESULT
    GoToIfEq VAR_RESULT, DIR_NORTH, PokemonMansion_GetInPositionNorth
    GoToIfEq VAR_RESULT, DIR_SOUTH, PokemonMansion_GetInPositionSouth
    GoTo PokemonMansion_FiveMaidKnockoutChallenge
    End

PokemonMansion_GetInPositionNorth:
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestWalkOnSpotEast
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerGetInPositionNorth
    WaitMovement
    GoTo PokemonMansion_FiveMaidKnockoutChallenge
    End

PokemonMansion_GetInPositionSouth:
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestWalkOnSpotEast2
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerGetInPositionSouth
    WaitMovement
    GoTo PokemonMansion_FiveMaidKnockoutChallenge
    End

PokemonMansion_FiveMaidKnockoutChallenge:
    CallIfUnset FLAG_STARTED_FIVE_MAID_KNOCKOUT_CHALLENGE, PokemonMansion_ExplainChallenge
    CallIfSet FLAG_STARTED_FIVE_MAID_KNOCKOUT_CHALLENGE, PokemonMansion_TargetedTurnsIsThis
    SetFlag FLAG_STARTED_FIVE_MAID_KNOCKOUT_CHALLENGE
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, PokemonMansion_DontDoChallenge
    SetTrainerFlag TRAINER_RICH_BOY_LIAM
    SetTrainerFlag TRAINER_LADY_CELESTE
    Message PokemonMansion_Text_OurFirstMaid
    CloseMessage
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveAside
    WaitMovement
    SetVar VAR_TOTAL_TURNS_LAST_BATTLE, 0
    SetVar VAR_0x8005, 0
    ClearFlag FLAG_HIDE_POKEMON_MANSION_FIVE_MAID_KNOCKOUT_MAID
    AddObject LOCALID_FIVE_MAID_KNOCKOUT_MAID
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    Message PokemonMansion_Text_Maid1Intro
    CloseMessage
    StartTrainerBattle TRAINER_MAID_BELINDA
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonMansion_BlackOut
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    Message PokemonMansion_Text_Maid1Defeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    Message PokemonMansion_Text_Maid2Intro
    CloseMessage
    StartTrainerBattle TRAINER_MAID_SOPHIE
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonMansion_BlackOut
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    Message PokemonMansion_Text_Maid2Defeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    Message PokemonMansion_Text_Maid3Intro
    CloseMessage
    StartTrainerBattle TRAINER_MAID_EMILY
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonMansion_BlackOut
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    Message PokemonMansion_Text_Maid3Defeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    Message PokemonMansion_Text_Maid4Intro
    CloseMessage
    StartTrainerBattle TRAINER_MAID_ELENA
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonMansion_BlackOut
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    Message PokemonMansion_Text_Maid4Defeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveBackInPlace
    WaitMovement
    BufferNumber 0, VAR_FIVE_MAID_KNOCKOUT_TURN_TARGET
    BufferNumber 1, VAR_0x8005
    Message PokemonMansion_Text_DefeatedFourMaids
    CloseMessage
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveAside
    WaitMovement
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    Message PokemonMansion_Text_Maid5Intro
    CloseMessage
    StartTrainerBattle TRAINER_MAID_CLARE
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonMansion_BlackOut
    AddVar VAR_0x8005, VAR_TOTAL_TURNS_LAST_BATTLE
    Message PokemonMansion_Text_Maid5Defeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_MAID, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    RemoveObject LOCALID_FIVE_MAID_KNOCKOUT_MAID
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveBackInPlace
    WaitMovement
    BufferNumber 0, VAR_FIVE_MAID_KNOCKOUT_TURN_TARGET
    BufferNumber 1, VAR_0x8005
    Message PokemonMansion_Text_TargetedTurnsYourTurns
    GoToIfNe VAR_0x8005, VAR_FIVE_MAID_KNOCKOUT_TURN_TARGET, PokemonMansion_FailedChallenge
    GetRandom VAR_0x8006, 2
    CallIfEq VAR_0x8006, 0, PokemonMansion_SetOpponentLiam
    CallIfEq VAR_0x8006, 1, PokemonMansion_SetOpponentCeleste
    CloseMessage
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveAside
    WaitMovement
    ClearFlag FLAG_HIDE_POKEMON_MANSION_FIVE_MAID_KNOCKOUT_BOSS
    AddObject LOCALID_FIVE_MAID_KNOCKOUT_BOSS
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_BOSS, PokemonMansion_Movement_KnockoutTrainerEnter
    WaitMovement
    CallIfEq VAR_0x8006, 0, PokemonMansion_LiamIntro
    CallIfEq VAR_0x8006, 1, PokemonMansion_CelesteIntro
    CloseMessage
    StartTrainerBattle VAR_0x8007
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonMansion_BlackOut
    SetTrainerFlag TRAINER_RICH_BOY_LIAM
    SetTrainerFlag TRAINER_LADY_CELESTE
    CallIfEq VAR_0x8006, 0, PokemonMansion_LiamDefeat
    CallIfEq VAR_0x8006, 1, PokemonMansion_CelesteDefeat
    CloseMessage
    ApplyMovement LOCALID_FIVE_MAID_KNOCKOUT_BOSS, PokemonMansion_Movement_KnockoutTrainerLeave
    WaitMovement
    RemoveObject LOCALID_FIVE_MAID_KNOCKOUT_BOSS
    ApplyMovement LOCALID_MAID_FAR_WEST, PokemonMansion_Movement_MaidFarWestMoveBackInPlace
    WaitMovement
    CallIfEq VAR_0x8006, 0, PokemonMansion_TriumphedOverLiam
    CallIfEq VAR_0x8006, 1, PokemonMansion_TriumphedOverCeleste
    GoTo PokemonMansion_VisitAgainTomorrow
    End

PokemonMansion_VisitAgainTomorrow:
    Message PokemonMansion_Text_VisitAgainTomorrow
    GoTo PokemonMansion_MaidChallengeEnd
    End

PokemonMansion_SetOpponentLiam:
    SetVar VAR_0x8007, TRAINER_RICH_BOY_LIAM
    SetVar VAR_OBJ_GFX_ID_0, OBJ_EVENT_GFX_RICH_BOY
    BufferTrainerName 2, VAR_0x8007
    Message PokemonMansion_Text_HitTargetBattleLiam
    Return

PokemonMansion_SetOpponentCeleste:
    SetVar VAR_0x8007, TRAINER_LADY_CELESTE
    SetVar VAR_OBJ_GFX_ID_0, OBJ_EVENT_GFX_LADY
    BufferTrainerName 2, VAR_0x8007
    Message PokemonMansion_Text_HitTargetBattleCeleste
    Return

PokemonMansion_LiamIntro:
    Message PokemonMansion_Text_LiamIntro
    Return

PokemonMansion_CelesteIntro:
    Message PokemonMansion_Text_CelesteIntro
    Return

PokemonMansion_LiamDefeat:
    Message PokemonMansion_Text_LiamDefeat
    Return

PokemonMansion_CelesteDefeat:
    Message PokemonMansion_Text_CelesteDefeat
    Return

PokemonMansion_TriumphedOverLiam:
    Message PokemonMansion_Text_TriumphedOverLiam
    Return

PokemonMansion_TriumphedOverCeleste:
    Message PokemonMansion_Text_TriumphedOverCeleste
    Return

    .balign 4, 0
PokemonMansion_Movement_MaidFarWestWalkOnSpotEast:
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_MaidFarWestWalkOnSpotEast2:
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_MaidFarWestMoveAside:
    WalkNormalNorth
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_MaidFarWestMoveBackInPlace:
    WalkNormalSouth
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_KnockoutTrainerLeave:
    WalkOnSpotNormalWest
    SetInvisible
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_KnockoutTrainerEnter:
    SetVisible
    WalkOnSpotNormalEast
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_PlayerGetInPositionNorth:
    WalkNormalEast
    WalkNormalNorth
    WalkOnSpotNormalWest
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_PlayerGetInPositionSouth:
    WalkNormalEast
    WalkNormalSouth
    WalkOnSpotNormalWest
    EndMovement

PokemonMansion_FailedChallenge:
    Message PokemonMansion_Text_PlentyToBeProud
    Message PokemonMansion_Text_VisitAgainTomorrow
    GoTo PokemonMansion_MaidChallengeEnd
    End

PokemonMansion_ExplainChallenge:
    Message PokemonMansion_Text_ChallengeFiveMaids
    BufferNumber 0, VAR_FIVE_MAID_KNOCKOUT_TURN_TARGET
    Message PokemonMansion_Text_TargetedTurnsIsThis
    Return

PokemonMansion_TargetedTurnsIsThis:
    BufferNumber 0, VAR_FIVE_MAID_KNOCKOUT_TURN_TARGET
    Message PokemonMansion_Text_TargetedTurnsIsThis
    Return

PokemonMansion_DontDoChallenge:
    Message PokemonMansion_Text_HowDisappointing
    GoTo PokemonMansion_MaidChallengeEnd
    End

PokemonMansion_MaidChallengeEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansion_BlackOut:
    BlackOutFromBattle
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

    .balign 4, 0
PokemonMansion_Movement_MaidOfficeFaceSouth:
    FaceSouth
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_MaidTrophyGardenFaceSouth:
    FaceSouth
    EndMovement

PokemonMansion_Movement_Unused:
    FaceEast
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_MaidFarEastFaceWest:
    FaceWest
    EndMovement

PokemonMansion_MaidEast:
    NPCMessage PokemonMansion_Text_BookTugsAttention
    End

PokemonMansion_GruntAfterClefairyEscapes:
    NPCMessage PokemonMansion_Text_GruntAfterClefairyEscapes
    End

PokemonMansion_GruntBlocksTrophyGarden:
    NPCMessage PokemonMansion_Text_GruntBlocksTrophyGarden
    End

PokemonMansion_Clefairy:
    PokemonCryAndMessage SPECIES_CLEFAIRY, PokemonMansion_Text_ClefairyCry
    End

PokemonMansion_BarryTurnTarget:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferRivalName 0
    Message PokemonMansion_Text_RivalBragsAboutTurnTarget
    WaitButton
    CloseMessage
    ReleaseAll
    End

PokemonMansion_GruntBattleOne:
    PokemonMansion_GruntBattle TRAINER_RENEGADE_0955_GRUNT

PokemonMansion_GruntBattleTwo:
    PokemonMansion_GruntBattle TRAINER_RENEGADE_0956_GRUNT

PokemonMansion_GruntBattleThree:
    PokemonMansion_GruntBattle TRAINER_RENEGADE_0957_GRUNT

PokemonMansion_GruntBattleFour:
    PokemonMansion_GruntBattle TRAINER_RENEGADE_0958_GRUNT

PokemonMansion_RivalDoesNotUnderstand:
    NPCMessage PokemonMansion_Text_RivalDoesNotUnderstand
    End

PokemonMansion_Happiny:
    LockAll
    GoToIfSet FLAG_UNK_0x09FC, PokemonMansion_HappinyAlreadyFinished
    GoToIfSet FLAG_UNK_0x09FD, PokemonMansion_HappinyAlreadyFinished
    GoToIfSet FLAG_UNK_0x09FE, PokemonMansion_HappinyAlreadyFinished
    GoToIfSet FLAG_UNK_0x09FF, PokemonMansion_HappinyAlreadyFinished
    GoToIfSet FLAG_UNK_0x0A00, PokemonMansion_HappinyAlreadyFinished
    PlayCry SPECIES_HAPPINY
    Message PokemonMansion_Text_HappinyDirectsClefairy
    WaitCry
    CloseMessage
    PlayCry SPECIES_CLEFAIRY
    Message PokemonMansion_Text_ClefairyCryAtTeleport
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_CLEFAIRY_1, PokemonMansion_Movement_Clefairy1Approach
    ApplyMovement LOCALID_CLEFAIRY_2, PokemonMansion_Movement_Clefairy2Approach
    ApplyMovement LOCALID_CLEFAIRY_3, PokemonMansion_Movement_Clefairy3Approach
    ApplyMovement LOCALID_CLEFAIRY_4, PokemonMansion_Movement_Clefairy4Approach
    WaitMovement
    PlayCry SPECIES_HAPPINY
    Message PokemonMansion_Text_HappinyWagsFinger
    WaitCry
    CloseMessage
    PlayCry SPECIES_CLEFAIRY
    Message PokemonMansion_Text_ClefairyCryAtTeleport
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_CLEFAIRY_1, PokemonMansion_Movement_Clefairy1Teleport
    ApplyMovement LOCALID_CLEFAIRY_2, PokemonMansion_Movement_Clefairy2Teleport
    ApplyMovement LOCALID_CLEFAIRY_3, PokemonMansion_Movement_Clefairy3Teleport
    ApplyMovement LOCALID_CLEFAIRY_4, PokemonMansion_Movement_Clefairy4Teleport
    WaitMovement
    Message PokemonMansion_Text_ClefairyMetronomeAndTeleport
    CloseMessage
    ApplyMovement LOCALID_GRUNT_TROPHY_GARDEN, PokemonMansion_Movement_GruntTurnAway
    WaitMovement
    PlaySE 0x064E
    ApplyMovement LOCALID_GRUNT_TROPHY_GARDEN, PokemonMansion_Movement_GruntStepAside
    WaitMovement
    RemoveObject LOCALID_GRUNT_TROPHY_GARDEN
    WaitTime 15, VAR_0x800C
    PlayCry SPECIES_CLEFAIRY
    Message PokemonMansion_Text_ClefairyCryAtTeleport
    WaitCry
    CloseMessage
    ApplyMovement LOCALID_CLEFAIRY_1, PokemonMansion_Movement_Clefairy1Approach
    ApplyMovement LOCALID_CLEFAIRY_2, PokemonMansion_Movement_Clefairy2Approach
    ApplyMovement LOCALID_CLEFAIRY_3, PokemonMansion_Movement_Clefairy3Approach
    ApplyMovement LOCALID_HAPPINY, PokemonMansion_Movement_HappinyRotate
    ApplyMovement LOCALID_CLEFAIRY_4, PokemonMansion_Movement_Clefairy4Approach
    WaitMovement
    ApplyMovement LOCALID_CLEFAIRY_1, PokemonMansion_Movement_Clefairy1Leave
    ApplyMovement LOCALID_CLEFAIRY_3, PokemonMansion_Movement_Clefairy3Leave
    ApplyMovement LOCALID_CLEFAIRY_2, PokemonMansion_Movement_Clefairy2Leave
    ApplyMovement LOCALID_CLEFAIRY_4, PokemonMansion_Movement_Clefairy4Leave
    WaitMovement
    ApplyMovement LOCALID_HAPPINY, PokemonMansion_Movement_HappinyTurnPlayer
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerTurnHappiny
    WaitMovement
    Message PokemonMansion_Text_HappinyOffersGift
    SetVar VAR_0x8004, ITEM_LUCKY_EGG
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    PlayCry SPECIES_HAPPINY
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

PokemonMansion_HappinyAlreadyFinished:
    ReleaseAll
    End

    .balign 4, 0
PokemonMansion_Movement_Clefairy1Approach:
    FaceSouth 4
    FaceWest 4
    FaceNorth 4
    FaceEast 4
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy2Approach:
    FaceSouth 4
    FaceEast 4
    FaceNorth 4
    FaceWest 4
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy3Approach:
    FaceWest 4
    FaceSouth 4
    FaceEast 4
    FaceNorth 4
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy4Approach:
    FaceWest 4
    FaceSouth 4
    FaceEast 4
    FaceNorth 4
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy1Teleport:
    FaceSouth 4
    FaceWest 4
    FaceNorth 4
    FaceEast 4
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy2Teleport:
    FaceSouth 4
    FaceEast 4
    FaceNorth 4
    FaceWest 4
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy3Teleport:
    FaceWest 4
    FaceSouth 4
    FaceEast 4
    FaceNorth 4
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy4Teleport:
    FaceWest 4
    FaceSouth 4
    FaceEast 4
    FaceNorth 4
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_HappinyRotate:
    FaceWest 4
    FaceSouth 4
    FaceEast 4
    FaceNorth 4
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_GruntTurnAway:
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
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

    .balign 4, 0
PokemonMansion_Movement_Clefairy1Leave:
    WalkFastSouth 4
    WalkFastWest 10
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy2Leave:
    WalkFastSouth 4
    WalkFastEast 10
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy3Leave:
    WalkFastSouth 3
    WalkFastWest 10
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy4Leave:
    WalkFastSouth 3
    WalkFastEast 10
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy1Turn:
    FaceNorth
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy2Turn:
    FaceNorth
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy3Turn:
    FaceNorth
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_Clefairy4Turn:
    FaceNorth
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_HappinyTurnPlayer:
    WalkFastWest 1
    WalkFastSouth 1
    WalkOnSpotNormalEast 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_PlayerTurnHappiny:
    WalkOnSpotNormalWest 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_HappinyExit:
    WalkFastSouth 2
    WalkFastWest 10
    EndMovement

PokemonMansion_GalacticInvasion:
    LockAll
    RemoveObject LOCALID_BARRY_HIDDEN
    SetObjectEventPos LOCALID_BARRY_HIDDEN, 42, 7
    AddObject LOCALID_BARRY_HIDDEN
    LockObject LOCALID_BARRY_HIDDEN
    BufferRivalName 0
    BufferPlayerName 1
    Message PokemonMansion_Text_RivalBattleBark
    CloseMessage
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_BarryAppears
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerTurnNorth
    WaitMovement
    Message PokemonMansion_Text_RivalChecksForMoreGrunts
    CloseMessage

    PlaySE SE_CONFIRM_sseq_3
    RemoveObject LOCALID_SATURN
    SetObjectEventPos LOCALID_SATURN, 33, 3
    AddObject LOCALID_SATURN
    LockObject LOCALID_SATURN
    WaitSE SE_CONFIRM_sseq_3
    ApplyMovement LOCALID_SATURN, PokemonMansion_Movement_SaturnExclamation
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_BarryStepWest
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerLookNorth
    WaitMovement
    Message PokemonMansion_Text_SaturnArrives
    CloseMessage
    ApplyMovement LOCALID_SATURN, PokemonMansion_Movement_SaturnStepSouth
    WaitMovement
    Message PokemonMansion_Text_SaturnOrdersBacklotAlong
    CloseMessage

    PlaySE SE_CONFIRM_sseq_3
    RemoveObject LOCALID_GENTLEMAN
    SetObjectEventPos LOCALID_GENTLEMAN, 33, 3
    AddObject LOCALID_GENTLEMAN
    LockObject LOCALID_GENTLEMAN
    WaitSE SE_CONFIRM_sseq_3
    Message PokemonMansion_Text_BacklotMournsMansion
    CloseMessage
    ApplyMovement LOCALID_SATURN, PokemonMansion_Movement_SaturnStepSouthAgain
    ApplyMovement LOCALID_GENTLEMAN, PokemonMansion_Movement_BacklotStepSouth
    WaitMovement
    Message PokemonMansion_Text_SaturnRecognizesPlayer
    CloseMessage
    ApplyMovement LOCALID_SATURN, PokemonMansion_Movement_SaturnLookNorth
    WaitMovement
    Message PokemonMansion_Text_SaturnOrdersBacklotToFight
    CloseMessage
    Message PokemonMansion_Text_BacklotReluctantlyAgrees
    CloseMessage
    ApplyMovement LOCALID_SATURN, PokemonMansion_Movement_SaturnOnSpotSouth
    ApplyMovement LOCALID_GENTLEMAN, PokemonMansion_Movement_BacklotExit
    WaitMovement
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_BarryLooksWest
    WaitMovement
    Message PokemonMansion_Text_RivalOffersToTeamUp
    CloseMessage

    GetPlayerStarterSpecies VAR_0x800C
    SetVar VAR_0x8004, TRAINER_RIVAL_ROUTE_209_PIPLUP
    GoToIfEq VAR_0x800C, SPECIES_PIPLUP, PokemonMansion_TagBattle
    SetVar VAR_0x8004, TRAINER_RIVAL_ROUTE_209_TURTWIG
    GoToIfEq VAR_0x800C, SPECIES_TURTWIG, PokemonMansion_TagBattle
    SetVar VAR_0x8004, TRAINER_RIVAL_ROUTE_209_CHIMCHAR
PokemonMansion_TagBattle:
    StartTagBattle VAR_0x8004, TRAINER_RENEGADE_0959_SATURN, TRAINER_RENEGADE_0960_BACKLOT
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PokemonMansion_GalacticInvasionLost

    Message PokemonMansion_Text_SaturnRetreats
    CloseMessage
    RemoveObject LOCALID_SATURN
    SetFlag FLAG_UNK_0x0A01
    ClearFlag FLAG_UNK_0x09F9
    SetVar VAR_UNUSED_0x40AF, 1
    SetVar VAR_UNUSED_0x40A2, 1
    SetVar VAR_UNUSED_0x408F, 1
    SetVar VAR_UNK_0x4072, 1
    RemoveObject LOCALID_BARRY
    RemoveObject LOCALID_GRUNT_EAST
    RemoveObject LOCALID_GRUNT_WEST
    AddObject LOCALID_GRUNT_TROPHY_GARDEN
    FadeScreenOut
    WaitFadeScreen
    ApplyMovement LOCALID_PLAYER, PokemonMansion_Movement_PlayerFaceNorth
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_BarryLeave
    WaitMovement
    BufferRivalName 0
    BufferPlayerName 1
    Message PokemonMansion_Text_RivalRunsToSolaceon
    CloseMessage
    ApplyMovement LOCALID_BARRY_HIDDEN, PokemonMansion_Movement_BarryLeaveMap
    WaitMovement
    RemoveObject LOCALID_BARRY_HIDDEN
    ApplyMovement LOCALID_GENTLEMAN, PokemonMansion_Movement_BacklotAfterBattle
    WaitMovement
    Message PokemonMansion_Text_BacklotRewardsPlayerWithEgg
    CloseMessage
    ApplyMovement LOCALID_GENTLEMAN, PokemonMansion_Movement_BacklotExit
    WaitMovement
    RemoveObject LOCALID_GENTLEMAN
    ReleaseAll
    End

PokemonMansion_GalacticInvasionLost:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
PokemonMansion_Movement_HappinyTurnNorth:
    WalkOnSpotNormalNorth
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_PlayerTurnNorth:
    WalkNormalSouth 4
    WalkOnSpotNormalEast 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_SaturnStepSouth:
    WalkNormalSouth 1
    WalkOnSpotNormalNorth 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_BarryStepWest:
    WalkOnSpotNormalNorth 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_SaturnExclamation:
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_PlayerLookNorth:
    WalkOnSpotNormalNorth 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_SaturnStepSouthAgain:
    WalkNormalSouth 2
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_BacklotStepSouth:
    WalkNormalSouth 2
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_SaturnLookNorth:
    WalkOnSpotNormalNorth 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_SaturnOnSpotSouth:
    WalkOnSpotNormalSouth 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_BacklotMoveEast:
    WalkNormalEast 1
    WalkNormalSouth 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_BarryLooksWest:
    WalkOnSpotNormalWest 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_PlayerFaceNorth:
    WalkOnSpotNormalEast 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_BarryLeave:
    WalkOnSpotNormalWest 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_BarryLeaveMap:
    WalkFastSouth 2
    WalkFastWest 1
    WalkFastSouth 7
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_BarryAppears:
    WalkFastWest 8
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_BacklotAfterBattle:
    WalkNormalSouth 1
    WalkOnSpotNormalWest 1
    EndMovement

    .balign 4, 0
PokemonMansion_Movement_BacklotExit:
    WalkNormalEast 10
    EndMovement


    .balign 4, 0
