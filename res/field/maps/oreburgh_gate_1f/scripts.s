#include "macros/scrcmd.inc"
#include "res/text/bank/oreburgh_gate_1f.h"
#include "res/field/maps/locals/oreburgh_gate_1f.h"


    ScriptEntry OreburghGate1F_OnTransition
    ScriptEntry OreburghGate1F_Hiker
    ScriptEntry OreburghGate1F_CoordEvent_Hiker
    ScriptEntry OreburghGate1F_GroundTypeMaster
    ScriptEntryEnd

OreburghGate1F_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_OREBURGH_GATE
    End

OreburghGate1F_Hiker:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckBadgeAcquired BADGE_ID_COAL, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghGate1F_HikerGiveHM
    Message OreburghGate1F_Text_NowYouCanUseRockSmash
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghGate1F_CoordEvent_Hiker:
    LockAll
    ApplyMovement LOCALID_HIKER, OreburghGate1F_Movement_HikerWalkToPlayer
    ApplyMovement LOCALID_PLAYER, OreburghGate1F_Movement_PlayerFaceHiker
    WaitMovement
    Message OreburghGate1F_Text_MakeAGiftOfThisHM
    SetVar VAR_0x8004, ITEM_HM06
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Call OreburghGate1F_SetFlagReceivedHM06
    Message OreburghGate1F_Text_ThatHMContainsRockSmash
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghGate1F_GroundTypeMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08E4, OreburghGate1F_GroundTypeMasterRepeat
    Message OreburghGate1F_Text_Imported_003
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 1, OreburghGate1F_GroundTypeMasterTypeCheck
    GoTo OreburghGate1F_GroundTypeMasterInvalidTeam

OreburghGate1F_RetainedHikerGiveHM:
    GoToIfSet FLAG_RECEIVED_HM06, OreburghGate1F_HikerGiveHMEnd
    Message OreburghGate1F_Text_MakeAGiftOfThisHM
    SetVar VAR_0x8004, ITEM_HM06
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Call OreburghGate1F_SetFlagReceivedHM06
    GoTo OreburghGate1F_HikerGiveHMEnd

OreburghGate1F_RetainedSetFlagReceivedHM06:
    SetFlag FLAG_RECEIVED_HM06
    SetVar VAR_OREBURGH_GATE_1F_HIKER_STATE, 2
    Return

// The target retains a second coordinate-event gift handler in this block.
OreburghGate1F_HikerGiveHM:
    CheckFlag FLAG_RECEIVED_HM06
    GoToIf 1, OreburghGate1F_HikerGiveHMEnd
    Message OreburghGate1F_Text_MakeAGiftOfThisHM
    SetVar VAR_0x8004, ITEM_HM06
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Call OreburghGate1F_SetFlagReceivedHM06
    GoTo OreburghGate1F_HikerGiveHMEnd

OreburghGate1F_SetFlagReceivedHM06:
    SetFlag FLAG_RECEIVED_HM06
    SetVar VAR_OREBURGH_GATE_1F_HIKER_STATE, 2
    Return

OreburghGate1F_HikerGiveHMEnd:
    Message OreburghGate1F_Text_ThatHMContainsRockSmash
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghGate1F_GroundTypeMasterRepeat:
OreburghGate1F_GroundTypeMasterThankYou:
    Message OreburghGate1F_Text_Imported_009
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghGate1F_GroundTypeMasterTypeCheck:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_GROUND, OreburghGate1F_GroundTypeMasterReady
    GoToIfEq VAR_0x8005, TYPE_GROUND, OreburghGate1F_GroundTypeMasterReady
    GoTo OreburghGate1F_GroundTypeMasterInvalidTeam

OreburghGate1F_GroundTypeMasterInvalidTeam:
    Message OreburghGate1F_Text_Imported_004
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghGate1F_GroundTypeMasterReady:
    Message OreburghGate1F_Text_Imported_005
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, OreburghGate1F_GroundTypeMasterDeclined
    Message OreburghGate1F_Text_Imported_006
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1041_DEXTER
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghGate1F_GroundTypeMasterLost
    Message OreburghGate1F_Text_Imported_007
    SetVar VAR_0x8004, ITEM_EARTH_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08E4
    GoTo OreburghGate1F_GroundTypeMasterThankYou

OreburghGate1F_GroundTypeMasterDeclined:
    Message OreburghGate1F_Text_Imported_010
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghGate1F_GroundTypeMasterLost:
    ReturnToField
    FadeScreen FADE_SCREEN_CMD_STEPS, FADE_SCREEN_SPEED_MEDIUM, 1, COLOR_BLACK
    WaitFadeScreen
    HealParty
    Message OreburghGate1F_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
OreburghGate1F_Movement_HikerWalkToPlayer:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    WalkNormalSouth
    EndMovement

    .balign 4, 0
OreburghGate1F_Movement_PlayerFaceHiker:
    Delay8
    WalkOnSpotNormalNorth
    EndMovement
