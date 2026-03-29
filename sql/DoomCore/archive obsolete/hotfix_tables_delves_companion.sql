-- Hotfix schema for DelvesSeason, DelvesSeasonXSpell, PlayerCompanionInfo DB2 tables
-- Base data is loaded from .db2 files by the server; these tables hold hotfix overrides only.

CREATE TABLE IF NOT EXISTS `delves_season` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `FactionID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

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
    `Field_014` int(11) NOT NULL DEFAULT 0,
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
