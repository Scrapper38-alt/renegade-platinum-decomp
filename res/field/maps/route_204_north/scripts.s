#include "macros/scrcmd.inc"
#include "res/text/bank/route_204_north.h"


    ScriptEntry Route204North_Youngster
    ScriptEntry Route204North_AceTrainerF
    ScriptEntry Route204North_ArrowSignpostFloaromaTown
    ScriptEntry Route204North_GalacticGrunt1
    ScriptEntry Route204North_GalacticGrunt2
    ScriptEntry Route204North_GalacticGrunt3
    ScriptEntryEnd

Route204North_Youngster:
    NPCMessage Route204North_Text_RaisingDifferentPokemon
    End

Route204North_AceTrainerF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_RECEIVED_ROUTE_204_NORTH_TM78, Route204North_CaptivateOppositeGender
    Message Route204North_Text_HaveThisTM
    SetVar VAR_0x8004, ITEM_TM78
    SetVar VAR_0x8005, 99
    GoToIfCannotFitItem VAR_0x8004, VAR_0x8005, VAR_RESULT, Route204North_BagIsFull
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_ROUTE_204_NORTH_TM78
    GoTo Route204North_CaptivateOppositeGender

Route204North_UnreferencedArrowSignpost:
    ShowArrowSign Route204North_Text_SignFloaromaTown
    End

Route204North_ArrowSignpostFloaromaTown:
    ShowArrowSign Route204North_Text_SignFloaromaTown
    End

Route204North_GalacticGrunt1:
    NPCMessage Route204North_Text_Imported_004
    End

Route204North_GalacticGrunt2:
    NPCMessage Route204North_Text_Imported_005
    End

Route204North_GalacticGrunt3:
    NPCMessage Route204North_Text_Imported_006
    End

Route204North_CaptivateOppositeGender:
    Message Route204North_Text_CaptivateOppositeGender
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route204North_BagIsFull:
    CallCommonScript CommonScript_BagIsFull
    CloseMessage
    ReleaseAll
    End
