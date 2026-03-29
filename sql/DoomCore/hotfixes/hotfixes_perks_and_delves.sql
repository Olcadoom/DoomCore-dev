-- ============================================================================
-- HOTFIX DATABASE TABLES - Perks and Delves (DB2 Overrides)
-- ============================================================================

-- Delves Season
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

-- Delves Season X Spell
CREATE TABLE IF NOT EXISTS `delves_season_x_spell` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `SpellID` int(11) NOT NULL DEFAULT 0,
    `DelvesSeasonID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Player Companion Info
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

DELETE FROM `player_companion_info`;
INSERT INTO `player_companion_info` (`ID`, `DelvesSeasonID`, `TraitTreeID`, `TraitNodeID_DPS`, `TraitNodeID_Heal`, `TraitSubTreeID_DPS`, `TraitSubTreeID_Heal`, `TraitSubTreeID_Tank`, `FactionID`, `CreatureDisplayInfoID`, `UiModelSceneID`, `Field_011`, `Field_012`, `UnlockDescription`, `VerifiedBuild`) VALUES
(1,  1, 874,  99855,  99854,  29,  30,  81,  2640, 115505, 898,  395, 0, 'Unlocks with the quest "Delve into the Earth" in the Isle of Dorn campaign.',   66527),
(9,  2, 1060, 104031, 104036, 84,  83,  82,  2640, 115505, 898,  395, 0, 'Unlocks with the quest "Delve into the Earth" in the Isle of Dorn campaign.',   66527),
(10, 3, 1151, 107570, 107571, 100, 98,  99,  2640, 115505, 898,  395, 1, 'Unlocks with the quest "Delve into the Earth" in the Isle of Dorn campaign.',   66527),
(11, 4, 1168, 109951, 109950, 108, 109, 110, 2744, 67214,  1135, 396, 1, 'Unlocks with the quest "Void Walk With Me" in the Eversong Woods campaign.',   66527);

-- Player Companion Info Locale
CREATE TABLE IF NOT EXISTS `player_companion_info_locale` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `locale` varchar(4) NOT NULL,
    `UnlockDescription_lang` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `locale`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- Perks Activity Condition
CREATE TABLE IF NOT EXISTS `perks_activity_condition` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `PlayerConditionID` int(11) NOT NULL DEFAULT 0,
    `Field_002` int(11) NOT NULL DEFAULT 0,
    `PerksActivityID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Activity Tag
CREATE TABLE IF NOT EXISTS `perks_activity_tag` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `TagName` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Activity Tag Locale
CREATE TABLE IF NOT EXISTS `perks_activity_tag_locale` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `locale` varchar(4) NOT NULL,
    `TagName_lang` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `locale`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Activity X Holidays
CREATE TABLE IF NOT EXISTS `perks_activity_x_holidays` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `HolidayID` int(11) NOT NULL DEFAULT 0,
    `PerksActivityID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Activity X Tag
CREATE TABLE IF NOT EXISTS `perks_activity_x_tag` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `PerksActivityTagID` int(11) NOT NULL DEFAULT 0,
    `PerksActivityID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks UI Theme
CREATE TABLE IF NOT EXISTS `perks_ui_theme` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `UiTextureKitID` int(11) NOT NULL DEFAULT 0,
    `Field_002` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Vendor Category
CREATE TABLE IF NOT EXISTS `perks_vendor_category` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `DisplayName` text,
    `PerksVendorType` int(11) NOT NULL DEFAULT 0,
    `DefaultUIModelSceneID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Vendor Category Locale
CREATE TABLE IF NOT EXISTS `perks_vendor_category_locale` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `locale` varchar(4) NOT NULL,
    `DisplayName_lang` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `locale`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Vendor Item (DB2)
CREATE TABLE IF NOT EXISTS `perks_vendor_item` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `PerksVendorCategoryID` tinyint(4) NOT NULL DEFAULT 0,
    `Field_002` int(11) NOT NULL DEFAULT 0,
    `ItemID` int(11) NOT NULL DEFAULT 0,
    `Field_004` int(11) NOT NULL DEFAULT 0,
    `CreatureDisplayInfoID` int(11) NOT NULL DEFAULT 0,
    `Cost` int(11) NOT NULL DEFAULT 0,
    `UiModelSceneID` int(11) NOT NULL DEFAULT 0,
    `UiGroupInfo` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Vendor Item UI Group
CREATE TABLE IF NOT EXISTS `perks_vendor_item_ui_group` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `Name` text,
    `Priority` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Vendor Item UI Group Locale
CREATE TABLE IF NOT EXISTS `perks_vendor_item_ui_group_locale` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `locale` varchar(4) NOT NULL,
    `Name_lang` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `locale`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Vendor Item UI Info
CREATE TABLE IF NOT EXISTS `perks_vendor_item_ui_info` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `Field_001` int(11) NOT NULL DEFAULT 0,
    `CreatureDisplayInfoID` int(11) NOT NULL DEFAULT 0,
    `Field_003` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Vendor Item X Interval
CREATE TABLE IF NOT EXISTS `perks_vendor_item_x_interval` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `PerksVendorItemID` int(11) NOT NULL DEFAULT 0,
    `PerksActivityThresholdID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Perks Activity Threshold
CREATE TABLE IF NOT EXISTS `perks_activity_threshold` (
  `ID` int unsigned NOT NULL DEFAULT '0',
  `PerksActivityCount` int NOT NULL DEFAULT '0',
  `CurrencyAmount` int NOT NULL DEFAULT '0',
  `Unknown` int NOT NULL DEFAULT '0',
  `ThresholdGroupID` int unsigned NOT NULL DEFAULT '0',
  `VerifiedBuild` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`,`VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Perks Activity Threshold Group
CREATE TABLE IF NOT EXISTS `perks_activity_threshold_group` (
  `Name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ID` int unsigned NOT NULL DEFAULT '0',
  `Unknown` int NOT NULL DEFAULT '0',
  `VerifiedBuild` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`,`VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Perks Activity Threshold Group Locale
CREATE TABLE IF NOT EXISTS `perks_activity_threshold_group_locale` (
  `ID` int unsigned NOT NULL DEFAULT '0',
  `locale` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Name_lang` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `VerifiedBuild` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`,`locale`,`VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Perks Activity X Interval
CREATE TABLE IF NOT EXISTS `perks_activity_x_interval` (
  `ID` int unsigned NOT NULL DEFAULT '0',
  `PerksActivityID` int NOT NULL DEFAULT '0',
  `IntervalID` int unsigned NOT NULL DEFAULT '0',
  `VerifiedBuild` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`,`VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
