#include "macros/scrcmd.inc"
#include "res/text/bank/menu_entries.h"
#include "res/text/bank/pal_park_lobby.h"
#include "res/field/maps/locals/pal_park_lobby.h"
#include "constants/pokemon.h"
#include "constants/versions.h"

    ScriptEntry PalParkLobby_OnTransition
    ScriptEntry PalParkLobby_Worker
    ScriptEntry PalParkLobby_OnFrame_TallyScore
    ScriptEntry PalParkLobby_Record_Unused
    ScriptEntry PalParkLobby_Reserved5
    ScriptEntry PalParkLobby_Reserved6
    ScriptEntry PalParkLobby_Reserved7
    ScriptEntry PalParkLobby_ComplaintsLady
    ScriptEntry PalParkLobby_RecordGuy
    ScriptEntry PalParkLobby_OnFrame_ProfOak
    ScriptEntry PalParkLobby_PoketchAppLady
    ScriptEntry PalParkLobby_OnFrame_ExitPalPark
    ScriptEntry PalParkLobby_GBASlotGiftLady
    ScriptEntry PalParkLobby_ShowWatcherBoy
    ScriptEntry PalParkLobby_Dad
    ScriptEntry PalParkLobby_Daughter
    ScriptEntryEnd


PalParkLobby_OnTransition:
    ClearFlag FLAG_ALT_MUSIC_PAL_PARK
    SetFlag FLAG_FIRST_ARRIVAL_POKE_PARK_FRONT_GATE
    CompareVarToValue VAR_PAL_PARK_STATE, 0
    GoToIf 5, PalParkLobby_SetWorkerPosAndDir
    End

PalParkLobby_Worker:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Worker_PlayerMale
    GoTo PalParkLobby_Worker_PlayerFemale

    LockAll
    SetVarFromValue VAR_PAL_PARK_STATE, 0
    ApplyMovement LOCALID_PLAYER, PalParkLobby_Movement_PlayerExitPalPark
    WaitMovement
    ApplyMovement LOCALID_WORKER, PalParkLobby_Movement_WorkerMoveBack
    WaitMovement
    ReleaseAll
    End

PalParkLobby_OnFrame_ExitPalPark:
    LockAll
    SetVarFromValue VAR_PAL_PARK_STATE, 0
    ApplyMovement LOCALID_PLAYER, PalParkLobby_Movement_PlayerExitPalPark
    WaitMovement
    ApplyMovement LOCALID_WORKER, PalParkLobby_Movement_WorkerMoveBack
    WaitMovement
    ReleaseAll
    End

PalParkLobby_OnFrame_TallyScore:
    LockAll
    SetVarFromValue VAR_PAL_PARK_STATE, 0
    ApplyMovement LOCALID_PLAYER, PalParkLobby_Movement_PlayerWalkToWorker
    WaitMovement
    CalcCatchingShowPoints 0, VAR_RESULT
    BufferNumber 0, 0x800C
    CalcCatchingShowPoints 1, VAR_RESULT
    BufferNumber 1, 0x800C
    CalcCatchingShowPoints 2, VAR_RESULT
    BufferNumber 2, 0x800C
    CalcCatchingShowPoints 3, VAR_RESULT
    BufferNumber 3, 0x800C
    Message PalParkLobby_Text_AllSixPokemonCaught
    CalcCatchingShowPoints 3, VAR_RESULT
    CompareVarToVar 0x800C, 0x40E0
    GoToIf 2, PalParkLobby_Worker_RecordBroken
    Message PalParkLobby_Text_DecentRecord
    Call PalParkLobby_Worker_SetPrize
    GoTo PalParkLobby_Worker_AskStoreCaughtMon

    NPCMessage PalParkLobby_Text_CurrentRecordHolder
    End

PalParkLobby_Record_Unused:
    NPCMessage PalParkLobby_Text_CurrentRecordHolder
    End

PalParkLobby_Reserved5:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    GoToIfEq VAR_RESULT, 2, PalParkLobby_Script_064E
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_0659
    GoTo PalParkLobby_Script_0664

    BufferPlayerName 0
    NPCMessage PalParkLobby_Text_DaughterIsBigFan
    End

PalParkLobby_Reserved6:
    BufferPlayerName 0
    NPCMessage PalParkLobby_Text_DaughterIsBigFan
    End

PalParkLobby_Reserved7:
    NPCMessage PalParkLobby_Text_RareAndExoticPokemon
    End

PalParkLobby_ComplaintsLady:
    NPCMessage PalParkLobby_Text_RarePokemonTakeLonger
    End

PalParkLobby_RecordGuy:
    Call PalParkLobby_BufferRecord
    NPCMessage PalParkLobby_Text_CurrentRecordHolder
    End

PalParkLobby_OnFrame_ProfOak:
    LockAll
    SetVarFromValue VAR_CATCHING_SHOW_RECORD, 0x07D0
    ApplyMovement LOCALID_PROF_OAK, PalParkLobby_Movement_0F14
    WaitMovement
    CallCommonScript CommonScript_SetRivalBGM
    GetPlayerGender VAR_MAP_LOCAL_0x00
    BufferPlayerName 0
    GoToIfEq VAR_MAP_LOCAL_0x00, 0, PalParkLobby_Script_0686
    GoTo PalParkLobby_Script_068C

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq VAR_MAP_LOCAL_0x0A, 1, PalParkLobby_PoketchAppLady_JustReceivedKitchenTimer
    GoToIfEq VAR_MAP_LOCAL_0x0A, 2, PalParkLobby_PoketchAppLady_JustReceivedColorChanger
    CheckPoketchAppRegistered 21, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_06B2
    Message PalParkLobby_Text_PalParkIsScintillating
    Message PalParkLobby_Text_NeverSeenPokemon
    CheckPoketchAppRegistered 20, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PalParkLobby_PoketchAppLady_CheckKecleon
    Message PalParkLobby_Text_PokemonThatJustEatsAndSleeps
    CheckPartyHasSpecies VAR_RESULT, SPECIES_SNORLAX
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_06EE
    Message PalParkLobby_Text_ShowSnorlaxForApp
    SetVarFromValue VAR_0x8004, 20
    CallCommonScript CommonScript_ObtainPoketchApp
    WaitButton
    SetVarFromValue VAR_MAP_LOCAL_0x0A, 1
    CloseMessage
    ReleaseAll
    End

PalParkLobby_PoketchAppLady:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq VAR_MAP_LOCAL_0x0A, 1, PalParkLobby_PoketchAppLady_JustReceivedKitchenTimer
    GoToIfEq VAR_MAP_LOCAL_0x0A, 2, PalParkLobby_PoketchAppLady_JustReceivedColorChanger
    CheckPoketchAppRegistered 21, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_06B2
    Message PalParkLobby_Text_PalParkIsScintillating
    Message PalParkLobby_Text_NeverSeenPokemon
    CheckPoketchAppRegistered 20, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PalParkLobby_PoketchAppLady_CheckKecleon
    Message PalParkLobby_Text_PokemonThatJustEatsAndSleeps
    CheckPartyHasSpecies VAR_RESULT, SPECIES_SNORLAX
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_06EE
    Message PalParkLobby_Text_ShowSnorlaxForApp
    SetVarFromValue VAR_0x8004, 20
    CallCommonScript CommonScript_ObtainPoketchApp
    WaitButton
    SetVarFromValue VAR_MAP_LOCAL_0x0A, 1
    CloseMessage
    ReleaseAll
    End

PalParkLobby_GBASlotGiftLady:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq VAR_MAP_LOCAL_0x09, 1, PalParkLobby_Script_06F9
    GetGBACartridgeVersion VAR_RESULT
    GoToIfEq VAR_RESULT, 4, PalParkLobby_GBASlotGiftLady_FireRed
    GoToIfEq VAR_RESULT, 5, PalParkLobby_GBASlotGiftLady_LeafGreen
    GoToIfEq VAR_RESULT, 1, PalParkLobby_GBASlotGiftLady_Sapphire
    GoToIfEq VAR_RESULT, 2, PalParkLobby_GBASlotGiftLady_Ruby
    GoToIfEq VAR_RESULT, 3, PalParkLobby_GBASlotGiftLady_Emerald
    GoTo PalParkLobby_Script_07BE

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    ClearFlag FLAG_HIDE_ETERNA_CITY_SOUTH_HOUSE_PROF_OAK
    BufferPlayerName 0
    Message PalParkLobby_Text_Imported_076
    CloseMessage
    FacePlayer
    ApplyMovement LOCALID_YOUNGSTER, PalParkLobby_Movement_0F24
    WaitMovement
    Message PalParkLobby_Text_Imported_077
    CloseMessage
    ApplyMovement LOCALID_YOUNGSTER, PalParkLobby_Movement_0F2C
    WaitMovement
    WaitTime 30, VAR_RESULT
    Message PalParkLobby_Text_Imported_079
    CloseMessage
    WaitTime 30, VAR_RESULT
    FacePlayer
    Message PalParkLobby_Text_Imported_078
    CloseMessage
    ApplyMovement LOCALID_YOUNGSTER, PalParkLobby_Movement_0F2C
    WaitMovement
    WaitTime 30, VAR_RESULT
    Message PalParkLobby_Text_Imported_080
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    WaitTime 30, VAR_RESULT
    FacePlayer
    Message PalParkLobby_Text_Imported_081
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_YOUNGSTER
    SetFlag FLAG_UNK_0x0A0B
    WaitTime 15, VAR_RESULT
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

PalParkLobby_ShowWatcherBoy:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    ClearFlag FLAG_HIDE_ETERNA_CITY_SOUTH_HOUSE_PROF_OAK
    BufferPlayerName 0
    Message PalParkLobby_Text_Imported_076
    CloseMessage
    FacePlayer
    ApplyMovement LOCALID_YOUNGSTER, PalParkLobby_Movement_0F24
    WaitMovement
    Message PalParkLobby_Text_Imported_077
    CloseMessage
    ApplyMovement LOCALID_YOUNGSTER, PalParkLobby_Movement_0F2C
    WaitMovement
    WaitTime 30, VAR_RESULT
    Message PalParkLobby_Text_Imported_079
    CloseMessage
    WaitTime 30, VAR_RESULT
    FacePlayer
    Message PalParkLobby_Text_Imported_078
    CloseMessage
    ApplyMovement LOCALID_YOUNGSTER, PalParkLobby_Movement_0F2C
    WaitMovement
    WaitTime 30, VAR_RESULT
    Message PalParkLobby_Text_Imported_080
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlaySE SEQ_SE_DP_PINPON_sseq
    WaitSE SEQ_SE_DP_PINPON_sseq
    WaitTime 30, VAR_RESULT
    FacePlayer
    Message PalParkLobby_Text_Imported_081
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_YOUNGSTER
    SetFlag FLAG_UNK_0x0A0B
    WaitTime 15, VAR_RESULT
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

PalParkLobby_Dad:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfUnset FLAG_UNK_0x0A0B, PalParkLobby_Script_07C9
    GetPlayerDir VAR_RESULT
    CallIfEq VAR_RESULT, 3, PalParkLobby_Script_07E0
    GoTo PalParkLobby_Script_07EC

    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfUnset FLAG_UNK_0x0A0B, PalParkLobby_Script_0843
    GetPlayerDir VAR_RESULT
    CallIfEq VAR_RESULT, 0, PalParkLobby_Script_085A
    CallIfEq VAR_RESULT, 2, PalParkLobby_Script_0866
    GoTo PalParkLobby_Script_07EC

    SetObjectEventPos LOCALID_WORKER, 8, 9
    SetObjectEventDir LOCALID_WORKER, DIR_WEST
    End

PalParkLobby_Daughter:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfUnset FLAG_UNK_0x0A0B, PalParkLobby_Script_0843
    GetPlayerDir VAR_RESULT
    CallIfEq VAR_RESULT, 0, PalParkLobby_Script_085A
    CallIfEq VAR_RESULT, 2, PalParkLobby_Script_0866
    GoTo PalParkLobby_Script_07EC

    SetObjectEventPos LOCALID_WORKER, 8, 9
    SetObjectEventDir LOCALID_WORKER, DIR_WEST
    End

PalParkLobby_SetWorkerPosAndDir:
    SetObjectEventPos LOCALID_WORKER, 8, 9
    SetObjectEventDir LOCALID_WORKER, DIR_WEST
    End

PalParkLobby_Worker_PlayerMale:
    GoToIfSet FLAG_TALKED_TO_PAL_PARK_LOBBY_RECEPTIONIST, PalParkLobby_Worker_Greeting_PlayerMale
    SetFlag FLAG_TALKED_TO_PAL_PARK_LOBBY_RECEPTIONIST
    BufferPlayerName 0
    Message PalParkLobby_Text_WelcomeToPalPark_PlayerMale
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_087E
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_0887
    End

PalParkLobby_Worker_PlayerFemale:
    GoToIfSet FLAG_TALKED_TO_PAL_PARK_LOBBY_RECEPTIONIST, PalParkLobby_Worker_Greeting_PlayerFemale
    SetFlag FLAG_TALKED_TO_PAL_PARK_LOBBY_RECEPTIONIST
    BufferPlayerName 0
    Message PalParkLobby_Text_WelcomeToPalPark_PlayerFemale
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_087E
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_0887
    End

PalParkLobby_Worker_RecordBroken:
    Message PalParkLobby_Text_OutstandingRecord
    Call PalParkLobby_Worker_SetPrize
    CalcCatchingShowPoints 3, VAR_CATCHING_SHOW_RECORD
    GoTo PalParkLobby_Worker_AskStoreCaughtMon

PalParkLobby_Worker_SetPrize:
    CalcCatchingShowPoints 3, VAR_RESULT
    CompareVarToValue VAR_RESULT, 0x0BB8
    CallIf 0, PalParkLobby_Script_089E
    CompareVarToValue VAR_RESULT, 0x0CE4
    CallIf 0, PalParkLobby_Script_0914
    CompareVarToValue VAR_RESULT, 0x0DAC
    CallIf 0, PalParkLobby_Script_0963
    CompareVarToValue VAR_RESULT, 0x2710
    CallIf 0, PalParkLobby_Script_09CC
    Return

PalParkLobby_Worker_AskStoreCaughtMon:
    Message PalParkLobby_Text_AskStoreCaughtMon
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Worker_StoreCaughtMon
    Message PalParkLobby_Text_AskRedoCatchingShow
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Worker_DontStoreCaughtMon
    GoTo PalParkLobby_Worker_AskStoreCaughtMon

PalParkLobby_Script_064E:
    Message PalParkLobby_Text_IHopeYouDoBetter
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Script_0659:
    Message PalParkLobby_Text_YourCatchingShowWasFantastic
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Script_0664:
    Message PalParkLobby_Text_CameToSeeCatchingShow
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_BufferRecord:
    GoToIfEq VAR_CATCHING_SHOW_RECORD, 0x07D0, PalParkLobby_Script_0A47
    BufferPlayerName 1
    BufferNumber 2, 0x40E0
    Return

PalParkLobby_Script_0686:
    GoTo PalParkLobby_Script_0A51

PalParkLobby_Script_068C:
    GoTo PalParkLobby_Script_0A51

PalParkLobby_PoketchAppLady_JustReceivedKitchenTimer:
    BufferPoketchAppName 0, 20
    Message PalParkLobby_Text_KitchenTimerMakesYouCook
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_PoketchAppLady_JustReceivedColorChanger:
    BufferPoketchAppName 0, 21
    Message PalParkLobby_Text_ColorsChangeMood
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Script_06B2:
    Message PalParkLobby_Text_AreYouTakingChallenge
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_PoketchAppLady_CheckKecleon:
    Message PalParkLobby_Text_PokemonThatChangesColor
    CheckPartyHasSpecies VAR_RESULT, SPECIES_KECLEON
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_06EE
    Message PalParkLobby_Text_ShowKecleonForApp
    SetVarFromValue VAR_0x8004, 21
    CallCommonScript CommonScript_ObtainPoketchApp
    WaitButton
    SetVarFromValue VAR_MAP_LOCAL_0x0A, 2
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Script_06EE:
    Message PalParkLobby_Text_WhatWasPokemonsName
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Script_06F9:
    Message PalParkLobby_Text_CatchingShowsAndContests
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_GBASlotGiftLady_FireRed:
    SetVarFromValue VAR_0x8004, 97
    SetVarFromValue VAR_0x8005, 1
    CanFitAccessory 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_07BE
    Message PalParkLobby_Text_MustCrownYou
    GoTo PalParkLobby_GBASlotGiftLady_GiveAccessory

PalParkLobby_GBASlotGiftLady_LeafGreen:
    SetVarFromValue VAR_0x8004, 98
    SetVarFromValue VAR_0x8005, 1
    CanFitAccessory 0x8004, 0x8005, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_07BE
    Message PalParkLobby_Text_CompelledToGiveTiara
    GoTo PalParkLobby_GBASlotGiftLady_GiveAccessory

PalParkLobby_GBASlotGiftLady_Sapphire:
    SetVarFromValue VAR_0x8004, 14
    CheckBackdrop 0x8004, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_07BE
    Message PalParkLobby_Text_TakeThisSeafloorBackdrop
    GoTo PalParkLobby_GBASlotGiftLady_GiveBackdrop

PalParkLobby_GBASlotGiftLady_Ruby:
    SetVarFromValue VAR_0x8004, 15
    CheckBackdrop 0x8004, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_07BE
    Message PalParkLobby_Text_TakeThisUndergroundBackdrop
    GoTo PalParkLobby_GBASlotGiftLady_GiveBackdrop

PalParkLobby_GBASlotGiftLady_Emerald:
    SetVarFromValue VAR_0x8004, 16
    CheckBackdrop 0x8004, VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_07BE
    Message PalParkLobby_Text_TakeThisSkyBackdrop
    GoTo PalParkLobby_GBASlotGiftLady_GiveBackdrop

PalParkLobby_Script_07BE:
    Message PalParkLobby_Text_ClashTrainerAndPokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Script_07C9:
    FacePlayer
    Message PalParkLobby_Text_Imported_082
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_POKEFAN_M, PalParkLobby_Movement_0F34
    WaitMovement
    ReleaseAll
    End

PalParkLobby_Script_07E0:
    ApplyMovement LOCALID_PLAYER, PalParkLobby_Movement_0F3C
    WaitMovement
    Return

PalParkLobby_Script_07EC:
    ApplyMovement LOCALID_LASS_2, PalParkLobby_Movement_0F4C
    ApplyMovement LOCALID_POKEFAN_M, PalParkLobby_Movement_0F4C
    WaitMovement
    GoToIfSet FLAG_DEFEATED_TRAINER_CHERYL_BATTLEGROUND, PalParkLobby_Script_0AB0
    Message PalParkLobby_Text_Imported_084
    CloseMessage
    ApplyMovement LOCALID_LASS_2, PalParkLobby_Movement_0F54
    WaitMovement
    Message PalParkLobby_Text_Imported_085
    CloseMessage
    ApplyMovement LOCALID_POKEFAN_M, PalParkLobby_Movement_0FB8
    WaitMovement
    Message PalParkLobby_Text_Imported_086
    CloseMessage
    ApplyMovement LOCALID_POKEFAN_M, PalParkLobby_Movement_0FC0
    WaitMovement
    Message PalParkLobby_Text_Imported_087
    SetFlag FLAG_DEFEATED_TRAINER_CHERYL_BATTLEGROUND
    GoTo PalParkLobby_Script_0AB0

PalParkLobby_Script_0843:
    FacePlayer
    Message PalParkLobby_Text_Imported_083
    WaitButton
    CloseMessage
    ApplyMovement LOCALID_LASS_2, PalParkLobby_Movement_0F34
    WaitMovement
    ReleaseAll
    End

PalParkLobby_Script_085A:
    ApplyMovement LOCALID_PLAYER, PalParkLobby_Movement_0F5C
    WaitMovement
    Return

PalParkLobby_Script_0866:
    ApplyMovement LOCALID_PLAYER, PalParkLobby_Movement_0F68
    WaitMovement
    Return

PalParkLobby_Worker_Greeting_PlayerMale:
    BufferPlayerName 0
    Message PalParkLobby_Text_Greeting_PlayerMale
    GoTo PalParkLobby_Worker_OpenCatchingShowMenu

PalParkLobby_Script_087E:
    Message PalParkLobby_Text_LetMeExplainPalPark
    GoTo PalParkLobby_Script_0B32

PalParkLobby_Script_0887:
    Message PalParkLobby_Text_AwwThatsTooBad
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Worker_Greeting_PlayerFemale:
    BufferPlayerName 0
    Message PalParkLobby_Text_Greeting_PlayerFemale
    GoTo PalParkLobby_Worker_OpenCatchingShowMenu

PalParkLobby_Script_089E:
    GetRandom VAR_0x8006, 8
    CallIfEq VAR_0x8006, 0, PalParkLobby_Script_0B79
    CallIfEq VAR_0x8006, 1, PalParkLobby_Script_0B81
    CallIfEq VAR_0x8006, 2, PalParkLobby_Script_0B89
    CallIfEq VAR_0x8006, 3, PalParkLobby_Script_0B91
    CallIfEq VAR_0x8006, 4, PalParkLobby_Script_0B99
    CallIfEq VAR_0x8006, 5, PalParkLobby_Script_0BA1
    CallIfEq VAR_0x8006, 6, PalParkLobby_Script_0BA9
    CallIfEq VAR_0x8006, 7, PalParkLobby_Script_0BB1
    Call PalParkLobby_Worker_CheckIfCanGivePrize
    Return

PalParkLobby_Script_0914:
    GetRandom VAR_0x8006, 5
    CallIfEq VAR_0x8006, 0, PalParkLobby_Script_0BD6
    CallIfEq VAR_0x8006, 1, PalParkLobby_Script_0BDE
    CallIfEq VAR_0x8006, 2, PalParkLobby_Script_0BE6
    CallIfEq VAR_0x8006, 3, PalParkLobby_Script_0BEE
    CallIfEq VAR_0x8006, 4, PalParkLobby_Script_0BF6
    Call PalParkLobby_Worker_CheckIfCanGivePrize
    Return

PalParkLobby_Script_0963:
    GetRandom VAR_0x8006, 7
    CallIfEq VAR_0x8006, 0, PalParkLobby_Script_0BFE
    CallIfEq VAR_0x8006, 1, PalParkLobby_Script_0C06
    CallIfEq VAR_0x8006, 2, PalParkLobby_Script_0C0E
    CallIfEq VAR_0x8006, 3, PalParkLobby_Script_0C16
    CallIfEq VAR_0x8006, 4, PalParkLobby_Script_0C1E
    CallIfEq VAR_0x8006, 5, PalParkLobby_Script_0C26
    CallIfEq VAR_0x8006, 6, PalParkLobby_Script_0C2E
    Call PalParkLobby_Worker_CheckIfCanGivePrize
    Return

PalParkLobby_Script_09CC:
    GetRandom VAR_0x8006, 6
    CallIfEq VAR_0x8006, 0, PalParkLobby_Script_0C36
    CallIfEq VAR_0x8006, 1, PalParkLobby_Script_0C3E
    CallIfEq VAR_0x8006, 2, PalParkLobby_Script_0C46
    CallIfEq VAR_0x8006, 3, PalParkLobby_Script_0C4E
    CallIfEq VAR_0x8006, 4, PalParkLobby_Script_0C56
    CallIfEq VAR_0x8006, 5, PalParkLobby_Script_0C5E
    Call PalParkLobby_Worker_CheckIfCanGivePrize
    Return

PalParkLobby_Worker_StoreCaughtMon:
    MoveCatchingShowMonsToPCBoxes
    Message PalParkLobby_Text_PokemonHaveBeenBoxed
    Message PalParkLobby_Text_ComeSeeUsAgain
    WaitABPress
    CloseMessage
    GoTo PalParkLobby_Worker_End

PalParkLobby_Worker_DontStoreCaughtMon:
    Message PalParkLobby_Text_GoForBetterScore
    WaitABPress
    CloseMessage
    GoTo PalParkLobby_Worker_End

PalParkLobby_Script_0A47:
    BufferRivalName 1
    BufferNumber 2, 0x40E0
    Return

PalParkLobby_Script_0A51:
    BufferPlayerName 0
    BufferRivalName 1
    Message PalParkLobby_Text_Imported_075
    CloseMessage
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_PLAYER, PalParkLobby_Movement_PlayerMoveAside
    WaitMovement
    ApplyMovement LOCALID_PROF_OAK, PalParkLobby_Movement_ProfOakLeave
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_PROF_OAK
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    SetVarFromValue VAR_PAL_PARK_LOBBY_STATE, 1
    CallCommonScript CommonScript_FadeToDefaultMusic_2
    ReleaseAll
    End

PalParkLobby_GBASlotGiftLady_GiveAccessory:
    CallCommonScript CommonScript_ObtainAccessoryWaitForConfirm
    SetVarFromValue VAR_MAP_LOCAL_0x09, 1
    CloseMessage
    ReleaseAll
    End

PalParkLobby_GBASlotGiftLady_GiveBackdrop:
    CallCommonScript CommonScript_ObtainContestBackdropWaitForConfirm
    SetVarFromValue VAR_MAP_LOCAL_0x09, 1
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Script_0AB0:
    Message PalParkLobby_Text_Imported_088
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_0C7E
    Message PalParkLobby_Text_Imported_090
    CloseMessage
    StartTrainerBattle 0x03C9, 0
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_0C89
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_0DF9
    End

PalParkLobby_Worker_OpenCatchingShowMenu:
    InitGlobalTextMenu 1, 1, 0, VAR_RESULT, 1
    AddMenuEntryImm 203, 0
    AddMenuEntryImm 204, 1
    AddMenuEntryImm 205, 2
    ShowMenu
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Worker_CheckIfCanParticipate
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_0CE9
    GoToIfEq VAR_RESULT, 2, PalParkLobby_Script_0887
    GoTo PalParkLobby_Script_0887

PalParkLobby_Script_0B32:
    InitGlobalTextMenu 1, 1, 0, VAR_RESULT, 1
    AddMenuEntryImm 198, 0
    AddMenuEntryImm 199, 1
    AddMenuEntryImm 200, 2
    AddMenuEntryImm 202, 4
    ShowMenu
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_0CF2
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_0CFB
    GoToIfEq VAR_RESULT, 2, PalParkLobby_Script_0D04
    GoTo PalParkLobby_Script_0D0D

PalParkLobby_Script_0B79:
    SetVarFromValue VAR_0x8006, 149
    Return

PalParkLobby_Script_0B81:
    SetVarFromValue VAR_0x8006, 150
    Return

PalParkLobby_Script_0B89:
    SetVarFromValue VAR_0x8006, 151
    Return

PalParkLobby_Script_0B91:
    SetVarFromValue VAR_0x8006, 152
    Return

PalParkLobby_Script_0B99:
    SetVarFromValue VAR_0x8006, 153
    Return

PalParkLobby_Script_0BA1:
    SetVarFromValue VAR_0x8006, 154
    Return

PalParkLobby_Script_0BA9:
    SetVarFromValue VAR_0x8006, 155
    Return

PalParkLobby_Script_0BB1:
    SetVarFromValue VAR_0x8006, 156
    Return

PalParkLobby_Worker_CheckIfCanGivePrize:
    CanFitItem 0x8006, 1, VAR_0x8007
    CompareVarToValue VAR_0x8007, 0
    CallIf 5, PalParkLobby_Worker_GivePrize
    SetVarFromValue VAR_RESULT, 0x2710
    Return

PalParkLobby_Script_0BD6:
    SetVarFromValue VAR_0x8006, 159
    Return

PalParkLobby_Script_0BDE:
    SetVarFromValue VAR_0x8006, 160
    Return

PalParkLobby_Script_0BE6:
    SetVarFromValue VAR_0x8006, 161
    Return

PalParkLobby_Script_0BEE:
    SetVarFromValue VAR_0x8006, 162
    Return

PalParkLobby_Script_0BF6:
    SetVarFromValue VAR_0x8006, 163
    Return

PalParkLobby_Script_0BFE:
    SetVarFromValue VAR_0x8006, 164
    Return

PalParkLobby_Script_0C06:
    SetVarFromValue VAR_0x8006, 165
    Return

PalParkLobby_Script_0C0E:
    SetVarFromValue VAR_0x8006, 166
    Return

PalParkLobby_Script_0C16:
    SetVarFromValue VAR_0x8006, 167
    Return

PalParkLobby_Script_0C1E:
    SetVarFromValue VAR_0x8006, 168
    Return

PalParkLobby_Script_0C26:
    SetVarFromValue VAR_0x8006, 157
    Return

PalParkLobby_Script_0C2E:
    SetVarFromValue VAR_0x8006, 158
    Return

PalParkLobby_Script_0C36:
    SetVarFromValue VAR_0x8006, 169
    Return

PalParkLobby_Script_0C3E:
    SetVarFromValue VAR_0x8006, 170
    Return

PalParkLobby_Script_0C46:
    SetVarFromValue VAR_0x8006, 171
    Return

PalParkLobby_Script_0C4E:
    SetVarFromValue VAR_0x8006, 172
    Return

PalParkLobby_Script_0C56:
    SetVarFromValue VAR_0x8006, 173
    Return

PalParkLobby_Script_0C5E:
    SetVarFromValue VAR_0x8006, 174
    Return

PalParkLobby_Worker_End:
    ApplyMovement LOCALID_PLAYER, PalParkLobby_Movement_PlayerLeaveCounter
    WaitMovement
    ApplyMovement LOCALID_WORKER, PalParkLobby_Movement_WorkerMoveBack
    WaitMovement
    ReleaseAll
    End

PalParkLobby_Script_0C7E:
    Message PalParkLobby_Text_Imported_089
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Script_0C89:
    ReturnToField
    LockAll
    FadeScreen 6, 3, 1, 0
    WaitFadeScreen
    HealParty
    Message PalParkLobby_Text_Imported_092
    GoTo PalParkLobby_Script_0E04

PalParkLobby_Worker_CheckIfCanParticipate:
    SetVarFromValue VAR_RESULT, 0
    GetPCBoxesFreeSlotCount VAR_RESULT
    CompareVarToValue VAR_RESULT, 6
    GoToIf 0, PalParkLobby_Script_0D7B
    SetVarFromValue VAR_RESULT, 0
    CheckHasEnoughMonForCatchingShow VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_0D86
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Worker_GiveParkBalls_PlayerMale
    GoTo PalParkLobby_Worker_GiveParkBalls_PlayerFemale

PalParkLobby_Script_0CE9:
    Message PalParkLobby_Text_IllReadManual
    GoTo PalParkLobby_Script_0B32

PalParkLobby_Script_0CF2:
    Message PalParkLobby_Text_Manual_BasicRules
    GoTo PalParkLobby_Script_0B32

PalParkLobby_Script_0CFB:
    Message PalParkLobby_Text_Manual_CatchingShow
    GoTo PalParkLobby_Script_0B32

PalParkLobby_Script_0D04:
    Message PalParkLobby_Text_Manual_StockingPokemon
    GoTo PalParkLobby_Script_0B32

PalParkLobby_Script_0D0D:
    Message PalParkLobby_Text_TakePartInCatchingShow
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, PalParkLobby_Script_0887
    SetVarFromValue VAR_RESULT, 0
    GetPCBoxesFreeSlotCount VAR_RESULT
    CompareVarToValue VAR_RESULT, 6
    GoToIf 0, PalParkLobby_Script_0D7B
    SetVarFromValue VAR_RESULT, 0
    CheckHasEnoughMonForCatchingShow VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Script_0D86
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, PalParkLobby_Worker_GiveParkBalls_PlayerMale
    GoTo PalParkLobby_Worker_GiveParkBalls_PlayerFemale

PalParkLobby_Worker_GivePrize:
    Message PalParkLobby_Text_TimeForPrize
    SetVarFromVar VAR_0x8004, 0x8006
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Return

PalParkLobby_Script_0D7B:
    Message PalParkLobby_Text_PCBoxesFilled
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Script_0D86:
    Message PalParkLobby_Text_NotEnoughPokemonMigrated
    WaitButton
    CloseMessage
    ReleaseAll
    End

PalParkLobby_Worker_GiveParkBalls_PlayerMale:
    Call PalParkLobby_BufferRecord
    BufferPlayerName 0
    Message PalParkLobby_Text_HereParkBalls_PlayerMale
    CloseMessage
    GoTo PalParkLobby_WalkInAndWarp

PalParkLobby_Worker_GiveParkBalls_PlayerFemale:
    Call PalParkLobby_BufferRecord
    BufferPlayerName 0
    Message PalParkLobby_Text_HereParkBalls_PlayerFemale
    CloseMessage
    GoTo PalParkLobby_WalkInAndWarp

PalParkLobby_WalkInAndWarp:
    ApplyMovement LOCALID_WORKER, PalParkLobby_Movement_WorkerMoveAside
    WaitMovement
    ApplyMovement LOCALID_PLAYER, PalParkLobby_Movement_PlayerEnterPalPark
    WaitMovement
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    Warp 251, 24, 47, 0
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

PalParkLobby_Script_0DF9:
    LockAll
    Message PalParkLobby_Text_Imported_091
    GoTo PalParkLobby_Script_0E04

PalParkLobby_Script_0E04:
    CloseMessage
    ApplyMovement LOCALID_POKEFAN_M, PalParkLobby_Movement_0FB8
    WaitMovement
    Message PalParkLobby_Text_Imported_093
    CloseMessage
    WaitTime 15, VAR_RESULT
    PlayFanfare 0x04CB
    Message PalParkLobby_Text_Imported_094
    CloseMessage
    WaitTime 15, VAR_RESULT
    Message PalParkLobby_Text_Imported_096
    CloseMessage
    WaitTime 15, VAR_RESULT
    PlayFanfare SEQ_EYE_MYS_sseq
    Message PalParkLobby_Text_Imported_095
    CloseMessage
    WaitTime 15, VAR_RESULT
    Message PalParkLobby_Text_Imported_097
    CloseMessage
    ApplyMovement LOCALID_POKEFAN_M, PalParkLobby_Movement_0FC0
    WaitMovement
    Message PalParkLobby_Text_Imported_098
    CloseMessage
    ApplyMovement LOCALID_POKEFAN_M, PalParkLobby_Movement_0FB8
    WaitMovement
    Message PalParkLobby_Text_Imported_099
    CloseMessage
    WaitTime 15, VAR_RESULT
    Message PalParkLobby_Text_Imported_100
    CloseMessage
    WaitTime 15, VAR_RESULT
    Message PalParkLobby_Text_Imported_104
    CloseMessage
    WaitFanfare
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    Message PalParkLobby_Text_Imported_101
    CloseMessage
    ApplyMovement LOCALID_LASS_2, PalParkLobby_Movement_0FC8
    WaitMovement
    Message PalParkLobby_Text_Imported_105
    CloseMessage
    ApplyMovement LOCALID_LASS_2, PalParkLobby_Movement_0FC0
    WaitMovement
    ApplyMovement LOCALID_POKEFAN_M, PalParkLobby_Movement_0FC0
    WaitMovement
    Message PalParkLobby_Text_Imported_102
    SetVarFromValue VAR_0x8004, 0x01C8
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message PalParkLobby_Text_Imported_103
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    RemoveObject LOCALID_LASS_2
    RemoveObject LOCALID_POKEFAN_M
    SetFlag FLAG_UNK_0x0A0C
    WaitTime 15, VAR_RESULT
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

    .balign 4, 0


PalParkLobby_Movement_PlayerExitPalPark:
    WalkNormalSouth 5
    EndMovement

PalParkLobby_Movement_WorkerMoveBack:
    WalkNormalWest
    WalkNormalSouth 2
    EndMovement

PalParkLobby_Movement_PlayerWalkToWorker:
    WalkNormalSouth 2
    WalkOnSpotFastEast
    EndMovement

PalParkLobby_Movement_0F14:
    EmoteExclamationMark
    Delay8
    WalkFastSouth 3
    EndMovement

PalParkLobby_Movement_0F24:
    EmoteExclamationMark
    EndMovement

PalParkLobby_Movement_0F2C:
    FaceNorth
    EndMovement

PalParkLobby_Movement_0F34:
    FaceNorth
    EndMovement

PalParkLobby_Movement_0F3C:
    WalkNormalSouth
    WalkNormalEast
    WalkOnSpotNormalNorth
    EndMovement

PalParkLobby_Movement_0F4C:
    FaceSouth
    EndMovement

PalParkLobby_Movement_0F54:
    WalkOnSpotNormalSouth
    EndMovement

PalParkLobby_Movement_0F5C:
    WalkNormalWest
    WalkOnSpotNormalNorth
    EndMovement

PalParkLobby_Movement_0F68:
    WalkNormalSouth
    WalkNormalWest 2
    WalkOnSpotNormalNorth
    EndMovement

PalParkLobby_Movement_PlayerMoveAside:
    WalkNormalEast
    WalkOnSpotNormalWest
    EndMovement

PalParkLobby_Movement_ProfOakLeave:
    WalkNormalSouth
    WalkOnSpotNormalSouth
    EndMovement

PalParkLobby_Movement_PlayerLeaveCounter:
    WalkNormalSouth 4
    EndMovement

PalParkLobby_Movement_WorkerMoveAside:
    WalkOnSpotFastNorth
    WalkNormalNorth 2
    WalkNormalEast
    WalkOnSpotFastWest
    EndMovement

PalParkLobby_Movement_PlayerEnterPalPark:
    WalkNormalNorth 5
    SetInvisible
    EndMovement

PalParkLobby_Movement_0FB8:
    WalkOnSpotNormalEast
    EndMovement

PalParkLobby_Movement_0FC0:
    WalkOnSpotNormalSouth
    EndMovement

PalParkLobby_Movement_0FC8:
    WalkOnSpotNormalWest
    EndMovement
