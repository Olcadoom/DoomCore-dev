-- ============================================================
-- Atal'Aman Delve - Database Setup
-- Map 2962, Scenario 3147, Difficulty 208
-- ============================================================

-- Instance template for Atal'Aman Delve
INSERT INTO instance_template (map, parent, script)
VALUES (2962, 0, 'instance_atal_aman_delve')
ON DUPLICATE KEY UPDATE script='instance_atal_aman_delve';

-- Scenario mapping (map + difficulty → scenario ID)
DELETE FROM scenarios WHERE map = 2962 AND difficulty = 208;
INSERT INTO scenarios (map, difficulty, scenario_A, scenario_H) VALUES (2962, 208, 3147, 3147);

-- Enter Delve trigger NPC (gossip-based tier selection)
UPDATE creature_template SET ScriptName = 'npc_enter_delve', npcflag = npcflag | 1 WHERE entry = 212407;

-- Fleek (Scenario Step 0 - gossip interaction)
UPDATE creature_template SET ScriptName = 'npc_fleek' WHERE entry = 252930;

-- Hexbound Ritualist (Scenario Step 2 - ritual encounter)
UPDATE creature_template SET ScriptName = 'npc_hexbound_ritualist' WHERE entry = 253321;

-- Consumption of Nalorakk (Step 2 - starts friendly, turned hostile by C++ script via DoAction)
UPDATE creature_template SET ScriptName = 'npc_consumption_of_nalorakk' WHERE entry = 247106;

-- Spiritflayer Jin'Ma (Step 3 - final boss, spawned by script)
UPDATE creature_template SET ScriptName = 'npc_spiritflayer_jinma' WHERE entry = 258372;

-- Leave-O-Bot 7000 (post-completion exit vehicle)
-- npcflag 0x1000000 = UNIT_NPC_FLAG_SPELLCLICK, VehicleId 8163 from sniff
UPDATE creature_template SET ScriptName = 'npc_leave_o_bot', npcflag = 16777216, VehicleId = 8163 WHERE entry = 205496;

-- Spellclick: clicking Leave-O-Bot casts spell 411497 (board vehicle)
DELETE FROM npc_spellclick_spells WHERE npc_entry = 205496;
INSERT INTO npc_spellclick_spells (npc_entry, spell_id, cast_flags, user_type) VALUES (205496, 411497, 0, 0);

-- Leave-O-Bot addon: AnimTier 3 (flying)
DELETE FROM creature_template_addon WHERE entry = 205496;
INSERT INTO creature_template_addon (entry, PathId, mount, StandState, AnimTier, VisFlags, SheathState, PvpFlags, emote, aiAnimKit, movementAnimKit, meleeAnimKit, visibilityDistanceType, auras) VALUES
(205496, 0, 0, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, '');

-- Leave Delve portal GO
UPDATE gameobject_template SET ScriptName = 'go_leave_delve' WHERE entry = 408227;

-- Spiritpaw Cage (Step 1 - rescue cubs)
-- Type 10 (GOOBER), questinteract icon, Unlocking cast bar, spell 1257535 on use
UPDATE gameobject_template SET
    `type` = 10,
    `IconName` = 'questinteract',
    `castBarCaption` = 'Unlocking',
    `Data0` = 4210,
    `Data3` = 2147483647,
    `Data10` = 1257535,
    `Data22` = 24815,
    `Data27` = 1,
    `Data30` = 1,
    ScriptName = 'go_spiritpaw_cage'
WHERE entry = 579108;

-- Remove NOT_SELECTABLE and IN_USE flags so players can interact with the cages
DELETE FROM gameobject_template_addon WHERE entry = 579108;
INSERT INTO gameobject_template_addon (entry, faction, flags, WorldEffectID, AIAnimKitID) VALUES (579108, 0, 0x40000, 0, 0);

-- Gossip menu addon — LfgDungeonsID drives the tier-selection UI
DELETE FROM gossip_menu_addon WHERE MenuID = 39751;
INSERT INTO gossip_menu_addon (MenuID, FriendshipFactionID, LfgDungeonsID) VALUES (39751, 0, 3025);

-- Spiritflayer Jin'Ma yell on spawn
DELETE FROM creature_text WHERE CreatureID = 258372;
INSERT INTO creature_text (CreatureID, GroupID, ID, Text, Type, Language, Probability, Emote, Duration, Sound, BroadcastTextId, TextRange, comment) VALUES
(258372, 0, 0, 'Show your face, $p. I make you pay for meddling!', 14, 0, 100, 0, 0, 0, 0, 0, 'Spiritflayer Jin''Ma - Spawn Yell');

-- Consumption of Nalorakk yell
DELETE FROM creature_text WHERE CreatureID = 247106;
INSERT INTO creature_text (CreatureID, GroupID, ID, Text, Type, Language, Probability, Emote, Duration, Sound, BroadcastTextId, TextRange, comment) VALUES
(247106, 0, 0, 'You disrupt de ritual, now you be de new sacrifice!', 14, 0, 100, 0, 0, 0, 0, 0, 'Consumption of Nalorakk - Aggro Yell');

-- Spiritpaw Cubs say lines (on cage open)
DELETE FROM creature_text WHERE CreatureID = 252948;
INSERT INTO creature_text (CreatureID, GroupID, ID, Text, Type, Language, Probability, Emote, Duration, Sound, BroadcastTextId, TextRange, comment) VALUES
(252948, 0, 0, 'Me....run!', 12, 0, 100, 0, 0, 221108, 302833, 0, 'Spiritpaw Cubs - Freed 1'),
(252948, 0, 1, 'Rrrr... free!', 12, 0, 100, 0, 0, 221109, 302834, 0, 'Spiritpaw Cubs - Freed 2'),
(252948, 0, 2, 'Friend...yes!', 12, 0, 100, 0, 0, 221107, 302832, 0, 'Spiritpaw Cubs - Freed 3');

-- Necrohex Soulbinder yell (on ritualist death)
DELETE FROM creature_text WHERE CreatureID IN (246831);
INSERT INTO creature_text (CreatureID, GroupID, ID, Text, Type, Language, Probability, Emote, Duration, Sound, BroadcastTextId, TextRange, comment) VALUES
(246831, 0, 0, 'De ritual must be completed!', 14, 0, 100, 0, 0, 0, 0, 0, 'Necrohex Soulbinder - Ritual Interrupted');

-- Content Tuning — ContentTuningID 4898 for delve scaling
UPDATE creature_template SET ContentTuningID = 4898 WHERE entry IN (
    258372,  -- Spiritflayer Jin'Ma
    252930,  -- Fleek
    253321,  -- Hexbound Ritualist
    247106,  -- Consumption of Nalorakk
    252948   -- Spiritpaw Cubs
);

-- Entry spell script (unused for now, teleport is server-side)
INSERT INTO spell_script_names (spell_id, ScriptName)
VALUES (1260942, 'spell_delve_entry')
ON DUPLICATE KEY UPDATE ScriptName='spell_delve_entry';
