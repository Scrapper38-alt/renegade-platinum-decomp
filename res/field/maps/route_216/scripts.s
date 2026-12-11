#include "macros/scrcmd.inc"
#include "res/text/bank/route_216.h"


    ScriptEntry Route216_CantRideBike_Unused
    ScriptEntry Route216_ArrowSignpostMtCoronet
    ScriptEntry Route216_SignboardSnowboundLodge
    ScriptEntry Route216_WorkerBlocksRoute217_1
    ScriptEntry Route216_WorkerBlocksRoute217_2
    ScriptEntryEnd

Route216_CantRideBike_Unused:
    NPCMessage Route216_Text_CantRideBikeOnSnow
    End

Route216_ArrowSignpostMtCoronet:
    ShowArrowSign Route216_Text_SignMtCoronet
    End

Route216_SignboardSnowboundLodge:
    ShowLandmarkSign Route216_Text_SignSnowboundLodge
    End

Route216_WorkerBlocksRoute217_1:
    NPCMessage Route216_Text_Imported_003
    End

Route216_WorkerBlocksRoute217_2:
    NPCMessage Route216_Text_Imported_004
    End

    .balign 4, 0
