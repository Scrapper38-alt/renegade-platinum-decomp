#include "macros/scrcmd.inc"
#include "res/text/bank/restaurant.h"
#include "res/field/maps/locals/restaurant.h"

    ScriptEntry Restaurant_Waiter
    ScriptEntry Restaurant_OnTransition
    ScriptEntry Restaurant_OnFrame_Closed
    ScriptEntry Restaurant_ArtistIsmael
    ScriptEntry Restaurant_BeautyHarley
    ScriptEntry Restaurant_RichBoyRoman
    ScriptEntry Restaurant_LadyKylie
    ScriptEntry Restaurant_GentlemanLeonardo
    ScriptEntry Restaurant_SocialiteRebecca
    ScriptEntry Restaurant_CollectorEugene
    ScriptEntry Restaurant_AromaLadyAlison
    ScriptEntry Restaurant_SchoolKidEsteban
    ScriptEntry Restaurant_PokefanMeredith
    ScriptEntry Restaurant_VeteranEmanuel
    ScriptEntry Restaurant_LassBlythe
    ScriptEntry Restaurant_CameramanDarryl
    ScriptEntry Restaurant_ReporterValerie
    ScriptEntry Restaurant_PIKendrick
    ScriptEntry Restaurant_BeautyGabriella
    ScriptEntry Restaurant_ScientistEmilio
    ScriptEntry Restaurant_BreederKaylee
    ScriptEntry Restaurant_Waiter2
    ScriptEntryEnd


Restaurant_OnTransition:
    End

Restaurant_OnFrame_Closed:
    LockAll
    ApplyMovement LOCALID_PLAYER, Restaurant_Movement_FaceEast
    WaitMovement
    WaitTime 20, VAR_RESULT
    Message Restaurant_Text_WeAreNowClosed
    CloseMessage
    ReleaseAll
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    Warp 0x0150, 0x02C2, 0x0317, 1
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    End

Restaurant_Waiter:
    NPCMessage Restaurant_Text_PartakeInBattles
    End

Restaurant_ArtistIsmael:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0218
    CheckTrainerFlag 0x0218
    GoToIf 1, Restaurant_Script_0703
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_IsmaelNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x40FB
    GoToIfEq VAR_0x8008, 0, Restaurant_IsmaelAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_IsmaelAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_IsmaelAskBattle2
    ReleaseAll
    End

Restaurant_BeautyHarley:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0227
    CheckTrainerFlag 0x0227
    GoToIf 1, Restaurant_Script_07A2
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_HarleyNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x40FB
    GoToIfEq VAR_0x8008, 0, Restaurant_HarleyAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_HarleyAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_HarleyAskBattle2
    ReleaseAll
    End

Restaurant_RichBoyRoman:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0221
    CheckTrainerFlag 0x0221
    GoToIf 1, Restaurant_Script_0841
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_RomanNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x40FC
    GoToIfEq VAR_0x8008, 0, Restaurant_RomanAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_RomanAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_RomanAskBattle2
    ReleaseAll
    End

Restaurant_LadyKylie:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0222
    CheckTrainerFlag 0x0222
    GoToIf 1, Restaurant_Script_08E0
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_KylieNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x40FC
    GoToIfEq VAR_0x8008, 0, Restaurant_KylieAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_KylieAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_KylieAskBattle2
    ReleaseAll
    End

Restaurant_GentlemanLeonardo:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x021E
    CheckTrainerFlag 0x021E
    GoToIf 1, Restaurant_Script_097F
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_LeonardoNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x40FD
    GoToIfEq VAR_0x8008, 0, Restaurant_LeonardoAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_LeonardoAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_LeonardoAskBattle2
    ReleaseAll
    End

Restaurant_SocialiteRebecca:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x021F
    CheckTrainerFlag 0x021F
    GoToIf 1, Restaurant_Script_0A1E
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_RebeccaNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x40FD
    GoToIfEq VAR_0x8008, 0, Restaurant_RebeccaAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_RebeccaAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_RebeccaAskBattle2
    ReleaseAll
    End

Restaurant_CollectorEugene:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x021B
    CheckTrainerFlag 0x021B
    GoToIf 1, Restaurant_Script_0ABD
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_EugeneNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x40FE
    GoToIfEq VAR_0x8008, 0, Restaurant_EugeneAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_EugeneAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_EugeneAskBattle2
    ReleaseAll
    End

Restaurant_AromaLadyAlison:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0217
    CheckTrainerFlag 0x0217
    GoToIf 1, Restaurant_Script_0B5C
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_AlisonNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x40FE
    GoToIfEq VAR_0x8008, 0, Restaurant_AlisonAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_AlisonAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_AlisonAskBattle2
    ReleaseAll
    End

Restaurant_SchoolKidEsteban:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0224
    CheckTrainerFlag 0x0224
    GoToIf 1, Restaurant_Script_0BFB
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_EstebanNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x40FF
    GoToIfEq VAR_0x8008, 0, Restaurant_EstebanAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_EstebanAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_EstebanAskBattle2
    ReleaseAll
    End

Restaurant_PokefanMeredith:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x021C
    CheckTrainerFlag 0x021C
    GoToIf 1, Restaurant_Script_0C9A
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_MeredithNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x40FF
    GoToIfEq VAR_0x8008, 0, Restaurant_MeredithAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_MeredithAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_MeredithAskBattle2
    ReleaseAll
    End

Restaurant_VeteranEmanuel:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0228
    CheckTrainerFlag 0x0228
    GoToIf 1, Restaurant_Script_0D39
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_EmanuelNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x4100
    GoToIfEq VAR_0x8008, 0, Restaurant_EmanuelAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_EmanuelAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_EmanuelAskBattle2
    ReleaseAll
    End

Restaurant_LassBlythe:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0220
    CheckTrainerFlag 0x0220
    GoToIf 1, Restaurant_Script_0DD8
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_BlytheNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x4100
    GoToIfEq VAR_0x8008, 0, Restaurant_BlytheAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_BlytheAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_BlytheAskBattle2
    ReleaseAll
    End

Restaurant_CameramanDarryl:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x021A
    CheckTrainerFlag 0x021A
    GoToIf 1, Restaurant_Script_0E77
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_DarrylNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x4101
    GoToIfEq VAR_0x8008, 0, Restaurant_DarrylAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_DarrylAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_DarrylAskBattle2
    ReleaseAll
    End

Restaurant_ReporterValerie:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0223
    CheckTrainerFlag 0x0223
    GoToIf 1, Restaurant_Script_0F16
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_ValerieNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x4101
    GoToIfEq VAR_0x8008, 0, Restaurant_ValerieAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_ValerieAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_ValerieAskBattle2
    ReleaseAll
    End

Restaurant_PIKendrick:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x021D
    CheckTrainerFlag 0x021D
    GoToIf 1, Restaurant_Script_0FB5
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_KendrickNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x4102
    GoToIfEq VAR_0x8008, 0, Restaurant_KendrickAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_KendrickAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_KendrickAskBattle2
    ReleaseAll
    End

Restaurant_BeautyGabriella:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0226
    CheckTrainerFlag 0x0226
    GoToIf 1, Restaurant_Script_1054
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_GabriellaNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x4102
    GoToIfEq VAR_0x8008, 0, Restaurant_GabriellaAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_GabriellaAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_GabriellaAskBattle2
    ReleaseAll
    End

Restaurant_ScientistEmilio:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0225
    CheckTrainerFlag 0x0225
    GoToIf 1, Restaurant_Script_10F3
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_EmilioNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x4103
    GoToIfEq VAR_0x8008, 0, Restaurant_EmilioAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_EmilioAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_EmilioAskBattle2
    ReleaseAll
    End

Restaurant_BreederKaylee:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    CheckTrainerFlag 0x0219
    CheckTrainerFlag 0x0219
    GoToIf 1, Restaurant_Script_1192
    CountAliveMonsExcept VAR_RESULT, 6
    GoToIfEq VAR_RESULT, 1, Restaurant_KayleeNeedMultiplePokemon
    SetVarFromVar VAR_0x8008, 0x4103
    GoToIfEq VAR_0x8008, 0, Restaurant_KayleeAskBattle0
    GoToIfEq VAR_0x8008, 1, Restaurant_KayleeAskBattle1
    GoToIfEq VAR_0x8008, 2, Restaurant_KayleeAskBattle2
    ReleaseAll
    End

Restaurant_Waiter2:
    NPCMessage Restaurant_Text_Imported_236
    End

Restaurant_Script_0703:
    SetVarFromVar VAR_0x8008, 0x40FB
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1231
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_123C
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1247
    End

Restaurant_IsmaelNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_IsmaelNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_IsmaelFaceEast
    ReleaseAll
    End

Restaurant_IsmaelAskBattle0:
    Message Restaurant_Text_IsmaelIntro0
    FacePlayer
    Message Restaurant_Text_IsmaelAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_125E
    GoTo Restaurant_Script_12B6

Restaurant_IsmaelAskBattle1:
    Message Restaurant_Text_IsmaelIntro1
    FacePlayer
    Message Restaurant_Text_IsmaelAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_125E
    GoTo Restaurant_Script_12B6

Restaurant_IsmaelAskBattle2:
    Message Restaurant_Text_IsmaelIntro2
    FacePlayer
    Message Restaurant_Text_IsmaelAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_125E
    GoTo Restaurant_Script_12B6

Restaurant_Script_07A2:
    SetVarFromVar VAR_0x8008, 0x40FB
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_12C2
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_12CD
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_12D8
    End

Restaurant_HarleyNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_HarleyNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_HarleyFaceWest
    ReleaseAll
    End

Restaurant_HarleyAskBattle0:
    Message Restaurant_Text_HarleyIntro0
    FacePlayer
    Message Restaurant_Text_HarleyAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_12EF
    GoTo Restaurant_Script_1347

Restaurant_HarleyAskBattle1:
    Message Restaurant_Text_HarleyIntro1
    FacePlayer
    Message Restaurant_Text_HarleyAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_12EF
    GoTo Restaurant_Script_1347

Restaurant_HarleyAskBattle2:
    Message Restaurant_Text_HarleyIntro2
    FacePlayer
    Message Restaurant_Text_HarleyAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_12EF
    GoTo Restaurant_Script_1347

Restaurant_Script_0841:
    SetVarFromVar VAR_0x8008, 0x40FC
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1353
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_135E
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1369
    End

Restaurant_RomanNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_RomanNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_RomanFaceEast
    ReleaseAll
    End

Restaurant_RomanAskBattle0:
    Message Restaurant_Text_RomanIntro0
    FacePlayer
    Message Restaurant_Text_RomanAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1380
    GoTo Restaurant_Script_13D8

Restaurant_RomanAskBattle1:
    Message Restaurant_Text_RomanIntro1
    FacePlayer
    Message Restaurant_Text_RomanAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1380
    GoTo Restaurant_Script_13D8

Restaurant_RomanAskBattle2:
    Message Restaurant_Text_RomanIntro2
    FacePlayer
    Message Restaurant_Text_RomanAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1380
    GoTo Restaurant_Script_13D8

Restaurant_Script_08E0:
    SetVarFromVar VAR_0x8008, 0x40FC
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_13E4
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_13EF
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_13FA
    End

Restaurant_KylieNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_KylieNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_KylieFaceWest
    ReleaseAll
    End

Restaurant_KylieAskBattle0:
    Message Restaurant_Text_KylieIntro0
    FacePlayer
    Message Restaurant_Text_KylieAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1411
    GoTo Restaurant_Script_1469

Restaurant_KylieAskBattle1:
    Message Restaurant_Text_KylieIntro1
    FacePlayer
    Message Restaurant_Text_KylieAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1411
    GoTo Restaurant_Script_1469

Restaurant_KylieAskBattle2:
    Message Restaurant_Text_KylieIntro2
    FacePlayer
    Message Restaurant_Text_KylieAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1411
    GoTo Restaurant_Script_1469

Restaurant_Script_097F:
    SetVarFromVar VAR_0x8008, 0x40FD
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1475
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1480
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_148B
    End

Restaurant_LeonardoNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_LeonardoNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_LeonardoFaceEast
    ReleaseAll
    End

Restaurant_LeonardoAskBattle0:
    Message Restaurant_Text_LeonardoIntro0
    FacePlayer
    Message Restaurant_Text_LeonardoAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_14A2
    GoTo Restaurant_Script_14FA

Restaurant_LeonardoAskBattle1:
    Message Restaurant_Text_LeonardoIntro1
    FacePlayer
    Message Restaurant_Text_LeonardoAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_14A2
    GoTo Restaurant_Script_14FA

Restaurant_LeonardoAskBattle2:
    Message Restaurant_Text_LeonardoIntro2
    FacePlayer
    Message Restaurant_Text_LeonardoAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_14A2
    GoTo Restaurant_Script_14FA

Restaurant_Script_0A1E:
    SetVarFromVar VAR_0x8008, 0x40FD
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1506
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1511
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_151C
    End

Restaurant_RebeccaNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_RebeccaNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_RebeccaFaceWest
    ReleaseAll
    End

Restaurant_RebeccaAskBattle0:
    Message Restaurant_Text_RebeccaIntro0
    FacePlayer
    Message Restaurant_Text_RebeccaAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1533
    GoTo Restaurant_Script_158B

Restaurant_RebeccaAskBattle1:
    Message Restaurant_Text_RebeccaIntro1
    FacePlayer
    Message Restaurant_Text_RebeccaAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1533
    GoTo Restaurant_Script_158B

Restaurant_RebeccaAskBattle2:
    Message Restaurant_Text_RebeccaIntro2
    FacePlayer
    Message Restaurant_Text_RebeccaAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1533
    GoTo Restaurant_Script_158B

Restaurant_Script_0ABD:
    SetVarFromVar VAR_0x8008, 0x40FE
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1597
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_15A2
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_15AD
    End

Restaurant_EugeneNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_EugeneNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_EugeneFaceEast
    ReleaseAll
    End

Restaurant_EugeneAskBattle0:
    Message Restaurant_Text_EugeneIntro0
    FacePlayer
    Message Restaurant_Text_EugeneAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_15C4
    GoTo Restaurant_Script_161C

Restaurant_EugeneAskBattle1:
    Message Restaurant_Text_EugeneIntro1
    FacePlayer
    Message Restaurant_Text_EugeneAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_15C4
    GoTo Restaurant_Script_161C

Restaurant_EugeneAskBattle2:
    Message Restaurant_Text_EugeneIntro2
    FacePlayer
    Message Restaurant_Text_EugeneAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_15C4
    GoTo Restaurant_Script_161C

Restaurant_Script_0B5C:
    SetVarFromVar VAR_0x8008, 0x40FE
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1628
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1633
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_163E
    End

Restaurant_AlisonNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_AlisonNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_AlisonFaceWest
    ReleaseAll
    End

Restaurant_AlisonAskBattle0:
    Message Restaurant_Text_AlisonIntro0
    FacePlayer
    Message Restaurant_Text_AlisonAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1655
    GoTo Restaurant_Script_16AD

Restaurant_AlisonAskBattle1:
    Message Restaurant_Text_AlisonIntro1
    FacePlayer
    Message Restaurant_Text_AlisonAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1655
    GoTo Restaurant_Script_16AD

Restaurant_AlisonAskBattle2:
    Message Restaurant_Text_AlisonIntro2
    FacePlayer
    Message Restaurant_Text_AlisonAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1655
    GoTo Restaurant_Script_16AD

Restaurant_Script_0BFB:
    SetVarFromVar VAR_0x8008, 0x40FF
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_16B9
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_16C4
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_16CF
    End

Restaurant_EstebanNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_EstebanNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_EstebanFaceEast
    ReleaseAll
    End

Restaurant_EstebanAskBattle0:
    Message Restaurant_Text_EstebanIntro0
    FacePlayer
    Message Restaurant_Text_EstebanAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_16E6
    GoTo Restaurant_Script_173E

Restaurant_EstebanAskBattle1:
    Message Restaurant_Text_EstebanIntro1
    FacePlayer
    Message Restaurant_Text_EstebanAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_16E6
    GoTo Restaurant_Script_173E

Restaurant_EstebanAskBattle2:
    Message Restaurant_Text_EstebanIntro2
    FacePlayer
    Message Restaurant_Text_EstebanAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_16E6
    GoTo Restaurant_Script_173E

Restaurant_Script_0C9A:
    SetVarFromVar VAR_0x8008, 0x40FF
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_174A
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1755
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1760
    End

Restaurant_MeredithNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_MeredithNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_MeredithFaceWest
    ReleaseAll
    End

Restaurant_MeredithAskBattle0:
    Message Restaurant_Text_MeredithIntro0
    FacePlayer
    Message Restaurant_Text_MeredithAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1777
    GoTo Restaurant_Script_17CF

Restaurant_MeredithAskBattle1:
    Message Restaurant_Text_MeredithIntro1
    FacePlayer
    Message Restaurant_Text_MeredithAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1777
    GoTo Restaurant_Script_17CF

Restaurant_MeredithAskBattle2:
    Message Restaurant_Text_MeredithIntro2
    FacePlayer
    Message Restaurant_Text_MeredithAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1777
    GoTo Restaurant_Script_17CF

Restaurant_Script_0D39:
    SetVarFromVar VAR_0x8008, 0x4100
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_17DB
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_17E6
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_17F1
    End

Restaurant_EmanuelNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_EmanuelNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_EmanuelFaceEast
    ReleaseAll
    End

Restaurant_EmanuelAskBattle0:
    Message Restaurant_Text_EmanuelIntro0
    FacePlayer
    Message Restaurant_Text_EmanuelAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1808
    GoTo Restaurant_Script_1860

Restaurant_EmanuelAskBattle1:
    Message Restaurant_Text_EmanuelIntro1
    FacePlayer
    Message Restaurant_Text_EmanuelAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1808
    GoTo Restaurant_Script_1860

Restaurant_EmanuelAskBattle2:
    Message Restaurant_Text_EmanuelIntro2
    FacePlayer
    Message Restaurant_Text_EmanuelAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1808
    GoTo Restaurant_Script_1860

Restaurant_Script_0DD8:
    SetVarFromVar VAR_0x8008, 0x4100
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_186C
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1877
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1882
    End

Restaurant_BlytheNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_BlytheNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_BlytheFaceWest
    ReleaseAll
    End

Restaurant_BlytheAskBattle0:
    Message Restaurant_Text_BlytheIntro0
    FacePlayer
    Message Restaurant_Text_BlytheAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1899
    GoTo Restaurant_Script_18F1

Restaurant_BlytheAskBattle1:
    Message Restaurant_Text_BlytheIntro1
    FacePlayer
    Message Restaurant_Text_BlytheAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1899
    GoTo Restaurant_Script_18F1

Restaurant_BlytheAskBattle2:
    Message Restaurant_Text_BlytheIntro2
    FacePlayer
    Message Restaurant_Text_BlytheAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1899
    GoTo Restaurant_Script_18F1

Restaurant_Script_0E77:
    SetVarFromVar VAR_0x8008, 0x4101
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_18FD
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1908
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1913
    End

Restaurant_DarrylNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_DarrylNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_DarrylFaceEast
    ReleaseAll
    End

Restaurant_DarrylAskBattle0:
    Message Restaurant_Text_DarrylIntro0
    FacePlayer
    Message Restaurant_Text_DarrylAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_192A
    GoTo Restaurant_Script_1982

Restaurant_DarrylAskBattle1:
    Message Restaurant_Text_DarrylIntro1
    FacePlayer
    Message Restaurant_Text_DarrylAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_192A
    GoTo Restaurant_Script_1982

Restaurant_DarrylAskBattle2:
    Message Restaurant_Text_DarrylIntro2
    FacePlayer
    Message Restaurant_Text_DarrylAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_192A
    GoTo Restaurant_Script_1982

Restaurant_Script_0F16:
    SetVarFromVar VAR_0x8008, 0x4101
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_198E
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1999
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_19A4
    End

Restaurant_ValerieNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_ValerieNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_ValerieFaceWest
    ReleaseAll
    End

Restaurant_ValerieAskBattle0:
    Message Restaurant_Text_ValerieIntro0
    FacePlayer
    Message Restaurant_Text_ValerieAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_19BB
    GoTo Restaurant_Script_1A13

Restaurant_ValerieAskBattle1:
    Message Restaurant_Text_ValerieIntro1
    FacePlayer
    Message Restaurant_Text_ValerieAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_19BB
    GoTo Restaurant_Script_1A13

Restaurant_ValerieAskBattle2:
    Message Restaurant_Text_ValerieIntro2
    FacePlayer
    Message Restaurant_Text_ValerieAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_19BB
    GoTo Restaurant_Script_1A13

Restaurant_Script_0FB5:
    SetVarFromVar VAR_0x8008, 0x4102
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1A1F
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1A2A
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1A35
    End

Restaurant_KendrickNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_KendrickNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_KendrickFaceEast
    ReleaseAll
    End

Restaurant_KendrickAskBattle0:
    Message Restaurant_Text_KendrickIntro0
    FacePlayer
    Message Restaurant_Text_KendrickAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1A4C
    GoTo Restaurant_Script_1AA4

Restaurant_KendrickAskBattle1:
    Message Restaurant_Text_KendrickIntro1
    FacePlayer
    Message Restaurant_Text_KendrickAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1A4C
    GoTo Restaurant_Script_1AA4

Restaurant_KendrickAskBattle2:
    Message Restaurant_Text_KendrickIntro2
    FacePlayer
    Message Restaurant_Text_KendrickAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1A4C
    GoTo Restaurant_Script_1AA4

Restaurant_Script_1054:
    SetVarFromVar VAR_0x8008, 0x4102
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1AB0
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1ABB
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1AC6
    End

Restaurant_GabriellaNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_GabriellaNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_GabriellaFaceWest
    ReleaseAll
    End

Restaurant_GabriellaAskBattle0:
    Message Restaurant_Text_GabriellaIntro0
    FacePlayer
    Message Restaurant_Text_GabriellaAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1ADD
    GoTo Restaurant_Script_1B35

Restaurant_GabriellaAskBattle1:
    Message Restaurant_Text_GabriellaIntro1
    FacePlayer
    Message Restaurant_Text_GabriellaAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1ADD
    GoTo Restaurant_Script_1B35

Restaurant_GabriellaAskBattle2:
    Message Restaurant_Text_GabriellaIntro2
    FacePlayer
    Message Restaurant_Text_GabriellaAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1ADD
    GoTo Restaurant_Script_1B35

Restaurant_Script_10F3:
    SetVarFromVar VAR_0x8008, 0x4103
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1B41
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1B4C
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1B57
    End

Restaurant_EmilioNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_EmilioNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_EmilioFaceEast
    ReleaseAll
    End

Restaurant_EmilioAskBattle0:
    Message Restaurant_Text_EmilioIntro0
    FacePlayer
    Message Restaurant_Text_EmilioAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1B6E
    GoTo Restaurant_Script_1BC6

Restaurant_EmilioAskBattle1:
    Message Restaurant_Text_EmilioIntro1
    FacePlayer
    Message Restaurant_Text_EmilioAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1B6E
    GoTo Restaurant_Script_1BC6

Restaurant_EmilioAskBattle2:
    Message Restaurant_Text_EmilioIntro2
    FacePlayer
    Message Restaurant_Text_EmilioAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1B6E
    GoTo Restaurant_Script_1BC6

Restaurant_Script_1192:
    SetVarFromVar VAR_0x8008, 0x4103
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1BD2
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1BDD
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1BE8
    End

Restaurant_KayleeNeedMultiplePokemon:
    FacePlayer
    Message Restaurant_Text_KayleeNeedMultiplePokemon
    WaitButton
    CloseMessage
    Call Restaurant_KayleeFaceWest
    ReleaseAll
    End

Restaurant_KayleeAskBattle0:
    Message Restaurant_Text_KayleeIntro0
    FacePlayer
    Message Restaurant_Text_KayleeAskBattle0
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1BFF
    GoTo Restaurant_Script_1C57

Restaurant_KayleeAskBattle1:
    Message Restaurant_Text_KayleeIntro1
    FacePlayer
    Message Restaurant_Text_KayleeAskBattle1
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1BFF
    GoTo Restaurant_Script_1C57

Restaurant_KayleeAskBattle2:
    Message Restaurant_Text_KayleeIntro2
    FacePlayer
    Message Restaurant_Text_KayleeAskBattle2
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1BFF
    GoTo Restaurant_Script_1C57

Restaurant_Script_1231:
    Message Restaurant_Text_IsmaelDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_123C:
    Message Restaurant_Text_IsmaelDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1247:
    Message Restaurant_Text_IsmaelDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_IsmaelFaceEast:
    ApplyMovement LOCALID_ARTIST_ISMAEL, Restaurant_Movement_FaceEast
    WaitMovement
    Return

Restaurant_Script_125E:
    CloseMessage
    StartTrainerBattle 0x0218, 0x0227
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x0218
    SetTrainerFlag 0x0227
    Call Restaurant_IsmaelFaceEast
    SetVarFromVar VAR_0x8008, 0x40FB
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1C69
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1C74
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1C7F
    ReleaseAll
    End

Restaurant_Script_12B6:
    CloseMessage
    Call Restaurant_IsmaelFaceEast
    ReleaseAll
    End

Restaurant_Script_12C2:
    Message Restaurant_Text_HarleyDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_12CD:
    Message Restaurant_Text_HarleyDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_12D8:
    Message Restaurant_Text_HarleyDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_HarleyFaceWest:
    ApplyMovement LOCALID_BEAUTY_HARLEY, Restaurant_Movement_FaceWest
    WaitMovement
    Return

Restaurant_Script_12EF:
    CloseMessage
    StartTrainerBattle 0x0218, 0x0227
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x0218
    SetTrainerFlag 0x0227
    Call Restaurant_HarleyFaceWest
    SetVarFromVar VAR_0x8008, 0x40FB
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1C8A
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1C95
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1CA0
    ReleaseAll
    End

Restaurant_Script_1347:
    CloseMessage
    Call Restaurant_HarleyFaceWest
    ReleaseAll
    End

Restaurant_Script_1353:
    Message Restaurant_Text_RomanDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_135E:
    Message Restaurant_Text_RomanDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1369:
    Message Restaurant_Text_RomanDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_RomanFaceEast:
    ApplyMovement LOCALID_RICH_BOY_ROMAN, Restaurant_Movement_FaceEast
    WaitMovement
    Return

Restaurant_Script_1380:
    CloseMessage
    StartTrainerBattle 0x0221, 0x0222
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x0221
    SetTrainerFlag 0x0222
    Call Restaurant_RomanFaceEast
    SetVarFromVar VAR_0x8008, 0x40FC
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1CAB
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1CB6
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1CC1
    ReleaseAll
    End

Restaurant_Script_13D8:
    CloseMessage
    Call Restaurant_RomanFaceEast
    ReleaseAll
    End

Restaurant_Script_13E4:
    Message Restaurant_Text_KylieDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_13EF:
    Message Restaurant_Text_KylieDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_13FA:
    Message Restaurant_Text_KylieDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_KylieFaceWest:
    ApplyMovement LOCALID_LADY_KYLIE, Restaurant_Movement_FaceWest
    WaitMovement
    Return

Restaurant_Script_1411:
    CloseMessage
    StartTrainerBattle 0x0221, 0x0222
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x0221
    SetTrainerFlag 0x0222
    Call Restaurant_KylieFaceWest
    SetVarFromVar VAR_0x8008, 0x40FC
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1CCC
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1CD7
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1CE2
    ReleaseAll
    End

Restaurant_Script_1469:
    CloseMessage
    Call Restaurant_KylieFaceWest
    ReleaseAll
    End

Restaurant_Script_1475:
    Message Restaurant_Text_LeonardoDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1480:
    Message Restaurant_Text_LeonardoDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_148B:
    Message Restaurant_Text_LeonardoDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_LeonardoFaceEast:
    ApplyMovement LOCALID_GENTLEMAN_LEONARDO, Restaurant_Movement_FaceEast
    WaitMovement
    Return

Restaurant_Script_14A2:
    CloseMessage
    StartTrainerBattle 0x021E, 0x021F
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x021E
    SetTrainerFlag 0x021F
    Call Restaurant_LeonardoFaceEast
    SetVarFromVar VAR_0x8008, 0x40FD
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1CED
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1CF8
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1D03
    ReleaseAll
    End

Restaurant_Script_14FA:
    CloseMessage
    Call Restaurant_LeonardoFaceEast
    ReleaseAll
    End

Restaurant_Script_1506:
    Message Restaurant_Text_RebeccaDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1511:
    Message Restaurant_Text_RebeccaDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_151C:
    Message Restaurant_Text_RebeccaDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_RebeccaFaceWest:
    ApplyMovement LOCALID_SOCIALITE_REBECCA, Restaurant_Movement_FaceWest
    WaitMovement
    Return

Restaurant_Script_1533:
    CloseMessage
    StartTrainerBattle 0x021E, 0x021F
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x021E
    SetTrainerFlag 0x021F
    Call Restaurant_RebeccaFaceWest
    SetVarFromVar VAR_0x8008, 0x40FD
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1D0E
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1D19
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1D24
    ReleaseAll
    End

Restaurant_Script_158B:
    CloseMessage
    Call Restaurant_RebeccaFaceWest
    ReleaseAll
    End

Restaurant_Script_1597:
    Message Restaurant_Text_EugeneDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_15A2:
    Message Restaurant_Text_EugeneDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_15AD:
    Message Restaurant_Text_EugeneDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_EugeneFaceEast:
    ApplyMovement LOCALID_COLLECTOR_EUGINE, Restaurant_Movement_FaceEast
    WaitMovement
    Return

Restaurant_Script_15C4:
    CloseMessage
    StartTrainerBattle 0x021B, 0x0217
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x021B
    SetTrainerFlag 0x0217
    Call Restaurant_EugeneFaceEast
    SetVarFromVar VAR_0x8008, 0x40FE
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1D2F
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1D3A
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1D45
    ReleaseAll
    End

Restaurant_Script_161C:
    CloseMessage
    Call Restaurant_EugeneFaceEast
    ReleaseAll
    End

Restaurant_Script_1628:
    Message Restaurant_Text_AlisonDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1633:
    Message Restaurant_Text_AlisonDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_163E:
    Message Restaurant_Text_AlisonDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_AlisonFaceWest:
    ApplyMovement LOCALID_AROMA_LADY_ALISON, Restaurant_Movement_FaceWest
    WaitMovement
    Return

Restaurant_Script_1655:
    CloseMessage
    StartTrainerBattle 0x021B, 0x0217
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x021B
    SetTrainerFlag 0x0217
    Call Restaurant_AlisonFaceWest
    SetVarFromVar VAR_0x8008, 0x40FE
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1D50
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1D5B
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1D66
    ReleaseAll
    End

Restaurant_Script_16AD:
    CloseMessage
    Call Restaurant_AlisonFaceWest
    ReleaseAll
    End

Restaurant_Script_16B9:
    Message Restaurant_Text_EstebanDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_16C4:
    Message Restaurant_Text_EstebanDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_16CF:
    Message Restaurant_Text_EstebanDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_EstebanFaceEast:
    ApplyMovement LOCALID_SCHOOL_KID_ESTEBAN, Restaurant_Movement_FaceEast
    WaitMovement
    Return

Restaurant_Script_16E6:
    CloseMessage
    StartTrainerBattle 0x0224, 0x021C
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x0224
    SetTrainerFlag 0x021C
    Call Restaurant_EstebanFaceEast
    SetVarFromVar VAR_0x8008, 0x40FF
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1D71
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1D7C
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1D87
    ReleaseAll
    End

Restaurant_Script_173E:
    CloseMessage
    Call Restaurant_EstebanFaceEast
    ReleaseAll
    End

Restaurant_Script_174A:
    Message Restaurant_Text_MeredithDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1755:
    Message Restaurant_Text_MeredithDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1760:
    Message Restaurant_Text_MeredithDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_MeredithFaceWest:
    ApplyMovement LOCALID_POKEFAN_MEREDITH, Restaurant_Movement_FaceWest
    WaitMovement
    Return

Restaurant_Script_1777:
    CloseMessage
    StartTrainerBattle 0x0224, 0x021C
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x0224
    SetTrainerFlag 0x021C
    Call Restaurant_MeredithFaceWest
    SetVarFromVar VAR_0x8008, 0x40FF
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1D92
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1D9D
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1DA8
    ReleaseAll
    End

Restaurant_Script_17CF:
    CloseMessage
    Call Restaurant_MeredithFaceWest
    ReleaseAll
    End

Restaurant_Script_17DB:
    Message Restaurant_Text_EmanuelDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_17E6:
    Message Restaurant_Text_EmanuelDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_17F1:
    Message Restaurant_Text_EmanuelDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_EmanuelFaceEast:
    ApplyMovement LOCALID_VETERAN_EMANUEL, Restaurant_Movement_FaceEast
    WaitMovement
    Return

Restaurant_Script_1808:
    CloseMessage
    StartTrainerBattle 0x0228, 0x0220
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x0228
    SetTrainerFlag 0x0220
    Call Restaurant_EmanuelFaceEast
    SetVarFromVar VAR_0x8008, 0x4100
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1DB3
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1DBE
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1DC9
    ReleaseAll
    End

Restaurant_Script_1860:
    CloseMessage
    Call Restaurant_EmanuelFaceEast
    ReleaseAll
    End

Restaurant_Script_186C:
    Message Restaurant_Text_BlytheDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1877:
    Message Restaurant_Text_BlytheDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1882:
    Message Restaurant_Text_BlytheDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_BlytheFaceWest:
    ApplyMovement LOCALID_LASS_BLYTHE, Restaurant_Movement_FaceWest
    WaitMovement
    Return

Restaurant_Script_1899:
    CloseMessage
    StartTrainerBattle 0x0228, 0x0220
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x0228
    SetTrainerFlag 0x0220
    Call Restaurant_BlytheFaceWest
    SetVarFromVar VAR_0x8008, 0x4100
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1DD4
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1DDF
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1DEA
    ReleaseAll
    End

Restaurant_Script_18F1:
    CloseMessage
    Call Restaurant_BlytheFaceWest
    ReleaseAll
    End

Restaurant_Script_18FD:
    Message Restaurant_Text_DarrylDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1908:
    Message Restaurant_Text_DarrylDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1913:
    Message Restaurant_Text_DarrylDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_DarrylFaceEast:
    ApplyMovement LOCALID_CAMERAMAN_DARRYL, Restaurant_Movement_FaceEast
    WaitMovement
    Return

Restaurant_Script_192A:
    CloseMessage
    StartTrainerBattle 0x021A, 0x0223
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x021A
    SetTrainerFlag 0x0223
    Call Restaurant_DarrylFaceEast
    SetVarFromVar VAR_0x8008, 0x4101
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1DF5
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1E00
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1E0B
    ReleaseAll
    End

Restaurant_Script_1982:
    CloseMessage
    Call Restaurant_DarrylFaceEast
    ReleaseAll
    End

Restaurant_Script_198E:
    Message Restaurant_Text_ValerieDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1999:
    Message Restaurant_Text_ValerieDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_19A4:
    Message Restaurant_Text_ValerieDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_ValerieFaceWest:
    ApplyMovement LOCALID_REPORTER_VALERIE, Restaurant_Movement_FaceWest
    WaitMovement
    Return

Restaurant_Script_19BB:
    CloseMessage
    StartTrainerBattle 0x021A, 0x0223
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x021A
    SetTrainerFlag 0x0223
    Call Restaurant_ValerieFaceWest
    SetVarFromVar VAR_0x8008, 0x4101
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1E16
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1E21
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1E2C
    ReleaseAll
    End

Restaurant_Script_1A13:
    CloseMessage
    Call Restaurant_ValerieFaceWest
    ReleaseAll
    End

Restaurant_Script_1A1F:
    Message Restaurant_Text_KendrickDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1A2A:
    Message Restaurant_Text_KendrickDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1A35:
    Message Restaurant_Text_KendrickDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_KendrickFaceEast:
    ApplyMovement LOCALID_PI_KENDRICK, Restaurant_Movement_FaceEast
    WaitMovement
    Return

Restaurant_Script_1A4C:
    CloseMessage
    StartTrainerBattle 0x021D, 0x0226
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x021D
    SetTrainerFlag 0x0226
    Call Restaurant_KendrickFaceEast
    SetVarFromVar VAR_0x8008, 0x4102
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1E37
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1E42
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1E4D
    ReleaseAll
    End

Restaurant_Script_1AA4:
    CloseMessage
    Call Restaurant_KendrickFaceEast
    ReleaseAll
    End

Restaurant_Script_1AB0:
    Message Restaurant_Text_GabriellaDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1ABB:
    Message Restaurant_Text_GabriellaDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1AC6:
    Message Restaurant_Text_GabriellaDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_GabriellaFaceWest:
    ApplyMovement LOCALID_BEAUTY_GABRIELLA, Restaurant_Movement_FaceWest
    WaitMovement
    Return

Restaurant_Script_1ADD:
    CloseMessage
    StartTrainerBattle 0x021D, 0x0226
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x021D
    SetTrainerFlag 0x0226
    Call Restaurant_GabriellaFaceWest
    SetVarFromVar VAR_0x8008, 0x4102
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1E58
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1E63
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1E6E
    ReleaseAll
    End

Restaurant_Script_1B35:
    CloseMessage
    Call Restaurant_GabriellaFaceWest
    ReleaseAll
    End

Restaurant_Script_1B41:
    Message Restaurant_Text_EmilioDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1B4C:
    Message Restaurant_Text_EmilioDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1B57:
    Message Restaurant_Text_EmilioDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_EmilioFaceEast:
    ApplyMovement LOCALID_SCIENTIST_EMILIO, Restaurant_Movement_FaceEast
    WaitMovement
    Return

Restaurant_Script_1B6E:
    CloseMessage
    StartTrainerBattle 0x0225, 0x0219
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x0225
    SetTrainerFlag 0x0219
    Call Restaurant_EmilioFaceEast
    SetVarFromVar VAR_0x8008, 0x4103
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1E79
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1E84
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1E8F
    ReleaseAll
    End

Restaurant_Script_1BC6:
    CloseMessage
    Call Restaurant_EmilioFaceEast
    ReleaseAll
    End

Restaurant_Script_1BD2:
    Message Restaurant_Text_KayleeDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1BDD:
    Message Restaurant_Text_KayleeDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1BE8:
    Message Restaurant_Text_KayleeDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_KayleeFaceWest:
    ApplyMovement LOCALID_BREEDER_KAYLEE, Restaurant_Movement_FaceWest
    WaitMovement
    Return

Restaurant_Script_1BFF:
    CloseMessage
    StartTrainerBattle 0x0225, 0x0219
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, 0, Restaurant_Script_1C63
    SetTrainerFlag 0x0225
    SetTrainerFlag 0x0219
    Call Restaurant_KayleeFaceWest
    SetVarFromVar VAR_0x8008, 0x4103
    GoToIfEq VAR_0x8008, 0, Restaurant_Script_1E9A
    GoToIfEq VAR_0x8008, 1, Restaurant_Script_1EA5
    GoToIfEq VAR_0x8008, 2, Restaurant_Script_1EB0
    ReleaseAll
    End

Restaurant_Script_1C57:
    CloseMessage
    Call Restaurant_KayleeFaceWest
    ReleaseAll
    End

Restaurant_Script_1C63:
    BlackOutFromBattle
    ReleaseAll
    End

Restaurant_Script_1C69:
    Message Restaurant_Text_IsmaelDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1C74:
    Message Restaurant_Text_IsmaelDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1C7F:
    Message Restaurant_Text_IsmaelDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1C8A:
    Message Restaurant_Text_HarleyDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1C95:
    Message Restaurant_Text_HarleyDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1CA0:
    Message Restaurant_Text_HarleyDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1CAB:
    Message Restaurant_Text_RomanDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1CB6:
    Message Restaurant_Text_RomanDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1CC1:
    Message Restaurant_Text_RomanDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1CCC:
    Message Restaurant_Text_KylieDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1CD7:
    Message Restaurant_Text_KylieDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1CE2:
    Message Restaurant_Text_KylieDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1CED:
    Message Restaurant_Text_LeonardoDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1CF8:
    Message Restaurant_Text_LeonardoDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D03:
    Message Restaurant_Text_LeonardoDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D0E:
    Message Restaurant_Text_RebeccaDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D19:
    Message Restaurant_Text_RebeccaDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D24:
    Message Restaurant_Text_RebeccaDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D2F:
    Message Restaurant_Text_EugeneDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D3A:
    Message Restaurant_Text_EugeneDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D45:
    Message Restaurant_Text_EugeneDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D50:
    Message Restaurant_Text_AlisonDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D5B:
    Message Restaurant_Text_AlisonDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D66:
    Message Restaurant_Text_AlisonDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D71:
    Message Restaurant_Text_EstebanDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D7C:
    Message Restaurant_Text_EstebanDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D87:
    Message Restaurant_Text_EstebanDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D92:
    Message Restaurant_Text_MeredithDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1D9D:
    Message Restaurant_Text_MeredithDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1DA8:
    Message Restaurant_Text_MeredithDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1DB3:
    Message Restaurant_Text_EmanuelDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1DBE:
    Message Restaurant_Text_EmanuelDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1DC9:
    Message Restaurant_Text_EmanuelDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1DD4:
    Message Restaurant_Text_BlytheDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1DDF:
    Message Restaurant_Text_BlytheDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1DEA:
    Message Restaurant_Text_BlytheDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1DF5:
    Message Restaurant_Text_DarrylDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E00:
    Message Restaurant_Text_DarrylDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E0B:
    Message Restaurant_Text_DarrylDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E16:
    Message Restaurant_Text_ValerieDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E21:
    Message Restaurant_Text_ValerieDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E2C:
    Message Restaurant_Text_ValerieDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E37:
    Message Restaurant_Text_KendrickDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E42:
    Message Restaurant_Text_KendrickDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E4D:
    Message Restaurant_Text_KendrickDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E58:
    Message Restaurant_Text_GabriellaDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E63:
    Message Restaurant_Text_GabriellaDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E6E:
    Message Restaurant_Text_GabriellaDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E79:
    Message Restaurant_Text_EmilioDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E84:
    Message Restaurant_Text_EmilioDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E8F:
    Message Restaurant_Text_EmilioDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1E9A:
    Message Restaurant_Text_KayleeDefeated0
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1EA5:
    Message Restaurant_Text_KayleeDefeated1
    WaitButton
    CloseMessage
    ReleaseAll
    End

Restaurant_Script_1EB0:
    Message Restaurant_Text_KayleeDefeated2
    WaitButton
    CloseMessage
    ReleaseAll
    End

    .balign 4, 0


Restaurant_Movement_FaceEast:
    FaceEast
    EndMovement

Restaurant_Movement_FaceWest:
    FaceWest
    EndMovement
