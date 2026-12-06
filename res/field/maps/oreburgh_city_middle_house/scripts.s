#include "macros/scrcmd.inc"
#include "res/text/bank/oreburgh_city_middle_house.h"


    ScriptEntry OreburghCityMiddleHouse_MoveDeleter
    ScriptEntryEnd

OreburghCityMiddleHouse_MoveDeleter:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    Message OreburghCityMiddleHouse_Text_MoveDeleterIntro
    Message OreburghCityMiddleHouse_Text_MoveDeleterOffer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, OreburghCityMiddleHouse_MoveDeleterFarewell
    Message OreburghCityMiddleHouse_Text_ChoosePokemon
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_0x8000
    ReturnToField
    FadeScreenIn
    WaitFadeScreen
    GoToIfEq VAR_0x8000, PARTY_SLOT_NONE, OreburghCityMiddleHouse_MoveDeleterFarewell
    GetPartyMonSpecies VAR_0x8000, VAR_0x8001
    GoToIfEq VAR_0x8001, SPECIES_NONE, OreburghCityMiddleHouse_SelectedEgg
    GetPartyMonMoveCount VAR_RESULT, VAR_0x8000
    GoToIfEq VAR_RESULT, 1, OreburghCityMiddleHouse_OnlyOneMove
    Message OreburghCityMiddleHouse_Text_ChooseMove
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    OpenSummaryScreenTeachMove VAR_0x8000, MOVE_NONE
    GetSummarySelectedMoveSlot VAR_0x8002
    ReturnToField
    FadeScreenIn
    WaitFadeScreen
    GoToIfEq VAR_0x8002, LEARNED_MOVES_MAX, OreburghCityMiddleHouse_MoveDeleterFarewell
    GetPartyMonMove VAR_RESULT, VAR_0x8000, VAR_0x8002
    BufferMoveName 1, VAR_RESULT
    Message OreburghCityMiddleHouse_Text_ConfirmMoveDeletion
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_NO, OreburghCityMiddleHouse_MoveDeleterFarewell
    ClearPartyMonMoveSlot VAR_0x8000, VAR_0x8002
    Message OreburghCityMiddleHouse_Text_MoveForgotten
    GoTo OreburghCityMiddleHouse_MoveDeleterFarewell

OreburghCityMiddleHouse_OnlyOneMove:
    Message OreburghCityMiddleHouse_Text_OnlyOneMove
    GoTo OreburghCityMiddleHouse_MoveDeleterFarewell

OreburghCityMiddleHouse_SelectedEgg:
    Message OreburghCityMiddleHouse_Text_SelectedEgg

OreburghCityMiddleHouse_MoveDeleterFarewell:
    Message OreburghCityMiddleHouse_Text_MoveDeleterFarewell
    WaitButton
    CloseMessage
    ReleaseAll
    End
