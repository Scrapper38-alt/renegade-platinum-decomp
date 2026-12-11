#include "macros/scrcmd.inc"
#include "res/text/bank/oreburgh_city_middle_house.h"


    ScriptEntry OreburghCityMiddleHouse_MoveDeleter
    ScriptEntry OreburghCityMiddleHouse_Unused
    ScriptEntryEnd

OreburghCityMiddleHouse_MoveDeleter:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    CheckFlag FLAG_MAP_LOCAL_0x01
    GoToIf 1, OreburghCityMiddleHouse_Offer
    Message OreburghCityMiddleHouse_Text_MoveDeleterIntro
    SetFlag FLAG_MAP_LOCAL_0x01
    GoTo OreburghCityMiddleHouse_Offer
    End

OreburghCityMiddleHouse_Unused:
    End

OreburghCityMiddleHouse_Offer:
    Message OreburghCityMiddleHouse_Text_MoveDeleterOffer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityMiddleHouse_ChoosePokemon
    GoToIfEq VAR_RESULT, MENU_NO, OreburghCityMiddleHouse_MoveDeleterFarewell
    End

OreburghCityMiddleHouse_ChoosePokemon:
    Message OreburghCityMiddleHouse_Text_ChoosePokemon
OreburghCityMiddleHouse_ChoosePokemonClose:
    CloseMessage
    GoTo OreburghCityMiddleHouse_SelectMon

OreburghCityMiddleHouse_MoveDeleterFarewell:
    Message OreburghCityMiddleHouse_Text_MoveDeleterFarewell
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCityMiddleHouse_SelectMon:
    FadeScreenOut
    WaitFadeScreen
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_0x8002
    ReturnToField
    FadeScreenIn
    WaitFadeScreen
    GoToIfEq VAR_0x8002, PARTY_SLOT_NONE, OreburghCityMiddleHouse_MoveDeleterFarewell
    GetPartyMonSpecies VAR_0x8002, VAR_0x8001
    GoToIfEq VAR_0x8001, SPECIES_NONE, OreburghCityMiddleHouse_SelectedEgg
    GetPartyMonMoveCount VAR_RESULT, VAR_0x8002
    GoToIfEq VAR_RESULT, 1, OreburghCityMiddleHouse_OnlyOneMove
    Message OreburghCityMiddleHouse_Text_ChooseMove
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    SelectPartyMonMove VAR_0x8002
    GetSelectedPartyMonMove VAR_0x8001
    ReturnToField
    FadeScreenIn
    WaitFadeScreen
    GoToIfEq VAR_0x8001, MOVE_NOT_SELECTED, OreburghCityMiddleHouse_ChoosePokemon
    BufferPartyMoveName 0, VAR_0x8002, VAR_0x8001
    Message OreburghCityMiddleHouse_Text_ConfirmMoveDeletion
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityMiddleHouse_DeleteMove
    GoToIfEq VAR_RESULT, MENU_NO, OreburghCityMiddleHouse_ChoosePokemon

    End

OreburghCityMiddleHouse_SelectedEgg:
    Message OreburghCityMiddleHouse_Text_SelectedEgg
    CloseMessage
    GoTo OreburghCityMiddleHouse_SelectMon

OreburghCityMiddleHouse_OnlyOneMove:
    Message OreburghCityMiddleHouse_Text_OnlyOneMove
    CloseMessage
    GoTo OreburghCityMiddleHouse_SelectMon

OreburghCityMiddleHouse_DeleteMove:
    ClearPartyMonMoveSlot VAR_0x8002, VAR_0x8001
    Message OreburghCityMiddleHouse_Text_MoveForgotten
    PlayFanfare SEQ_WASURE_sseq
    WaitFanfare
    WaitButton
    CloseMessage
    End
