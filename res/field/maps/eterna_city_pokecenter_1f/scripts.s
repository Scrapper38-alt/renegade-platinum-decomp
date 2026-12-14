#include "macros/scrcmd.inc"
#include "res/text/bank/eterna_city_pokecenter_1f.h"
#include "res/field/maps/locals/eterna_city_pokecenter_1f.h"


    ScriptEntry EternaCityPokecenter1F_Nurse
    ScriptEntry EternaCityPokecenter1F_BattleGirl
    ScriptEntry EternaCityPokecenter1F_SchoolKidM
    ScriptEntry EternaCityPokecenter1F_Buneary
    ScriptEntry EternaCityPokecenter1F_PokemonBreederF
    ScriptEntry EternaCityPokecenter1F_Idol
    ScriptEntry EternaCityPokecenter1F_Clefairy
    ScriptEntry EternaCityPokecenter1F_GameDirector
    ScriptEntryEnd

EternaCityPokecenter1F_Nurse:
    SetVar VAR_0x8007, LOCALID_ETERNA_NURSE
    CallCommonScript CommonScript_PokecenterNurse
    End

EternaCityPokecenter1F_BattleGirl:
    NPCMessage EternaCityPokecenter1F_Text_FaintMeansNoPowerToBattle
    End

EternaCityPokecenter1F_SchoolKidM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_TEAM_GALACTIC_LEFT_ETERNA_BUILDING, EternaCityPokecenter1F_IGotMyPokemonBack
    Message EternaCityPokecenter1F_Text_TeamGalacticTookMyPokemon
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityPokecenter1F_Buneary:
    PokemonCryAndMessage SPECIES_BUNEARY, EternaCityPokecenter1F_Text_BunearyBunbun
    End

EternaCityPokecenter1F_PokemonBreederF:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfEq VAR_MAP_LOCAL_0x02, 1, EternaCityPokecenter1F_PokemonWillOpenUp
    CheckPoketchAppRegistered POKETCH_APPID_FRIENDSHIPCHECKER, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, EternaCityPokecenter1F_GivePoketchAppFriendshipChecker
    GetFirstNonEggInParty VAR_0x8000
    BufferPartyMonSpecies 0, VAR_0x8000
    Message EternaCityPokecenter1F_Text_OhYourPokemon
    GetPartyMonFriendship VAR_RESULT, VAR_0x8000
    GoToIfGe VAR_RESULT, 120, EternaCityPokecenter1F_ItSeemsToLikeYou
    GoToIfGe VAR_RESULT, 70, EternaCityPokecenter1F_ItsBecomingComfortable
    GoTo EternaCityPokecenter1F_NeedsToGetUsedToYou

// Renegade Platinum retains this retired Idol passage before its live one.
// No entry point calls it; keeping it mirrors the reference script layout.
EternaCityPokecenter1F_IdolLegacy:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08DA, EternaCityPokecenter1F_IdolRepeat
    Message EternaCityPokecenter1F_Text_IdolIntro
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, EternaCityPokecenter1F_IdolDeclined
    CheckItem ITEM_TM85, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, EternaCityPokecenter1F_IdolDeclined
    RemoveItem ITEM_TM85, 1, VAR_RESULT
    BufferPlayerName 0
    Message EternaCityPokecenter1F_Text_IdolUsedTM
    PlayFanfare 0x0483
    Message EternaCityPokecenter1F_Text_ClefairyLearnedDazzlingGleam
    WaitFanfare
    CloseMessage
    ApplyMovement LOCALID_ETERNA_CLEFAIRY, EternaCityPokecenter1F_Movement_ClefairyLegacyApproach
    WaitMovement
    PlayCry SPECIES_CLEFAIRY
    Message EternaCityPokecenter1F_Text_ClefairyCryAfterLearning
    WaitCry
    CloseMessage
    Message EternaCityPokecenter1F_Text_IdolDreamRealized
    CloseMessage
    WaitTime 10, VAR_0x800C
    FadeScreen 6, 3, 0, 0x7FFF
    WaitFadeScreen
    PlayCry SPECIES_JIRACHI
    WaitCry
    FadeScreen 6, 3, 1, 0x7FFF
    WaitFadeScreen
    Message EternaCityPokecenter1F_Text_WishCameTrue
    WaitButton
    CloseMessage
    SetFlag 0x08DA
    ReleaseAll
    End

EternaCityPokecenter1F_Idol:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet 0x08DA, EternaCityPokecenter1F_IdolRepeat
    Message EternaCityPokecenter1F_Text_IdolIntro
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, EternaCityPokecenter1F_IdolDeclined
    CheckItem ITEM_TM85, 1, VAR_RESULT
    GoToIfEq VAR_RESULT, FALSE, EternaCityPokecenter1F_IdolDeclined
    RemoveItem ITEM_TM85, 1, VAR_RESULT
    BufferPlayerName 0
    Message EternaCityPokecenter1F_Text_IdolUsedTM
    PlayFanfare SEQ_FANFA4_sseq
    Message EternaCityPokecenter1F_Text_ClefairyLearnedDazzlingGleam
    WaitFanfare
    CloseMessage
    ApplyMovement LOCALID_ETERNA_CLEFAIRY, EternaCityPokecenter1F_Movement_ClefairyApproach
    WaitMovement
    PlayCry SPECIES_CLEFAIRY
    Message EternaCityPokecenter1F_Text_ClefairyCryAfterLearning
    WaitCry
    CloseMessage
    Message EternaCityPokecenter1F_Text_IdolDreamRealized
    WaitButton
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlayCry SPECIES_JIRACHI
    FadeScreenIn
    WaitFadeScreen
    Message EternaCityPokecenter1F_Text_WishCameTrue
    WaitButton
    CloseMessage
    SetFlag 0x08DA
    ReleaseAll
    End

EternaCityPokecenter1F_Clefairy:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    PlayCry SPECIES_CLEFAIRY
    Message EternaCityPokecenter1F_Text_ClefairyCry
    WaitCry
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityPokecenter1F_GameDirector:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message EternaCityPokecenter1F_Text_MigrationIntro
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Call EternaCityPokecenter1F_MigrationChecks
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Message EternaCityPokecenter1F_Text_MigrationDone
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_ETERNA_GAME_DIRECTOR
    SetFlag FLAG_UNK_0x0A3E
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End

EternaCityPokecenter1F_IGotMyPokemonBack:
    Message EternaCityPokecenter1F_Text_IGotMyPokemonBack
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityPokecenter1F_PokemonWillOpenUp:
    Message EternaCityPokecenter1F_Text_PokemonWillOpenUp
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityPokecenter1F_GivePoketchAppFriendshipChecker:
    Message EternaCityPokecenter1F_Text_ShowHowClosePokemonFeel
    SetVar VAR_MAP_LOCAL_0x02, 1
    SetVar VAR_0x8004, POKETCH_APPID_FRIENDSHIPCHECKER
    CallCommonScript CommonScript_ObtainPoketchApp
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityPokecenter1F_ItSeemsToLikeYou:
    Message EternaCityPokecenter1F_Text_ItSeemsToLikeYou
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityPokecenter1F_ItsBecomingComfortable:
    Message EternaCityPokecenter1F_Text_ItsBecomingComfortable
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityPokecenter1F_NeedsToGetUsedToYou:
    Message EternaCityPokecenter1F_Text_NeedsToGetUsedToYou
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityPokecenter1F_IdolRepeat:
    Message EternaCityPokecenter1F_Text_IdolRepeatThanks
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityPokecenter1F_IdolDeclined:
    Message EternaCityPokecenter1F_Text_IdolDeclined
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCityPokecenter1F_MigrationChecks:
    CheckFlag 0x09F6
    CallIf 1, EternaCityPokecenter1F_Migration_03F3
    CheckFlag 0x00E0
    CallIf 1, EternaCityPokecenter1F_Migration_0401
    CheckFlag 0x00E4
    CallIf 1, EternaCityPokecenter1F_Migration_0409
    CheckItem 408, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    CallIf 1, EternaCityPokecenter1F_Migration_041D
    CheckFlag 0x09FA
    CallIf 1, EternaCityPokecenter1F_Migration_0425
    CheckFlag 0x09FB
    CallIf 1, EternaCityPokecenter1F_Migration_0433
    CheckItem 356, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    CallIf 1, EternaCityPokecenter1F_Migration_0441
    CheckFlag 0x0A08
    CallIf 1, EternaCityPokecenter1F_Migration_0449
    CheckFlag 0x0A0C
    CallIf 1, EternaCityPokecenter1F_Migration_0451
    CheckFlag 0x0A0F
    CallIf 1, EternaCityPokecenter1F_Migration_046E
    CheckFlag 0x0A10
    CallIf 1, EternaCityPokecenter1F_Migration_047C
    CheckFlag 0x0A12
    CallIf 1, EternaCityPokecenter1F_Migration_0484
    CheckFlag 0x0A18
    CallIf 1, EternaCityPokecenter1F_Migration_048C
    CheckFlag 0x0964
    CallIf 1, EternaCityPokecenter1F_Migration_0494
    CheckFlag 0x0A3D
    CallIf 1, EternaCityPokecenter1F_Migration_049C
    Return

EternaCityPokecenter1F_Migration_03F3:
    SetVar 0x40EC, 1
    SetVar 0x406D, 1
    Return

EternaCityPokecenter1F_Migration_0401:
    SetVar 0x40EA, 1
    Return

EternaCityPokecenter1F_Migration_0409:
    SetVar 0x40EA, 2
    SetVar 0x40D2, 2
    SetVar 0x40C9, 1
    Return

EternaCityPokecenter1F_Migration_041D:
    SetVar 0x40B3, 1
    Return

EternaCityPokecenter1F_Migration_0425:
    SetVar 0x40AF, 1
    SetVar 0x4072, 1
    Return

EternaCityPokecenter1F_Migration_0433:
    SetVar 0x40A2, 1
    SetVar 0x408F, 1
    Return

EternaCityPokecenter1F_Migration_0441:
    SetVar 0x406F, 1
    Return

EternaCityPokecenter1F_Migration_0449:
    SetVar 0x406E, 1
    Return

EternaCityPokecenter1F_Migration_0451:
    CheckItem 456, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, EternaCityPokecenter1F_Migration_End
    SetVar 0x406C, 1
    Return

EternaCityPokecenter1F_Migration_046E:
    SetVar 0x4064, 7
    SetVar 0x4054, 1
    Return

EternaCityPokecenter1F_Migration_047C:
    SetVar 0x4049, 1
    Return

EternaCityPokecenter1F_Migration_0484:
    SetVar 0x403E, 1
    Return

EternaCityPokecenter1F_Migration_048C:
    SetVar 0x403D, 1
    Return

EternaCityPokecenter1F_Migration_0494:
    SetVar 0x4036, 1
    Return

EternaCityPokecenter1F_Migration_049C:
    SetVar 0x4036, 6
    Return

EternaCityPokecenter1F_Migration_End:
    Return

    .balign 4, 0
EternaCityPokecenter1F_Movement_ClefairyApproach:
    WalkNormalWest
    EndMovement

EternaCityPokecenter1F_Movement_ClefairyLegacyApproach:
    WalkNormalWest
    EndMovement
