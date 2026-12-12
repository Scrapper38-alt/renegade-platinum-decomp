#include "macros/scrcmd.inc"
#include "res/text/bank/route_214_gate_to_veilstone_city.h"


    ScriptEntry Route214GateToVeilstoneCity_MiddleAgedMan
    ScriptEntry Route214GateToVeilstoneCity_OnTransition
    ScriptEntry Route214GateToVeilstoneCity_ReporterDialogue
    ScriptEntryEnd

Route214GateToVeilstoneCity_OnTransition:
    GetRandom VAR_RANDOM_INTERVIEW_QUESTION, 4
    CheckTVInterviewEligible TV_PROGRAM_SEGMENT_IN_YOUR_FACE_INTERVIEW_QUESTION_1, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, FALSE, Route214GateToVeilstoneCity_HideReporter
    CheckTVInterviewEligible TV_PROGRAM_SEGMENT_IN_YOUR_FACE_INTERVIEW_QUESTION_2, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, FALSE, Route214GateToVeilstoneCity_HideReporter
    CheckTVInterviewEligible TV_PROGRAM_SEGMENT_IN_YOUR_FACE_INTERVIEW_QUESTION_3, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, FALSE, Route214GateToVeilstoneCity_HideReporter
    CheckTVInterviewEligible TV_PROGRAM_SEGMENT_IN_YOUR_FACE_INTERVIEW_QUESTION_4, VAR_MAP_LOCAL_0x00
    GoToIfEq VAR_MAP_LOCAL_0x00, FALSE, Route214GateToVeilstoneCity_HideReporter
    ClearFlag FLAG_HIDE_ROUTE_214_GATE_TO_VEILSTONE_CITY_REPORTER
    End

Route214GateToVeilstoneCity_MiddleAgedMan:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GetUnownFormsSeenCount VAR_MAP_LOCAL_0x00
    GoToIfGe VAR_MAP_LOCAL_0x00, 26, Route214GateToVeilstoneCity_ThatRuinManiac
    Message Route214GateToVeilstoneCity_Text_RouteIsChewedUp
    WaitButton
    CloseMessage
    ReleaseAll
    End

Route214GateToVeilstoneCity_ReporterDialogue:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message Route214GateToVeilstoneCity_Text_Imported_003
    CloseMessage
    FacePlayer
    Message Route214GateToVeilstoneCity_Text_Imported_004
    WaitButton
    CloseMessage
    ApplyMovement 2, Route214GateToVeilstoneCity_Movement_ReporterFaceSouth
    WaitMovement
    ReleaseAll
    End

Route214GateToVeilstoneCity_HideReporter:
    SetFlag FLAG_HIDE_ROUTE_214_GATE_TO_VEILSTONE_CITY_REPORTER
    End

Route214GateToVeilstoneCity_ThatRuinManiac:
    Message Route214GateToVeilstoneCity_Text_ThatRuinManiac
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
Route214GateToVeilstoneCity_Movement_ReporterFaceSouth:
    FaceSouth
    EndMovement

    .balign 4, 0
