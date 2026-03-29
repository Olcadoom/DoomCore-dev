-- DB2 hotfix tables: DelvesSeason, DelvesSeasonXSpell, PlayerCompanionInfo
-- Data sourced from DB2 CSV exports for build 12.0.1.66527

CREATE TABLE IF NOT EXISTS `delves_season` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `FactionID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DELETE FROM `delves_season`;
INSERT INTO `delves_season` (`ID`, `FactionID`, `VerifiedBuild`) VALUES
(1, 2644, 66527),
(2, 2683, 66527),
(3, 2722, 66527),
(4, 2742, 66527);  -- Season 4 = Midnight S1 (Delver's of the Deep)

CREATE TABLE IF NOT EXISTS `delves_season_x_spell` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `SpellID` int(11) NOT NULL DEFAULT 0,
    `DelvesSeasonID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `player_companion_info` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `DelvesSeasonID` int(11) NOT NULL DEFAULT 0,
    `TraitTreeID` int(11) NOT NULL DEFAULT 0,
    `TraitNodeID_DPS` int(11) NOT NULL DEFAULT 0,
    `TraitNodeID_Heal` int(11) NOT NULL DEFAULT 0,
    `TraitSubTreeID_DPS` int(11) NOT NULL DEFAULT 0,
    `TraitSubTreeID_Heal` int(11) NOT NULL DEFAULT 0,
    `TraitSubTreeID_Tank` int(11) NOT NULL DEFAULT 0,
    `FactionID` int(11) NOT NULL DEFAULT 0,
    `CreatureDisplayInfoID` int(11) NOT NULL DEFAULT 0,
    `UiModelSceneID` int(11) NOT NULL DEFAULT 0,
    `Field_011` int(11) NOT NULL DEFAULT 0,
    `Field_012` int(11) NOT NULL DEFAULT 0,
    `UnlockDescription` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `player_companion_info_locale` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `locale` varchar(4) NOT NULL,
    `UnlockDescription_lang` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `locale`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DELETE FROM `player_companion_info`;
INSERT INTO `player_companion_info` (`ID`, `DelvesSeasonID`, `TraitTreeID`, `TraitNodeID_DPS`, `TraitNodeID_Heal`, `TraitSubTreeID_DPS`, `TraitSubTreeID_Heal`, `TraitSubTreeID_Tank`, `FactionID`, `CreatureDisplayInfoID`, `UiModelSceneID`, `Field_011`, `Field_012`, `UnlockDescription`, `VerifiedBuild`) VALUES
(1,  1, 874,  99855,  99854,  29,  30,  81,  2640, 115505, 898,  395, 0, 'Unlocks with the quest "Delve into the Earth" in the Isle of Dorn campaign.',   66527),
(9,  2, 1060, 104031, 104036, 84,  83,  82,  2640, 115505, 898,  395, 0, 'Unlocks with the quest "Delve into the Earth" in the Isle of Dorn campaign.',   66527),
(10, 3, 1151, 107570, 107571, 100, 98,  99,  2640, 115505, 898,  395, 1, 'Unlocks with the quest "Delve into the Earth" in the Isle of Dorn campaign.',   66527),
(11, 4, 1168, 109951, 109950, 108, 109, 110, 2744, 67214,  1135, 396, 1, 'Unlocks with the quest "Void Walk With Me" in the Eversong Woods campaign.',   66527);
-- ID 11 = Valeera Sanguinar — Season 4 (Midnight S1) companion
