#include "macros/scrcmd.inc"
#include "res/text/bank/sandgem_town_pokemon_research_lab.h"
#include "res/field/maps/locals/sandgem_town_pokemon_research_lab.h"
#include "res/field/maps/scripts_pokedex_ratings.h"

    ScriptEntry SandgemTownLab_OnTransition
    ScriptEntry SandgemTownLab_OnFrame_GetPokedex
    ScriptEntry SandgemTownLab_ProfRowan
    ScriptEntry SandgemTownLab_Dummy4
    ScriptEntry SandgemTownLab_ScientistM
    ScriptEntry SandgemTownLab_ScientistF
    ScriptEntry SandgemTownLab_Dummy7
    ScriptEntry SandgemTownLab_BookshelfAdventureRuleNo1
    ScriptEntry SandgemTownLab_BookshelfAdventureRuleNo2
    ScriptEntry SandgemTownLab_BookshelfBooks
    ScriptEntry SandgemTownLab_BookshelfReferenceMaterial
    ScriptEntry SandgemTownLab_PC
    ScriptEntry SandgemTownLab_ResearchMaterials_Unused
    ScriptEntry SandgemTownLab_Refrigerator
    ScriptEntry SandgemTownLab_OnFrame_ReturnedFromDistortionWorld
    ScriptEntry SandgemTownLab_StarterBriefcase
    ScriptEntryEnd


SandgemTownLab_OnTransition:
    CallIfEq VAR_SANDGEM_TOWN_LAB_STATE, 2, SandgemTownLab_SetProfRowanAndCounterpartPositions
    CallIfEq VAR_SANDGEM_TOWN_LAB_STATE, 3, SandgemTownLab_SetProfRowanAndCounterpartPositions
    End

SandgemTownLab_ProfRowan:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Call SandgemTownLab_SetVarIfArrivedInSunyshoreCity
    GoToIfEq VAR_0x8006, 1, SandgemTownLab_GiveCynthiaMyBestRegards
    GoTo SandgemTownPokemonResearchLab_Script_0331

    LockAll
    CallIfEq VAR_EXITED_DISTORTION_WORLD_STATE, 2, SandgemTownPokemonResearchLab_Script_037A
    BufferPlayerName 1
    Message SandgemTownLab_Text_YouReallyHaveDoneIt
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, SandgemTownLab_Movement_CounterpartTurnOnSpot
    WaitMovement
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, SandgemTownLab_DawnGladToSeeYouSafe
    GoTo SandgemTownLab_LucasGladToSeeYouSafe

    End

SandgemTownLab_OnFrame_ReturnedFromDistortionWorld:
    LockAll
    CallIfEq VAR_EXITED_DISTORTION_WORLD_STATE, 2, SandgemTownPokemonResearchLab_Script_037A
    BufferPlayerName 1
    Message SandgemTownLab_Text_YouReallyHaveDoneIt
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, SandgemTownLab_Movement_CounterpartTurnOnSpot
    WaitMovement
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, SandgemTownLab_DawnGladToSeeYouSafe
    GoTo SandgemTownLab_LucasGladToSeeYouSafe

    End

SandgemTownLab_Dummy4:
    End

SandgemTownLab_OnFrame_GetPokedex:
    LockAll
    ApplyMovement LOCALID_COUNTERPART, SandgemTownLab_Movement_CounterpartWalkToProfRowan
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerWalkToProfRowan
    WaitMovement
    BufferPlayerName 0
    Message SandgemTownLab_Text_LookAtYourPokemon
    CloseMessage
    SetPlayerState 0x0100
    ChangePlayerState
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerGive
    WaitMovement
    SetVarFromValue VAR_0x8004, 0
    GetPartyMonSpecies 0x8004, VAR_RESULT
    SetVarFromVar VAR_0x8008, 0x800C
    GoToIfEq VAR_0x8008, 0x0183, SandgemTownPokemonResearchLab_Script_039A
    GoToIfEq VAR_0x8008, 0x0186, SandgemTownPokemonResearchLab_Script_039A
    GoToIfEq VAR_0x8008, 0x0189, SandgemTownPokemonResearchLab_Script_039A
    GoTo SandgemTownPokemonResearchLab_Script_03A3

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Call SandgemTownLab_SetVarIfArrivedInSunyshoreCity
    GoToIfEq VAR_0x8006, 1, SandgemTownPokemonResearchLab_Script_03AC
    GetSetNationalDexEnabled 2, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownLab_YouveBeenGreatForResearch
    BufferCounterpartName 0
    Message SandgemTownLab_Text_ImCounterpartsFather
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_ScientistM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Call SandgemTownLab_SetVarIfArrivedInSunyshoreCity
    GoToIfEq VAR_0x8006, 1, SandgemTownPokemonResearchLab_Script_03AC
    GetSetNationalDexEnabled 2, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownLab_YouveBeenGreatForResearch
    BufferCounterpartName 0
    Message SandgemTownLab_Text_ImCounterpartsFather
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_ScientistF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Call SandgemTownLab_SetVarIfArrivedInSunyshoreCity
    GoToIfEq VAR_0x8006, 1, SandgemTownPokemonResearchLab_Script_03C5
    GetSetNationalDexEnabled 2, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownPokemonResearchLab_Script_03D0
    Message SandgemTownLab_Text_HonorToBeAnAssistant
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_Dummy7:
    End

SandgemTownLab_BookshelfAdventureRuleNo1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message SandgemTownLab_Text_AdventureRuleNo1
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_BookshelfAdventureRuleNo2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message SandgemTownLab_Text_AdventureRuleNo2
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_BookshelfBooks:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message SandgemTownLab_Text_CrammedFullOfBooks
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_BookshelfReferenceMaterial:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message SandgemTownLab_Text_ReferenceMaterial
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_PC:
    BufferPlayerName 0
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message SandgemTownLab_Text_PlayerCheckedThePC
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_ResearchMaterials_Unused:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message SandgemTownLab_Text_ResearchMaterialsTuckedAway
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_Refrigerator:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message SandgemTownLab_Text_FilledWithTastySweets
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_StarterBriefcase:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    GoToIfSet FLAG_DEFEATED_TRAINER_CLOWN_LEE_REMATCH_2, SandgemTownPokemonResearchLab_Script_03DB
    GoToIfSet FLAG_DEFEATED_TRAINER_CLOWN_LEE_REMATCH_1, SandgemTownPokemonResearchLab_Script_03E6
    Message SandgemTownLab_Text_BriefcaseWithPokemon
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, SandgemTownPokemonResearchLab_Movement_0A88
    WaitMovement
    ApplyMovement LOCALID_PLAYER, SandgemTownPokemonResearchLab_Movement_0A90
    WaitMovement
    BufferPlayerName 0
    Message SandgemTownLab_Text_RowanOffersStarters
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, SandgemTownPokemonResearchLab_Movement_0A98
    WaitMovement
    SetFlag FLAG_DEFEATED_TRAINER_CLOWN_LEE_REMATCH_1
    ReleaseAll
    End

SandgemTownLab_SetProfRowanAndCounterpartPositions:
    ClearFlag FLAG_HIDE_SANDGEM_TOWN_LAB_PROF_ROWAN
    SetObjectEventPos LOCALID_PROF_ROWAN, 7, 14
    SetObjectEventDir LOCALID_PROF_ROWAN, DIR_SOUTH
    SetObjectEventMovementType LOCALID_PROF_ROWAN, MOVEMENT_TYPE_LOOK_SOUTH
    ClearFlag FLAG_HIDE_SANDGEM_TOWN_LAB_COUNTERPART
    SetObjectEventPos LOCALID_COUNTERPART, 6, 14
    SetObjectEventDir LOCALID_COUNTERPART, DIR_SOUTH
    SetObjectEventMovementType LOCALID_COUNTERPART, MOVEMENT_TYPE_LOOK_SOUTH
    Return

SandgemTownLab_SetVarIfArrivedInSunyshoreCity:
    SetVarFromValue VAR_0x8006, 0
    GoToIfEq VAR_SANDGEM_TOWN_LAB_STATE, 3, SandgemTownLab_CheckArrivedInSunyshoreCity
    Return

SandgemTownLab_GiveCynthiaMyBestRegards:
    BufferPlayerName 0
    Message SandgemTownLab_Text_GiveCynthiaMyBestRegards
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownPokemonResearchLab_Script_0331:
    GetSetNationalDexEnabled 2, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownPokemonResearchLab_Script_0418
    GoToIfUnset FLAG_FIRST_ARRIVAL_ETERNA_CITY, SandgemTownLab_CheckShouldRatePokedex
    CheckLocalDexCompleted VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownLab_ShowCompleteLocalDex
    CompareVarToValue VAR_SANDGEM_TOWN_STATE, 2
    GoToIf 4, SandgemTownPokemonResearchLab_Script_044F
    BufferPlayerName 0
    Message SandgemTownLab_Text_GrandAdventureAwaitsYou
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownPokemonResearchLab_Script_037A:
    SetVarFromValue VAR_EXITED_DISTORTION_WORLD_STATE, 3
    Return

SandgemTownLab_DawnGladToSeeYouSafe:
    BufferPlayerName 1
    Message SandgemTownLab_Text_DawnGladToSeeYouSafe
    GoTo SandgemTownPokemonResearchLab_Script_0455

SandgemTownLab_LucasGladToSeeYouSafe:
    BufferPlayerName 1
    Message SandgemTownLab_Text_LucasGladToSeeYouSafe
    GoTo SandgemTownPokemonResearchLab_Script_0455

SandgemTownPokemonResearchLab_Script_039A:
    Message SandgemTownLab_Text_PokemonSeemsRatherHappy
    GoTo SandgemTownLab_GiveItANickname

SandgemTownPokemonResearchLab_Script_03A3:
    Message SandgemTownLab_Text_PokemonEvolvedAlready
    GoTo SandgemTownLab_GiveItANickname

SandgemTownPokemonResearchLab_Script_03AC:
    Message SandgemTownLab_Text_StunnedByGreatness
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_YouveBeenGreatForResearch:
    BufferCounterpartName 0
    Message SandgemTownLab_Text_YouveBeenGreatForResearch
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownPokemonResearchLab_Script_03C5:
    Message SandgemTownLab_Text_GaveMeShivers
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownPokemonResearchLab_Script_03D0:
    Message SandgemTownLab_Text_StudyingPokedexSystems
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownPokemonResearchLab_Script_03DB:
    Message SandgemTownLab_Text_EmptyBriefcase
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownPokemonResearchLab_Script_03E6:
    Message SandgemTownLab_Text_TakePokeballs
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownPokemonResearchLab_Script_04DD
    BufferPlayerName 0
    Call SandgemTownPokemonResearchLab_Script_04E3
    SetFlag FLAG_DEFEATED_TRAINER_CLOWN_LEE_REMATCH_2
    ReleaseAll
    End

SandgemTownLab_CheckArrivedInSunyshoreCity:
    GoToIfUnset FLAG_FIRST_ARRIVAL_SUNYSHORE_CITY, SandgemTownPokemonResearchLab_Script_0510
    Return

SandgemTownPokemonResearchLab_Script_0418:
    Message SandgemTownLab_Text_ManyMorePokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_CheckShouldRatePokedex:
    CompareVarToValue VAR_SANDGEM_TOWN_STATE, 2
    GoToIf 4, SandgemTownPokemonResearchLab_Script_044F
    BufferPlayerName 0
    Message SandgemTownLab_Text_GrandAdventureAwaitsYou
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_ShowCompleteLocalDex:
    GoToIfSet FLAG_SHOWN_COMPLETE_LOCAL_DEX, SandgemTownLab_MetEverySinnohPokemon
    GoTo SandgemTownLab_YouveComeToShowProgress

SandgemTownPokemonResearchLab_Script_044F:
    CallCommonScript 0x26DE
    End

SandgemTownPokemonResearchLab_Script_0455:
    GetLocalDexSeenCount VAR_RESULT
    BufferNumber 1, 0x800C
    Message SandgemTownLab_Text_ObtainSunyshoresBadge
    WaitButton
    CloseMessage
    SetFlag FLAG_HIDE_VALOR_LAKEFRONT_COLLECTOR
    SetVarFromValue VAR_VALOR_LAKEFRONT_BLOCK_SUNYSHORE_STATE, 1
    ClearFlag FLAG_HIDE_VERITY_CAVERN_MESPRIT
    ClearFlag FLAG_HIDE_VALOR_CAVERN_AZELF
    ClearFlag FLAG_HIDE_ACUITY_CAVERN_UXIE
    ClearFlag FLAG_UNK_0x0A29
    ClearFlag FLAG_UNK_0x0A2A
    ClearFlag FLAG_UNK_0x0A2B
    ClearFlag FLAG_UNK_0x0A2C
    ClearFlag FLAG_UNK_0x0A2D
    ClearFlag FLAG_UNK_0x0A2E
    ClearFlag FLAG_UNK_0x0A2F
    ClearFlag FLAG_UNK_0x0A30
    ClearFlag FLAG_UNK_0x0A31
    SetVarFromValue VAR_SANDGEM_TOWN_LAB_STATE, 3
    ReleaseAll
    End

SandgemTownLab_GiveItANickname:
    CloseMessage
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerReceive
    WaitMovement
    SetPlayerState 1
    ChangePlayerState
    BufferPartyMonSpecies 0, 0
    Message SandgemTownLab_Text_EntrustingWasNoMistake
    Message SandgemTownLab_Text_GiveItANickname
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownPokemonResearchLab_Script_0543
    GoTo SandgemTownPokemonResearchLab_Script_0581

SandgemTownPokemonResearchLab_Script_04DD:
    CloseMessage
    ReleaseAll
    End

SandgemTownPokemonResearchLab_Script_04E3:
    GetPlayerStarterSpecies VAR_RESULT
    CallIfEq VAR_RESULT, 0x0183, SandgemTownPokemonResearchLab_Script_05D4
    CallIfEq VAR_RESULT, 0x0186, SandgemTownPokemonResearchLab_Script_05F9
    CallIfEq VAR_RESULT, 0x0189, SandgemTownPokemonResearchLab_Script_061E
    Return

SandgemTownPokemonResearchLab_Script_0510:
    SetVarFromValue VAR_0x8006, 1
    Return

SandgemTownLab_MetEverySinnohPokemon:
    BufferPlayerName 0
    Message SandgemTownLab_Text_MetEverySinnohPokemon
    CloseMessage
    GoTo SandgemTownPokemonResearchLab_Script_0643

SandgemTownLab_YouveComeToShowProgress:
    BufferPlayerName 0
    Message SandgemTownLab_Text_YouveComeToShowProgress
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownPokemonResearchLab_Script_0768
    GoTo SandgemTownLab_SoYouveSeenAllPokemon

SandgemTownPokemonResearchLab_Script_0543:
    BufferPartyMonSpecies 0, 0
    BufferRivalName 1
    Message SandgemTownLab_Text_CherishThatStarter
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, SandgemTownPokemonResearchLab_Movement_0AAC
    WaitMovement
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerFaceCounterpart
    WaitMovement
    WaitTime 15, VAR_RESULT
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, SandgemTownLab_DawnImGladYourKind
    GoTo SandgemTownLab_LucasImGladYourKind

SandgemTownPokemonResearchLab_Script_0581:
    SetVarFromValue VAR_RESULT, 0
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    OpenPokemonNamingScreen 0, VAR_RESULT
    SetVarFromVar VAR_0x8002, 0x800C
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    Message SandgemTownLab_Text_YoureHappyWithNickname
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownPokemonResearchLab_Script_0581
    CompareVarToValue VAR_0x8002, 1
    CallIf 5, SandgemTownPokemonResearchLab_Script_07BD
    GoTo SandgemTownPokemonResearchLab_Script_0543

SandgemTownPokemonResearchLab_Script_05D4:
    CallIfUnset FLAG_DEFEATED_TRAINER_RENEGADE_0965_DAWN, SandgemTownPokemonResearchLab_Script_07C3
    CallIfUnset FLAG_DEFEATED_TRAINER_RENEGADE_0965_DAWN, SandgemTownPokemonResearchLab_Script_07C8
    SetFlag FLAG_DEFEATED_TRAINER_RENEGADE_0965_DAWN
    Message SandgemTownLab_Text_TookSecondBall
    Call SandgemTownPokemonResearchLab_Script_0804
    Return

SandgemTownPokemonResearchLab_Script_05F9:
    CallIfUnset FLAG_DEFEATED_TRAINER_RENEGADE_0965_DAWN, SandgemTownPokemonResearchLab_Script_07C3
    CallIfUnset FLAG_DEFEATED_TRAINER_RENEGADE_0965_DAWN, SandgemTownPokemonResearchLab_Script_0840
    SetFlag FLAG_DEFEATED_TRAINER_RENEGADE_0965_DAWN
    Message SandgemTownLab_Text_TookSecondBall
    Call SandgemTownPokemonResearchLab_Script_0804
    Return

SandgemTownPokemonResearchLab_Script_061E:
    CallIfUnset FLAG_DEFEATED_TRAINER_RENEGADE_0965_DAWN, SandgemTownPokemonResearchLab_Script_07C3
    CallIfUnset FLAG_DEFEATED_TRAINER_RENEGADE_0965_DAWN, SandgemTownPokemonResearchLab_Script_0840
    SetFlag FLAG_DEFEATED_TRAINER_RENEGADE_0965_DAWN
    Message SandgemTownLab_Text_TookSecondBall
    Call SandgemTownPokemonResearchLab_Script_07C8
    Return

SandgemTownPokemonResearchLab_Script_0643:
    GetPlayerDir VAR_0x8007
    CallIfEq VAR_0x8007, 0, SandgemTownPokemonResearchLab_Script_087C
    CallIfEq VAR_0x8007, 1, SandgemTownPokemonResearchLab_Script_087E
    CallIfEq VAR_0x8007, 2, SandgemTownPokemonResearchLab_Script_0892
    CallIfEq VAR_0x8007, 3, SandgemTownPokemonResearchLab_Script_08A6
    ClearFlag FLAG_HIDE_SANDGEM_TOWN_LAB_PROF_OAK
    AddObject 4
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerMoveAwayForProfOak
    ApplyMovement LOCALID_PROF_OAK, SandgemTownLab_Movement_ProfOakEnter
    ApplyMovement LOCALID_PROF_ROWAN, SandgemTownLab_Movement_ProfRowanNoticeProfOak
    WaitMovement
    Message SandgemTownLab_Text_GreetingsProfessorRowan
    Message SandgemTownLab_Text_OldColleagueProfessorOak
    CloseMessage
    ApplyMovement LOCALID_PROF_ROWAN, SandgemTownLab_Movement_ProfRowanTurnOnSpot
    WaitMovement
    WaitTime 15, VAR_RESULT
    Message SandgemTownLab_Text_IntroduceYouToMyAssistant
    CloseMessage
    ApplyMovement LOCALID_PROF_OAK, SandgemTownLab_Movement_ProfOakWalkToPlayer
    ApplyMovement LOCALID_PLAYER, SandgemTownPokemonResearchLab_Movement_0AFC
    WaitMovement
    Message SandgemTownLab_Text_LetMeUpgradeYourPokedex
    CallIfSet FLAG_GAME_COMPLETED, SandgemTownPokemonResearchLab_Script_08BA
    CompareVarToValue VAR_FIGHT_AREA_STATE, 2
    CallIf 4, SandgemTownPokemonResearchLab_Script_08BC
    GetSetNationalDexEnabled 1, VAR_RESULT
    BufferPlayerName 0
    PlayFanfare SEQ_FANFA4_sseq
    Message SandgemTownLab_Text_PokedexUpgradedWithNationalMode
    WaitFanfare
    Message SandgemTownLab_Text_WontBeEasyToComplete
    Message SandgemTownLab_Text_PlayerWillGetTheJobDone
    Message SandgemTownLab_Text_PalParkIsNowOpen
    BufferPlayerName 0
    GetPlayerGender VAR_0x8004
    CallIfEq VAR_0x8004, 0, SandgemTownPokemonResearchLab_Script_08C2
    CallIfEq VAR_0x8004, 1, SandgemTownPokemonResearchLab_Script_08C7
    CloseMessage
    ApplyMovement LOCALID_PROF_OAK, SandgemTownLab_Movement_ProfOakLeave
    WaitMovement
    RemoveObject LOCALID_PROF_OAK
    Message SandgemTownLab_Text_OffHeGoes
    CloseMessage
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerWalkBackToProfRowan
    WaitMovement
    BufferPlayerName 0
    Message SandgemTownLab_Text_GiftForCompletingSinnohPokedex
    SetVarFromValue VAR_0x8004, 0x01AF
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message SandgemTownLab_Text_ThatsThePokemonRadar
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownPokemonResearchLab_Script_0768:
    Message SandgemTownLab_Text_WhatsWrong
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownLab_SoYouveSeenAllPokemon:
    GetLocalDexSeenCount VAR_RESULT
    BufferNumber 0, 0x800C
    Message SandgemTownLab_Text_SoYouveSeenXPokemon
    BufferPlayerName 0
    Message SandgemTownLab_Text_ExcellentWork
    CloseMessage
    GoTo SandgemTownPokemonResearchLab_Script_0643

SandgemTownLab_DawnImGladYourKind:
    BufferCounterpartName 0
    Message SandgemTownLab_Text_DawnImGladYourKind
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, SandgemTownPokemonResearchLab_Movement_0B1C
    WaitMovement
    GoTo SandgemTownPokemonResearchLab_Script_08CC

SandgemTownLab_LucasImGladYourKind:
    BufferCounterpartName 0
    Message SandgemTownLab_Text_LucasImGladYourKind
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, SandgemTownPokemonResearchLab_Movement_0B1C
    WaitMovement
    GoTo SandgemTownPokemonResearchLab_Script_08CC

SandgemTownPokemonResearchLab_Script_07BD:
    IncrementGameRecord 49
    Return

SandgemTownPokemonResearchLab_Script_07C3:
    Message SandgemTownLab_Text_TookFirstBall
    Return

SandgemTownPokemonResearchLab_Script_07C8:
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 6, SandgemTownPokemonResearchLab_Script_090F
    PlayFanfare SEQ_FANFA4_sseq
    Message SandgemTownLab_Text_ReceivedChimchar
    WaitFanfare
    GivePokemon SPECIES_CHIMCHAR, 5, 0, 0x800C
    Message SandgemTownLab_Text_NicknameChimchar
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    CallIfEq VAR_RESULT, 0, SandgemTownPokemonResearchLab_Script_091A
    Return

SandgemTownPokemonResearchLab_Script_0804:
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 6, SandgemTownPokemonResearchLab_Script_090F
    PlayFanfare SEQ_FANFA4_sseq
    Message SandgemTownLab_Text_ReceivedPiplup
    WaitFanfare
    GivePokemon SPECIES_PIPLUP, 5, 0, 0x800C
    Message SandgemTownLab_Text_NicknamePiplup
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    CallIfEq VAR_RESULT, 0, SandgemTownPokemonResearchLab_Script_091A
    Return

SandgemTownPokemonResearchLab_Script_0840:
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 6, SandgemTownPokemonResearchLab_Script_090F
    PlayFanfare SEQ_FANFA4_sseq
    Message SandgemTownLab_Text_ReceivedTurtwig
    WaitFanfare
    GivePokemon SPECIES_TURTWIG, 5, 0, 0x800C
    Message SandgemTownLab_Text_NicknameTurtwig
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    CallIfEq VAR_RESULT, 0, SandgemTownPokemonResearchLab_Script_091A
    Return

SandgemTownPokemonResearchLab_Script_087C:
    Return

SandgemTownPokemonResearchLab_Script_087E:
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerWalkFromNorthToSouthFromProfRowan
    ApplyMovement LOCALID_PROF_ROWAN, SandgemTownPokemonResearchLab_Movement_0B38
    WaitMovement
    Return

SandgemTownPokemonResearchLab_Script_0892:
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerWalkFromEastToSouthFromProfRowan
    ApplyMovement LOCALID_PROF_ROWAN, SandgemTownPokemonResearchLab_Movement_0B38
    WaitMovement
    Return

SandgemTownPokemonResearchLab_Script_08A6:
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerWalkFromWestToSouthFromProfRowan
    ApplyMovement LOCALID_PROF_ROWAN, SandgemTownPokemonResearchLab_Movement_0B38
    WaitMovement
    Return

SandgemTownPokemonResearchLab_Script_08BA:
    Return

SandgemTownPokemonResearchLab_Script_08BC:
    SetFlag FLAG_HIDE_FIGHT_AREA_BLOCKADE
    Return

SandgemTownPokemonResearchLab_Script_08C2:
    Message SandgemTownLab_Text_VisitThePalParkMale
    Return

SandgemTownPokemonResearchLab_Script_08C7:
    Message SandgemTownLab_Text_VisitThePalParkFemale
    Return

SandgemTownPokemonResearchLab_Script_08CC:
    FadeOutBGM 0, 40
    ApplyMovement LOCALID_PROF_ROWAN, SandgemTownPokemonResearchLab_Movement_0B64
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerFaceProfRowan
    WaitMovement
    WaitTime 35, VAR_RESULT
    SetFlag FLAG_ALT_MUSIC_ROWANS_LAB
    PlayMusic SEQ_OPENING_sseq_1
    Message SandgemTownLab_Text_SomethingIWantYouToDo
    Message SandgemTownLab_Text_RecordDataOnAllPokemon
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownLab_LetMeAskYouAgain
    GoTo SandgemTownPokemonResearchLab_Script_096E

SandgemTownPokemonResearchLab_Script_090F:
    Message SandgemTownLab_Text_StarterPartyFull
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownPokemonResearchLab_Script_091A:
    GetPartyCount VAR_MAP_LOCAL_0x00
    SubVar VAR_MAP_LOCAL_0x00, 1
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    OpenPokemonNamingScreen 0x4000, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    CallIf 5, SandgemTownPokemonResearchLab_Script_09B9
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    Return

SandgemTownLab_LetMeAskYouAgain:
    BufferPlayerName 0
    Message SandgemTownLab_Text_LetMeAskYouAgain
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, SandgemTownLab_LetMeAskYouAgain
    GoTo SandgemTownPokemonResearchLab_Script_096E

SandgemTownPokemonResearchLab_Script_096E:
    Message SandgemTownLab_Text_GoodAnswer
    GivePokedex
    SetFlag FLAG_HAS_POKEDEX
    BufferPlayerName 0
    Message SandgemTownLab_Text_PlayerObtainedThePokedex
    PlayFanfare SEQ_FANFA4_sseq
    WaitFanfare
    BufferPlayerName 0
    Message SandgemTownLab_Text_MeetEveryKindOfPokemon
    CloseMessage
    GetSetNationalDexEnabled 1, VAR_RESULT
    TurnOnPokedexFormDetection
    ApplyMovement LOCALID_COUNTERPART, SandgemTownPokemonResearchLab_Movement_0B74
    WaitMovement
    WaitTime 15, VAR_RESULT
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, SandgemTownLab_DawnIveGotOneToo
    GoTo SandgemTownLab_LucasIveGotTheSamePokedex

SandgemTownPokemonResearchLab_Script_09B9:
    IncrementGameRecord 49
    Return

SandgemTownLab_DawnIveGotOneToo:
    BufferCounterpartName 0
    Message SandgemTownLab_Text_DawnIveGotOneToo
    GoTo SandgemTownLab_GrandAdventureBeginsNow

SandgemTownLab_LucasIveGotTheSamePokedex:
    BufferCounterpartName 0
    Message SandgemTownLab_Text_LucasIveGotTheSamePokedex
    GoTo SandgemTownLab_GrandAdventureBeginsNow

SandgemTownLab_GrandAdventureBeginsNow:
    BufferPlayerName 0
    Message SandgemTownLab_Text_GrandAdventureBeginsNow
    CloseMessage
    ApplyMovement LOCALID_COUNTERPART, SandgemTownPokemonResearchLab_Movement_0B74
    WaitMovement
    ApplyMovement LOCALID_PLAYER, SandgemTownLab_Movement_PlayerFaceCounterpart
    WaitMovement
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, SandgemTownLab_DawnHappyToTeachYou
    GoTo SandgemTownLab_LucasIllTeachYouStuff

SandgemTownLab_DawnHappyToTeachYou:
    BufferPlayerName 0
    BufferPlayerCounterpartStarterSpeciesNameWithArticle 1
    Message SandgemTownLab_Text_DawnHappyToTeachYou
    GoTo SandgemTownLab_CounterpartLeave

SandgemTownLab_LucasIllTeachYouStuff:
    BufferPlayerName 0
    BufferRivalStarterSpeciesName 1
    Message SandgemTownLab_Text_LucasIllTeachYouStuff
    GoTo SandgemTownLab_CounterpartLeave

SandgemTownLab_CounterpartLeave:
    CloseMessage
    ApplyMovement LOCALID_PLAYER, SandgemTownPokemonResearchLab_Movement_0B7C
    ApplyMovement LOCALID_COUNTERPART, SandgemTownLab_Movement_CounterpartLeave
    WaitMovement
    RemoveObject LOCALID_COUNTERPART
    ClearFlag FLAG_HIDE_SANDGEM_TOWN_COUNTERPART
    SetVarFromValue VAR_SANDGEM_TOWN_LAB_STATE, 1
    ReleaseAll
    End

    .balign 4, 0


SandgemTownLab_Movement_CounterpartTurnOnSpot:
    WalkOnSpotNormalEast
    Delay4
    WalkOnSpotNormalSouth
    EndMovement

SandgemTownLab_Movement_CounterpartWalkToProfRowan:
    Delay16
    WalkNormalNorth 8
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

SandgemTownLab_Movement_PlayerWalkToProfRowan:
    Delay16
    WalkNormalNorth 9
    EndMovement

SandgemTownLab_Movement_PlayerGive:
    PlayerGive
    EndMovement

SandgemTownPokemonResearchLab_Movement_0A88:
    WalkNormalEast 7
    EndMovement

SandgemTownPokemonResearchLab_Movement_0A90:
    WalkOnSpotNormalWest
    EndMovement

SandgemTownPokemonResearchLab_Movement_0A98:
    WalkNormalWest 7
    FaceSouth
    EndMovement

SandgemTownLab_Movement_PlayerReceive:
    PlayerReceive
    EndMovement

SandgemTownPokemonResearchLab_Movement_0AAC:
    WalkOnSpotNormalWest
    EndMovement

SandgemTownLab_Movement_PlayerFaceCounterpart:
    WalkOnSpotNormalEast
    EndMovement

SandgemTownLab_Movement_PlayerMoveAwayForProfOak:
    WalkOnSpotNormalSouth
    Delay8 5
    WalkNormalWest
    WalkOnSpotNormalEast
    EndMovement

SandgemTownLab_Movement_ProfOakEnter:
    WalkNormalNorth 7
    EndMovement

SandgemTownLab_Movement_ProfRowanNoticeProfOak:
    EmoteExclamationMark
    EndMovement

SandgemTownLab_Movement_ProfRowanTurnOnSpot:
    WalkOnSpotNormalWest
    Delay8 2
    WalkOnSpotNormalSouth
    EndMovement

SandgemTownLab_Movement_ProfOakWalkToPlayer:
    WalkNormalWest
    WalkOnSpotNormalNorth
    EndMovement

SandgemTownPokemonResearchLab_Movement_0AFC:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

SandgemTownLab_Movement_ProfOakLeave:
    WalkNormalSouth 9
    EndMovement

SandgemTownLab_Movement_PlayerWalkBackToProfRowan:
    WalkNormalEast
    WalkOnSpotNormalNorth
    EndMovement

SandgemTownPokemonResearchLab_Movement_0B1C:
    WalkOnSpotNormalWest
    EndMovement

SandgemTownLab_Movement_PlayerWalkFromNorthToSouthFromProfRowan:
    WalkNormalWest
    WalkNormalSouth 2
    WalkNormalEast
    WalkOnSpotNormalNorth
    EndMovement

SandgemTownPokemonResearchLab_Movement_0B38:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

SandgemTownLab_Movement_PlayerWalkFromEastToSouthFromProfRowan:
    WalkNormalSouth
    WalkNormalWest
    WalkOnSpotNormalNorth
    EndMovement

SandgemTownLab_Movement_PlayerWalkFromWestToSouthFromProfRowan:
    WalkNormalSouth
    WalkNormalEast
    WalkOnSpotNormalNorth
    EndMovement

SandgemTownPokemonResearchLab_Movement_0B64:
    WalkOnSpotNormalSouth
    EndMovement

SandgemTownLab_Movement_PlayerFaceProfRowan:
    WalkOnSpotNormalNorth
    EndMovement

SandgemTownPokemonResearchLab_Movement_0B74:
    WalkOnSpotNormalWest
    EndMovement

SandgemTownPokemonResearchLab_Movement_0B7C:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

SandgemTownLab_Movement_CounterpartLeave:
    WalkNormalSouth 10
    EndMovement
