#include "macros/scrcmd.inc"
#include "res/text/bank/route_211_east.h"
#include "res/field/maps/locals/route_211_east.h"


    ScriptEntry Route211East_AceTrainerM
    ScriptEntry Route211East_ArrowSignpostMtCoronet
    ScriptEntry Route211East_TrainerTipsSignpost
    ScriptEntry Route211East_ArrowSignpostCelesticTown
    ScriptEntry Route211East_RoadblockGate
    ScriptEntry Route211East_RoadblockTalk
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

// The target retains this unregistered copy before the live signpost entry.
Route211East_UnusedArrowSignpost:
    ShowArrowSign Route211East_Text_SignMtCoronet
    End

Route211East_ArrowSignpostMtCoronet:
    ShowArrowSign Route211East_Text_SignMtCoronet
    End

Route211East_TrainerTipsSignpost:
    ShowScrollingSign Route211East_Text_TrainerTipsCheckSupply
    End

Route211East_ArrowSignpostCelesticTown:
    ShowArrowSign Route211East_Text_SignCelesticTown
    End

Route211East_RoadblockGate:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_Exclamation
    WaitMovement
    GetPlayerMapPos VAR_0x8004, VAR_0x8005
    GoToIfEq VAR_0x8005, 527, Route211East_Roadblock_Approach1
    GoToIfEq VAR_0x8005, 528, Route211East_Roadblock_Approach2
    GoToIfEq VAR_0x8005, 529, Route211East_Roadblock_Approach3
    GoToIfEq VAR_0x8005, 530, Route211East_Roadblock_Approach4
    End

Route211East_RoadblockTalk:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route211East_Text_Imported_006
    ShowYesNoMenu VAR_RESULT
    Message Route211East_Text_Imported_009
    WaitButton
    CloseMessage
    ReleaseAll
    End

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
    Call RenegadeHoneyTree_route_211_east_ChooseSpecies
RenegadeHoneyTree_route_211_east_Battle:
    PlayCry VAR_0x8004
    WaitCry
    StartLegendaryBattle VAR_0x8004, 18
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, Route211East_Blackout
    ReleaseAll
    End
Route211East_EnteiPortal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message Route211East_Text_Imported_014
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, RenegadeHoneyTree_route_211_east_Cancel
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
    GoToIfEq VAR_RESULT, FALSE, Route211East_Blackout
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
    ReleaseAll
    End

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
Route211East_Roadblock_Approach1:
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_MoveSouth1
    WaitMovement
    Message Route211East_Text_Imported_006
    ShowYesNoMenu VAR_RESULT
    Message Route211East_Text_Imported_007
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route211East_Roadblock_PlayerBack
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_CollectorWest
    WaitMovement
    Message Route211East_Text_Imported_008
    CloseMessage
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_Return1Move
    WaitMovement
    ReleaseAll
    End
Route211East_Roadblock_Approach2:
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_MoveSouth2
    WaitMovement
    Message Route211East_Text_Imported_006
    ShowYesNoMenu VAR_RESULT
    Message Route211East_Text_Imported_007
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route211East_Roadblock_PlayerBack
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_CollectorWest
    WaitMovement
    Message Route211East_Text_Imported_008
    CloseMessage
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_Return2Move
    WaitMovement
    ReleaseAll
    End
Route211East_Roadblock_Approach3:
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_MoveSouth3
    WaitMovement
    Message Route211East_Text_Imported_006
    ShowYesNoMenu VAR_RESULT
    Message Route211East_Text_Imported_007
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route211East_Roadblock_PlayerBack
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_CollectorWest
    WaitMovement
    Message Route211East_Text_Imported_008
    CloseMessage
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_Return3Move
    WaitMovement
    ReleaseAll
    End
Route211East_Roadblock_Approach4:
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_MoveSouth4
    WaitMovement
    Message Route211East_Text_Imported_006
    ShowYesNoMenu VAR_RESULT
    Message Route211East_Text_Imported_007
    CloseMessage
    ApplyMovement LOCALID_PLAYER, Route211East_Roadblock_PlayerBack
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_CollectorWest
    WaitMovement
    Message Route211East_Text_Imported_008
    CloseMessage
    ApplyMovement LOCALID_ROADBLOCK_COLLECTOR, Route211East_Roadblock_Return4
    WaitMovement
    ReleaseAll
    End

RenegadeHoneyTree_route_211_east_NoHoney:
    Message Route211East_Text_Imported_012
    WaitButton
    CloseMessage
    ReleaseAll
    End
RenegadeHoneyTree_route_211_east_Cancel:
    CloseMessage
    ReleaseAll
    End

RenegadeHoneyTree_route_211_east_ChooseSpecies:
    GetRandom VAR_RESULT, 10
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 0, RenegadeHoneyTree_route_211_east_ChooseSpeciesEnd
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 1, RenegadeHoneyTree_route_211_east_ChooseSpeciesEnd
    SetVar VAR_0x8004, SPECIES_AIPOM
    GoToIfEq VAR_RESULT, 2, RenegadeHoneyTree_route_211_east_ChooseSpeciesEnd
    SetVar VAR_0x8004, SPECIES_SLAKOTH
    GoToIfEq VAR_RESULT, 3, RenegadeHoneyTree_route_211_east_ChooseSpeciesEnd
    SetVar VAR_0x8004, SPECIES_SLAKOTH
    GoToIfEq VAR_RESULT, 4, RenegadeHoneyTree_route_211_east_ChooseSpeciesEnd
    SetVar VAR_0x8004, SPECIES_METAPOD
    GoToIfEq VAR_RESULT, 5, RenegadeHoneyTree_route_211_east_ChooseSpeciesEnd
    SetVar VAR_0x8004, SPECIES_METAPOD
    GoToIfEq VAR_RESULT, 6, RenegadeHoneyTree_route_211_east_ChooseSpeciesEnd
    SetVar VAR_0x8004, SPECIES_KAKUNA
    GoToIfEq VAR_RESULT, 7, RenegadeHoneyTree_route_211_east_ChooseSpeciesEnd
    SetVar VAR_0x8004, SPECIES_KAKUNA
    GoToIfEq VAR_RESULT, 8, RenegadeHoneyTree_route_211_east_ChooseSpeciesEnd
    SetVar VAR_0x8004, SPECIES_MUNCHLAX
    Return

Route211East_Blackout:
    BlackOutFromBattle
    ReleaseAll
    End
Route211East_EnteiPortalEnd:
    ReleaseAll
    End
RenegadeHoneyTree_route_211_east_ChooseSpeciesEnd:
    Return
    .balign 4, 0
Route211East_Movement_ExclamationMark:
Route211East_Roadblock_Exclamation:
    EmoteExclamationMark
    EndMovement

    .balign 4, 0
Route211East_Roadblock_MoveSouth1:
    WalkFastEast
    WalkFastSouth 1
    WalkOnSpotFastWest
    EndMovement

    .balign 4, 0
Route211East_Roadblock_PlayerBack:
    FaceEast
    LockDir
    WalkFastWest
    UnlockDir
    EndMovement

    .balign 4, 0
Route211East_Roadblock_CollectorWest:
    WalkFastWest
    EndMovement

    .balign 4, 0
Route211East_Roadblock_Return1Move:
    WalkFastNorth 1
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
Route211East_Roadblock_MoveSouth2:
    WalkFastEast
    WalkFastSouth 2
    WalkOnSpotFastWest
    EndMovement

    .balign 4, 0
Route211East_Roadblock_Return2Move:
    WalkFastNorth 2
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
Route211East_Roadblock_MoveSouth3:
    WalkFastEast
    WalkFastSouth 3
    WalkOnSpotFastWest
    EndMovement

    .balign 4, 0
Route211East_Roadblock_Return3Move:
    WalkFastNorth 3
    WalkOnSpotNormalSouth
    EndMovement

    .balign 4, 0
Route211East_Roadblock_MoveSouth4:
    WalkFastEast
    WalkFastSouth 4
    WalkOnSpotFastWest
    EndMovement

    .balign 4, 0
Route211East_Roadblock_Return4:
    WalkFastNorth 4
    WalkOnSpotNormalSouth
    EndMovement
