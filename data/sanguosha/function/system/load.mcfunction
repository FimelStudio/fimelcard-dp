scoreboard objectives add sgs_ctx dummy
scoreboard objectives add sgs_state dummy
scoreboard objectives add sgs_phase dummy
scoreboard objectives add sgs_turn dummy
scoreboard objectives add sgs_epoch dummy
scoreboard objectives add sgs_wait dummy
scoreboard objectives add sgs_need dummy
scoreboard objectives add sgs_round dummy
scoreboard objectives add sgs_dirty dummy
scoreboard objectives add sgs_clock dummy
scoreboard objectives add sgs_mode dummy
scoreboard objectives add sgs_teams dummy
scoreboard objectives add sgs_aimmode dummy
scoreboard objectives add sgs_music dummy
scoreboard objectives add sgs_heromode dummy
scoreboard objectives add sgs_count dummy
scoreboard objectives add sgs_seq dummy
scoreboard objectives add sgs_win dummy
scoreboard objectives add sgs_finish dummy
scoreboard objectives add sgs_table dummy
scoreboard objectives add sgs_seat dummy
scoreboard objectives add sgs_order dummy
scoreboard objectives add sgs_alive dummy
scoreboard objectives add sgs_hero dummy
scoreboard objectives add sgs_role dummy
scoreboard objectives add sgs_team dummy
scoreboard objectives add sgs_leader dummy
scoreboard objectives add sgs_hp dummy
scoreboard objectives add sgs_maxhp dummy
scoreboard objectives add sgs_chain dummy
scoreboard objectives add sgs_face dummy
scoreboard objectives add sgs_acted dummy
scoreboard objectives add sgs_slash dummy
scoreboard objectives add sgs_slashany dummy
scoreboard objectives add sgs_drunk dummy
scoreboard objectives add sgs_luoyi dummy
scoreboard objectives add sgs_skipdraw dummy
scoreboard objectives add sgs_skipplay dummy
scoreboard objectives add sgs_rende dummy
scoreboard objectives add sgs_rendeheal dummy
scoreboard objectives add sgs_keji dummy
scoreboard objectives add sgs_chosen dummy
scoreboard objectives add sgs_nonce dummy
scoreboard objectives add sgs_uiepoch dummy
scoreboard objectives add sgs_uitbl dummy
scoreboard objectives add sgs_pick dummy
scoreboard objectives add sgs_aim dummy
scoreboard objectives add sgs_aimttl dummy
scoreboard objectives add sgs_hint dummy
scoreboard objectives add sgs_panel dummy
scoreboard objectives add sgs_prevpanel dummy
scoreboard objectives add sgs_notice dummy
scoreboard objectives add sgs_musicplay dummy
scoreboard objectives add sgs_musicttl dummy
scoreboard objectives add sgs_musicat dummy
scoreboard objectives add sgs_glow dummy
scoreboard objectives add sgs_step dummy
scoreboard objectives add sgs_direction dummy
scoreboard objectives add sgs_subturn dummy
scoreboard objectives add sgs_draftteam dummy
scoreboard objectives add sgs_draftleft dummy
scoreboard objectives add sgs_setup dummy
scoreboard objectives add sgs_counter dummy
scoreboard objectives add sgs_selected dummy
scoreboard objectives add sgs_wineused dummy
scoreboard objectives add sgs_dying dummy
scoreboard objectives add sgs_cast dummy
scoreboard objectives add sgs_prompt_epoch dummy
scoreboard objectives add sgs_uiload dummy
scoreboard objectives add sgs_headmode dummy
scoreboard objectives add sgs_fxid dummy
scoreboard objectives add sgs_drop minecraft.dropped:minecraft.paper
scoreboard objectives add sgs_ui trigger
scoreboard players add #load sgs_ctx 1
scoreboard players set #minus_one sgs_ctx -1
function sanguosha:visual/load
function sanguosha:team/load
function sanguosha:settings/load
function sanguosha:catalog/load
function sanguosha:skill/specifications
execute in minecraft:overworld as @e[type=minecraft:marker,tag=sgs.controller] at @s run function sanguosha:system/restore
execute in minecraft:the_nether as @e[type=minecraft:marker,tag=sgs.controller] at @s run function sanguosha:system/restore
execute in minecraft:the_end as @e[type=minecraft:marker,tag=sgs.controller] at @s run function sanguosha:system/restore

function sanguosha:fx/load

function sanguosha:gallery/load
