#include "macros/scrcmd.inc"
#include "res/text/bank/oreburgh_gate_b1f.h"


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
    CheckItem ITEM_STORAGE_KEY, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghGateB1F_MewtwoPortalNoResponse
    Message OreburghGateB1F_Text_Imported_006
    WaitButton
    Message OreburghGateB1F_Text_Imported_001
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, OreburghGateB1F_MewtwoPortalEnd
    CheckItem ITEM_RED_CHAIN, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, OreburghGateB1F_MewtwoPortalNoResponse
    CloseMessage
    Message OreburghGateB1F_Text_Imported_002
    WaitButton
    RemoveItem ITEM_RED_CHAIN, 1, VAR_RESULT
    CloseMessage
    WaitTime 30, VAR_RESULT
    PlayCry SPECIES_MEWTWO
    WaitCry
    Message OreburghGateB1F_Text_Imported_003
    WaitCry
    CloseMessage
    StartLegendaryBattle SPECIES_MEWTWO, 70
    CheckDidNotCapture VAR_RESULT
    GoToIfEq VAR_RESULT, TRUE, OreburghGateB1F_MewtwoPortalEnd
    SetFlag FLAG_UNK_0x0A34
    Message OreburghGateB1F_Text_Imported_004
    WaitButton
    GoTo OreburghGateB1F_MewtwoPortalEnd

OreburghGateB1F_MewtwoPortalNoResponse:
    Message OreburghGateB1F_Text_Imported_005
    WaitButton

OreburghGateB1F_MewtwoPortalEnd:
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0
