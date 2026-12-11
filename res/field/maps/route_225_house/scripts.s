#include "macros/scrcmd.inc"
#include "res/text/bank/route_225_house.h"


    ScriptEntry Route225House_Worker
    ScriptEntryEnd

Route225House_Worker:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route225House_Text_Imported_002
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_BLACK
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_BLACK
    WaitFadeScreen
    Message Route225House_Text_Imported_003
    WaitButton
    CloseMessage
    ReleaseAll
    End
