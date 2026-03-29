-- ============================================================
-- Diabolist Summoned Creatures - creature_template & script bindings
-- ============================================================

-- Overlord (NPC 228575) - Charges to target, attacks, despawns
DELETE FROM `creature_template` WHERE `entry` = 228575;
INSERT INTO `creature_template` (`entry`, `KillCredit1`, `KillCredit2`, `name`, `femaleName`, `subname`, `TitleAlt`, `IconName`, `RequiredExpansion`, `VignetteID`, `unit_class`, `WidgetSetID`, `WidgetSetUnitConditionID`, `family`, `type`, `RacialLeader`, `movementId`, `VerifiedBuild`) VALUES
(228575, 0, 0, 'Overlord', '', '', '', '', 0, 0, 1, 0, 0, 0, 3, 0, 0, 0);

-- Mother of Chaos (NPC 228576) - Stationary, grants empowerment, despawns
DELETE FROM `creature_template` WHERE `entry` = 228576;
INSERT INTO `creature_template` (`entry`, `KillCredit1`, `KillCredit2`, `name`, `femaleName`, `subname`, `TitleAlt`, `IconName`, `RequiredExpansion`, `VignetteID`, `unit_class`, `WidgetSetID`, `WidgetSetUnitConditionID`, `family`, `type`, `RacialLeader`, `movementId`, `VerifiedBuild`) VALUES
(228576, 0, 0, 'Mother of Chaos', '', '', '', '', 0, 0, 4, 0, 0, 0, 3, 0, 0, 0);

-- Pit Lord (NPC 228574) - Stationary, visual attack, despawns
DELETE FROM `creature_template` WHERE `entry` = 228574;
INSERT INTO `creature_template` (`entry`, `KillCredit1`, `KillCredit2`, `name`, `femaleName`, `subname`, `TitleAlt`, `IconName`, `RequiredExpansion`, `VignetteID`, `unit_class`, `WidgetSetID`, `WidgetSetUnitConditionID`, `family`, `type`, `RacialLeader`, `movementId`, `VerifiedBuild`) VALUES
(228574, 0, 0, 'Pit Lord', '', '', '', '', 0, 0, 4, 0, 0, 0, 3, 0, 0, 0);

-- ============================================================
-- creature_template_model entries (display IDs from sniff)
-- ============================================================

-- Overlord: DisplayID 116523, Scale 0.75
DELETE FROM `creature_template_model` WHERE `CreatureID` = 228575;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`) VALUES
(228575, 0, 116523, 0.75, 1, 0);

-- Mother of Chaos: DisplayID 116544, Scale 0.66
DELETE FROM `creature_template_model` WHERE `CreatureID` = 228576;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`) VALUES
(228576, 0, 116544, 0.66, 1, 0);

-- Pit Lord: DisplayID 117074, Scale 1.0
DELETE FROM `creature_template_model` WHERE `CreatureID` = 228574;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`) VALUES
(228574, 0, 117074, 1.0, 1, 0);

-- ============================================================
-- Script name bindings
-- ============================================================
UPDATE `creature_template` SET `ScriptName` = 'npc_warl_diabolist_overlord' WHERE `entry` = 228575;
UPDATE `creature_template` SET `ScriptName` = 'npc_warl_diabolist_mother_of_chaos' WHERE `entry` = 228576;
UPDATE `creature_template` SET `ScriptName` = 'npc_warl_diabolist_pit_lord' WHERE `entry` = 228574;
