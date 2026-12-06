#include "macros/scrcmd.inc"
#include "res/text/bank/mt_coronet_1f_tunnel_room.h"
#include "res/field/maps/locals/victory_road_2f.h"
    // The target map reserves local script IDs 1–5; its Moltres portal uses ID 6.
    ScriptEntry VictoryRoad2F_Reserved1
    ScriptEntry VictoryRoad2F_Reserved2
    ScriptEntry VictoryRoad2F_Reserved3
    ScriptEntry VictoryRoad2F_Reserved4
    ScriptEntry VictoryRoad2F_Reserved5
    ScriptEntry VictoryRoad2F_MoltresPortal
    ScriptEntryEnd

VictoryRoad2F_Reserved1:
    End

VictoryRoad2F_Reserved2:
    End

VictoryRoad2F_Reserved3:
    End

VictoryRoad2F_Reserved4:
    End

VictoryRoad2F_Reserved5:
    End

VictoryRoad2F_MoltresPortal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message MtCoronet1FTunnelRoom_Text_Imported_011
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, VictoryRoad2F_PortalCancel
    FadeOutBGM 0, 10
    Message MtCoronet1FTunnelRoom_Text_Imported_007
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlayCry SPECIES_MOLTRES
    Message MtCoronet1FTunnelRoom_Text_Imported_005
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_MOLTRES, 60
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, VictoryRoad2F_PortalBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, VictoryRoad2F_PortalEnd
    FadeScreen 6, 3, 0, 32767
    WaitFadeScreen
    RemoveObject LOCALID_MOLTRES_PORTAL
    SetFlag FLAG_UNK_0x0A2B
    FadeScreen 6, 3, 1, 32767
    WaitFadeScreen
    Message MtCoronet1FTunnelRoom_Text_Imported_010
    WaitButton
    CloseMessage
VictoryRoad2F_PortalEnd:
    ReleaseAll
    End

VictoryRoad2F_PortalCancel:
    CloseMessage
    ReleaseAll
    End

VictoryRoad2F_PortalBlackout:
    BlackOutFromBattle
    ReleaseAll
    End
