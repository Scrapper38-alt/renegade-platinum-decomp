#include "macros/scrcmd.inc"
#include "res/text/bank/mt_coronet_1f_tunnel_room.h"
#include "res/field/maps/locals/mt_coronet_outside_north.h"

    ScriptEntry MtCoronetOutsideNorth_Reserved1
    ScriptEntry MtCoronetOutsideNorth_Reserved2
    ScriptEntry MtCoronetOutsideNorth_Healer
    ScriptEntry MtCoronetOutsideNorth_InitializeAtPortal
    ScriptEntry MtCoronetOutsideNorth_ArticunoPortal
    ScriptEntryEnd

MtCoronetOutsideNorth_Reserved1:
    End

MtCoronetOutsideNorth_Reserved2:
    End

MtCoronetOutsideNorth_Healer:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message MtCoronet1FTunnelRoom_Text_Imported_003
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    Message MtCoronet1FTunnelRoom_Text_Imported_004
    WaitButton
    CloseMessage
    ReleaseAll
    End

MtCoronetOutsideNorth_InitializeAtPortal:
    SetVar VAR_UNDERGROUND_TALK_COUNTER, 1
    End

MtCoronetOutsideNorth_ArticunoPortal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message MtCoronet1FTunnelRoom_Text_Imported_006
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, MtCoronetOutsideNorth_PortalCancel
    FadeOutBGM 0, 10
    Message MtCoronet1FTunnelRoom_Text_Imported_007
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlayCry SPECIES_ARTICUNO
    Message MtCoronet1FTunnelRoom_Text_Imported_005
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_ARTICUNO, 60
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, MtCoronetOutsideNorth_PortalBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, MtCoronetOutsideNorth_PortalEnd
    FadeScreen 6, 3, 0, 32767
    WaitFadeScreen
    RemoveObject LOCALID_ARTICUNO_PORTAL
    SetFlag FLAG_UNK_0x0A29
    FadeScreen 6, 3, 1, 32767
    WaitFadeScreen
    Message MtCoronet1FTunnelRoom_Text_Imported_010
    WaitButton
    CloseMessage
MtCoronetOutsideNorth_PortalEnd:
    ReleaseAll
    End

MtCoronetOutsideNorth_PortalCancel:
    CloseMessage
    ReleaseAll
    End

MtCoronetOutsideNorth_PortalBlackout:
    BlackOutFromBattle
    ReleaseAll
    End
