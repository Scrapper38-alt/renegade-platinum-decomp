#include "macros/scrcmd.inc"
#include "res/text/bank/twinleaf_town_rival_house_1f.h"


    ScriptEntry TwinleafTownRivalHouse1F_RivalsMom
    ScriptEntry TwinleafTownRivalHouse1F_Palmer
    ScriptEntryEnd

TwinleafTownRivalHouse1F_RivalsMom:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_HAS_POKEDEX, TwinleafTownRivalHouse1F_TookOffLikeUsual
    GoToIfGe VAR_VISITED_LAKE_VERITY_WITH_RIVAL, 1, TwinleafTownRivalHouse1F_FriendsWithPokemonToo
    GoToIfSet FLAG_TALKED_TO_RIVAL_HOUSE_RIVAL_MOM_RIVAL_LEFT, TwinleafTownRivalHouse1F_HeShouldBeOnRoute201
    GoToIfSet FLAG_RIVAL_LEFT_HOME, TwinleafTownRivalHouse1F_RocketedOffLikeUsual
    BufferPlayerName 0
    BufferRivalName 1
    Message TwinleafTownRivalHouse1F_Text_Imported_007
    GoTo TwinleafTownRivalHouse1F_Release

TwinleafTownRivalHouse1F_PalmerIsHome:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    BufferRivalName 1
    Message TwinleafTownRivalHouse1F_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownRivalHouse1F_Palmer:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    BufferRivalName 1
    Message TwinleafTownRivalHouse1F_Text_Imported_006
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownRivalHouse1F_TookOffLikeUsual:
    BufferRivalName 1
    Message TwinleafTownRivalHouse1F_Text_TookOffLikeUsual
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownRivalHouse1F_FriendsWithPokemonToo:
    BufferRivalName 1
    Message TwinleafTownRivalHouse1F_Text_FriendsWithPokemonToo
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownRivalHouse1F_HeShouldBeOnRoute201:
    BufferRivalName 1
    Message TwinleafTownRivalHouse1F_Text_HeShouldBeOnRoute201
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownRivalHouse1F_RocketedOffLikeUsual:
    SetFlag FLAG_TALKED_TO_RIVAL_HOUSE_RIVAL_MOM_RIVAL_LEFT
    BufferRivalName 1
    Message TwinleafTownRivalHouse1F_Text_RocketedOffLikeUsual
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownRivalHouse1F_Release:
    WaitButton
    CloseMessage
    ReleaseAll
    End
