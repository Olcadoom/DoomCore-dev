-- ============================================================
-- WORLD DB PATCH (RUN ON WORLD DATABASE)
-- Traveler's Log + Midnight S1 Visibility Bootstrap
-- Purpose:
--   1) Ensure Perks/Traveler's Log tables exist and have active month data.
-- Safe to run multiple times.
-- ============================================================

-- ------------------------------------------------------------
-- Perks world tables used by PerksProgramMgr
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `perks_vendor_items` (
  `VendorItemID` int NOT NULL,
  `MountID` int NOT NULL DEFAULT 0,
  `BattlePetSpeciesID` int NOT NULL DEFAULT 0,
  `TransmogSetID` int NOT NULL DEFAULT 0,
  `ItemModifiedAppearanceID` int NOT NULL DEFAULT 0,
  `TransmogIllusionID` int NOT NULL DEFAULT 0,
  `ToyID` int NOT NULL DEFAULT 0,
  `WarbandSceneID` int NOT NULL DEFAULT 0,
  `Price` int NOT NULL DEFAULT 0,
  `OriginalPrice` int NOT NULL DEFAULT 0,
  `AvailableUntil` int unsigned NOT NULL DEFAULT 0,
  `Disabled` tinyint unsigned NOT NULL DEFAULT 0,
  `DoesNotExpire` tinyint unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`VendorItemID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_monthly_rotation` (
  `rotation_id` int unsigned NOT NULL AUTO_INCREMENT,
  `month_start` int unsigned NOT NULL,
  `month_end` int unsigned NOT NULL,
  `vendor_item_id` int NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`rotation_id`),
  KEY `idx_rotation_dates` (`month_start`, `month_end`),
  KEY `idx_vendor_item` (`vendor_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_activity_intervals` (
  `interval_id` int unsigned NOT NULL,
  `month_start` int unsigned NOT NULL,
  `month_end` int unsigned NOT NULL,
  `is_threshold` tinyint unsigned NOT NULL DEFAULT 0,
  `comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`interval_id`, `month_start`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `perks_current_activities` (
  `activity_id` int NOT NULL,
  `is_threshold` tinyint unsigned NOT NULL DEFAULT 0,
  `month_start` int unsigned NOT NULL,
  `month_end` int unsigned NOT NULL,
  PRIMARY KEY (`activity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Active window for current UTC month
-- ------------------------------------------------------------
SET @month_start := UNIX_TIMESTAMP(DATE_FORMAT(UTC_DATE(), '%Y-%m-01 00:00:00'));
SET @month_end   := UNIX_TIMESTAMP(DATE_ADD(DATE_FORMAT(UTC_DATE(), '%Y-%m-01 00:00:00'), INTERVAL 1 MONTH));

-- ------------------------------------------------------------
-- Minimal vendor/rotation seed so Traveler's Log has an active month
-- ------------------------------------------------------------
INSERT INTO `perks_vendor_items`
(`VendorItemID`, `MountID`, `BattlePetSpeciesID`, `TransmogSetID`, `ItemModifiedAppearanceID`,
 `TransmogIllusionID`, `ToyID`, `WarbandSceneID`, `Price`, `OriginalPrice`,
 `AvailableUntil`, `Disabled`, `DoesNotExpire`)
VALUES
(1000, 1217500, 0, 0, 0, 0, 0, 0, 700, 0, @month_end, 0, 0),
(1306, 1270523, 0, 0, 0, 0, 0, 0, 500, 0, @month_end, 0, 0),
(1316, 0, 0, 0, 302232, 0, 0, 0, 100, 0, @month_end, 0, 0),
(1322, 0, 0, 304086, 0, 0, 0, 0, 80, 0, @month_end, 0, 0)
ON DUPLICATE KEY UPDATE
  `AvailableUntil` = VALUES(`AvailableUntil`),
  `Disabled` = 0;

INSERT INTO `perks_monthly_rotation` (`month_start`, `month_end`, `vendor_item_id`, `comment`)
SELECT @month_start, @month_end, v.vendor_item_id, 'Bootstrap active month'
FROM (
    SELECT 1000 AS vendor_item_id
    UNION ALL SELECT 1306
    UNION ALL SELECT 1316
    UNION ALL SELECT 1322
) AS v
WHERE NOT EXISTS (
    SELECT 1
    FROM `perks_monthly_rotation` r
    WHERE r.vendor_item_id = v.vendor_item_id
      AND r.month_start = @month_start
      AND r.month_end = @month_end
);

-- ------------------------------------------------------------
-- Activity schedule fallback
-- If your direct list is empty, these rows ensure Traveler's Log renders.
-- ------------------------------------------------------------
INSERT INTO `perks_activity_intervals` (`interval_id`, `month_start`, `month_end`, `is_threshold`, `comment`) VALUES
(4,   0, 2147483647, 0, 'Permanent interval 4'),
(5,   0, 2147483647, 0, 'Permanent interval 5'),
(8,   0, 2147483647, 0, 'Permanent interval 8'),
(37,  0, 2147483647, 0, 'Permanent interval 37'),
(110, 0, 2147483647, 0, 'Permanent interval 110')
ON DUPLICATE KEY UPDATE
  `month_end` = VALUES(`month_end`),
  `is_threshold` = VALUES(`is_threshold`);

INSERT INTO `perks_current_activities` (`activity_id`, `is_threshold`, `month_start`, `month_end`) VALUES
(6,   0, @month_start, @month_end),
(10,  0, @month_start, @month_end),
(11,  0, @month_start, @month_end),
(12,  0, @month_start, @month_end),
(13,  0, @month_start, @month_end),
(14,  0, @month_start, @month_end),
(61,  0, @month_start, @month_end),
(65,  0, @month_start, @month_end),
(66,  0, @month_start, @month_end),
(67,  0, @month_start, @month_end),
(69,  0, @month_start, @month_end),
(70,  0, @month_start, @month_end),
(73,  0, @month_start, @month_end),
(922, 1, @month_start, @month_end),
(924, 1, @month_start, @month_end),
(927, 1, @month_start, @month_end),
(928, 1, @month_start, @month_end),
(934, 1, @month_start, @month_end)
ON DUPLICATE KEY UPDATE
  `is_threshold` = VALUES(`is_threshold`),
  `month_start` = VALUES(`month_start`),
  `month_end` = VALUES(`month_end`);
