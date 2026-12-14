#include "macros/scrcmd.inc"
#include "res/text/bank/eterna_city_south_house.h"
#include "res/field/maps/locals/eterna_city_south_house.h"
#include "res/field/maps/scripts_pokedex_ratings.h"


    ScriptEntry EternaCitySouthHouse_ProfOak
    ScriptEntry EternaCitySouthHouse_UnusedEntry1
    ScriptEntry EternaCitySouthHouse_UnusedEntry2
    ScriptEntry EternaCitySouthHouse_UnusedEntry3
    ScriptEntryEnd

EternaCitySouthHouse_ProfOak:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    GoToIfSet 0x08FB, EternaCitySouthHouse_MainMenu
    GoToIfSet 0x0A12, EternaCitySouthHouse_GiveOaksLetter
    GoTo EternaCitySouthHouse_MainMenu
    End

EternaCitySouthHouse_UnusedEntry1:
    End

EternaCitySouthHouse_UnusedEntry2:
    End

EternaCitySouthHouse_UnusedEntry3:
    End

EternaCitySouthHouse_MainMenu:
    Message EternaCitySouthHouse_Text_Imported_019
    InitLocalTextMenu 31, 9, 0, VAR_RESULT
    SetMenuXOriginSide 1
    AddMenuEntryImm EternaCitySouthHouse_Text_Imported_025, 0
    AddMenuEntryImm EternaCitySouthHouse_Text_Imported_020, 1
    AddMenuEntryImm EternaCitySouthHouse_Text_Imported_026, 2
    AddMenuEntryImm EternaCitySouthHouse_Text_Imported_027, 3
    ShowMenu
    SetVarFromVar VAR_0x8008, VAR_RESULT
    GoToIfEq VAR_0x8008, 0, EternaCitySouthHouse_LegendaryGeneral
    GoToIfEq VAR_0x8008, 1, EternaCitySouthHouse_PokedexRatings
    GoToIfEq VAR_0x8008, 2, EternaCitySouthHouse_CheckKantoBirds
    CloseMessage
    ReleaseAll
    End

EternaCitySouthHouse_GiveOaksLetter:
    Message EternaCitySouthHouse_Text_Imported_040
    SetVar VAR_0x8004, ITEM_OAKS_LETTER
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message EternaCitySouthHouse_Text_Imported_041
    SetFlag 0x08FB
    SetVarFromValue 0x4057, 1
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCitySouthHouse_LegendaryGeneral:
    GetRandom VAR_RESULT, 5
    GoToIfEq VAR_RESULT, 0, EternaCitySouthHouse_LegendaryGeneral0
    GoToIfEq VAR_RESULT, 1, EternaCitySouthHouse_LegendaryGeneral1
    GoToIfEq VAR_RESULT, 2, EternaCitySouthHouse_LegendaryGeneral2
    GoToIfEq VAR_RESULT, 3, EternaCitySouthHouse_LegendaryGeneral3
    GoTo EternaCitySouthHouse_LegendaryGeneral4

EternaCitySouthHouse_PokedexRatings:
    CallCommonScript PokedexRatings_CheckNationalDex
    ReleaseAll
    End

EternaCitySouthHouse_CheckKantoBirds:
    GoToIfSet 0x08D6, EternaCitySouthHouse_CheckJohtoBeasts
    Message EternaCitySouthHouse_Text_Imported_030
    WaitButton
    CloseMessage
    CheckPartyHasSpecies VAR_0x800C, SPECIES_ARTICUNO
    GoToIfEq VAR_0x800C, 0, EternaCitySouthHouse_ReleaseAndEnd
    CheckPartyHasSpecies VAR_0x800C, SPECIES_ZAPDOS
    GoToIfEq VAR_0x800C, 0, EternaCitySouthHouse_ReleaseAndEnd
    CheckPartyHasSpecies VAR_0x800C, SPECIES_MOLTRES
    GoToIfEq VAR_0x800C, 0, EternaCitySouthHouse_ReleaseAndEnd
    ApplyMovement LOCALID_PROF_OAK, EternaCitySouthHouse_Movement_EmoteExclamationMark
    WaitMovement
    SetFlag 0x08D6
    Message EternaCitySouthHouse_Text_Imported_031
    CloseMessage
    FadeScreen FADE_SCREEN_CMD_STEPS, 2, FADE_TYPE_BRIGHTNESS_OUT, COLOR_WHITE
    WaitFadeScreen
    FadeScreen FADE_SCREEN_CMD_STEPS, 2, FADE_TYPE_BRIGHTNESS_IN, COLOR_WHITE
    WaitFadeScreen
    WaitTime 15, VAR_RESULT
    Message EternaCitySouthHouse_Text_Imported_032
    CloseMessage
    FadeScreen FADE_SCREEN_CMD_STEPS, 4, FADE_TYPE_BRIGHTNESS_OUT, COLOR_WHITE
    WaitFadeScreen
    FadeScreen FADE_SCREEN_CMD_STEPS, 4, FADE_TYPE_BRIGHTNESS_IN, COLOR_WHITE
    WaitFadeScreen
    WaitTime 15, VAR_RESULT
    Message EternaCitySouthHouse_Text_Imported_033
    SetVar VAR_0x8004, ITEM_POINT_CARD
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message EternaCitySouthHouse_Text_Imported_034
    GoTo EternaCitySouthHouse_CheckJohtoBeasts

EternaCitySouthHouse_LegendaryGeneral0:
    Message EternaCitySouthHouse_Text_Imported_006
    GoTo EternaCitySouthHouse_ProfOakEnd

EternaCitySouthHouse_LegendaryGeneral1:
    Message EternaCitySouthHouse_Text_Imported_007
    GoTo EternaCitySouthHouse_ProfOakEnd

EternaCitySouthHouse_LegendaryGeneral2:
    Message EternaCitySouthHouse_Text_Imported_008
    GoTo EternaCitySouthHouse_ProfOakEnd

EternaCitySouthHouse_LegendaryGeneral3:
    Message EternaCitySouthHouse_Text_Imported_009
    GoTo EternaCitySouthHouse_ProfOakEnd

EternaCitySouthHouse_LegendaryGeneral4:
    Message EternaCitySouthHouse_Text_Imported_010
    GoTo EternaCitySouthHouse_ProfOakEnd

EternaCitySouthHouse_CheckJohtoBeasts:
    GoToIfSet 0x08D7, EternaCitySouthHouse_QuestsComplete
    Message EternaCitySouthHouse_Text_Imported_035
    WaitButton
    CloseMessage
    CheckPartyHasSpecies VAR_0x800C, SPECIES_RAIKOU
    GoToIfEq VAR_0x800C, 0, EternaCitySouthHouse_ReleaseAndEnd
    CheckPartyHasSpecies VAR_0x800C, SPECIES_ENTEI
    GoToIfEq VAR_0x800C, 0, EternaCitySouthHouse_ReleaseAndEnd
    CheckPartyHasSpecies VAR_0x800C, SPECIES_SUICUNE
    GoToIfEq VAR_0x800C, 0, EternaCitySouthHouse_ReleaseAndEnd
    ApplyMovement LOCALID_PROF_OAK, EternaCitySouthHouse_Movement_EmoteExclamationMark
    WaitMovement
    SetFlag 0x08D7
    Message EternaCitySouthHouse_Text_Imported_036
    CloseMessage
    FadeScreen FADE_SCREEN_CMD_STEPS, 4, FADE_TYPE_BRIGHTNESS_OUT, COLOR_WHITE
    WaitFadeScreen
    FadeScreen FADE_SCREEN_CMD_STEPS, 4, FADE_TYPE_BRIGHTNESS_IN, COLOR_WHITE
    WaitFadeScreen
    WaitTime 15, VAR_RESULT
    Message EternaCitySouthHouse_Text_Imported_037
    SetVar VAR_0x8004, ITEM_RULE_BOOK
    SetVar VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message EternaCitySouthHouse_Text_Imported_038
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCitySouthHouse_ReleaseAndEnd:
    ReleaseAll
    End

EternaCitySouthHouse_ProfOakEnd:
    WaitButton
    CloseMessage
    ReleaseAll
    End

EternaCitySouthHouse_QuestsComplete:
    Message EternaCitySouthHouse_Text_Imported_039
    GoTo EternaCitySouthHouse_ProfOakEnd

    .balign 4, 0
EternaCitySouthHouse_Movement_EmoteExclamationMark:
    EmoteExclamationMark
    EndMovement
