#include "macros/scrcmd.inc"
#include "res/text/bank/route_229.h"


    ScriptEntry Route229_PokefanM
    ScriptEntry Route229_ArrowSignpostResortArea
    ScriptEntry Route229_Gene
    ScriptEntryEnd

Route229_PokefanM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_ROUTE_229_NUGGET, Route229_ThoseAreMyNuggets
    Message Route229_Text_MakeItUpWithThis
    SetVar VAR_0x8004, ITEM_NUGGET
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route229_BagIsFull
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_ROUTE_229_NUGGET
    SetVar VAR_0x8004, ITEM_NUGGET
    SetVar VAR_0x8005, 1
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route229_ThoseAreMyNuggets
    Message Route229_Text_TakeAnother
    CallCommonScript CommonScript_AddItemQuantity
    GoTo Route229_ThoseAreMyNuggets
    End

Route229_ThoseAreMyNuggets:
    Message Route229_Text_ThoseAreMyNuggets
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route229_BagIsFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End

Route229_ArrowSignpostResortArea:
    ShowArrowSign Route229_Text_SignResortArea
    End

Route229_Gene:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckTrainerFlag TRAINER_RENEGADE_1024_WYVER
    GoToIfDefeated TRAINER_RENEGADE_1024_WYVER, Route229_GenePostBattle
    Message Route229_Text_Imported_004
    WaitButton
    CloseMessage
    Message Route229_Text_Imported_005
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1024_WYVER
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route229_GeneLostBattle
    SetTrainerFlag TRAINER_RENEGADE_1024_WYVER
    Message Route229_Text_Imported_006
    WaitButton
    BufferPlayerName 0
    Message Route229_Text_Imported_007
    WaitButton
    Message Route229_Text_Imported_008
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route229_GenePostBattle:
    Message Route229_Text_Imported_009
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route229_GeneLostBattle:
    BlackOutFromBattle
    ReleaseAll
    End

    .balign 4, 0
