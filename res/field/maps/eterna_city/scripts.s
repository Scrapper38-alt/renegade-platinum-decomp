#include "macros/scrcmd.inc"
#include "res/text/bank/eterna_city.h"
#include "res/text/bank/special_met_location_names.h"
#include "res/field/maps/locals/eterna_city.h"

    ScriptEntry EternaCity_CoordEvent_CynthiaGiveCut
    ScriptEntry EternaCity_GruntM1
    ScriptEntry EternaCity_GruntM2
    ScriptEntry EternaCity_GruntM3
    ScriptEntry EternaCity_PokemonBreederM
    ScriptEntry EternaCity_PokemonBreederF1
    ScriptEntry EternaCity_RatherFetching_Unused
    ScriptEntry EternaCity_BugCatcher1
    ScriptEntry EternaCity_AceTrainerF
    ScriptEntry EternaCity_ExpertM
    ScriptEntry EternaCity_NinjaBoy
    ScriptEntry EternaCity_MapSignpost
    ScriptEntry EternaCity_GymSignpost
    ScriptEntry EternaCity_SignboardRadRickshawsCycleShop
    ScriptEntry EternaCity_SignboardTeamGalacticEternaBuilding
    ScriptEntry EternaCity_SignboardUndergroundMansHouse
    ScriptEntry EternaCity_SignboardEternaCondominiums
    ScriptEntry EternaCity_Statue
    ScriptEntry EternaCity_PokemonBreederF2
    ScriptEntry EternaCity_CoordEvent_BlockExitSouth
    ScriptEntry EternaCity_OnTransition
    ScriptEntry EternaCity_BugCatcher2
    ScriptEntry EternaCity_CoordEvent_BlockExitWest
    ScriptEntry EternaCity_Gardenia
    ScriptEntry EternaCity_CoordEvent_Rival
    ScriptEntry EternaCity_CoordEvent_CynthiaTryGiveEgg
    ScriptEntry EternaCity_CoordEvent_CynthiaBlockBikeShop
    ScriptEntry EternaCity_Cynthia
    ScriptEntry EternaCity_GruntM4
    ScriptEntry EternaCity_GardeniaTarget
    ScriptEntryEnd


EternaCity_OnTransition:
    CallIfEq VAR_ETERNA_CITY_STATE, 4, EternaCity_Script_0566
    CheckItem ITEM_BICYCLE, 1, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, EternaCity_CheckShouldBlockExits
    End

EternaCity_PokemonBreederM:
    NPCMessage EternaCity_Text_GetYourselfABicycle
    End

EternaCity_RatherFetching_Unused:
    NPCMessage EternaCity_Text_PokemonAreRatherFetching
    End

EternaCity_PokemonBreederF1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_TEAM_GALACTIC_LEFT_ETERNA_BUILDING, EternaCity_Script_0587
    Message EternaCity_Text_AtmosphereHasGottenCreepy
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCity_BugCatcher1:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_TEAM_GALACTIC_LEFT_ETERNA_BUILDING, EternaCity_Script_0592
    Message EternaCity_Text_GalacticTookFavoritePokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCity_MapSignpost:
    DrawSignpostInstantMessage EternaCity_Text_EternaCityHistoryLiving, SIGNPOST_TYPE_MAP, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

EternaCity_GymSignpost:
    DrawSignpostTextBox SIGNPOST_TYPE_SCROLLING, 0
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    DrawSignpostScrollingMessage EternaCity_Text_SignPokemonGym, VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

EternaCity_SignboardRadRickshawsCycleShop:
    DrawSignpostInstantMessage EternaCity_Text_SignRadRickshawsCycleShop, SIGNPOST_TYPE_LANDMARK, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

EternaCity_SignboardTeamGalacticEternaBuilding:
    DrawSignpostInstantMessage EternaCity_Text_SignTeamGalacticEternaBuilding, SIGNPOST_TYPE_LANDMARK, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

EternaCity_SignboardUndergroundMansHouse:
    DrawSignpostInstantMessage EternaCity_Text_SignUndergroundMansHouse, SIGNPOST_TYPE_LANDMARK, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

EternaCity_SignboardEternaCondominiums:
    DrawSignpostInstantMessage EternaCity_Text_SignEternaCondominiums, SIGNPOST_TYPE_LANDMARK, 0, 0x800C
    SetSignpostCommand SIGNPOST_CMD_SCROLL_IN
    WaitForSignpostDone
    GetSignpostInput VAR_0x800C
    CallCommonScript CommonScript_HandleSignpostInput
    End

EternaCity_CoordEvent_CynthiaGiveCut:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x020A, EternaCity_Script_059D
    GoToIfEq VAR_0x8005, 0x020B, EternaCity_SetCynthiaPositionForGiveCutZ523
    GoToIfEq VAR_0x8005, 0x020C, EternaCity_Script_05D4
    GoToIfEq VAR_0x8005, 0x020D, EternaCity_SetCynthiaPositionForGiveCutZ525
    End

EternaCity_GruntM1:
    NPCMessage EternaCity_Text_StayAwayFromStatue
    End

EternaCity_GruntM2:
    NPCMessage EternaCity_Text_IllLetYouKeepPokemon
    End

EternaCity_GruntM3:
    NPCMessage EternaCity_Text_HaveYouSeenOurBuilding
    End

EternaCity_AceTrainerF:
    NPCMessage EternaCity_Text_TheySayThisIsAnOldCity
    End

EternaCity_ExpertM:
    NPCMessage EternaCity_Text_EternaCitysNotLikeBefore
    End

EternaCity_NinjaBoy:
    NPCMessage EternaCity_Text_AwesomePokemonFromLongAgo
    End

EternaCity_Statue:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message EternaCity_Text_ItsEternaCitysPokemonStatue
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCity_PokemonBreederF2:
    GoToIfSet FLAG_RECEIVED_EXPLORER_KIT, EternaCity_GoingUndergroundIsABlast
    NPCMessage EternaCity_Text_YouDontHaveExplorerKit
    End

EternaCity_CoordEvent_BlockExitSouth:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8004, 0x012F, EternaCity_Script_0603
    CallIfEq VAR_0x8004, 0x0130, EternaCity_Script_060F
    CallIfEq VAR_0x8004, 0x0131, EternaCity_Script_061B
    CallIfEq VAR_0x8004, 0x0132, EternaCity_Script_0627
    CallIfEq VAR_0x8004, 0x0133, EternaCity_Script_0633
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_0D70
    WaitMovement
    Message EternaCity_Text_YouDontHaveExplorerKit_ArrowPrompt
    CloseMessage
    CallIfEq VAR_0x8004, 0x012F, EternaCity_Script_063F
    CallIfEq VAR_0x8004, 0x0130, EternaCity_Script_0641
    CallIfEq VAR_0x8004, 0x0131, EternaCity_Script_064D
    CallIfEq VAR_0x8004, 0x0132, EternaCity_Script_0659
    CallIfEq VAR_0x8004, 0x0133, EternaCity_Script_0665
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_0D78
    WaitMovement
    ReleaseAll
    End

EternaCity_BugCatcher2:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfUnset FLAG_RECEIVED_BICYCLE, EternaCity_FeelsGreatRidingABike
    CompareVarToValue VAR_ROUTE_207_COUNTERPART_TRIGGER_STATE, 1
    GoToIf 4, EternaCity_FeelsGreatRidingABike
    Message EternaCity_Text_YouGotABicycle
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_BUG_CATCHER_2, EternaCity_Movement_BugCatcher2FaceSouth
    WaitMovement
    ReleaseAll
    End

EternaCity_CoordEvent_BlockExitWest:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    CallIfEq VAR_0x8005, 0x0214, EternaCity_Script_0686
    CallIfEq VAR_0x8005, 0x0215, EternaCity_Script_0692
    CallIfEq VAR_0x8005, 0x0216, EternaCity_Script_069E
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerFaceNorth
    WaitMovement
    Message EternaCity_Text_YouGotABicycle_ArrowPrompt
    CloseMessage
    CallIfEq VAR_0x8005, 0x0214, EternaCity_Script_06AA
    CallIfEq VAR_0x8005, 0x0215, EternaCity_Script_06BE
    CallIfEq VAR_0x8005, 0x0216, EternaCity_Script_06D2
    ReleaseAll
    End

EternaCity_Gardenia:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckPartyHasSpecies VAR_0x800C, SPECIES_SNOVER
    GoToIfEq VAR_0x800C, 0, EternaCity_Script_06E6
    BufferRivalName 0
    ApplyMovement LOCALID_GARDENIA, EternaCity_Movement_0D90
    WaitMovement
    Message EternaCity_Text_ImThisTownsGymLeader
    CloseMessage
    ApplyMovement LOCALID_GARDENIA, EternaCity_Movement_0D98
    WaitMovement
    LoadDoorAnimation 9, 17, 24, 18, 77
    PlayDoorOpenAnimation 77
    WaitForAnimation 77
    ApplyMovement LOCALID_GARDENIA, EternaCity_Movement_0DA0
    WaitMovement
    RemoveObject LOCALID_GARDENIA
    PlayDoorCloseAnimation 77
    WaitForAnimation 77
    UnloadAnimation 77
    ReleaseAll
    End

EternaCity_CoordEvent_Rival:
    LockAll
    ScrCmd_32D
    ScrCmd_331
    SetObjectEventPos LOCALID_RIVAL, 0x012B, 0x0215
    ClearFlag FLAG_HIDE_ETERNA_CITY_RIVAL
    AddObject 33
    LockObject LOCALID_RIVAL
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x020B, EternaCity_Script_0700
    GoToIfEq VAR_0x8005, 0x020C, EternaCity_Script_0718
    GoToIfEq VAR_0x8005, 0x020D, EternaCity_Script_0730
    End

EternaCity_CoordEvent_CynthiaTryGiveEgg:
    LockAll
    SetObjectEventDir LOCALID_CYNTHIA, DIR_EAST
    SetObjectEventMovementType LOCALID_CYNTHIA, MOVEMENT_TYPE_LOOK_EAST
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x021C, EternaCity_SetCynthiaPositionForGiveEggZ540
    GoToIfEq VAR_0x8005, 0x021D, EternaCity_SetCynthiaPositionForGiveEggZ541
    GoToIfEq VAR_0x8005, 0x021E, EternaCity_SetCynthiaPositionForGiveEggZ542
    GoToIfEq VAR_0x8005, 0x021F, EternaCity_SetCynthiaPositionForGiveEggZ543
    GoToIfEq VAR_0x8005, 0x0220, EternaCity_SetCynthiaPositionForGiveEggZ544
    GoToIfEq VAR_0x8005, 0x0221, EternaCity_SetCynthiaPositionForGiveEggZ545
    End

EternaCity_Cynthia:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq VAR_ETERNA_CITY_STATE, 4, EternaCity_Script_07C0
    ReleaseAll
    End

EternaCity_CoordEvent_CynthiaBlockBikeShop:
    LockAll
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x021C, EternaCity_Script_0825
    GoToIfEq VAR_0x8005, 0x021D, EternaCity_Script_0835
    GoToIfEq VAR_0x8005, 0x021E, EternaCity_Script_0845
    GoToIfEq VAR_0x8005, 0x021F, EternaCity_Script_0855
    GoToIfEq VAR_0x8005, 0x0220, EternaCity_Script_0865
    GoToIfEq VAR_0x8005, 0x0221, EternaCity_Script_0875
    End

EternaCity_GruntM4:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckBadgeAcquired BADGE_ID_FOREST, VAR_0x800C
    GoToIfEq VAR_0x800C, 1, EternaCity_Script_0885
    Message EternaCity_Text_Imported_043
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCity_GardeniaTarget:
    NPCMessage EternaCity_Text_Imported_048
    End

EternaCity_Script_0566:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0133, 0x021D
    Return

EternaCity_CheckShouldBlockExits:
    CheckItem ITEM_EXPLORER_KIT, 1, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, 1, EternaCity_Script_08D4
    End

EternaCity_Script_0587:
    Message EternaCity_Text_WhatWillHappenToGalacticBuilding
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCity_Script_0592:
    Message EternaCity_Text_DoYouUseKickstand
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCity_Script_059D:
    GoToIfEq VAR_0x8004, 0x0130, EternaCity_Script_08DC
    GoToIfEq VAR_0x8004, 0x0131, EternaCity_SetCynthiaPositionForGiveCutX305
    GoToIfEq VAR_0x8004, 0x0132, EternaCity_SetCynthiaPositionForGiveCutX306
    End

EternaCity_SetCynthiaPositionForGiveCutZ523:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0139, 0x020B
    GoTo EternaCity_Script_0906

EternaCity_Script_05D4:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0139, 0x020C
    GoTo EternaCity_Script_0906

EternaCity_SetCynthiaPositionForGiveCutZ525:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0139, 0x020D
    GoTo EternaCity_Script_0906

EternaCity_GoingUndergroundIsABlast:
    NPCMessage EternaCity_Text_GoingUndergroundIsABlast
    End

EternaCity_Script_0603:
    ApplyMovement LOCALID_POKEMON_BREEDER_F_2, EternaCity_Movement_PokemonBreederFBlockExitSouthX303
    WaitMovement
    Return

EternaCity_Script_060F:
    ApplyMovement LOCALID_POKEMON_BREEDER_F_2, EternaCity_Movement_PokemonBreederFBlockExitSouthX304
    WaitMovement
    Return

EternaCity_Script_061B:
    ApplyMovement LOCALID_POKEMON_BREEDER_F_2, EternaCity_Movement_PokemonBreederFBlockExitSouthX305
    WaitMovement
    Return

EternaCity_Script_0627:
    ApplyMovement LOCALID_POKEMON_BREEDER_F_2, EternaCity_Movement_PokemonBreederFBlockExitSouthX306
    WaitMovement
    Return

EternaCity_Script_0633:
    ApplyMovement LOCALID_POKEMON_BREEDER_F_2, EternaCity_Movement_PokemonBreederFBlockExitSouthX307
    WaitMovement
    Return

EternaCity_Script_063F:
    Return

EternaCity_Script_0641:
    ApplyMovement LOCALID_POKEMON_BREEDER_F_2, EternaCity_Movement_PokemonBreederFMoveBackX304
    WaitMovement
    Return

EternaCity_Script_064D:
    ApplyMovement LOCALID_POKEMON_BREEDER_F_2, EternaCity_Movement_PokemonBreederFMoveBackX305
    WaitMovement
    Return

EternaCity_Script_0659:
    ApplyMovement LOCALID_POKEMON_BREEDER_F_2, EternaCity_Movement_PokemonBreederFMoveBackX306
    WaitMovement
    Return

EternaCity_Script_0665:
    ApplyMovement LOCALID_POKEMON_BREEDER_F_2, EternaCity_Movement_PokemonBreederFMoveBackX307
    WaitMovement
    Return

EternaCity_FeelsGreatRidingABike:
    Message EternaCity_Text_FeelsGreatRidingABike
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_BUG_CATCHER_2, EternaCity_Movement_BugCatcher2FaceSouth
    WaitMovement
    ReleaseAll
    End

EternaCity_Script_0686:
    ApplyMovement LOCALID_BUG_CATCHER_2, EternaCity_Movement_BugCatcher2BlockExitWestZ532
    WaitMovement
    Return

EternaCity_Script_0692:
    ApplyMovement LOCALID_BUG_CATCHER_2, EternaCity_Movement_BugCatcher2BlockExitWestZ533
    WaitMovement
    Return

EternaCity_Script_069E:
    ApplyMovement LOCALID_BUG_CATCHER_2, EternaCity_Movement_BugCatcher2BlockExitWestZ534
    WaitMovement
    Return

EternaCity_Script_06AA:
    ApplyMovement LOCALID_BUG_CATCHER_2, EternaCity_Movement_BugCatcher2PushPlayerAndMoveBackZ532
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerGetPushedBack
    WaitMovement
    Return

EternaCity_Script_06BE:
    ApplyMovement LOCALID_BUG_CATCHER_2, EternaCity_Movement_BugCatcher2PushPlayerAndMoveBackZ533
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerGetPushedBack
    WaitMovement
    Return

EternaCity_Script_06D2:
    ApplyMovement LOCALID_BUG_CATCHER_2, EternaCity_Movement_BugCatcher2PushPlayerAndMoveBackZ534
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerGetPushedBack
    WaitMovement
    Return

EternaCity_Script_06E6:
    GoToIfSet FLAG_DEFEATED_TRAINER_RIVAL_ROUTE_201_CHIMCHAR, EternaCity_Script_09A2
    Message EternaCity_Text_Imported_046
    SetFlag FLAG_DEFEATED_TRAINER_RIVAL_ROUTE_201_CHIMCHAR
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCity_Script_0700:
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalRunIntoPlayerZ523
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerGetPushedByRivalZ523
    WaitMovement
    GoTo EternaCity_Script_09AD

EternaCity_Script_0718:
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalRunIntoPlayerZ524
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerGetPushedByRivalZ524
    WaitMovement
    GoTo EternaCity_Script_09AD

EternaCity_Script_0730:
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalRunIntoPlayerZ525
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerGetPushedByRivalZ525
    WaitMovement
    GoTo EternaCity_Script_09AD

EternaCity_SetCynthiaPositionForGiveEggZ540:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0130, 0x0224
    Call EternaCity_ShowCynthia
    GoTo EternaCity_Script_0A02

EternaCity_SetCynthiaPositionForGiveEggZ541:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0130, 0x0225
    Call EternaCity_ShowCynthia
    GoTo EternaCity_Script_0A02

EternaCity_SetCynthiaPositionForGiveEggZ542:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0130, 0x0226
    Call EternaCity_ShowCynthia
    GoTo EternaCity_Script_0A02

EternaCity_SetCynthiaPositionForGiveEggZ543:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0130, 0x0227
    Call EternaCity_ShowCynthia
    GoTo EternaCity_Script_0A02

EternaCity_SetCynthiaPositionForGiveEggZ544:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0130, 0x0228
    Call EternaCity_ShowCynthia
    GoTo EternaCity_Script_0A02

EternaCity_SetCynthiaPositionForGiveEggZ545:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0130, 0x0229
    Call EternaCity_ShowCynthia
    GoTo EternaCity_Script_0A02

EternaCity_Script_07C0:
    Message EternaCity_Text_WillYouAcceptThisEgg
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, 1, EternaCity_Script_0A55
    GetPartyCount VAR_0x800C
    CompareVarToValue VAR_0x800C, 6
    GoToIf 4, EternaCity_Script_0A61
    Call EternaCity_GiveTogepiEgg
    GetPlayerDir VAR_0x800C
    GoToIfEq VAR_0x800C, 0, EternaCity_Script_0A89
    GoToIfEq VAR_0x800C, 1, EternaCity_Script_0AA1
    GoToIfEq VAR_0x800C, 2, EternaCity_Script_0AB9
    GoToIfEq VAR_0x800C, 3, EternaCity_Script_0AC9
    End

EternaCity_Script_0825:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0F24
    WaitMovement
    GoTo EternaCity_DontLeaveWithoutEgg

EternaCity_Script_0835:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0F24
    WaitMovement
    GoTo EternaCity_DontLeaveWithoutEgg

EternaCity_Script_0845:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0F24
    WaitMovement
    GoTo EternaCity_DontLeaveWithoutEgg

EternaCity_Script_0855:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0F24
    WaitMovement
    GoTo EternaCity_DontLeaveWithoutEgg

EternaCity_Script_0865:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0F24
    WaitMovement
    GoTo EternaCity_DontLeaveWithoutEgg

EternaCity_Script_0875:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0F24
    WaitMovement
    GoTo EternaCity_DontLeaveWithoutEgg

EternaCity_Script_0885:
    Message EternaCity_Text_Imported_044
    CloseMessage
    StartTrainerBattle 0x03AB, 0
    CheckWonBattle VAR_0x800C
    GoToIfEq VAR_0x800C, 0, EternaCity_Script_0AF4
    ApplyMovement LOCALID_GRUNT_M_4, EternaCity_Movement_PlayerFaceNorth
    WaitMovement
    Message EternaCity_Text_Imported_045
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_GRUNT_M_4
    SetFlag FLAG_UNK_0x0A28
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

EternaCity_Script_08D4:
    SetVarFromValue VAR_ETERNA_CITY_BLOCK_EXITS_STATE, 0
    End

EternaCity_Script_08DC:
    SetObjectEventPos LOCALID_CYNTHIA, 0x0139, 0x020C
    GoTo EternaCity_Script_0906

EternaCity_SetCynthiaPositionForGiveCutX305:
    SetObjectEventPos LOCALID_CYNTHIA, 0x013A, 0x020C
    GoTo EternaCity_Script_0906

EternaCity_SetCynthiaPositionForGiveCutX306:
    SetObjectEventPos LOCALID_CYNTHIA, 0x013B, 0x020C
    GoTo EternaCity_Script_0906

EternaCity_Script_0906:
    ClearFlag FLAG_HIDE_ETERNA_CITY_CYNTHIA
    AddObject 12
    LockObject LOCALID_CYNTHIA
    CallIfEq VAR_0x8005, 0x020A, EternaCity_Script_0AFA
    CompareVarToValue VAR_0x8005, 0x020A
    CallIf 5, EternaCity_Script_0B10
    BufferPlayerName 0
    Message EternaCity_Text_OhYouHaveAPokedex
    CloseMessage
    CallIfEq VAR_0x8005, 0x020A, EternaCity_Script_0B26
    CompareVarToValue VAR_0x8005, 0x020A
    CallIf 5, EternaCity_Script_0B32
    Message EternaCity_Text_TryUsingThis
    SetVarFromValue VAR_0x8004, 0x01A4
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message EternaCity_Text_CutCanBeUsedInField
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x020A, EternaCity_Script_0B3E
    GoToIfEq VAR_0x8005, 0x020B, EternaCity_Script_0B67
    GoToIfEq VAR_0x8005, 0x020C, EternaCity_Script_0B7F
    GoToIfEq VAR_0x8005, 0x020D, EternaCity_Script_0B97
    End

EternaCity_Script_09A2:
    Message EternaCity_Text_Imported_047
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCity_Script_09AD:
    PlaySE SEQ_SE_DP_WALL_HIT2_sseq
    Message EternaCity_Text_BigThud
    CloseMessage
    CallCommonScript CommonScript_SetRivalBGM
    BufferRivalName 0
    BufferPlayerName 1
    Message EternaCity_Text_YouCameToSeeStatue
    CloseMessage
    GetPlayerMapPos 0x8004, 0x8005
    GoToIfEq VAR_0x8005, 0x020B, EternaCity_Script_0BAF
    GoToIfEq VAR_0x8005, 0x020C, EternaCity_Script_0BD9
    GoToIfEq VAR_0x8005, 0x020D, EternaCity_Script_0C03
    End

EternaCity_ShowCynthia:
    ClearFlag FLAG_HIDE_ETERNA_CITY_CYNTHIA
    AddObject 12
    LockObject LOCALID_CYNTHIA
    Return

EternaCity_Script_0A02:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_CynthiaNoticeAndWalkUpToPlayer
    WaitMovement
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_0F44
    WaitMovement
    Message EternaCity_Text_WillYouAcceptEgg
    ShowYesNoMenu VAR_0x800C
    GoToIfEq VAR_0x800C, 1, EternaCity_Script_0C2D
    GetPartyCount VAR_0x800C
    CompareVarToValue VAR_0x800C, 6
    GoToIf 4, EternaCity_Script_0C39
    Call EternaCity_GiveTogepiEgg
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0F4C
    WaitMovement
    RemoveObject LOCALID_CYNTHIA
    GoTo EternaCity_Script_0C45

EternaCity_Script_0A55:
    Call EternaCity_DontFeelObligated
    GoTo EternaCity_Script_0C58

EternaCity_Script_0A61:
    Call EternaCity_NoRoomForEgg
    GoTo EternaCity_Script_0C58

EternaCity_GiveTogepiEgg:
    PlayFanfare SEQ_FANFA4_sseq
    WaitFanfare
    Message EternaCity_Text_ThatsWonderful
    Message EternaCity_Text_KeepEggInYourParty
    CloseMessage
    GiveEgg SPECIES_TOGEPI, 11
    SetVarFromValue VAR_ETERNA_CITY_STATE, 5
    Return

EternaCity_Script_0A89:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0F58
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_0F64
    WaitMovement
    GoTo EternaCity_Script_0C6B

EternaCity_Script_0AA1:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0F58
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_0F64
    WaitMovement
    GoTo EternaCity_Script_0C6B

EternaCity_Script_0AB9:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0F58
    WaitMovement
    GoTo EternaCity_Script_0C6B

EternaCity_Script_0AC9:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_CynthiaLeaveNorthSouthEast
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerWatchCynthiaLeaveEast
    WaitMovement
    GoTo EternaCity_Script_0C6B

EternaCity_DontLeaveWithoutEgg:
    Message EternaCity_Text_DontLeaveWithoutEgg
    CloseMessage
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerWalkNormalWest
    WaitMovement
    ReleaseAll
    End

EternaCity_Script_0AF4:
    BlackOutFromBattle
    ReleaseAll
    End

EternaCity_Script_0AFA:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_CynthiaNoticeAndWalkUpToPlayerZ522
    WaitMovement
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerWalkOnSpotSouth
    WaitMovement
    Return

EternaCity_Script_0B10:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_CynthiaNoticeAndWalkUpToPlayerNotZ522
    WaitMovement
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_0FC4
    WaitMovement
    Return

EternaCity_Script_0B26:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_CynthiaWalkOnSpotEastNorth
    WaitMovement
    Return

EternaCity_Script_0B32:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_CynthiaWalkOnSpotEastWest
    WaitMovement
    Return

EternaCity_Script_0B3E:
    GoToIfEq VAR_0x8004, 0x0130, EternaCity_Script_0C75
    GoToIfEq VAR_0x8004, 0x0131, EternaCity_Script_0C8D
    GoToIfEq VAR_0x8004, 0x0132, EternaCity_Script_0CA5
    End

EternaCity_Script_0B67:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_0FEC
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerWatchCynthiaLeaveAfterCutNotZ522
    WaitMovement
    GoTo EternaCity_CynthiaGiveCutEnd

EternaCity_Script_0B7F:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_1008
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerWatchCynthiaLeaveAfterCutNotZ522
    WaitMovement
    GoTo EternaCity_CynthiaGiveCutEnd

EternaCity_Script_0B97:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_CynthiaLeaveAfterCutZ525
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerWatchCynthiaLeaveAfterCutNotZ522
    WaitMovement
    GoTo EternaCity_CynthiaGiveCutEnd

EternaCity_Script_0BAF:
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalWalkInFrontOfPlayerZ523
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerFaceRivalZ523
    WaitMovement
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalWalkToStatueZ523Or525
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerWalkToStatueZ523
    WaitMovement
    GoTo EternaCity_Script_0CCB

EternaCity_Script_0BD9:
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalWalkInFrontOfPlayerZ524
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerFaceRivalZ524
    WaitMovement
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalWalkToStatueZ524
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerWalkToStatueZ524
    WaitMovement
    GoTo EternaCity_Script_0CCB

EternaCity_Script_0C03:
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalWalkInFrontOfPlayerZ525
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerFaceRivalZ525
    WaitMovement
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalWalkToStatueZ523Or525
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerWalkToStatueZ525
    WaitMovement
    GoTo EternaCity_Script_0CCB

EternaCity_Script_0C2D:
    Call EternaCity_DontFeelObligated
    GoTo EternaCity_Script_0C45

EternaCity_Script_0C39:
    Call EternaCity_NoRoomForEgg
    GoTo EternaCity_Script_0C45

EternaCity_Script_0C45:
    ReleaseAll
    End

EternaCity_DontFeelObligated:
    Message EternaCity_Text_DontFeelObligated
    WaitButton
    CloseMessage
    SetVarFromValue VAR_ETERNA_CITY_STATE, 4
    Return

EternaCity_Script_0C58:
    ReleaseAll
    End

EternaCity_NoRoomForEgg:
    SetVarFromValue VAR_ETERNA_CITY_STATE, 4
    Message EternaCity_Text_NoRoomForEgg
    WaitButton
    CloseMessage
    Return

EternaCity_Script_0C6B:
    RemoveObject LOCALID_CYNTHIA
    GoTo EternaCity_Script_0C58

EternaCity_Script_0C75:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_CynthiaLeaveAfterCutX304
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_10E8
    WaitMovement
    GoTo EternaCity_CynthiaGiveCutEnd

EternaCity_Script_0C8D:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_CynthiaLeaveAfterCutX305
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_10E8
    WaitMovement
    GoTo EternaCity_CynthiaGiveCutEnd

EternaCity_Script_0CA5:
    ApplyMovement LOCALID_CYNTHIA, EternaCity_Movement_CynthiaLeaveAfterCutX306
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_10E8
    WaitMovement
    GoTo EternaCity_CynthiaGiveCutEnd

EternaCity_CynthiaGiveCutEnd:
    RemoveObject LOCALID_CYNTHIA
    SetVarFromValue VAR_ETERNA_CITY_STATE, 2
    ReleaseAll
    End

EternaCity_Script_0CCB:
    BufferRivalName 0
    Message EternaCity_Text_WhatThe
    CloseMessage
    CallCommonScript CommonScript_FadeToDefaultMusic_2
    ScrCmd_32E
    ScrCmd_332
    AddFreeCamera 0x0143, 0x020C
    ApplyMovement LOCALID_CAMERA, EternaCity_Movement_CameraPanEast
    WaitMovement
    Message EternaCity_Text_SoThisIsEternasStatue
    CloseMessage
    WaitTime 15, VAR_0x800C
    ApplyMovement LOCALID_CYRUS, EternaCity_Movement_CyrusWalkToPlayer
    ApplyMovement LOCALID_CAMERA, EternaCity_Movement_CameraPanWest
    WaitMovement
    RestoreCamera
    Message EternaCity_Text_PardonMeStandAside
    CloseMessage
    ApplyMovement LOCALID_CYRUS, EternaCity_Movement_CyrusLeave
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalWatchCyrusLeave
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_PlayerMoveAsideAndWatchCyrusLeave
    WaitMovement
    RemoveObject LOCALID_CYRUS
    WaitTime 35, VAR_0x800C
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalFacePlayer
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_1160
    WaitMovement
    BufferRivalName 0
    Message EternaCity_Text_GoCheckOutStatueSeeYou
    CloseMessage
    ApplyMovement LOCALID_RIVAL, EternaCity_Movement_RivalLeave
    ApplyMovement LOCALID_PLAYER, EternaCity_Movement_1170
    WaitMovement
    RemoveObject LOCALID_RIVAL
    SetVarFromValue VAR_ETERNA_CITY_STATE, 1
    ReleaseAll
    End

    .balign 4, 0


EternaCity_Movement_0D70:
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_0D78:
    WalkNormalNorth
    EndMovement

EternaCity_Movement_BugCatcher2FaceSouth:
    FaceSouth
    EndMovement

EternaCity_Movement_PlayerFaceNorth:
    FaceNorth
    EndMovement

EternaCity_Movement_0D90:
    EmoteExclamationMark
    EndMovement

EternaCity_Movement_0D98:
    WalkOnSpotNormalNorth
    EndMovement

EternaCity_Movement_0DA0:
    WalkNormalNorth
    EndMovement

EternaCity_Movement_PokemonBreederFBlockExitSouthX303:
    WalkOnSpotFastEast
    EmoteExclamationMark
    Delay4
    EndMovement

EternaCity_Movement_PokemonBreederFBlockExitSouthX304:
    WalkOnSpotFastEast
    EmoteExclamationMark
    Delay4
    WalkNormalEast
    EndMovement

EternaCity_Movement_PokemonBreederFBlockExitSouthX305:
    WalkOnSpotFastEast
    EmoteExclamationMark
    Delay4
    WalkNormalEast 2
    EndMovement

EternaCity_Movement_PokemonBreederFBlockExitSouthX306:
    WalkOnSpotFastEast
    EmoteExclamationMark
    Delay4
    WalkNormalEast 3
    EndMovement

EternaCity_Movement_PokemonBreederFBlockExitSouthX307:
    WalkOnSpotFastEast
    EmoteExclamationMark
    Delay4
    WalkNormalEast 4
    EndMovement

EternaCity_Movement_PokemonBreederFMoveBackX304:
    WalkNormalWest
    WalkOnSpotFastEast
    EndMovement

EternaCity_Movement_PokemonBreederFMoveBackX305:
    WalkNormalWest 2
    WalkOnSpotFastEast
    EndMovement

EternaCity_Movement_PokemonBreederFMoveBackX306:
    WalkNormalWest 3
    WalkOnSpotFastEast
    EndMovement

EternaCity_Movement_PokemonBreederFMoveBackX307:
    WalkNormalWest 4
    WalkOnSpotFastEast
    EndMovement

EternaCity_Movement_BugCatcher2BlockExitWestZ532:
    FaceSouth
    EmoteExclamationMark
    EndMovement

EternaCity_Movement_BugCatcher2BlockExitWestZ533:
    FaceSouth
    EmoteExclamationMark
    WalkNormalSouth
    EndMovement

EternaCity_Movement_BugCatcher2BlockExitWestZ534:
    FaceSouth
    EmoteExclamationMark
    WalkNormalSouth 2
    EndMovement

EternaCity_Movement_BugCatcher2PushPlayerAndMoveBackZ532:
    WalkNormalSouth
    WalkNormalNorth
    WalkOnSpotNormalSouth
    EndMovement

EternaCity_Movement_PlayerGetPushedBack:
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_BugCatcher2PushPlayerAndMoveBackZ533:
    WalkNormalSouth
    WalkNormalNorth 2
    WalkOnSpotNormalSouth
    EndMovement

EternaCity_Movement_BugCatcher2PushPlayerAndMoveBackZ534:
    WalkNormalSouth
    WalkNormalNorth 3
    WalkOnSpotNormalSouth
    EndMovement

EternaCity_Movement_RivalRunIntoPlayerZ523:
    WalkFastNorth 10
    WalkFastEast 4
    EndMovement

EternaCity_Movement_PlayerGetPushedByRivalZ523:
    Delay4 10
    Delay2
    Delay1
    LockDir
    WalkFastEast
    UnlockDir
    FaceWest
    EndMovement

EternaCity_Movement_RivalRunIntoPlayerZ524:
    WalkFastNorth 9
    WalkFastEast 4
    EndMovement

EternaCity_Movement_PlayerGetPushedByRivalZ524:
    Delay4 9
    Delay2
    Delay1
    LockDir
    WalkFastEast
    UnlockDir
    FaceWest
    EndMovement

EternaCity_Movement_RivalRunIntoPlayerZ525:
    WalkFastNorth 8
    WalkFastEast 4
    EndMovement

EternaCity_Movement_PlayerGetPushedByRivalZ525:
    Delay4 8
    Delay2
    Delay1
    LockDir
    WalkFastEast
    UnlockDir
    FaceWest
    EndMovement

EternaCity_Movement_0F24:
    WalkOnSpotNormalEast
    EndMovement

EternaCity_Movement_CynthiaNoticeAndWalkUpToPlayer:
    WalkNormalNorth 3
    EmoteExclamationMark
    WalkNormalNorth 5
    WalkNormalEast 2
    WalkNormalEast
    EndMovement

EternaCity_Movement_0F44:
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_0F4C:
    WalkNormalWest 3
    WalkNormalSouth 9
    EndMovement

EternaCity_Movement_0F58:
    WalkNormalWest 3
    WalkNormalSouth 9
    EndMovement

EternaCity_Movement_0F64:
    Delay8
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_CynthiaLeaveNorthSouthEast:
    WalkNormalSouth
    WalkNormalWest 3
    WalkNormalSouth 8
    EndMovement

EternaCity_Movement_PlayerWatchCynthiaLeaveEast:
    Delay8 2
    Delay4
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_PlayerWalkNormalWest:
    WalkNormalWest
    EndMovement

EternaCity_Movement_CynthiaNoticeAndWalkUpToPlayerZ522:
    WalkNormalWest 4
    EmoteExclamationMark
    WalkNormalWest 5
    WalkNormalNorth
    EndMovement

EternaCity_Movement_PlayerWalkOnSpotSouth:
    WalkOnSpotNormalSouth
    EndMovement

EternaCity_Movement_CynthiaNoticeAndWalkUpToPlayerNotZ522:
    WalkNormalWest 4
    EmoteExclamationMark
    WalkNormalWest 4
    EndMovement

EternaCity_Movement_0FC4:
    WalkOnSpotNormalEast
    EndMovement

EternaCity_Movement_CynthiaWalkOnSpotEastNorth:
    WalkOnSpotNormalEast
    Delay8 2
    WalkOnSpotNormalNorth
    EndMovement

EternaCity_Movement_CynthiaWalkOnSpotEastWest:
    WalkOnSpotNormalEast
    Delay8 2
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_0FEC:
    WalkNormalSouth
    WalkNormalWest 6
    WalkNormalSouth 10
    EndMovement

EternaCity_Movement_PlayerWatchCynthiaLeaveAfterCutNotZ522:
    Delay8 2
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_1008:
    WalkNormalSouth
    WalkNormalWest 6
    WalkNormalSouth 10
    EndMovement

EternaCity_Movement_CynthiaLeaveAfterCutZ525:
    WalkNormalNorth
    WalkNormalWest 6
    WalkNormalSouth 11
    EndMovement

EternaCity_Movement_RivalWalkInFrontOfPlayerZ523:
    WalkNormalSouth
    WalkNormalEast
    WalkOnSpotNormalNorth
    EndMovement

EternaCity_Movement_PlayerFaceRivalZ523:
    Delay8
    Delay4
    WalkOnSpotNormalSouth
    EndMovement

EternaCity_Movement_RivalWalkToStatueZ523Or525:
    WalkNormalEast 19
    EndMovement

EternaCity_Movement_PlayerWalkToStatueZ523:
    WalkNormalSouth
    WalkNormalEast 18
    WalkNormalSouth
    WalkNormalEast
    EndMovement

EternaCity_Movement_RivalWalkInFrontOfPlayerZ524:
    WalkNormalSouth
    WalkNormalEast 2
    WalkNormalNorth
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_PlayerFaceRivalZ524:
    Delay8
    Delay4
    WalkOnSpotNormalSouth
    Delay4
    WalkOnSpotNormalEast
    EndMovement

EternaCity_Movement_RivalWalkToStatueZ524:
    WalkNormalEast 18
    EndMovement

EternaCity_Movement_PlayerWalkToStatueZ524:
    WalkNormalEast 18
    WalkNormalSouth
    WalkNormalEast
    EndMovement

EternaCity_Movement_RivalWalkInFrontOfPlayerZ525:
    WalkNormalNorth
    WalkNormalEast
    WalkOnSpotNormalSouth
    EndMovement

EternaCity_Movement_PlayerFaceRivalZ525:
    Delay8
    Delay4
    WalkOnSpotNormalNorth
    EndMovement

EternaCity_Movement_PlayerWalkToStatueZ525:
    WalkNormalNorth
    WalkNormalEast 18
    WalkNormalSouth
    WalkNormalEast
    EndMovement

EternaCity_Movement_CynthiaLeaveAfterCutX304:
    WalkNormalWest 5
    WalkNormalSouth 10
    EndMovement

EternaCity_Movement_10E8:
    Delay8
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_CynthiaLeaveAfterCutX305:
    WalkNormalWest 6
    WalkNormalSouth 10
    EndMovement

EternaCity_Movement_CynthiaLeaveAfterCutX306:
    WalkNormalWest 7
    WalkNormalSouth 10
    EndMovement

EternaCity_Movement_CameraPanEast:
    WalkNormalEast 4
    EndMovement

EternaCity_Movement_CyrusWalkToPlayer:
    WalkNormalWest 3
    WalkNormalNorth
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_CameraPanWest:
    WalkNormalWest 4
    EndMovement

EternaCity_Movement_CyrusLeave:
    Delay8 2
    WalkNormalWest 14
    EndMovement

EternaCity_Movement_RivalWatchCyrusLeave:
    Delay8 3
    WalkOnSpotFastWest
    EndMovement

EternaCity_Movement_PlayerMoveAsideAndWatchCyrusLeave:
    WalkNormalSouth
    WalkOnSpotNormalEast
    Delay8 2
    WalkOnSpotNormalWest
    EndMovement

EternaCity_Movement_RivalFacePlayer:
    WalkFastSouth
    EndMovement

EternaCity_Movement_1160:
    WalkOnSpotNormalNorth
    EndMovement

EternaCity_Movement_RivalLeave:
    WalkFastWest 12
    EndMovement

EternaCity_Movement_1170:
    Delay8
    WalkOnSpotNormalWest
    EndMovement
