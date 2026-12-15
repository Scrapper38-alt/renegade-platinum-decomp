#include "macros/scrcmd.inc"
#include "res/text/bank/twinleaf_town_player_house_1f.h"
#include "res/field/maps/locals/twinleaf_town_player_house_1f.h"

    ScriptEntry TwinleafTownPlayerHouse1F_OnTransition
    ScriptEntry TwinleafTownPlayerHouse1F_OnFrame_RivalAlreadyLeft
    ScriptEntry TwinleafTownPlayerHouse1F_OnFrame_CutsceneAfterRivalBattle
    ScriptEntry TwinleafTownPlayerHouse1F_Mom
    ScriptEntry TwinleafTownPlayerHouse1F_CoordEvent_DontGoIntoTallGrass
    ScriptEntry TwinleafTownPlayerHouse1F_RivalsMom
    ScriptEntry TwinleafTownPlayerHouse1F_TV
    ScriptEntry TwinleafTownPlayerHouse1F_Refrigerator
    ScriptEntry TwinleafTownPlayerHouse1F_KitchenSink
    ScriptEntry TwinleafTownPlayerHouse1F_KitchenCounter
    ScriptEntry TwinleafTownPlayerHouse1F_OnFrame_Postgame
    ScriptEntry TwinleafTownPlayerHouse1F_Eevee
    ScriptEntryEnd


TwinleafTownPlayerHouse1F_OnTransition:
    CallIfEq VAR_PLAYER_HOUSE_STATE, 3, TwinleafTownPlayerHouse1F_SetMomPositionForCutsceneAfterRivalBattle
    CallIfSet FLAG_RECEIVED_PARCEL, TwinleafTownPlayerHouse1F_Script_033B
    End

TwinleafTownPlayerHouse1F_OnFrame_RivalAlreadyLeft:
    LockAll
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_08DC
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_MomWalkFromCouchToPlayer
    WaitMovement
    SetFlag FLAG_TALKED_TO_MOM
    BufferPlayerName 0
    BufferRivalName 1
    Message TwinleafTownPlayerHouse1F_Text_RunningShoesChanged
    GiveRunningShoes
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_PlayerReceivedRunningShoes
    PlayFanfare SEQ_FANFA4_sseq
    WaitFanfare
    Message TwinleafTownPlayerHouse1F_Text_TakeBike
    SetVarFromValue VAR_0x8004, 0x01C2
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    Message TwinleafTownPlayerHouse1F_Text_MomFarewell
    CloseMessage
    WaitTime 15, VAR_RESULT
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_MomWalkFromPlayerToCouch
    WaitMovement
    SetVarFromValue VAR_PLAYER_HOUSE_STATE, 1
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_OnFrame_Postgame:
    LockAll
    ClearFlag FLAG_UNK_0x0A32
    ClearFlag FLAG_UNK_0x0A33
    ClearFlag FLAG_UNK_0x0A34
    ClearFlag FLAG_UNK_0x0A35
    ClearFlag FLAG_UNK_0x0A36
    ClearFlag FLAG_UNK_0x0A37
    SetVarFromValue VAR_RENEGADE_VEILSTONE_DEOXYS_STATE, 1
    SetVarFromValue VAR_PLAYER_HOUSE_POSTGAME_STATE, 2
    GoToIfSet FLAG_TALKED_TO_MOM_ABOUT_RIVAL_SNOWPOINT_CITY, TwinleafTownPlayerHouse1F_Script_0341
    GoToIfUnset FLAG_TALKED_TO_MOM_ABOUT_NATIONAL_DEX_PROGRESS, TwinleafTownPlayerHouse1F_Script_0345
    GetSetNationalDexEnabled 2, VAR_RESULT
    GoToIfEq VAR_RESULT, 0, TwinleafTownPlayerHouse1F_Script_0341
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_0918
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_MomNoticePlayer
    WaitMovement
    BufferPlayerName 0
    BufferRivalName 1
    GetSetNationalDexEnabled 2, VAR_RESULT
    CallIfEq VAR_RESULT, 1, TwinleafTownPlayerHouse1F_Script_0384
    CallIfEq VAR_RESULT, 0, TwinleafTownPlayerHouse1F_Script_038D
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_OnFrame_CutsceneAfterRivalBattle:
    LockAll
    WaitTime 30, VAR_RESULT
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_MomWalkFromKitchenToCouch
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_PlayerFollowMomToCouch
    WaitMovement
    WaitTime 30, VAR_RESULT
    BufferRivalName 0
    BufferPlayerName 1
    Message TwinleafTownPlayerHouse1F_Text_WowThatHappenedToYou
    CloseMessage
    SetVarFromValue VAR_PLAYER_HOUSE_STATE, 4
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_Mom:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    GoToIfSet FLAG_MAP_LOCAL_0x02, TwinleafTownPlayerHouse1F_DoMomMessage
    CompareVarToValue VAR_PLAYER_HOUSE_STATE, 7
    GoToIf 4, TwinleafTownPlayerHouse1F_Script_03A9
    GoToIfEq VAR_PLAYER_HOUSE_STATE, 6, TwinleafTownPlayerHouse1F_EnjoyYourAdventure
    GoToIfSet FLAG_HAS_POKEDEX, TwinleafTownPlayerHouse1F_MomGiveJournal
    CompareVarToValue VAR_PLAYER_HOUSE_STATE, 5
    GoToIf 4, TwinleafTownPlayerHouse1F_Script_03F9
    CompareVarToValue VAR_PLAYER_HOUSE_STATE, 4
    GoToIf 4, TwinleafTownPlayerHouse1F_Script_0403
    GoToIfSet FLAG_MOM_WARNED_PLAYER, TwinleafTownPlayerHouse1F_IsntRivalWaiting
    CompareVarToValue VAR_PLAYER_HOUSE_STATE, 2
    GoToIf 4, TwinleafTownPlayerHouse1F_YouTakeCareNow
    GoToIfSet FLAG_TALKED_TO_MOM, TwinleafTownPlayerHouse1F_KnowHowImpatientRivalIs
    SetFlag FLAG_TALKED_TO_MOM
    BufferPlayerName 0
    BufferRivalName 1
    Message TwinleafTownPlayerHouse1F_Text_RivalAlreadyLeft
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_CoordEvent_DontGoIntoTallGrass:
    LockAll
    GoTo TwinleafTownPlayerHouse1F_PlayerAndMomFaceEachOther

    BufferRivalName 1
    NPCMessage TwinleafTownPlayerHouse1F_Text_ProbablyStraightToJubilife
    End

TwinleafTownPlayerHouse1F_RivalsMom:
    BufferRivalName 1
    NPCMessage TwinleafTownPlayerHouse1F_Text_ProbablyStraightToJubilife
    End

TwinleafTownPlayerHouse1F_TV:
    GetTimeOfDay VAR_RESULT
    GoToIfEq VAR_RESULT, 0, TwinleafTownPlayerHouse1F_CuteContestDigest
    GoToIfEq VAR_RESULT, 1, TwinleafTownPlayerHouse1F_SmartContestDigest
    GoToIfEq VAR_RESULT, 2, TwinleafTownPlayerHouse1F_SmartContestDigest
    GoToIfEq VAR_RESULT, 3, TwinleafTownPlayerHouse1F_ToughContestDigest
    GoToIfEq VAR_RESULT, 4, TwinleafTownPlayerHouse1F_ToughContestDigest
    End

TwinleafTownPlayerHouse1F_Refrigerator:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message TwinleafTownPlayerHouse1F_Text_MomsFavoriteDessert
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_KitchenSink:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message TwinleafTownPlayerHouse1F_Text_MomsKitchenIsSpotless
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_KitchenCounter:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message TwinleafTownPlayerHouse1F_Text_WhereMomDoesDeliciousCooking
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_Eevee:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    FacePlayer
    BufferPlayerName 0
    PlayCry SPECIES_EEVEE, 0
    DrawPokemonPreview SPECIES_EEVEE, 0
    GoToIfUnset FLAG_DEFEATED_TRAINER_BUCK_BATTLEGROUND, TwinleafTownPlayerHouse1F_EeveeMomCare
    Message TwinleafTownPlayerHouse1F_Text_EeveeOffer
    ShowYesNoMenu VAR_RESULT
    GoToIfEq VAR_RESULT, 1, TwinleafTownPlayerHouse1F_Script_0497
    GetPartyCount VAR_RESULT
    GoToIfEq VAR_RESULT, 6, TwinleafTownPlayerHouse1F_EeveePartyFull
    RemovePokemonPreview
    SetFlag FLAG_UNK_0x0A09
    RemoveObject LOCALID_MOM_EEVEE
    PlayFanfare SEQ_FANFA4_sseq
    Message TwinleafTownPlayerHouse1F_Text_ReceivedEevee
    WaitFanfare
    GivePokemon SPECIES_EEVEE, 5, 0, 0x800C
    Message TwinleafTownPlayerHouse1F_Text_NicknameEevee
    ShowYesNoMenu VAR_RESULT
    CloseMessage
    GoToIfEq VAR_RESULT, 0, TwinleafTownPlayerHouse1F_Script_04AC
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_SetMomPositionForCutsceneAfterRivalBattle:
    SetObjectEventPos LOCALID_PLAYER_HOUSE_MOM, 2, 4
    SetObjectEventDir LOCALID_PLAYER_HOUSE_MOM, DIR_NORTH
    SetObjectEventMovementType LOCALID_PLAYER_HOUSE_MOM, MOVEMENT_TYPE_LOOK_NORTH
    Return

TwinleafTownPlayerHouse1F_Script_033B:
    SetFlag FLAG_HIDE_TWINLEAF_TOWN_PLAYER_HOUSE_1F_RIVAL_MOM
    Return

TwinleafTownPlayerHouse1F_Script_0341:
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_Script_0345:
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_0918
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_MomNoticePlayer
    WaitMovement
    BufferPlayerName 0
    BufferRivalName 1
    GetSetNationalDexEnabled 2, VAR_RESULT
    CallIfEq VAR_RESULT, 1, TwinleafTownPlayerHouse1F_Script_0384
    CallIfEq VAR_RESULT, 0, TwinleafTownPlayerHouse1F_Script_038D
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_Script_0384:
    SetFlag FLAG_TALKED_TO_MOM_ABOUT_RIVAL_SNOWPOINT_CITY
    Message TwinleafTownPlayerHouse1F_Text_RivalCameLookingForYou
    Return

TwinleafTownPlayerHouse1F_Script_038D:
    SetFlag FLAG_TALKED_TO_MOM_ABOUT_NATIONAL_DEX_PROGRESS
    Message TwinleafTownPlayerHouse1F_Text_IsYourProjectComingAlong
    Return

TwinleafTownPlayerHouse1F_DoMomMessage:
    CompareVarToValue VAR_CANALAVE_LIBRARY_STATE, 2
    GoToIf 4, TwinleafTownPlayerHouse1F_IsEverythingAllRight
    GoTo TwinleafTownPlayerHouse1F_DoMomRandomMessage

TwinleafTownPlayerHouse1F_Script_03A9:
    Call TwinleafTownPlayerHouse1F_Script_053A
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_EnjoyYourAdventure:
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_EnjoyYourAdventure2
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_MomGiveJournal:
    Call TwinleafTownPlayerHouse1F_Script_053A
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_YourMomsGotYourBack
    SetVarFromValue VAR_0x8004, 0x01B1
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    GiveJournal
    Message TwinleafTownPlayerHouse1F_Text_ThatsAJournal
    GetPlayerDir VAR_0x8007
    GoToIfEq VAR_0x8007, 1, TwinleafTownPlayerHouse1F_Script_05AA
    GoTo TwinleafTownPlayerHouse1F_Script_05BA

TwinleafTownPlayerHouse1F_Script_03F9:
    Call TwinleafTownPlayerHouse1F_Script_053A
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_Script_0403:
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_IllReadTheInstructions
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_IsntRivalWaiting:
    BufferRivalName 0
    Message TwinleafTownPlayerHouse1F_Text_IsntRivalWaiting
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_YouTakeCareNow:
    SetFlag FLAG_MOM_WARNED_PLAYER
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_YouTakeCareNow
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_KnowHowImpatientRivalIs:
    BufferRivalName 0
    Message TwinleafTownPlayerHouse1F_Text_KnowHowImpatientRivalIs
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_PlayerAndMomFaceEachOther:
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_PlayerAtDoorFaceMom
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_097C
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_DontGoIntoTallGrass

TwinleafTownPlayerHouse1F_CuteContestDigest:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message TwinleafTownPlayerHouse1F_Text_CuteContestDigest
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_SmartContestDigest:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message TwinleafTownPlayerHouse1F_Text_SmartContestDigest
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_ToughContestDigest:
    PlaySE SE_CONFIRM_sseq_3
    LockAll
    Message TwinleafTownPlayerHouse1F_Text_ToughContestDigest
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_EeveeMomCare:
    Message TwinleafTownPlayerHouse1F_Text_EeveeMomCare
    WaitButton
    CloseMessage
    RemovePokemonPreview
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_Script_0497:
    CloseMessage
    RemovePokemonPreview
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_EeveePartyFull:
    RemovePokemonPreview
    Message TwinleafTownPlayerHouse1F_Text_EeveePartyFull
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_Script_04AC:
    GetPartyCount VAR_MAP_LOCAL_0x00
    SubVar VAR_MAP_LOCAL_0x00, 1
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    OpenPokemonNamingScreen 0x4000, VAR_RESULT
    CompareVarToValue VAR_RESULT, 1
    CallIf 5, TwinleafTownPlayerHouse1F_Script_05DE
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_IsEverythingAllRight:
    CompareVarToValue VAR_EXITED_DISTORTION_WORLD_STATE, 2
    GoToIf 4, TwinleafTownPlayerHouse1F_DoMomRandomMessage
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_IsEverythingAllRight
    GoTo TwinleafTownPlayerHouse1F_Script_05E4

TwinleafTownPlayerHouse1F_DoMomRandomMessage:
    GetRandom VAR_RESULT, 4
    GoToIfEq VAR_RESULT, 0, TwinleafTownPlayerHouse1F_PokemonAreLookingGood
    GoToIfEq VAR_RESULT, 1, TwinleafTownPlayerHouse1F_TreatPokemonWithKindness
    GoToIfEq VAR_RESULT, 2, TwinleafTownPlayerHouse1F_RemindsMeOfYourFather
    GoToIfEq VAR_RESULT, 3, TwinleafTownPlayerHouse1F_IVisitRivalsMom
    End

TwinleafTownPlayerHouse1F_Script_053A:
    BufferPlayerName 0
    GetTimeOfDay VAR_RESULT
    CallIfEq VAR_RESULT, 0, TwinleafTownPlayerHouse1F_Script_061F
    CallIfEq VAR_RESULT, 1, TwinleafTownPlayerHouse1F_Script_0624
    CallIfEq VAR_RESULT, 2, TwinleafTownPlayerHouse1F_Script_0629
    CallIfEq VAR_RESULT, 3, TwinleafTownPlayerHouse1F_Script_062E
    CallIfEq VAR_RESULT, 4, TwinleafTownPlayerHouse1F_Script_0633
    CloseMessage
    FadeScreen 6, 1, 0, 0
    WaitFadeScreen
    PlayFanfare SEQ_ASA_sseq
    WaitFanfare
    HealParty
    FadeScreen 6, 1, 1, 0
    WaitFadeScreen
    SetFlag FLAG_MAP_LOCAL_0x02
    Return

TwinleafTownPlayerHouse1F_Script_05AA:
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_0984
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_Script_0638

TwinleafTownPlayerHouse1F_Script_05BA:
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_098C
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_Script_0638

TwinleafTownPlayerHouse1F_DontGoIntoTallGrass:
    SetVarFromValue VAR_PLAYER_HOUSE_STATE, 2
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_DontGoIntoTallGrass
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_Script_05DE:
    IncrementGameRecord 49
    Return

TwinleafTownPlayerHouse1F_Script_05E4:
    WaitButton
    CloseMessage
    ReleaseAll
    End

TwinleafTownPlayerHouse1F_PokemonAreLookingGood:
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_PokemonAreLookingGood
    GoTo TwinleafTownPlayerHouse1F_Script_05E4

TwinleafTownPlayerHouse1F_TreatPokemonWithKindness:
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_TreatPokemonWithKindness
    GoTo TwinleafTownPlayerHouse1F_Script_05E4

TwinleafTownPlayerHouse1F_RemindsMeOfYourFather:
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_RemindsMeOfYourFather
    GoTo TwinleafTownPlayerHouse1F_Script_05E4

TwinleafTownPlayerHouse1F_IVisitRivalsMom:
    BufferPlayerName 0
    BufferRivalName 1
    Message TwinleafTownPlayerHouse1F_Text_IVisitRivalsMom
    GoTo TwinleafTownPlayerHouse1F_Script_05E4

TwinleafTownPlayerHouse1F_Script_061F:
    Message TwinleafTownPlayerHouse1F_Text_MorningTakeAQuickRest
    Return

TwinleafTownPlayerHouse1F_Script_0624:
    Message TwinleafTownPlayerHouse1F_Text_DayTakeAQuickRest
    Return

TwinleafTownPlayerHouse1F_Script_0629:
    Message TwinleafTownPlayerHouse1F_Text_DayTakeAQuickRest
    Return

TwinleafTownPlayerHouse1F_Script_062E:
    Message TwinleafTownPlayerHouse1F_Text_NightTakeAQuickRest
    Return

TwinleafTownPlayerHouse1F_Script_0633:
    Message TwinleafTownPlayerHouse1F_Text_LateNightTakeAQuickRest
    Return

TwinleafTownPlayerHouse1F_Script_0638:
    Message TwinleafTownPlayerHouse1F_Text_IWishICouldGoInstead
    FacePlayer
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_GoEnjoyYourAdventure
    CloseMessage
    PlaySE SEQ_SE_DP_DOOR_OPEN_sseq
    ClearFlag FLAG_HIDE_TWINLEAF_TOWN_PLAYER_HOUSE_1F_RIVAL_MOM
    SetFlag FLAG_DEFEATED_TRAINER_BUCK_BATTLEGROUND
    AddObject 1
    WaitSE SEQ_SE_DP_DOOR_OPEN_sseq
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_MomNoticeRivalsMom
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_09A0
    WaitMovement
    ApplyMovement LOCALID_RIVAL_MOM, TwinleafTownPlayerHouse1F_Movement_RivalsMomEnter
    WaitMovement
    CallIfEq VAR_0x8007, 0, TwinleafTownPlayerHouse1F_PlayerTurnWestToRivalsMom
    BufferRivalName 1
    Message TwinleafTownPlayerHouse1F_Text_AskIsRivalHere
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_09B4
    WaitMovement
    Message TwinleafTownPlayerHouse1F_Text_NoHesNot
    BufferRivalName 1
    Message TwinleafTownPlayerHouse1F_Text_HeMustHaveLeftAlready
    BufferPlayerName 0
    Message TwinleafTownPlayerHouse1F_Text_PlayerWillDeliverThat
    GoToIfEq VAR_0x8007, 0, TwinleafTownPlayerHouse1F_Script_06E3
    GoToIfEq VAR_0x8007, 1, TwinleafTownPlayerHouse1F_Script_06FB
    GoToIfEq VAR_0x8007, 2, TwinleafTownPlayerHouse1F_Script_0713
    GoToIfEq VAR_0x8007, 3, TwinleafTownPlayerHouse1F_Script_072B
    End

TwinleafTownPlayerHouse1F_PlayerTurnWestToRivalsMom:
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_09BC
    WaitMovement
    Return

TwinleafTownPlayerHouse1F_Script_06E3:
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_09C4
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_09CC
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_WontYouPlayer

TwinleafTownPlayerHouse1F_Script_06FB:
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_09D4
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_09DC
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_WontYouPlayer

TwinleafTownPlayerHouse1F_Script_0713:
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_09E4
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_09EC
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_WontYouPlayer

TwinleafTownPlayerHouse1F_Script_072B:
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_09F4
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_09FC
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_WontYouPlayer

TwinleafTownPlayerHouse1F_WontYouPlayer:
    Message TwinleafTownPlayerHouse1F_Text_WontYouPlayer
    CloseMessage
    GoToIfEq VAR_0x8007, 0, TwinleafTownPlayerHouse1F_Script_077E
    GoToIfEq VAR_0x8007, 1, TwinleafTownPlayerHouse1F_Script_0796
    GoToIfEq VAR_0x8007, 2, TwinleafTownPlayerHouse1F_Script_07AE
    GoToIfEq VAR_0x8007, 3, TwinleafTownPlayerHouse1F_Script_07C6
    End

TwinleafTownPlayerHouse1F_Script_077E:
    ApplyMovement LOCALID_RIVAL_MOM, TwinleafTownPlayerHouse1F_Movement_0A04
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_0A0C
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_TakeThisToRival

TwinleafTownPlayerHouse1F_Script_0796:
    ApplyMovement LOCALID_RIVAL_MOM, TwinleafTownPlayerHouse1F_Movement_RivalsMomWalkNorthToPlayer
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_PlayerTurnWestToRivalsMomWithDelay
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_TakeThisToRival

TwinleafTownPlayerHouse1F_Script_07AE:
    ApplyMovement LOCALID_RIVAL_MOM, TwinleafTownPlayerHouse1F_Movement_RivalsMomWalkEastToPlayer
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_0A38
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_TakeThisToRival

TwinleafTownPlayerHouse1F_Script_07C6:
    ApplyMovement LOCALID_RIVAL_MOM, TwinleafTownPlayerHouse1F_Movement_0A44
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_0A4C
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_TakeThisToRival

TwinleafTownPlayerHouse1F_TakeThisToRival:
    BufferPlayerName 0
    BufferRivalName 1
    GetPlayerGender VAR_RESULT
    GoToIfEq VAR_RESULT, 0, TwinleafTownPlayerHouse1F_Script_07FB
    GoTo TwinleafTownPlayerHouse1F_Script_0804

TwinleafTownPlayerHouse1F_Script_07FB:
    Message TwinleafTownPlayerHouse1F_Text_TakeThisToRivalMale
    GoTo TwinleafTownPlayerHouse1F_Script_080D

TwinleafTownPlayerHouse1F_Script_0804:
    Message TwinleafTownPlayerHouse1F_Text_TakeThisToRivalFemale
    GoTo TwinleafTownPlayerHouse1F_Script_080D

TwinleafTownPlayerHouse1F_Script_080D:
    SetVarFromValue VAR_0x8004, 0x01CB
    SetVarFromValue VAR_0x8005, 1
    CallCommonScript CommonScript_AddItemQuantity
    SetFlag FLAG_RECEIVED_PARCEL
    Message TwinleafTownPlayerHouse1F_Text_EnjoyYourAdventure
    BufferRivalName 1
    Message TwinleafTownPlayerHouse1F_Text_ProbablyStraightToJubilife
    CloseMessage
    GoToIfEq VAR_0x8007, 0, TwinleafTownPlayerHouse1F_Script_0862
    GoToIfEq VAR_0x8007, 1, TwinleafTownPlayerHouse1F_RivalsMomLeaveSouth
    GoToIfEq VAR_0x8007, 2, TwinleafTownPlayerHouse1F_RivalsMomLeaveWest
    GoToIfEq VAR_0x8007, 3, TwinleafTownPlayerHouse1F_Script_08B2
    End

TwinleafTownPlayerHouse1F_Script_0862:
    ApplyMovement LOCALID_RIVAL_MOM, TwinleafTownPlayerHouse1F_Movement_0A54
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_0A60
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_RemoveRivalsMom

TwinleafTownPlayerHouse1F_RivalsMomLeaveSouth:
    ApplyMovement LOCALID_RIVAL_MOM, TwinleafTownPlayerHouse1F_Movement_RivalsMomLeaveSouth
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_0A74
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_MomWatchRivalsMomLeaveSouth
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_RemoveRivalsMom

TwinleafTownPlayerHouse1F_RivalsMomLeaveWest:
    ApplyMovement LOCALID_RIVAL_MOM, TwinleafTownPlayerHouse1F_Movement_RivalsMomLeaveWest
    ApplyMovement LOCALID_PLAYER_HOUSE_MOM, TwinleafTownPlayerHouse1F_Movement_0A98
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_RemoveRivalsMom

TwinleafTownPlayerHouse1F_Script_08B2:
    ApplyMovement LOCALID_RIVAL_MOM, TwinleafTownPlayerHouse1F_Movement_0AA0
    ApplyMovement LOCALID_PLAYER, TwinleafTownPlayerHouse1F_Movement_0AAC
    WaitMovement
    GoTo TwinleafTownPlayerHouse1F_RemoveRivalsMom

TwinleafTownPlayerHouse1F_RemoveRivalsMom:
    PlaySE SEQ_SE_DP_KAIDAN2_sseq
    RemoveObject LOCALID_RIVAL_MOM
    SetVarFromValue VAR_PLAYER_HOUSE_STATE, 6
    ReleaseAll
    End

    .balign 4, 0


TwinleafTownPlayerHouse1F_Movement_08DC:
    Delay4
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_MomWalkFromCouchToPlayer:
    WalkOnSpotNormalNorth
    EmoteExclamationMark
    Delay8
    WalkNormalNorth
    WalkNormalEast 3
    WalkNormalNorth 3
    EndMovement

TwinleafTownPlayerHouse1F_Movement_MomWalkFromPlayerToCouch:
    WalkNormalSouth 2
    WalkNormalWest 3
    WalkNormalSouth 2
    WalkOnSpotNormalNorth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0918:
    Delay4
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_MomNoticePlayer:
    WalkOnSpotNormalNorth
    EmoteExclamationMark
    EndMovement

TwinleafTownPlayerHouse1F_Movement_MomWalkFromKitchenToCouch:
    WalkNormalWest
    FaceNorth
    Delay8 2
    WalkNormalEast 3
    WalkNormalSouth 2
    WalkNormalEast 3
    WalkNormalSouth 2
    WalkOnSpotNormalWest
    EndMovement

TwinleafTownPlayerHouse1F_Movement_PlayerFollowMomToCouch:
    Delay8 4
    WalkOnSpotNormalEast
    Delay8 4
    WalkNormalEast 3
    WalkNormalSouth 2
    WalkNormalEast
    EndMovement

TwinleafTownPlayerHouse1F_Movement_PlayerAtDoorFaceMom:
    Delay8 2
    WalkOnSpotNormalNorth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_097C:
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0984:
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_098C:
    WalkOnSpotNormalNorth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_MomNoticeRivalsMom:
    WalkOnSpotNormalSouth
    EmoteExclamationMark
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09A0:
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_RivalsMomEnter:
    WalkNormalNorth
    WalkOnSpotNormalEast
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09B4:
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09BC:
    WalkOnSpotNormalWest
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09C4:
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09CC:
    WalkOnSpotNormalNorth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09D4:
    WalkOnSpotNormalNorth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09DC:
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09E4:
    WalkOnSpotNormalEast
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09EC:
    WalkOnSpotNormalWest
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09F4:
    WalkOnSpotNormalWest
    EndMovement

TwinleafTownPlayerHouse1F_Movement_09FC:
    WalkOnSpotNormalEast
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0A04:
    WalkOnSpotNormalEast
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0A0C:
    WalkOnSpotNormalWest
    EndMovement

TwinleafTownPlayerHouse1F_Movement_RivalsMomWalkNorthToPlayer:
    WalkNormalNorth 2
    WalkOnSpotNormalEast
    EndMovement

TwinleafTownPlayerHouse1F_Movement_PlayerTurnWestToRivalsMomWithDelay:
    Delay8 2
    WalkOnSpotNormalWest
    EndMovement

TwinleafTownPlayerHouse1F_Movement_RivalsMomWalkEastToPlayer:
    WalkNormalEast 2
    WalkOnSpotNormalNorth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0A38:
    Delay8 2
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0A44:
    WalkOnSpotNormalNorth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0A4C:
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0A54:
    WalkNormalSouth
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0A60:
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_RivalsMomLeaveSouth:
    WalkNormalSouth 3
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0A74:
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_MomWatchRivalsMomLeaveSouth:
    Delay8
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_RivalsMomLeaveWest:
    WalkNormalWest 2
    WalkNormalSouth
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0A98:
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0AA0:
    WalkNormalSouth
    WalkOnSpotNormalSouth
    EndMovement

TwinleafTownPlayerHouse1F_Movement_0AAC:
    WalkOnSpotNormalSouth
    EndMovement
