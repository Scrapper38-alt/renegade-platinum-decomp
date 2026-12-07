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
    GoToIfSet 0x08AD, PoffinHouse_ExplainScald
    Message PoffinHouse_Text_Imported_004
    ShowYesNoMenu VAR_0x800C
    CompareVarToValue VAR_0x800C, MENU_YES
    CallIf 1, PoffinHouse_CollectorCheckBurnHeal
    CompareVarToValue VAR_0x800C, MENU_NO
    CallIf 1, PoffinHouse_CollectorDecline
    End

PoffinHouse_ExplainScald:
    Message PoffinHouse_Text_Imported_007
    GoTo PoffinHouse_CollectorFinish

PoffinHouse_CollectorCheckBurnHeal:
    CheckItem ITEM_BURN_HEAL, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, FALSE
    GoToIf 1, PoffinHouse_CollectorNoBurnHeal
    RemoveItem ITEM_BURN_HEAL, 1, VAR_RESULT
    Message PoffinHouse_Text_Imported_008
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Message PoffinHouse_Text_Imported_006
    SetVar VAR_0x8004, ITEM_TM55
    SetVar VAR_0x8005, 99
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag 0x08AD
    GoTo PoffinHouse_ExplainScald

PoffinHouse_CollectorNoBurnHeal:
PoffinHouse_CollectorDecline:
    Message PoffinHouse_Text_Imported_005
    GoTo PoffinHouse_CollectorFinish

PoffinHouse_CollectorFinish:
    WaitButton
    CloseMessage
    ReleaseAll
    End
