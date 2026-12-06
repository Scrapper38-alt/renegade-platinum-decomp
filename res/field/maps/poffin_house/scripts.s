#include "macros/scrcmd.inc"
#include "res/text/bank/poffin_house.h"
#include "res/field/maps/locals/poffin_house.h"


    ScriptEntry PoffinHouse_Idol
    ScriptEntry PoffinHouse_OldMan
    ScriptEntry PoffinHouse_OldWoman
    ScriptEntry PoffinHouse_SchoolKidF
    ScriptEntry PoffinHouse_OnResume
    ScriptEntry PoffinHouse_OnTransition
    ScriptEntry PoffinHouse_Collector
    ScriptEntryEnd

PoffinHouse_OnTransition:
    CheckTVInterviewEligible TV_PROGRAM_SEGMENT_THREE_CHEERS_FOR_POFFIN_CORNER, VAR_MAP_LOCAL_0x00
    CallIfEq VAR_MAP_LOCAL_0x00, FALSE, PoffinHouse_HideReporter
    End

PoffinHouse_OnResume:
    CheckTVInterviewEligible TV_PROGRAM_SEGMENT_THREE_CHEERS_FOR_POFFIN_CORNER, VAR_MAP_LOCAL_0x00
    GoToIfNe VAR_MAP_LOCAL_0x00, FALSE, PoffinHouse_ShowReporter
    CallIfUnset FLAG_HIDE_POFFIN_HOUSE_REPORTER, PoffinHouse_HideReporter
    End

PoffinHouse_HideReporter:
    SetFlag FLAG_HIDE_POFFIN_HOUSE_REPORTER
    Return

PoffinHouse_ShowReporter:
    GoToIfSet FLAG_HIDE_POFFIN_HOUSE_REPORTER, PoffinHouse_AddReporter
    ClearFlag FLAG_HIDE_POFFIN_HOUSE_REPORTER
    End

PoffinHouse_AddReporter:
    ClearFlag FLAG_HIDE_POFFIN_HOUSE_REPORTER
    AddObject LOCALID_REPORTER
    End

PoffinHouse_Idol:
    NPCMessage PoffinHouse_Text_AdviceOnCookingPoffins
    End

PoffinHouse_OldMan:
    NPCMessage PoffinHouse_Text_HaveYouGotSomeBerries
    End

PoffinHouse_OldWoman:
    NPCMessage PoffinHouse_Text_EatingMakesPeopleHappy
    End

PoffinHouse_SchoolKidF:
    NPCMessage PoffinHouse_Text_ICanCookWithFriends
    End

PoffinHouse_Collector:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message PoffinHouse_Text_Imported_004
    CheckItem ITEM_BURN_HEAL, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, PoffinHouse_CollectorNoBurnHeal
    GoToIfCannotFitItem ITEM_TM55, 1, VAR_RESULT, PoffinHouse_CollectorBagFull
    RemoveItem ITEM_BURN_HEAL, 1, VAR_RESULT
    Message PoffinHouse_Text_Imported_008
    WaitButton
    CloseMessage
    SetVar VAR_0x8004, ITEM_TM55
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message PoffinHouse_Text_Imported_006
    WaitButton
    CloseMessage
    BufferItemName 0, ITEM_TM55
    BufferTMHMMoveName 1, ITEM_TM55
    Message PoffinHouse_Text_Imported_007
    WaitButton
    CloseMessage
    ReleaseAll
    End

PoffinHouse_CollectorNoBurnHeal:
    Message PoffinHouse_Text_Imported_005
    WaitButton
    CloseMessage
    ReleaseAll
    End

PoffinHouse_CollectorBagFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End
