#include "macros/scrcmd.inc"
#include "res/text/bank/eterna_forest_outside.h"


    ScriptEntry EternaForestOutside_OnTransition
    ScriptEntry EternaForestOutside_Dummy2
    ScriptEntry EternaForestOutside_Dummy3
    ScriptEntry EternaForestOutside_PokemonBreederF
    ScriptEntry EternaForestOutside_BeedrillSwarmReporter
    ScriptEntry EternaForestOutside_BeedrillSwarmBugCatcher
    ScriptEntry RenegadeHoneyTree_eterna_forest_outside
    ScriptEntryEnd

EternaForestOutside_OnTransition:
    SetFlag FLAG_FIRST_ARRIVAL_ETERNA_FOREST
    End

EternaForestOutside_PokemonBreederF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_ETERNA_FOREST_OUTSIDE_ACCESSORY_BIG_TREE, EternaForestOutside_ITradeBerriesForAccessories
    SetVar VAR_0x8004, ACCESSORY_BIG_TREE
    BufferAccessoryName 0, VAR_0x8004
    Message EternaForestOutside_Text_AreYouCollectingAccessories
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_ObtainAccessoryWaitForConfirm
    SetFlag FLAG_RECEIVED_ETERNA_FOREST_OUTSIDE_ACCESSORY_BIG_TREE
    CloseMessage
    ReleaseAll
    End

EternaForestOutside_Dummy2:
    ShowLandmarkSign EternaForestOutside_Text_Dummy2
    End

EternaForestOutside_Dummy3:
    ShowScrollingSign EternaForestOutside_Text_Dummy3
    End

EternaForestOutside_BeedrillSwarmReporter:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message EternaForestOutside_Text_Imported_004
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaForestOutside_BeedrillSwarmBugCatcher:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message EternaForestOutside_Text_Imported_005
    WaitButton
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_eterna_forest_outside:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_eterna_forest_outside_NoHoney
    Message EternaForestOutside_Text_Imported_006
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_eterna_forest_outside_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message EternaForestOutside_Text_Imported_007
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
RenegadeHoneyTree_eterna_forest_outside_Battle:
    PlayCry SPECIES_BEEDRILL
    WaitCry
    StartLegendaryBattle SPECIES_BEEDRILL, 15
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_eterna_forest_outside_Blackout
    ReleaseAll
    End
EternaForestOutside_ITradeBerriesForAccessories:
    Message EternaForestOutside_Text_ITradeBerriesForAccessories
    WaitButton
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_eterna_forest_outside_NoHoney:
    Message EternaForestOutside_Text_Imported_009
    WaitButton
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_eterna_forest_outside_Cancel:
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_eterna_forest_outside_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
