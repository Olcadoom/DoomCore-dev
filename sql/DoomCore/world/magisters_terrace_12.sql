-- ============================================================================
-- Magister's Terrace 12.0.1 (Map 2811) — Database Queries
-- ============================================================================

-- ============================================================================
-- Instance Template
-- ============================================================================
DELETE FROM `instance_template` WHERE `map` = 2811;
INSERT INTO `instance_template` (`map`, `parent`, `script`) VALUES
(2811, 0, 'instance_magisters_terrace_12');

-- ============================================================================
-- ScriptNames on creature_template
-- ============================================================================

-- Bosses
UPDATE `creature_template` SET `ScriptName` = 'boss_arcanotron_custos' WHERE `entry` = 231861;
UPDATE `creature_template` SET `ScriptName` = 'boss_seranel_sunlash' WHERE `entry` = 231863;
UPDATE `creature_template` SET `ScriptName` = 'boss_gemellus' WHERE `entry` = 231864;
UPDATE `creature_template` SET `ScriptName` = 'boss_degentrius' WHERE `entry` = 231865;

-- Boss-related
UPDATE `creature_template` SET `ScriptName` = 'npc_energy_orb_mt12' WHERE `entry` = 234775;
UPDATE `creature_template` SET `ScriptName` = 'npc_gemellus_clone' WHERE `entry` = 239636;

-- Narrative
UPDATE `creature_template` SET `ScriptName` = 'npc_magister_umbric_mt' WHERE `entry` = 234148;

-- Scripted Trash
UPDATE `creature_template` SET `ScriptName` = 'npc_arcane_sentry_mt12' WHERE `entry` = 234062;
UPDATE `creature_template` SET `ScriptName` = 'npc_blazing_pyromancer_mt12' WHERE `entry` IN (251861, 257161);
UPDATE `creature_template` SET `ScriptName` = 'npc_arcane_magister_mt12' WHERE `entry` IN (232369, 241326, 257644);
UPDATE `creature_template` SET `ScriptName` = 'npc_lightward_healer_mt12' WHERE `entry` IN (234486, 241324);
UPDATE `creature_template` SET `ScriptName` = 'npc_sunblade_enforcer_mt12' WHERE `entry` IN (234124, 241325);
UPDATE `creature_template` SET `ScriptName` = 'npc_vigilant_librarian_mt12' WHERE `entry` = 234067;
UPDATE `creature_template` SET `ScriptName` = 'npc_lady_sacrolash_mt12' WHERE `entry` = 260076;
UPDATE `creature_template` SET `ScriptName` = 'npc_antoran_inquisitor_mt12' WHERE `entry` = 258242;

-- ============================================================================
-- creature_text — Arcanotron Custos (231861)
-- ============================================================================
DELETE FROM `creature_text` WHERE `CreatureID` = 231861;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(231861, 0, 0, 'All students must follow policy.', 14, 0, 100, 0, 0, 0, 0, 0, 'Arcanotron Custos - Aggro'),
(231861, 1, 0, 'Policy demands compliance.', 14, 0, 100, 0, 0, 0, 0, 0, 'Arcanotron Custos - Combat 1'),
(231861, 2, 0, 'Proceeding with impairment.', 14, 0, 100, 0, 0, 0, 0, 0, 'Arcanotron Custos - Combat 2'),
(231861, 3, 0, 'Enjoy detainment.', 14, 0, 100, 0, 0, 0, 0, 0, 'Arcanotron Custos - Combat 3'),
(231861, 4, 0, 'Suppressive measures necessary.', 14, 0, 100, 0, 0, 0, 0, 0, 'Arcanotron Custos - Combat 4'),
(231861, 5, 0, 'Please remain still.', 14, 0, 100, 0, 0, 0, 0, 0, 'Arcanotron Custos - Ethereal Shackles'),
(231861, 6, 0, 'Compliance is not optional.', 14, 0, 100, 0, 0, 0, 0, 0, 'Arcanotron Custos - Combat 6'),
(231861, 7, 0, 'Refueling. Please stand by.', 14, 0, 100, 0, 0, 0, 0, 0, 'Arcanotron Custos - Refueling Protocol'),
(231861, 8, 0, 'Resuming disciplinary measures.', 14, 0, 100, 0, 0, 0, 0, 0, 'Arcanotron Custos - Resume Combat'),
(231861, 9, 0, 'Security... failure...', 14, 0, 100, 0, 0, 0, 0, 0, 'Arcanotron Custos - Death');

-- ============================================================================
-- creature_text — Seranel Sunlash (231863)
-- ============================================================================
DELETE FROM `creature_text` WHERE `CreatureID` = 231863;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(231863, 0, 0, 'They must not reach the Cynosure of Twilight!', 14, 0, 100, 0, 0, 0, 0, 0, 'Seranel Sunlash - Pre-fight 1'),
(231863, 1, 0, 'Stop them!', 14, 0, 100, 0, 0, 0, 0, 0, 'Seranel Sunlash - Pre-fight 2'),
(231863, 2, 0, 'Liar! None shall lay hands on the Cynosure!', 14, 0, 100, 0, 0, 0, 0, 0, 'Seranel Sunlash - Aggro 1'),
(231863, 3, 0, 'The Cynosure remains here! Diel fin''al!', 14, 0, 100, 0, 0, 0, 0, 0, 'Seranel Sunlash - Aggro 2'),
(231863, 4, 0, 'Your fall is written!', 14, 0, 50, 0, 0, 0, 0, 0, 'Seranel Sunlash - Runic Mark 1'),
(231863, 4, 1, 'Marked for defeat!', 14, 0, 50, 0, 0, 0, 0, 0, 'Seranel Sunlash - Runic Mark 2'),
(231863, 5, 0, 'Speak no more!', 14, 0, 100, 0, 0, 0, 0, 0, 'Seranel Sunlash - Silence 1'),
(231863, 6, 0, 'Silence!', 14, 0, 100, 0, 0, 0, 0, 0, 'Seranel Sunlash - Silence 2'),
(231863, 7, 0, 'I am unyielding!', 14, 0, 50, 0, 0, 0, 0, 0, 'Seranel Sunlash - Combat 1'),
(231863, 7, 1, 'I am unrelenting!', 14, 0, 50, 0, 0, 0, 0, 0, 'Seranel Sunlash - Combat 2'),
(231863, 8, 0, 'You shall not--', 14, 0, 100, 0, 0, 0, 0, 0, 'Seranel Sunlash - Death'),
(231863, 9, 0, '|TInterface\\Icons\\Spell_Arcane_Rune:20|t %s readies her glaive with |cFFFF0000|Hspell:1225792|h[Runic Mark]|h|r!', 41, 0, 100, 0, 0, 0, 0, 0, 'Seranel Sunlash - Emote Runic Mark'),
(231863, 10, 0, '|TInterface\\Icons\\Spell_Arcane_MassDispel:20|t %s begins to cast |cFFFF0000|Hspell:1225193|h[Wave of Silence]|h|r!', 41, 0, 100, 0, 0, 0, 0, 0, 'Seranel Sunlash - Emote Wave of Silence');

-- ============================================================================
-- creature_text — Gemellus (231864)
-- ============================================================================
DELETE FROM `creature_text` WHERE `CreatureID` = 231864;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(231864, 0, 0, '|TInterface\\Icons\\Spell_Shadow_ShadowWordDominate:20|t %s begins to |cFFFF0000|Hspell:1223847|h[Triplicate]|h|r!', 41, 0, 100, 0, 0, 0, 0, 0, 'Gemellus - Emote Triplicate'),
(231864, 1, 0, '|TInterface\\Icons\\Spell_Shadow_ShadowGrasp:20|t %s begins to cast |cFFFF0000|Hspell:1224299|h[Astral Grasp]|h|r!', 41, 0, 100, 0, 0, 0, 0, 0, 'Gemellus - Emote Astral Grasp');

-- ============================================================================
-- creature_text — Degentrius (231865)
-- ============================================================================
DELETE FROM `creature_text` WHERE `CreatureID` = 231865;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(231865, 0, 0, 'You dare? Then die!', 14, 0, 100, 0, 0, 0, 0, 0, 'Degentrius - Aggro'),
(231865, 1, 0, 'Shadows surge!', 14, 0, 100, 0, 0, 0, 0, 0, 'Degentrius - Combat 1'),
(231865, 2, 0, 'Darkness devours!', 14, 0, 100, 0, 0, 0, 0, 0, 'Degentrius - Combat 2'),
(231865, 3, 0, 'Sealed in darkness.', 14, 0, 100, 0, 0, 0, 0, 0, 'Degentrius - Combat 3'),
(231865, 4, 0, 'Shattering shadows!', 14, 0, 100, 0, 0, 0, 0, 0, 'Degentrius - Combat 4'),
(231865, 5, 0, 'Umbral cascade!', 14, 0, 100, 0, 0, 0, 0, 0, 'Degentrius - Combat 5'),
(231865, 6, 0, 'The Void hungers!', 14, 0, 100, 0, 0, 0, 0, 0, 'Degentrius - Combat 6'),
(231865, 7, 0, 'You... how...', 14, 0, 100, 0, 0, 0, 0, 0, 'Degentrius - Death'),
(231865, 8, 0, '|TInterface\\Icons\\Spell_Shadow_ShadowBolt:20|t %s creates an |cFFFF0000|Hspell:1243602|h[Unstable Void Essence]|h|r!', 41, 0, 100, 0, 0, 0, 0, 0, 'Degentrius - Emote Unstable Void Essence'),
(231865, 9, 0, '|TInterface\\Icons\\Spell_Shadow_DevouringPlague:20|t Players are afflicted by |cFFFF0000|Hspell:1215897|h[Devouring Entropy]|h|r!', 41, 0, 100, 0, 0, 0, 0, 0, 'Degentrius - Emote Devouring Entropy');

-- ============================================================================
-- creature_text — Magister Umbric (234148)
-- ============================================================================
DELETE FROM `creature_text` WHERE `CreatureID` = 234148;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(234148, 0, 0, 'The Terrace holds what we require to gain entry to the Voidstorm...', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Intro'),
(234148, 1, 0, 'Of course he left a message for me...', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Sentry React'),
(234148, 2, 0, 'I''m afraid you''ll have to incapacitate the guards.', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Incapacitate'),
(234148, 3, 0, 'I''ve a few items I''d like to pick up along the way...', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Items'),
(234148, 4, 0, 'Oh, and beware of the librarians. They''re a bit... intense.', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Beware Librarians'),
(234148, 5, 0, 'How I''ve missed this library. But we can''t afford to linger here.', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Library'),
(234148, 6, 0, 'I seem to be... detained. The construct ahead is heightening Rommath''s spellwork. Destroy it.', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Detained'),
(234148, 7, 0, 'A crude solution, but effective. The Cynosure should be just ahead.', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Post Boss 1'),
(234148, 8, 0, 'Seranel! Stand down! I have permission from Lor''themar himself!', 14, 0, 100, 5, 0, 0, 0, 0, 'Umbric - Seranel Confrontation'),
(234148, 9, 0, 'Help me remove the wards on the Cynosure...', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Post Boss 2 Part 1'),
(234148, 10, 0, 'Something''s gone terribly wrong...', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Post Boss 2 Part 2'),
(234148, 11, 0, 'Seranel, the Void has broken through! We must act quickly!', 14, 0, 100, 5, 0, 0, 0, 0, 'Umbric - Post Boss 2 Part 3'),
(234148, 12, 0, '$p, I know what to do! I''ll need to attune the Cynosure to the Voidstorm.', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Pre Boss 4'),
(234148, 13, 0, 'It is done! We have our way into the Voidstorm.', 14, 0, 100, 4, 0, 0, 0, 0, 'Umbric - Post Boss 4 Part 1'),
(234148, 14, 0, '...and perhaps offer an apology to Seranel, when the time is right.', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Post Boss 4 Part 2'),
(234148, 15, 0, 'We''ve no time to waste. Let us go.', 12, 0, 100, 1, 0, 0, 0, 0, 'Umbric - Ready to Leave');

-- ============================================================================
-- creature_text — Arcane Sentry (234062)
-- ============================================================================
DELETE FROM `creature_text` WHERE `CreatureID` = 234062;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(234062, 0, 0, 'Unauthorized entry.', 12, 0, 100, 0, 0, 0, 0, 0, 'Arcane Sentry - Aggro'),
(234062, 1, 0, 'Unauthorized entry. Swift action will be taken.', 12, 0, 100, 0, 0, 0, 0, 0, 'Arcane Sentry - Combat'),
(234062, 2, 0, 'Have... a... pleasant... day...', 12, 0, 100, 0, 0, 0, 0, 0, 'Arcane Sentry - Death');

-- ============================================================================
-- creature_text — Blazing Pyromancer (251861)
-- ============================================================================
DELETE FROM `creature_text` WHERE `CreatureID` = 251861;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(251861, 0, 0, 'Who is causing all this noise in the library?', 14, 0, 100, 0, 0, 0, 0, 0, 'Blazing Pyromancer - Aggro'),
(251861, 1, 0, 'Shhh!', 14, 0, 100, 0, 0, 0, 0, 0, 'Blazing Pyromancer - Combat 1'),
(251861, 2, 0, 'Fires consume.', 14, 0, 100, 0, 0, 0, 0, 0, 'Blazing Pyromancer - Combat 2');

-- Also for the alternate entry
DELETE FROM `creature_text` WHERE `CreatureID` = 257161;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(257161, 0, 0, 'Who is causing all this noise in the library?', 14, 0, 100, 0, 0, 0, 0, 0, 'Blazing Pyromancer 2 - Aggro'),
(257161, 1, 0, 'Shhh!', 14, 0, 100, 0, 0, 0, 0, 0, 'Blazing Pyromancer 2 - Combat 1'),
(257161, 2, 0, 'Fires consume.', 14, 0, 100, 0, 0, 0, 0, 0, 'Blazing Pyromancer 2 - Combat 2');

-- ============================================================================
-- Boss creature_template flags (ensure bosses have proper flags)
-- ============================================================================

-- Arcanotron Custos: boss Classification (3), flags_extra boss bit
UPDATE `creature_template` SET `Classification` = 3, `flags_extra` = `flags_extra` | 0x01 WHERE `entry` = 231861;

-- Seranel Sunlash: boss + immune to PC initially (RP)
UPDATE `creature_template` SET `Classification` = 3, `flags_extra` = `flags_extra` | 0x01, `unit_flags` = `unit_flags` | 0x00000100 WHERE `entry` = 231863;

-- Gemellus: boss
UPDATE `creature_template` SET `Classification` = 3, `flags_extra` = `flags_extra` | 0x01 WHERE `entry` = 231864;

-- Degentrius: boss
UPDATE `creature_template` SET `Classification` = 3, `flags_extra` = `flags_extra` | 0x01 WHERE `entry` = 231865;

-- Gemellus Clone: elite (1)
UPDATE `creature_template` SET `Classification` = 1 WHERE `entry` = 239636;

-- Energy Orb: passive, not targetable by default
UPDATE `creature_template` SET `Classification` = 0, `unit_flags` = `unit_flags` | 0x02000000 WHERE `entry` = 234775;

-- Umbric: elite, friendly, immune to NPC
UPDATE `creature_template` SET `Classification` = 1, `faction` = 35, `unit_flags` = `unit_flags` | 0x00000200 WHERE `entry` = 234148;

-- ============================================================================
-- dungeon_encounter (DungeonEncounterID mappings)
-- ============================================================================
-- Note: DungeonEncounterIDs 2878-2881 are placeholders.
-- Replace with actual DungeonEncounter.db2 IDs if/when known.

-- ============================================================================
-- areatrigger_template — Vigilant Librarian (Entry 41944)
-- ============================================================================
-- The AreaTrigger is created via spell 1270750 (Cylinder, R=2, H=4)
-- This may already exist in the DB from client data; only insert if missing:
-- INSERT IGNORE INTO `areatrigger_template` (`Id`, `IsServerSide`, `Type`, `Flags`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `ScriptName`) VALUES
-- (41944, 0, 1, 0, 2.0, 2.0, 4.0, 2.0, 0.0, 0.0, '');
