#include "constants/moves.h"
#include "macros/scrcmd.inc"
#include "res/text/bank/canalave_city_east_house.h"
#include "res/text/bank/oreburgh_city_west_house.h"


    ScriptEntry OreburghCityWestHouse_MoveDeleter
    ScriptEntry OreburghCityWestHouse_PokefanF
    ScriptEntry OreburghCityWestHouse_Pikachu
    ScriptEntryEnd

OreburghCityWestHouse_MoveDeleter:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_MAP_LOCAL_0x01, OreburghCityWestHouse_AskForgetSomeMoves
    Message CanalaveCityEastHouse_Text_ImTheMoveDeleter
    SetFlag FLAG_MAP_LOCAL_0x01
    GoTo OreburghCityWestHouse_AskForgetSomeMoves

OreburghCityWestHouse_AskForgetSomeMoves:
    Message CanalaveCityEastHouse_Text_ForgetSomeMoves
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityWestHouse_WhichPokemon
    GoToIfEq VAR_RESULT, MENU_NO, OreburghCityWestHouse_RememberMe
    End

OreburghCityWestHouse_WhichPokemon:
    Message CanalaveCityEastHouse_Text_WhichPokemon
    CloseMessage
    GoTo OreburghCityWestHouse_TryForgetMove

OreburghCityWestHouse_TryForgetMove:
    FadeScreenOut
    WaitFadeScreen
    SelectMoveTutorPokemon
    GetSelectedPartySlot VAR_0x8002
    ReturnToField
    FadeScreenIn
    WaitFadeScreen
    GoToIfEq VAR_0x8002, PARTY_SLOT_NONE, OreburghCityWestHouse_RememberMe
    GetPartyMonSpecies VAR_0x8002, VAR_0x8001
    GoToIfEq VAR_0x8001, SPECIES_NONE, OreburghCityWestHouse_NoEggKnowsMoves
    GetPartyMonMoveCount VAR_RESULT, VAR_0x8002
    GoToIfEq VAR_RESULT, 1, OreburghCityWestHouse_KnowsOnlyOneMove
    Message CanalaveCityEastHouse_Text_WhichMove
    CloseMessage
    FadeScreenOut
    WaitFadeScreen
    SelectPartyMonMove VAR_0x8002
    GetSelectedPartyMonMove VAR_0x8001
    ReturnToField
    FadeScreenIn
    WaitFadeScreen
    GoToIfEq VAR_0x8001, MOVE_NOT_SELECTED, OreburghCityWestHouse_WhichPokemon
    BufferPartyMoveName 0, VAR_0x8002, VAR_0x8001
    Message CanalaveCityEastHouse_Text_ShouldMoveBeForgotten
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, MENU_YES, OreburghCityWestHouse_ForgotMoveCompletely
    GoToIfEq VAR_RESULT, MENU_NO, OreburghCityWestHouse_WhichPokemon
    End

OreburghCityWestHouse_ForgotMoveCompletely:
    ClearPartyMonMoveSlot VAR_0x8002, VAR_0x8001
    Message CanalaveCityEastHouse_Text_ForgotMoveCompletely
    PlayFanfare SEQ_WASURE_sseq
    WaitFanfare
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCityWestHouse_NoEggKnowsMoves:
    Message CanalaveCityEastHouse_Text_NoEggKnowsMoves
    CloseMessage
    GoTo OreburghCityWestHouse_TryForgetMove

OreburghCityWestHouse_KnowsOnlyOneMove:
    Message CanalaveCityEastHouse_Text_KnowsOnlyOneMove
    CloseMessage
    GoTo OreburghCityWestHouse_TryForgetMove

OreburghCityWestHouse_RememberMe:
    Message CanalaveCityEastHouse_Text_RememberMe
    WaitButton
    CloseMessage
    ReleaseAll
    End

OreburghCityWestHouse_PokefanF:
    NPCMessage OreburghCityWestHouse_Text_PokemonHaveDifferentNatures
    End

OreburghCityWestHouse_Pikachu:
    PokemonCryAndMessage SPECIES_PIKACHU, OreburghCityWestHouse_Text_PikachuCry
    End

    .balign 4, 0
