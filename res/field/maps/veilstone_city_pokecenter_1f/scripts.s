#include "macros/scrcmd.inc"
#include "res/text/bank/veilstone_city_pokecenter_1f.h"
#include "res/field/maps/locals/veilstone_city_pokecenter_1f.h"


    ScriptEntry VeilstoneCityPokecenter1F_Nurse
    ScriptEntry VeilstoneCityPokecenter1F_Socialite
    ScriptEntry VeilstoneCityPokecenter1F_SchoolKidM
    ScriptEntry VeilstoneCityPokecenter1F_Wyver
    ScriptEntry VeilstoneCityPokecenter1F_GameDirector
    ScriptEntryEnd

VeilstoneCityPokecenter1F_Nurse:
    SetVar VAR_0x8007, LOCALID_VEILSTONE_NURSE
    CallCommonScript CommonScript_PokecenterNurse
    End

VeilstoneCityPokecenter1F_Socialite:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferTMHMMoveName 0, ITEM_HM03
    Message VeilstoneCityPokecenter1F_Text_IfYouUseFly
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCityPokecenter1F_SchoolKidM:
    NPCMessage VeilstoneCityPokecenter1F_Text_MayleneIsCute
    End

VeilstoneCityPokecenter1F_Wyver:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckTrainerFlag TRAINER_RENEGADE_1024_WYVER
    GoToIfDefeated TRAINER_RENEGADE_1024_WYVER, VeilstoneCityPokecenter1F_WyverPostBattle
    Message VeilstoneCityPokecenter1F_Text_Imported_012
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, VeilstoneCityPokecenter1F_WyverDeclined
    Message VeilstoneCityPokecenter1F_Text_Imported_013
    CloseMessage
    StartTrainerBattle TRAINER_RENEGADE_1024_WYVER
    CheckWonBattle VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, VeilstoneCityPokecenter1F_WyverBlackout
    Message VeilstoneCityPokecenter1F_Text_Imported_014
    WaitButton
    CloseMessage
    AddItem ITEM_DRAGON_SCALE, 1, VAR_RESULT
    SetTrainerFlag TRAINER_RENEGADE_1024_WYVER
    Message VeilstoneCityPokecenter1F_Text_Imported_015
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCityPokecenter1F_WyverPostBattle:
    Message VeilstoneCityPokecenter1F_Text_Imported_016
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCityPokecenter1F_WyverDeclined:
    Message VeilstoneCityPokecenter1F_Text_Imported_017
    WaitButton
    CloseMessage
    ReleaseAll
    End

VeilstoneCityPokecenter1F_WyverBlackout:
    BlackOutFromBattle
    ReleaseAll
    End

VeilstoneCityPokecenter1F_GameDirector:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message VeilstoneCityPokecenter1F_Text_Imported_018
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Call VeilstoneCityPokecenter1F_MigrationChecks
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Message VeilstoneCityPokecenter1F_Text_Imported_019
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_VEILSTONE_GAME_DIRECTOR
    SetFlag FLAG_UNK_0x0A3E
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End

VeilstoneCityPokecenter1F_MigrationChecks:
    CheckFlag 0x09F6
    CallIf 1, VeilstoneCityPokecenter1F_Migration_03F3
    CheckFlag 0x00E0
    CallIf 1, VeilstoneCityPokecenter1F_Migration_0401
    CheckFlag 0x00E4
    CallIf 1, VeilstoneCityPokecenter1F_Migration_0409
    CheckItem 408, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    CallIf 1, VeilstoneCityPokecenter1F_Migration_041D
    CheckFlag 0x09FA
    CallIf 1, VeilstoneCityPokecenter1F_Migration_0425
    CheckFlag 0x09FB
    CallIf 1, VeilstoneCityPokecenter1F_Migration_0433
    CheckItem 356, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    CallIf 1, VeilstoneCityPokecenter1F_Migration_0441
    CheckFlag 0x0A08
    CallIf 1, VeilstoneCityPokecenter1F_Migration_0449
    CheckFlag 0x0A0C
    CallIf 1, VeilstoneCityPokecenter1F_Migration_0451
    CheckFlag 0x0A0F
    CallIf 1, VeilstoneCityPokecenter1F_Migration_046E
    CheckFlag 0x0A10
    CallIf 1, VeilstoneCityPokecenter1F_Migration_047C
    CheckFlag 0x0A12
    CallIf 1, VeilstoneCityPokecenter1F_Migration_0484
    CheckFlag 0x0A18
    CallIf 1, VeilstoneCityPokecenter1F_Migration_048C
    CheckFlag 0x0964
    CallIf 1, VeilstoneCityPokecenter1F_Migration_0494
    CheckFlag 0x0A3D
    CallIf 1, VeilstoneCityPokecenter1F_Migration_049C
    Return

VeilstoneCityPokecenter1F_Migration_03F3:
    SetVar 0x40EC, 1
    SetVar 0x406D, 1
    Return

VeilstoneCityPokecenter1F_Migration_0401:
    SetVar 0x40EA, 1
    Return

VeilstoneCityPokecenter1F_Migration_0409:
    SetVar 0x40EA, 2
    SetVar 0x40D2, 2
    SetVar 0x40C9, 1
    Return

VeilstoneCityPokecenter1F_Migration_041D:
    SetVar 0x40B3, 1
    Return

VeilstoneCityPokecenter1F_Migration_0425:
    SetVar 0x40AF, 1
    SetVar 0x4072, 1
    Return

VeilstoneCityPokecenter1F_Migration_0433:
    SetVar 0x40A2, 1
    SetVar 0x408F, 1
    Return

VeilstoneCityPokecenter1F_Migration_0441:
    SetVar 0x406F, 1
    Return

VeilstoneCityPokecenter1F_Migration_0449:
    SetVar 0x406E, 1
    Return

VeilstoneCityPokecenter1F_Migration_0451:
    CheckItem 456, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, VeilstoneCityPokecenter1F_Migration_End
    SetVar 0x406C, 1
    Return

VeilstoneCityPokecenter1F_Migration_046E:
    SetVar 0x4064, 7
    SetVar 0x4054, 1
    Return

VeilstoneCityPokecenter1F_Migration_047C:
    SetVar 0x4049, 1
    Return

VeilstoneCityPokecenter1F_Migration_0484:
    SetVar 0x403E, 1
    Return

VeilstoneCityPokecenter1F_Migration_048C:
    SetVar 0x403D, 1
    Return

VeilstoneCityPokecenter1F_Migration_0494:
    SetVar 0x4036, 1
    Return

VeilstoneCityPokecenter1F_Migration_049C:
    SetVar 0x4036, 6
    Return

VeilstoneCityPokecenter1F_Migration_End:
    Return

    .balign 4, 0
