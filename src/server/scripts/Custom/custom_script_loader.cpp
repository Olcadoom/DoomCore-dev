/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

// This is where scripts' loading functions should be declared:

//void AddSC_custom_commandscript();
void AddSC_dragonriding_spell_scripts();
//ROLEPLAY FUNC
void AddSC_free_share_scripts();
void AddSC_CustomDisplayHandler();
void AddSC_CustomDisplayCommands();
void AddSC_CustomEffectHandler();
void AddSC_CustomEffectCommands();
void AddSC_toy_spell_scripts();

// Creature Codex
void AddSC_creature_codex_sniffer();
void AddSC_creature_codex_commands();

// Perks Program (Trading Post)
void AddSC_npc_perks_program_vendor();

// Magister's Terrace 12.0.1 (Map 2811)
void AddSC_instance_magisters_terrace_12();
void AddSC_boss_arcanotron_custos();
void AddSC_boss_seranel_sunlash();
void AddSC_boss_gemellus();
void AddSC_boss_degentrius();
void AddSC_npc_magister_umbric_mt();
void AddSC_magisters_terrace_12_trash();

// Delves
void AddSC_delve_system();
void AddSC_instance_atal_aman_delve();
void AddSC_instance_shadow_enclave_delve();
void AddSC_delve_commands();

// The name of this function should match:
// void Add${NameOfDirectory}Scripts()
void AddCustomScripts()
{
    //AddSC_custom_commandscript();
    AddSC_dragonriding_spell_scripts();
    AddSC_toy_spell_scripts();
    //ROLEPLAY FUNC
    AddSC_free_share_scripts();
    AddSC_CustomDisplayHandler();
    AddSC_CustomDisplayCommands();
    AddSC_CustomEffectHandler();
    AddSC_CustomEffectCommands();

    // Creature Codex
    AddSC_creature_codex_sniffer();
    AddSC_creature_codex_commands();

    // Perks Program (Trading Post)
    AddSC_npc_perks_program_vendor();

    // Magister's Terrace 12.0.1 (Map 2811)
    AddSC_instance_magisters_terrace_12();
    AddSC_boss_arcanotron_custos();
    AddSC_boss_seranel_sunlash();
    AddSC_boss_gemellus();
    AddSC_boss_degentrius();
    AddSC_npc_magister_umbric_mt();
    AddSC_magisters_terrace_12_trash();

    // Delves
    AddSC_delve_system();
    AddSC_instance_atal_aman_delve();
    AddSC_instance_shadow_enclave_delve();
    AddSC_delve_commands();
}
