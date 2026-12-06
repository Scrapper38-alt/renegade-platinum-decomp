#!/usr/bin/env python3
"""Import target text for audited Renegade Platinum NPC event banks."""

from __future__ import annotations

import argparse
import json
import subprocess
import tempfile
from pathlib import Path

from import_encounters import narc_members


BANKS = [
    (89, "res/text/eterna_city_pokecenter_1f.json", {
        20: "EternaCityPokecenter1F_Text_IdolIntro",
        21: "EternaCityPokecenter1F_Text_IdolUsedTM",
        22: "EternaCityPokecenter1F_Text_ClefairyLearnedDazzlingGleam",
        23: "EternaCityPokecenter1F_Text_IdolDreamRealized",
        24: "EternaCityPokecenter1F_Text_WishCameTrue",
        25: "EternaCityPokecenter1F_Text_IdolDeclined",
        26: "EternaCityPokecenter1F_Text_ClefairyCry",
        27: "EternaCityPokecenter1F_Text_ClefairyCryAfterLearning",
        28: "EternaCityPokecenter1F_Text_IdolRepeatThanks",
        29: "EternaCityPokecenter1F_Text_MigrationIntro",
        30: "EternaCityPokecenter1F_Text_MigrationDone",
    }),
    (84, "res/text/oreburgh_city_south_house.json", [
        "OreburghCitySouthHouse_Text_StevenIntro",
        "OreburghCitySouthHouse_Text_BeldumOffer",
        "OreburghCitySouthHouse_Text_PartyFull",
        "OreburghCitySouthHouse_Text_Declined",
        "OreburghCitySouthHouse_Text_ReceivedBeldum",
        "OreburghCitySouthHouse_Text_NicknameBeldum",
        "OreburghCitySouthHouse_Text_BeldumThanks",
        "OreburghCitySouthHouse_Text_MenuPrompt",
        "OreburghCitySouthHouse_Text_MenuGeneral",
        "OreburghCitySouthHouse_Text_MenuLegends",
        "OreburghCitySouthHouse_Text_MenuQuests",
        "OreburghCitySouthHouse_Text_MenuExit",
        "OreburghCitySouthHouse_Text_GeneralHoenn",
        "OreburghCitySouthHouse_Text_GeneralSteel",
        "OreburghCitySouthHouse_Text_GeneralUnova",
        "OreburghCitySouthHouse_Text_GeneralAlola",
        "OreburghCitySouthHouse_Text_GeneralVilla",
        "OreburghCitySouthHouse_Text_MagmaIntro",
        "OreburghCitySouthHouse_Text_MagmaOffer",
        "OreburghCitySouthHouse_Text_HandedMagma",
        "OreburghCitySouthHouse_Text_SoulDewIntro",
        "OreburghCitySouthHouse_Text_SoulDewExplanation",
        "OreburghCitySouthHouse_Text_SeenLatiasLatios",
        "OreburghCitySouthHouse_Text_TitansIntro",
        "OreburghCitySouthHouse_Text_TitansShown",
        "OreburghCitySouthHouse_Text_OrbExplanation",
        "OreburghCitySouthHouse_Text_QuestFinished",
        "OreburghCitySouthHouse_Text_MenuBattle",
        "OreburghCitySouthHouse_Text_BattleLocked",
        "OreburghCitySouthHouse_Text_BattleOffer",
        "OreburghCitySouthHouse_Text_BattleWon",
    ]),
    (105, "res/text/eterna_city_underground_man_house.json", {
        48: "EternaCityUndergroundManHouse_Text_FossilOffer",
        49: "EternaCityUndergroundManHouse_Text_FossilGiving",
        50: "EternaCityUndergroundManHouse_Text_ShowAerodactyl",
        51: "EternaCityUndergroundManHouse_Text_FossilDeclined",
        52: "EternaCityUndergroundManHouse_Text_AerodactylShown",
        53: "EternaCityUndergroundManHouse_Text_AerodactylThanks",
        54: "EternaCityUndergroundManHouse_Text_DigGift",
        55: "EternaCityUndergroundManHouse_Text_DigExplanation",
        56: "EternaCityUndergroundManHouse_Text_DigRepeat",
    }),
    (141, "res/text/pastoria_city_north_house.json", {
        3: "PastoriaCityNorthHouse_Text_TaleOffer",
        4: "PastoriaCityNorthHouse_Text_TaleDeclined",
        5: "PastoriaCityNorthHouse_Text_Tale",
        6: "PastoriaCityNorthHouse_Text_LaprasOffer",
        7: "PastoriaCityNorthHouse_Text_LaprasDeclined",
        8: "PastoriaCityNorthHouse_Text_LaprasPartyFull",
        9: "PastoriaCityNorthHouse_Text_LaprasAccepted",
        10: "PastoriaCityNorthHouse_Text_ReceivedLapras",
        11: "PastoriaCityNorthHouse_Text_NicknameLapras",
        12: "PastoriaCityNorthHouse_Text_AfterLapras",
    }),
    (95, "res/text/team_galactic_eterna_building_4f.json", {
        7: "TeamGalacticEternaBuilding4F_Text_PorygonOffer",
        8: "TeamGalacticEternaBuilding4F_Text_PorygonDeclined",
        9: "TeamGalacticEternaBuilding4F_Text_PorygonPartyFull",
        10: "TeamGalacticEternaBuilding4F_Text_ReceivedPorygon",
        11: "TeamGalacticEternaBuilding4F_Text_NicknamePorygon",
    }),
    (557, "res/text/twinleaf_town_player_house_1f.json", {
        42: "TwinleafTownPlayerHouse1F_Text_RunningShoesChanged",
        43: "TwinleafTownPlayerHouse1F_Text_TakeBike",
        44: "TwinleafTownPlayerHouse1F_Text_MomFarewell",
        45: "TwinleafTownPlayerHouse1F_Text_EeveeMomCare",
        46: "TwinleafTownPlayerHouse1F_Text_EeveeOffer",
        47: "TwinleafTownPlayerHouse1F_Text_EeveePartyFull",
        48: "TwinleafTownPlayerHouse1F_Text_ReceivedEevee",
        49: "TwinleafTownPlayerHouse1F_Text_NicknameEevee",
    }),
    (565, "res/text/sandgem_town_pokemon_research_lab.json", {
        61: "SandgemTownLab_Text_BriefcaseWithPokemon",
        62: "SandgemTownLab_Text_RowanOffersStarters",
        63: "SandgemTownLab_Text_TakePokeballs",
        64: "SandgemTownLab_Text_StarterPartyFull",
        65: "SandgemTownLab_Text_Imported65",
        66: "SandgemTownLab_Text_EmptyBriefcase",
        67: "SandgemTownLab_Text_ReceivedTurtwig",
        68: "SandgemTownLab_Text_ReceivedChimchar",
        69: "SandgemTownLab_Text_ReceivedPiplup",
        70: "SandgemTownLab_Text_NicknameTurtwig",
        71: "SandgemTownLab_Text_NicknameChimchar",
        72: "SandgemTownLab_Text_NicknamePiplup",
        73: "SandgemTownLab_Text_TookFirstBall",
        74: "SandgemTownLab_Text_TookSecondBall",
    }),
    (26, "res/text/jubilife_city_pokecenter_1f.json", {
        15: "JubilifeCityPokecenter1F_Text_CameramanIntro",
        16: "JubilifeCityPokecenter1F_Text_InterviewerOffer",
        17: "JubilifeCityPokecenter1F_Text_InterviewDeclined",
        18: "JubilifeCityPokecenter1F_Text_InterviewAccepted",
        19: "JubilifeCityPokecenter1F_Text_WrongAnswer",
        20: "JubilifeCityPokecenter1F_Text_QuestionPikachu",
        21: "JubilifeCityPokecenter1F_Text_QuestionSaffron",
        22: "JubilifeCityPokecenter1F_Text_QuestionOak",
        23: "JubilifeCityPokecenter1F_Text_QuestionTower",
        24: "JubilifeCityPokecenter1F_Text_QuestionBattle",
        25: "JubilifeCityPokecenter1F_Text_BattleStart",
        26: "JubilifeCityPokecenter1F_Text_InterviewWon",
        27: "JubilifeCityPokecenter1F_Text_PartyFull",
        28: "JubilifeCityPokecenter1F_Text_GiftIntro",
        29: "JubilifeCityPokecenter1F_Text_ReceivedAny",
        30: "JubilifeCityPokecenter1F_Text_CameramanFarewell",
        31: "JubilifeCityPokecenter1F_Text_ReceivedBulbasaur",
        32: "JubilifeCityPokecenter1F_Text_ReceivedCharmander",
        33: "JubilifeCityPokecenter1F_Text_ReceivedSquirtle",
        34: "JubilifeCityPokecenter1F_Text_AskNicknameBulbasaur",
        35: "JubilifeCityPokecenter1F_Text_AskNicknameCharmander",
        36: "JubilifeCityPokecenter1F_Text_AskNicknameSquirtle",
        37: "JubilifeCityPokecenter1F_Text_BulbasaurPokedex",
        38: "JubilifeCityPokecenter1F_Text_CharmanderPokedex",
        39: "JubilifeCityPokecenter1F_Text_SquirtlePokedex",
        40: "JubilifeCityPokecenter1F_Text_MigrationIntro",
        41: "JubilifeCityPokecenter1F_Text_MigrationDone",
    }),
    (68, "res/text/oreburgh_city_pokecenter_1f.json", {
        16: "OreburghCityPokecenter1F_Text_InterviewerOffer",
        17: "OreburghCityPokecenter1F_Text_CameramanIntro",
        18: "OreburghCityPokecenter1F_Text_InterviewDeclined",
        19: "OreburghCityPokecenter1F_Text_InterviewAccepted",
        20: "OreburghCityPokecenter1F_Text_QuestionFallarbor",
        21: "OreburghCityPokecenter1F_Text_QuestionReporters",
        22: "OreburghCityPokecenter1F_Text_QuestionLisia",
        23: "OreburghCityPokecenter1F_Text_QuestionHome",
        24: "OreburghCityPokecenter1F_Text_AnswerYesTown",
        25: "OreburghCityPokecenter1F_Text_AnswerNoTown",
        26: "OreburghCityPokecenter1F_Text_QuestionBattle",
        27: "OreburghCityPokecenter1F_Text_BattleStart",
        28: "OreburghCityPokecenter1F_Text_WrongAnswer",
        29: "OreburghCityPokecenter1F_Text_InterviewWon",
        30: "OreburghCityPokecenter1F_Text_PartyFull",
        31: "OreburghCityPokecenter1F_Text_GiftIntro",
        32: "OreburghCityPokecenter1F_Text_ReceivedAny",
        33: "OreburghCityPokecenter1F_Text_CameramanFarewell",
        34: "OreburghCityPokecenter1F_Text_ReceivedTreecko",
        35: "OreburghCityPokecenter1F_Text_ReceivedTorchic",
        36: "OreburghCityPokecenter1F_Text_ReceivedMudkip",
        37: "OreburghCityPokecenter1F_Text_AskNicknameTreecko",
        38: "OreburghCityPokecenter1F_Text_AskNicknameTorchic",
        39: "OreburghCityPokecenter1F_Text_AskNicknameMudkip",
        40: "OreburghCityPokecenter1F_Text_TreeckoPokedex",
        41: "OreburghCityPokecenter1F_Text_TorchicPokedex",
        42: "OreburghCityPokecenter1F_Text_MudkipPokedex",
        43: "OreburghCityPokecenter1F_Text_MigrationIntro",
        44: "OreburghCityPokecenter1F_Text_MigrationDone",
    }),
    (74, "res/text/oreburgh_city_north_house_1f.json", {
        7: "OreburghCityNorthHouse1F_Text_CovenantOrbFormed",
    }),
    (78, "res/text/oreburgh_city_middle_house.json", [
        "OreburghCityMiddleHouse_Text_MoveDeleterIntro",
        "OreburghCityMiddleHouse_Text_MoveDeleterOffer",
        "OreburghCityMiddleHouse_Text_ChoosePokemon",
        "OreburghCityMiddleHouse_Text_MoveDeleterFarewell",
        "OreburghCityMiddleHouse_Text_OnlyOneMove",
        "OreburghCityMiddleHouse_Text_SelectedEgg",
        "OreburghCityMiddleHouse_Text_ChooseMove",
        "OreburghCityMiddleHouse_Text_ConfirmMoveDeletion",
        "OreburghCityMiddleHouse_Text_MoveForgotten",
    ]),
    (62, "res/text/canalave_city_east_house.json", {
        9: "CanalaveCityEastHouse_Text_MoveDeleterMovedToOreburgh",
    }),
    (494, "res/text/route_212_house.json", {
        20: "Route212House_Text_SupportTutorIntro",
        21: "Route212House_Text_Imported21",
        22: "Route212House_Text_Imported22",
        23: "Route212House_Text_Imported23",
        24: "Route212House_Text_Imported24",
        25: "Route212House_Text_Imported25",
        26: "Route212House_Text_Imported26",
        27: "Route212House_Text_Imported27",
        28: "Route212House_Text_Imported28",
        29: "Route212House_Text_Imported29",
        30: "Route212House_Text_Imported30",
        31: "Route212House_Text_Imported31",
        32: "Route212House_Text_Imported32",
        33: "Route212House_Text_Imported33",
        34: "Route212House_Text_Imported34",
        35: "Route212House_Text_Imported35",
        36: "Route212House_Text_Imported36",
        37: "Route212House_Text_PowerTutorIntro",
        38: "Route212House_Text_Imported38",
        39: "Route212House_Text_Imported39",
        40: "Route212House_Text_Imported40",
        41: "Route212House_Text_Imported41",
        42: "Route212House_Text_Imported42",
        43: "Route212House_Text_Imported43",
        44: "Route212House_Text_Imported44",
        45: "Route212House_Text_Imported45",
        46: "Route212House_Text_Imported46",
        47: "Route212House_Text_Imported47",
        48: "Route212House_Text_Imported48",
        49: "Route212House_Text_Imported49",
        50: "Route212House_Text_Imported50",
        51: "Route212House_Text_Imported51",
        52: "Route212House_Text_Imported52",
        53: "Route212House_Text_Imported53",
        54: "Route212House_Text_ThreeTutorsMovedHere",
        55: "Route212House_Text_HurricaneUnavailable",
    }),
    (578, "res/text/pokemon_day_care.json", {
        3: "PokemonDayCare_Text_TrainingIntro",
        4: "PokemonDayCare_Text_TrainingItemsGiven",
        5: "PokemonDayCare_Text_ChooseTraining",
        6: "PokemonDayCare_Text_ExperienceTraining",
        7: "PokemonDayCare_Text_HPTraining",
        8: "PokemonDayCare_Text_AttackTraining",
        9: "PokemonDayCare_Text_DefenseTraining",
        10: "PokemonDayCare_Text_SpAtkTraining",
        11: "PokemonDayCare_Text_SpDefTraining",
        12: "PokemonDayCare_Text_SpeedTraining",
        13: "PokemonDayCare_Text_CancelTraining",
        14: "PokemonDayCare_Text_TrainingDeclined",
        15: "PokemonDayCare_Text_ChooseEffort",
        16: "PokemonDayCare_Text_LowEffort",
        17: "PokemonDayCare_Text_MediumEffort",
        18: "PokemonDayCare_Text_HighEffort",
        19: "PokemonDayCare_Text_ExpertTraining",
        20: "PokemonDayCare_Text_TrainingStarted",
        21: "PokemonDayCare_Text_TrainingLost",
        22: "PokemonDayCare_Text_TrainingWon",
        23: "PokemonDayCare_Text_Level25Training",
        24: "PokemonDayCare_Text_Level35Training",
        25: "PokemonDayCare_Text_Level45Training",
        26: "PokemonDayCare_Text_Level55Training",
        27: "PokemonDayCare_Text_Level65Training",
        28: "PokemonDayCare_Text_Level75Training",
        29: "PokemonDayCare_Text_Level85Training",
        30: "PokemonDayCare_Text_ChooseTrainingLevel",
        31: "PokemonDayCare_Text_TrainingLocked",
        32: "PokemonDayCare_Text_BerryFarmerIntro",
        33: "PokemonDayCare_Text_BerriesCannotAfford",
        34: "PokemonDayCare_Text_PomegBerry",
        35: "PokemonDayCare_Text_KelpsyBerry",
        36: "PokemonDayCare_Text_BerryPurchaseDeclined",
        37: "PokemonDayCare_Text_BerriesGiven",
    }),
    (479, "res/text/route_208_house.json", {
        24: "Route208House_Text_RareBerryPrompt",
        25: "Route208House_Text_LiechiBerry",
        26: "Route208House_Text_GanlonBerry",
        27: "Route208House_Text_SalacBerry",
        28: "Route208House_Text_PetayaBerry",
        29: "Route208House_Text_ApicotBerry",
        30: "Route208House_Text_LansatBerry",
        31: "Route208House_Text_StarfBerry",
        32: "Route208House_Text_EnigmaBerry",
        33: "Route208House_Text_MicleBerry",
        34: "Route208House_Text_CustapBerry",
        35: "Route208House_Text_JabocaBerry",
        36: "Route208House_Text_RowapBerry",
        37: "Route208House_Text_MoreBerries",
        38: "Route208House_Text_RareBerrySellerComeAgain",
        39: "Route208House_Text_ConfirmRareBerryPurchase",
        40: "Route208House_Text_CannotAffordRareBerry",
    }),
    (97, "res/text/eterna_city_condominiums_1f.json", {
        16: "EternaCityCondominiums1F_Text_CovenantOrbFormed",
    }),
    (140, "res/text/pastoria_city_east_house.json", {}),
    # bank index, source path, appended IDs; None means replace every message ID.
    (49, "res/text/trainers_school.json", {
        28: "TrainersSchool_Text_Imported28",
        29: "TrainersSchool_Text_Imported29",
        30: "TrainersSchool_Text_Imported30",
        31: "TrainersSchool_Text_Imported31",
        32: "TrainersSchool_Text_Imported32",
        33: "TrainersSchool_Text_Imported33",
        34: "TrainersSchool_Text_HiddenPowerExplanation",
        35: "TrainersSchool_Text_HiddenPowerWouldBeType",
        36: "TrainersSchool_Text_HiddenPowerIsType",
        37: "TrainersSchool_Text_AskHiddenPowerType",
        38: "TrainersSchool_Text_EggCannotLearnHiddenPower",
        39: "TrainersSchool_Text_PokemonCannotLearnHiddenPower",
    }),
    (180, "res/text/snowpoint_city_west_house.json", [
        "SnowpointCityWestHouse_Text_ShopPrompt",
        "SnowpointCityWestHouse_Text_DragonScale",
        "SnowpointCityWestHouse_Text_DubiousDisc",
        "SnowpointCityWestHouse_Text_Electirizer",
        "SnowpointCityWestHouse_Text_Magmarizer",
        "SnowpointCityWestHouse_Text_PrismScale",
        "SnowpointCityWestHouse_Text_Protector",
        "SnowpointCityWestHouse_Text_RazorClaw",
        "SnowpointCityWestHouse_Text_RazorFang",
        "SnowpointCityWestHouse_Text_ReaperCloth",
        "SnowpointCityWestHouse_Text_UpGrade",
        "SnowpointCityWestHouse_Text_MoreItems",
        "SnowpointCityWestHouse_Text_NoThanks",
        "SnowpointCityWestHouse_Text_OtherEvolutionItems",
        "SnowpointCityWestHouse_Text_ConfirmPurchase",
        "SnowpointCityWestHouse_Text_NotEnoughMoney",
        "SnowpointCityWestHouse_Text_CannotLowerPrice",
    ]),
    (573, "res/text/floaroma_town_southeast_house.json", {
        2: "FloaromaTownSoutheastHouse_Text_ItemFanaticIntro",
        3: "FloaromaTownSoutheastHouse_Text_ItemFanaticFoundItem",
        4: "FloaromaTownSoutheastHouse_Text_ItemFanaticNoItem",
        5: "FloaromaTownSoutheastHouse_Text_ItemFanaticAlreadyGiven",
        6: "FloaromaTownSoutheastHouse_Text_ItemFanaticComeAgain",
        7: "FloaromaTownSoutheastHouse_Text_ItemFanaticShowPokemon",
        8: "FloaromaTownSoutheastHouse_Text_ItemFanaticNoEligiblePokemon",
        9: "FloaromaTownSoutheastHouse_Text_ItemFanaticTwoItems",
        10: "FloaromaTownSoutheastHouse_Text_ItemFanaticTwoItemsAlreadyGiven",
        11: "FloaromaTownSoutheastHouse_Text_ItemFanaticMarowakRegionalForm",
    }),
    (574, "res/text/floaroma_town_middle_house.json", {
        6: "FloaromaTownMiddleHouse_Text_AerialAceTM",
        7: "FloaromaTownMiddleHouse_Text_AerialAceDescription",
        8: "FloaromaTownMiddleHouse_Text_ExpertMRepeat",
        9: "FloaromaTownMiddleHouse_Text_Imported09",
        10: "FloaromaTownMiddleHouse_Text_Imported10",
        11: "FloaromaTownMiddleHouse_Text_Imported11",
        12: "FloaromaTownMiddleHouse_Text_Imported12",
        13: "FloaromaTownMiddleHouse_Text_Imported13",
        14: "FloaromaTownMiddleHouse_Text_Imported14",
        15: "FloaromaTownMiddleHouse_Text_Imported15",
        16: "FloaromaTownMiddleHouse_Text_Imported16",
        17: "FloaromaTownMiddleHouse_Text_Imported17",
        18: "FloaromaTownMiddleHouse_Text_Imported18",
        19: "FloaromaTownMiddleHouse_Text_AskTradeCherubiForSkorupi",
        20: "FloaromaTownMiddleHouse_Text_TradeSkorupi",
        21: "FloaromaTownMiddleHouse_Text_AskedForCherubi",
        22: "FloaromaTownMiddleHouse_Text_DeclineTrade",
        23: "FloaromaTownMiddleHouse_Text_WeGotToBeFriends",
    }),
    (571, "res/text/floaroma_town_pokecenter_1f.json", {
        8: "FloaromaTownPokecenter1F_Text_CameramanIntro",
        9: "FloaromaTownPokecenter1F_Text_InterviewerOffer",
        10: "FloaromaTownPokecenter1F_Text_InterviewDeclined",
        11: "FloaromaTownPokecenter1F_Text_InterviewAccepted",
        12: "FloaromaTownPokecenter1F_Text_QuestionTohjoFalls",
        13: "FloaromaTownPokecenter1F_Text_QuestionVioletBadge",
        14: "FloaromaTownPokecenter1F_Text_QuestionOrangeApricorn",
        15: "FloaromaTownPokecenter1F_Text_CutToBattle",
        16: "FloaromaTownPokecenter1F_Text_InterviewWrongAnswer",
        17: "FloaromaTownPokecenter1F_Text_InterviewWon",
        18: "FloaromaTownPokecenter1F_Text_PartyFull",
        19: "FloaromaTownPokecenter1F_Text_StarterGiftIntro",
        20: "FloaromaTownPokecenter1F_Text_ReceivedAnyStarter",
        21: "FloaromaTownPokecenter1F_Text_CameramanFarewell",
        22: "FloaromaTownPokecenter1F_Text_ReceivedChikorita",
        23: "FloaromaTownPokecenter1F_Text_ReceivedCyndaquil",
        24: "FloaromaTownPokecenter1F_Text_ReceivedTotodile",
        25: "FloaromaTownPokecenter1F_Text_AskNicknameChikorita",
        26: "FloaromaTownPokecenter1F_Text_AskNicknameCyndaquil",
        27: "FloaromaTownPokecenter1F_Text_AskNicknameTotodile",
        28: "FloaromaTownPokecenter1F_Text_ChikoritaPokedex",
        29: "FloaromaTownPokecenter1F_Text_CyndaquilPokedex",
        30: "FloaromaTownPokecenter1F_Text_TotodilePokedex",
    }),
    (593, "res/text/battleground.json", {
        144: "Battleground_Text_RivalChallengeIntro",
        145: "Battleground_Text_RivalChallengeReady",
        146: "Battleground_Text_RivalChallengeDeclined",
        147: "Battleground_Text_RivalChallengeWon",
        148: "Battleground_Text_NurseHealingOffer",
        149: "Battleground_Text_NurseHealingReminder",
        150: "Battleground_Text_MarathonOffer",
        151: "Battleground_Text_OddInvitationIntro",
        152: "Battleground_Text_OddInvitationFarewell",
        153: "Battleground_Text_NurseAfterInvitation",
        154: "Battleground_Text_DawnChallengeIntro",
        155: "Battleground_Text_DawnChallengeDeclined",
        156: "Battleground_Text_DawnChallengeAccepted",
        157: "Battleground_Text_DawnChallengeWon",
        158: "Battleground_Text_LucasChallengeIntro",
        159: "Battleground_Text_LucasChallengeDeclined",
        160: "Battleground_Text_LucasChallengeAccepted",
        161: "Battleground_Text_LucasChallengeWon",
        162: "Battleground_Text_MarathonDeclined",
        163: "Battleground_Text_MarathonStarted",
        164: "Battleground_Text_MarathonNextBattle",
        165: "Battleground_Text_MarathonHealing",
        166: "Battleground_Text_MarathonLost",
        167: "Battleground_Text_MarathonCompleted",
        168: "Battleground_Text_MarathonAfterCompleted",
    }),
    (643, "res/text/route_226_house.json", {}),
]


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="target msgdata/pl_msg.narc")
    parser.add_argument("--msgenc", type=Path, default=Path("build/tools/msgenc/msgenc"))
    parser.add_argument("--charmap", type=Path, default=Path("tools/msgenc/charmap.txt"))
    parser.add_argument("--root", type=Path, default=Path.cwd())
    args = parser.parse_args()
    root = args.root.resolve()
    members = narc_members(args.target.read_bytes())
    temp_root = root / ".toolchain/tmp"
    temp_root.mkdir(parents=True, exist_ok=True)
    updated = 0

    with tempfile.TemporaryDirectory(prefix="renegade-event-text-", dir=temp_root) as tmp_name:
        tmp = Path(tmp_name)
        for index, relative, added_ids in BANKS:
            binary = tmp / f"bank_{index}.bin"
            decoded_path = tmp / f"bank_{index}.json"
            binary.write_bytes(members[index])
            subprocess.run([
                str(args.msgenc.resolve()), "-d", "--json", "-c", str(args.charmap.resolve()),
                str(decoded_path), str(binary),
            ], check=True, stdout=subprocess.DEVNULL)
            target_bank = json.loads(decoded_path.read_text())
            source_path = root / relative
            source_bank = json.loads(source_path.read_text())
            target_messages = target_bank["messages"]
            source_messages = source_bank["messages"]

            if isinstance(added_ids, list):
                if len(added_ids) != len(target_messages):
                    raise SystemExit(f"bank {index}: expected {len(added_ids)} source IDs, target has {len(target_messages)} messages")
                messages = [dict(message, id=message_id) for message, message_id in zip(target_messages, added_ids)]
            else:
                messages = []
                for message_index, target_message in enumerate(target_messages):
                    if message_index < len(source_messages):
                        message_id = source_messages[message_index]["id"]
                    else:
                        message_id = added_ids.get(message_index)
                        if message_id is None:
                            raise SystemExit(f"bank {index}: missing native message ID for new message {message_index}")
                    messages.append(dict(target_message, id=message_id))

            source_bank["key"] = target_bank["key"]
            source_bank["messages"] = messages
            source_path.write_text(json.dumps(source_bank, indent=4, ensure_ascii=False) + "\n")
            updated += 1

    print(f"Imported target message content and keys for {updated} NPC text banks.")


if __name__ == "__main__":
    main()
