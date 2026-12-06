#include "macros/scrcmd.inc"
#include "res/text/bank/route_211_east.h"
#include "res/field/maps/locals/route_211_east.h"


    ScriptEntry Route211East_AceTrainerM
    ScriptEntry Route211East_ArrowSignpostMtCoronet
    ScriptEntry Route211East_TrainerTipsSignpost
    ScriptEntry Route211East_ArrowSignpostCelesticTown
    ScriptEntry RenegadeHoneyTree_route_211_east
    ScriptEntry Route211East_EnteiPortal
    ScriptEntryEnd

Route211East_AceTrainerM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    GoToIfSet FLAG_RECEIVED_ROUTE_211_EAST_TM77, Route211East_ExplainPsychUp
    Message Route211East_Text_ImStrong
    CloseMessage
    FacePlayer
    ApplyMovement VAR_LAST_TALKED, Route211East_Movement_ExclamationMark
    WaitMovement
    Message Route211East_Text_YouStartledMe
    SetVar VAR_0x8004, ITEM_TM77
    SetVar VAR_0x8005, 99
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route211East_BagIsFull
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_ROUTE_211_EAST_TM77
    GoTo Route211East_ExplainPsychUp

Route211East_ExplainPsychUp:
    FacePlayer
    Message Route211East_Text_ExplainPsychUp
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route211East_BagIsFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
Route211East_Movement_ExclamationMark:
    EmoteExclamationMark
    EndMovement

Route211East_ArrowSignpostMtCoronet:
    ShowArrowSign Route211East_Text_SignMtCoronet
    End

Route211East_TrainerTipsSignpost:
    ShowScrollingSign Route211East_Text_TrainerTipsCheckSupply
    End

Route211East_ArrowSignpostCelesticTown:
    ShowArrowSign Route211East_Text_SignCelesticTown
    End

    .balign 4, 0

RenegadeHoneyTree_route_211_east:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckItem ITEM_HONEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_211_east_NoHoney
    Message Route211East_Text_Imported_010
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_211_east_Cancel
    RemoveItem ITEM_HONEY, 1, VAR_RESULT
    Message Route211East_Text_Imported_011
    WaitButton
    CloseMessage
    WaitTime 30, VAR_RESULT
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_211_east_Battle
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_211_east_Battle
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_211_east_Battle
    SetVar VAR_0x8004, SPECIES_SLAKOTH
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_211_east_Battle
    SetVar VAR_0x8004, SPECIES_SLAKOTH
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_211_east_Battle
    SetVar VAR_0x8004, SPECIES_METAPOD
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_211_east_Battle
    SetVar VAR_0x8004, SPECIES_METAPOD
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_211_east_Battle
    SetVar VAR_0x8004, SPECIES_KAKUNA
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_211_east_Battle
    SetVar VAR_0x8004, SPECIES_KAKUNA
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_211_east_Battle
    SetVar VAR_0x8004, SPECIES_MUNCHLAX
RenegadeHoneyTree_route_211_east_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 18
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, RenegadeHoneyTree_route_211_east_Blackout
    ReleaseAll
    End
RenegadeHoneyTree_route_211_east_NoHoney:
    Message Route211East_Text_Imported_012
    WaitButton
RenegadeHoneyTree_route_211_east_Cancel:
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_211_east_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End

Route211East_EnteiPortal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message Route211East_Text_Imported_014
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, Route211East_EnteiPortalCancel
    FadeOutBGM 0, 10
    Message Route211East_Text_Imported_015
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlayCry SPECIES_ENTEI
    Message Route211East_Text_Imported_013
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_ENTEI, 60
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route211East_EnteiPortalBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, Route211East_EnteiPortalEnd
    FadeScreen 6, 3, 0, 32767
    WaitFadeScreen
    RemoveObject LOCALID_ENTEI_PORTAL
    SetFlag FLAG_UNK_0x0A2D
    FadeScreen 6, 3, 1, 32767
    WaitFadeScreen
    Message Route211East_Text_Imported_016
    WaitButton
    CloseMessage
Route211East_EnteiPortalEnd:
    ReleaseAll
    End

Route211East_EnteiPortalCancel:
    CloseMessage
    ReleaseAll
    End

Route211East_EnteiPortalBlackout:
    BlackOutFromBattle
    ReleaseAll
    End
