#include "macros/scrcmd.inc"
#include "res/text/bank/route_217_west_house.h"


    ScriptEntry Route217WestHouse_Hiker
    ScriptEntry Route217WestHouse_Nurse
    ScriptEntryEnd

Route217WestHouse_Hiker:
    NPCMessage Route217WestHouse_Text_Imported_005
    End

Route217WestHouse_Nurse:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message Route217WestHouse_Text_Imported_003
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_BLACK
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_BLACK
    WaitFadeScreen
    Message Route217WestHouse_Text_Imported_004
    WaitButton
    CloseMessage
    ReleaseAll
    End
