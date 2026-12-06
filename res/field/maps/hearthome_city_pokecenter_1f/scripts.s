#include "macros/scrcmd.inc"
#include "res/text/bank/hearthome_city_pokecenter_1f.h"
#include "res/field/maps/locals/hearthome_city_pokecenter_1f.h"


    ScriptEntry HearthomeCityPokecenter1F_Nurse
    ScriptEntry HearthomeCityPokecenter1F_Youngster
    ScriptEntry HearthomeCityPokecenter1F_Socialite
    ScriptEntry HearthomeCityPokecenter1F_Guitarist
    ScriptEntry HearthomeCityPokecenter1F_GameDirector
    ScriptEntryEnd

HearthomeCityPokecenter1F_Nurse:
    SetVar VAR_0x8007, LOCALID_HEARTHOME_NURSE
    CallCommonScript CommonScript_PokecenterNurse
    End

HearthomeCityPokecenter1F_Youngster:
    NPCMessage HearthomeCityPokecenter1F_Text_HaveYouCheckedGlobalTerminal
    End

HearthomeCityPokecenter1F_Socialite:
    NPCMessage HearthomeCityPokecenter1F_Text_DoYouHaveAPoffinCase
    End

HearthomeCityPokecenter1F_Guitarist:
    NPCMessage HearthomeCityPokecenter1F_Text_FantinaLikesContestsToo
    End

    .balign 4, 0

HearthomeCityPokecenter1F_GameDirector:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    Message HearthomeCityPokecenter1F_Text_Imported_013
    CloseMessage
    FadeScreenOut FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Call HearthomeCityPokecenter1F_MigrationChecks
    FadeScreenIn FADE_SCREEN_SPEED_FAST, COLOR_WHITE
    WaitFadeScreen
    Message HearthomeCityPokecenter1F_Text_Imported_014
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_HEARTHOME_GAME_DIRECTOR
    SetFlag FLAG_UNK_0x0A3E
    WaitSE SEQ_SE_DP_KAIDAN2_sseq
    FadeScreenIn
    WaitFadeScreen
    ReleaseAll
    End

HearthomeCityPokecenter1F_MigrationChecks:
    CheckFlag 0x09F6
    CallIf 1, HearthomeCityPokecenter1F_Migration_03F3
    CheckFlag 0x00E0
    CallIf 1, HearthomeCityPokecenter1F_Migration_0401
    CheckFlag 0x00E4
    CallIf 1, HearthomeCityPokecenter1F_Migration_0409
    CheckItem 408, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    CallIf 1, HearthomeCityPokecenter1F_Migration_041D
    CheckFlag 0x09FA
    CallIf 1, HearthomeCityPokecenter1F_Migration_0425
    CheckFlag 0x09FB
    CallIf 1, HearthomeCityPokecenter1F_Migration_0433
    CheckItem 356, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    CallIf 1, HearthomeCityPokecenter1F_Migration_0441
    CheckFlag 0x0A08
    CallIf 1, HearthomeCityPokecenter1F_Migration_0449
    CheckFlag 0x0A0C
    CallIf 1, HearthomeCityPokecenter1F_Migration_0451
    CheckFlag 0x0A0F
    CallIf 1, HearthomeCityPokecenter1F_Migration_046E
    CheckFlag 0x0A10
    CallIf 1, HearthomeCityPokecenter1F_Migration_047C
    CheckFlag 0x0A12
    CallIf 1, HearthomeCityPokecenter1F_Migration_0484
    CheckFlag 0x0A18
    CallIf 1, HearthomeCityPokecenter1F_Migration_048C
    CheckFlag 0x0964
    CallIf 1, HearthomeCityPokecenter1F_Migration_0494
    CheckFlag 0x0A3D
    CallIf 1, HearthomeCityPokecenter1F_Migration_049C
    Return

HearthomeCityPokecenter1F_Migration_03F3:
    SetVar 0x40EC, 1
    SetVar 0x406D, 1
    Return

HearthomeCityPokecenter1F_Migration_0401:
    SetVar 0x40EA, 1
    Return

HearthomeCityPokecenter1F_Migration_0409:
    SetVar 0x40EA, 2
    SetVar 0x40D2, 2
    SetVar 0x40C9, 1
    Return

HearthomeCityPokecenter1F_Migration_041D:
    SetVar 0x40B3, 1
    Return

HearthomeCityPokecenter1F_Migration_0425:
    SetVar 0x40AF, 1
    SetVar 0x4072, 1
    Return

HearthomeCityPokecenter1F_Migration_0433:
    SetVar 0x40A2, 1
    SetVar 0x408F, 1
    Return

HearthomeCityPokecenter1F_Migration_0441:
    SetVar 0x406F, 1
    Return

HearthomeCityPokecenter1F_Migration_0449:
    SetVar 0x406E, 1
    Return

HearthomeCityPokecenter1F_Migration_0451:
    CheckItem 456, 1, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    GoToIf 1, HearthomeCityPokecenter1F_Migration_End
    SetVar 0x406C, 1
    Return

HearthomeCityPokecenter1F_Migration_046E:
    SetVar 0x4064, 7
    SetVar 0x4054, 1
    Return

HearthomeCityPokecenter1F_Migration_047C:
    SetVar 0x4049, 1
    Return

HearthomeCityPokecenter1F_Migration_0484:
    SetVar 0x403E, 1
    Return

HearthomeCityPokecenter1F_Migration_048C:
    SetVar 0x403D, 1
    Return

HearthomeCityPokecenter1F_Migration_0494:
    SetVar 0x4036, 1
    Return

HearthomeCityPokecenter1F_Migration_049C:
    SetVar 0x4036, 6
    Return

HearthomeCityPokecenter1F_Migration_End:
    Return


    .balign 4, 0
