#include "macros/scrcmd.inc"
#include "res/text/bank/sandgem_town_counterpart_house_1f.h"


    ScriptEntry SandgemTownCounterpartHouse1F_ExpertM
    ScriptEntry SandgemTownCounterpartHouse1F_Twin
    ScriptEntryEnd

SandgemTownCounterpartHouse1F_ExpertM:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GetNationalDexEnabled VAR_0x800C
    GoToIfEq VAR_0x800C, TRUE, SandgemTownCounterpartHouse1F_TwinNationalDexMessage
    Message SandgemTownCounterpartHouse1F_Text_RowanIsBack
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownCounterpartHouse1F_Twin:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoTo SandgemTownCounterpartHouse1F_TwinGenderDialogue

SandgemTownCounterpartHouse1F_TwinNationalDexDialogue:
    Message SandgemTownCounterpartHouse1F_Text_YouveGotANationalPokedex
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownCounterpartHouse1F_TwinNationalDexMessage:
    Message SandgemTownCounterpartHouse1F_Text_YouveGotANationalPokedex
    WaitButton
    CloseMessage
    ReleaseAll
    End

SandgemTownCounterpartHouse1F_TwinGenderDialogue:
    GetPlayerGender VAR_0x800C
    GoToIfEq VAR_0x800C, GENDER_MALE, SandgemTownCounterpartHouse1F_SameAsMyBigSister
    GoToIfEq VAR_0x800C, GENDER_FEMALE, SandgemTownCounterpartHouse1F_SameAsMyBigBrother
    End

SandgemTownCounterpartHouse1F_SameAsMyBigSister:
    BufferPlayerName 0
    Message SandgemTownCounterpartHouse1F_Text_SameAsMyBigSister
    GoTo SandgemTownCounterpartHouse1F_CloseMessageSameAsMyBigSibling

SandgemTownCounterpartHouse1F_SameAsMyBigBrother:
    BufferPlayerName 0
    Message SandgemTownCounterpartHouse1F_Text_SameAsMyBigBrother
    GoTo SandgemTownCounterpartHouse1F_CloseMessageSameAsMyBigSibling

SandgemTownCounterpartHouse1F_CloseMessageSameAsMyBigSibling:
    WaitButton
    CloseMessage
    ReleaseAll
    End
