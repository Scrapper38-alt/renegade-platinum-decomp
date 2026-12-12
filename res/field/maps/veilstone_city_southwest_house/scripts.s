#include "macros/scrcmd.inc"
#include "res/text/bank/veilstone_city_southwest_house.h"


    ScriptEntry VeilstoneCitySouthwestHouse_Beauty
    ScriptEntry VeilstoneCitySouthwestHouse_Youngster
    ScriptEntry VeilstoneCitySouthwestHouse_Pachirisu
    ScriptEntry VeilstoneCitySouthwestHouse_FightingMaster
    ScriptEntryEnd

VeilstoneCitySouthwestHouse_Beauty:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_DAILY_GOT_MASSAGE_VEILSTONE_CITY_SOUTHWEST_HOUSE, VeilstoneCitySouthwestHouse_ComeBackTomorrow
    Message VeilstoneCitySouthwestHouse_Text_ICanMassagePokemon
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, VeilstoneCitySouthwestHouse_ImNotShady
    Message VeilstoneCitySouthwestHouse_Text_MassageWhichPokemon
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_MAP_LOCAL_0x00
    ReturnToField
    FadeScreenIn
    WaitFadeScreen
    GoToIfEq VAR_MAP_LOCAL_0x00, PARTY_SLOT_NONE, VeilstoneCitySouthwestHouse_ImNotShady
    GetPartyMonSpecies VAR_MAP_LOCAL_0x00, VAR_RESULT
    GoToIfEq VAR_RESULT, SPECIES_NONE, VeilstoneCitySouthwestHouse_IdBreakThatEgg
    Message VeilstoneCitySouthwestHouse_Text_LetsGetStarted
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlaySE SEQ_SE_DP_FW367_sseq
    WaitSE SEQ_SE_DP_FW367_sseq
    FadeScreenIn
    WaitFadeScreen
    BufferPartyMonNickname 0, VAR_MAP_LOCAL_0x00
    Message VeilstoneCitySouthwestHouse_Text_PokemonLooksContent
    SetFlag FLAG_DAILY_GOT_MASSAGE_VEILSTONE_CITY_SOUTHWEST_HOUSE
    IncreasePartyMonFriendship 3, VAR_MAP_LOCAL_0x00
    TryGetRandomMassageGirlAccessory VAR_0x8004
    GoToIfEq VAR_0x8004, -1, VeilstoneCitySouthwestHouse_DropByAgainTomorrow
    Message VeilstoneCitySouthwestHouse_Text_IFoundThis
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_ObtainAccessory
    GoTo VeilstoneCitySouthwestHouse_DropByAgainTomorrow

// The target retains this unreferenced dialogue copy before the ScriptEntry
// target. Keep it so the following script entry offsets match.
VeilstoneCitySouthwestHouse_YoungsterDuplicate:
    NPCMessage VeilstoneCitySouthwestHouse_Text_MyInLawIsScarfGuy
    End

VeilstoneCitySouthwestHouse_Youngster:
    NPCMessage VeilstoneCitySouthwestHouse_Text_MyInLawIsScarfGuy
    End

VeilstoneCitySouthwestHouse_Pachirisu:
    PokemonCryAndMessage SPECIES_PACHIRISU, VeilstoneCitySouthwestHouse_Text_PachirisuCry
    End

VeilstoneCitySouthwestHouse_FightingMaster:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08E1, VeilstoneCitySouthwestHouse_FightingMasterPostBattle
    Message VeilstoneCitySouthwestHouse_Text_Imported_011
    GetPartyCount VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, VeilstoneCitySouthwestHouse_FightingMasterCheckType
    GoTo VeilstoneCitySouthwestHouse_FightingMasterInvalidTeam

VeilstoneCitySouthwestHouse_ComeBackTomorrowDuplicate:
    Message VeilstoneCitySouthwestHouse_Text_ComeBackTomorrow
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCitySouthwestHouse_ComeBackTomorrow:
    Message VeilstoneCitySouthwestHouse_Text_ComeBackTomorrow
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCitySouthwestHouse_ImNotShady:
    Message VeilstoneCitySouthwestHouse_Text_ImNotShady
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCitySouthwestHouse_IdBreakThatEgg:
    Message VeilstoneCitySouthwestHouse_Text_IdBreakThatEgg
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCitySouthwestHouse_DropByAgainTomorrow:
    Message VeilstoneCitySouthwestHouse_Text_DropByAgainTomorrow
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCitySouthwestHouse_FightingMasterPostBattle:
    Message VeilstoneCitySouthwestHouse_Text_Imported_017
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCitySouthwestHouse_FightingMasterCheckType:
    GetPartyMonType VAR_0x8004, VAR_0x8005, 0
    GoToIfEq VAR_0x8004, TYPE_FIGHTING, VeilstoneCitySouthwestHouse_FightingMasterReady
    GoToIfEq VAR_0x8005, TYPE_FIGHTING, VeilstoneCitySouthwestHouse_FightingMasterReady
    GoTo VeilstoneCitySouthwestHouse_FightingMasterInvalidTeam

VeilstoneCitySouthwestHouse_FightingMasterInvalidTeam:
    Message VeilstoneCitySouthwestHouse_Text_Imported_012
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCitySouthwestHouse_FightingMasterReady:
    Message VeilstoneCitySouthwestHouse_Text_Imported_013
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, VeilstoneCitySouthwestHouse_FightingMasterDecline
    Message VeilstoneCitySouthwestHouse_Text_Imported_014
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1039_RANDY
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, VeilstoneCitySouthwestHouse_FightingMasterLostBattle
    Message VeilstoneCitySouthwestHouse_Text_Imported_015
    SetVar VAR_0x8004, ITEM_FIST_PLATE
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08E1
    GoTo VeilstoneCitySouthwestHouse_FightingMasterPostBattle

VeilstoneCitySouthwestHouse_FightingMasterDecline:
    Message VeilstoneCitySouthwestHouse_Text_Imported_018
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCitySouthwestHouse_FightingMasterLostBattle:
    ReturnToField
    FadeScreenIn FADE_SCREEN_SPEED_MEDIUM, COLOR_BLACK
    WaitFadeScreen
    HealParty
    Message VeilstoneCitySouthwestHouse_Text_Imported_016
    WaitButton
    CloseMessage
    ReleaseAll
    End
