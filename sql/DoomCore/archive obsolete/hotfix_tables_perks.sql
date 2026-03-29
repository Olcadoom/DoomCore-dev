-- Hotfix schema for Perks DB2 tables (new implementations)
-- Base data is loaded from .db2 files by the server; these tables hold hotfix overrides only.

CREATE TABLE IF NOT EXISTS `perks_activity_condition` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `PlayerConditionID` int(11) NOT NULL DEFAULT 0,
    `Field_002` int(11) NOT NULL DEFAULT 0,
    `PerksActivityID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_activity_tag` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `TagName` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_activity_tag_locale` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `locale` varchar(4) NOT NULL,
    `TagName_lang` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `locale`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_activity_x_holidays` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `HolidayID` int(11) NOT NULL DEFAULT 0,
    `PerksActivityID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_activity_x_tag` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `PerksActivityTagID` int(11) NOT NULL DEFAULT 0,
    `PerksActivityID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_ui_theme` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `UiTextureKitID` int(11) NOT NULL DEFAULT 0,
    `Field_002` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_vendor_category` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `DisplayName` text,
    `PerksVendorType` int(11) NOT NULL DEFAULT 0,
    `DefaultUIModelSceneID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_vendor_category_locale` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `locale` varchar(4) NOT NULL,
    `DisplayName_lang` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `locale`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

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

CREATE TABLE IF NOT EXISTS `perks_vendor_item_ui_group` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `Name` text,
    `Priority` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_vendor_item_ui_group_locale` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `locale` varchar(4) NOT NULL,
    `Name_lang` text,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `locale`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_vendor_item_ui_info` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `Field_001` int(11) NOT NULL DEFAULT 0,
    `CreatureDisplayInfoID` int(11) NOT NULL DEFAULT 0,
    `Field_003` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_vendor_item_x_interval` (
    `ID` int(10) unsigned NOT NULL DEFAULT 0,
    `PerksVendorItemID` int(11) NOT NULL DEFAULT 0,
    `PerksActivityThresholdID` int(11) NOT NULL DEFAULT 0,
    `VerifiedBuild` int(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`ID`, `VerifiedBuild`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
