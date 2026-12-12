#include "macros/scrcmd.inc"
#include "res/text/bank/oreburgh_gate_b1f.h"
#include "res/field/maps/locals/oreburgh_gate_b1f.h"


    ScriptEntry OreburghGateB1F_CyclistF
    ScriptEntry OreburghGateB1F_MewtwoPortal
    ScriptEntryEnd

OreburghGateB1F_CyclistF:
    NPCMessage OreburghGateB1F_Text_DoYouSeeThoseBumps
    End

OreburghGateB1F_MewtwoPortal:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    BufferPlayerName 0
    Message OreburghGateB1F_Text_Imported_001
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, OreburghGateB1F_MewtwoPortalEnd
    FadeOutBGM 0, 10
    Message OreburghGateB1F_Text_Imported_002
    CloseMessage
    WaitTime 30, VAR_RESULT
    CheckItem ITEM_STORAGE_KEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghGateB1F_MewtwoPortalNoResponse
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Message OreburghGateB1F_Text_Imported_006
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    PlayCry SPECIES_MEWTWO
    Message OreburghGateB1F_Text_Imported_003
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_MEWTWO, 70
    ClearFlag 0x008E
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghGateB1F_MewtwoPortalBlackout
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, OreburghGateB1F_MewtwoPortalBattleEnd
    FadeScreenOut 3, COLOR_WHITE
    WaitFadeScreen
    RemoveObject LOCALID_MEWTWO_PORTAL
    SetFlag FLAG_UNK_0x0A34
    FadeScreenIn 3, COLOR_WHITE
    WaitFadeScreen
    Message OreburghGateB1F_Text_Imported_004
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghGateB1F_MewtwoPortalEnd:
    CloseMessage
    ReleaseAll
    End

OreburghGateB1F_MewtwoPortalNoResponse:
    FadeOutBGM 100, 10
    Message OreburghGateB1F_Text_Imported_005
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghGateB1F_MewtwoPortalBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

OreburghGateB1F_MewtwoPortalBattleEnd:
    ReleaseAll
    End
