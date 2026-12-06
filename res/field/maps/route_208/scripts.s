#include "macros/scrcmd.inc"
#include "res/text/bank/route_208.h"


    ScriptEntry Route208_ArrowSignpostMtCoronet
    ScriptEntry Route208_ArrowSignpostHearthomeCity
    ScriptEntry Route208_SignboardBerryMastersHouse
    ScriptEntry Route208_BlackBelt
    ScriptEntry Route208_TrainerTipsSignpost
    ScriptEntry RenegadeHoneyTree_route_208
    ScriptEntryEnd

Route208_ArrowSignpostMtCoronet:
    ShowArrowSign Route208_Text_SignMtCoronet
    End

Route208_ArrowSignpostHearthomeCity:
    ShowArrowSign Route208_Text_SignHearthomeCity
    End

Route208_SignboardBerryMastersHouse:
    ShowLandmarkSign Route208_Text_SignBerryMastersHouse
    End

Route208_TrainerTipsSignpost:
    ShowScrollingSign Route208_Text_TrainerTipsWatchBerrySoilColor
    End

Route208_BlackBelt:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_ROUTE_208_ODD_KEYSTONE, Route208_GoToRoute209
    Message Route208_Text_JustTakeIt
    SetVar VAR_0x8004, ITEM_ODD_KEYSTONE
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route208_BagIsFull
    SetFlag FLAG_RECEIVED_ROUTE_208_ODD_KEYSTONE
    CallCommonScript CommonScript_AddItemQuantityNoLineFeed
    CloseMessage
    ReleaseAll
    End

Route208_GoToRoute209:
    Message Route208_Text_GoToRoute209
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route208_BagIsFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0

RenegadeHoneyTree_route_208:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_208_NoHoney
    Message Route208_Text_Imported_006
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_208_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route208_Text_Imported_007
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_CHERUBI
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_208_Battle
    SetVar VAR_0x8004, SPECIES_CHERUBI
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_208_Battle
    SetVar VAR_0x8004, SPECIES_CHERUBI
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_208_Battle
    SetVar VAR_0x8004, SPECIES_SHROOMISH
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_208_Battle
    SetVar VAR_0x8004, SPECIES_SHROOMISH
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_208_Battle
    SetVar VAR_0x8004, SPECIES_EXEGGCUTE
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_208_Battle
    SetVar VAR_0x8004, SPECIES_EXEGGCUTE
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_208_Battle
    SetVar VAR_0x8004, SPECIES_SEEDOT
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_208_Battle
    SetVar VAR_0x8004, SPECIES_SEEDOT
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_208_Battle
    SetVar VAR_0x8004, SPECIES_TANGELA
RenegadeHoneyTree_route_208_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 23
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_208_Blackout
    ReleaseAll
    End
RenegadeHoneyTree_route_208_NoHoney:
    Message Route208_Text_Imported_008
    WaitButton
RenegadeHoneyTree_route_208_Cancel:
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_208_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
