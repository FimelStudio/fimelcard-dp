execute if entity @s[tag=sgs.aim_preview] run effect clear @s minecraft:glowing
tag @s remove sgs.aim_preview
clear @s *[minecraft:custom_data~{sanguosha:{}}]
function sanguosha:hud/deactivate
function sanguosha:audio/stop_music
function sanguosha:settings/clear_session
scoreboard players reset @s sgs_state
scoreboard players reset @s sgs_phase
scoreboard players reset @s sgs_turn
scoreboard players reset @s sgs_epoch
scoreboard players reset @s sgs_wait
scoreboard players reset @s sgs_need
scoreboard players reset @s sgs_round
scoreboard players reset @s sgs_dirty
scoreboard players reset @s sgs_clock
scoreboard players reset @s sgs_mode
scoreboard players reset @s sgs_teams
scoreboard players reset @s sgs_aimmode
scoreboard players reset @s sgs_music
scoreboard players reset @s sgs_heromode
scoreboard players reset @s sgs_count
scoreboard players reset @s sgs_seq
scoreboard players reset @s sgs_win
scoreboard players reset @s sgs_finish
scoreboard players reset @s sgs_table
scoreboard players reset @s sgs_seat
scoreboard players reset @s sgs_order
scoreboard players reset @s sgs_alive
scoreboard players reset @s sgs_hero
scoreboard players reset @s sgs_role
scoreboard players reset @s sgs_team
scoreboard players reset @s sgs_leader
scoreboard players reset @s sgs_hp
scoreboard players reset @s sgs_maxhp
scoreboard players reset @s sgs_chain
scoreboard players reset @s sgs_face
scoreboard players reset @s sgs_acted
scoreboard players reset @s sgs_slash
scoreboard players reset @s sgs_slashany
scoreboard players reset @s sgs_drunk
scoreboard players reset @s sgs_luoyi
scoreboard players reset @s sgs_skipdraw
scoreboard players reset @s sgs_skipplay
scoreboard players reset @s sgs_rende
scoreboard players reset @s sgs_rendeheal
scoreboard players reset @s sgs_keji
scoreboard players reset @s sgs_chosen
scoreboard players reset @s sgs_nonce
scoreboard players reset @s sgs_uiepoch
scoreboard players reset @s sgs_uitbl
scoreboard players reset @s sgs_pick
scoreboard players reset @s sgs_aim
scoreboard players reset @s sgs_aimttl
scoreboard players reset @s sgs_hint
scoreboard players reset @s sgs_prevpanel
scoreboard players reset @s sgs_notice
scoreboard players reset @s sgs_musicplay
scoreboard players reset @s sgs_musicttl
scoreboard players reset @s sgs_musicat
scoreboard players reset @s sgs_glow
scoreboard players reset @s sgs_step
scoreboard players reset @s sgs_direction
scoreboard players reset @s sgs_subturn
scoreboard players reset @s sgs_draftteam
scoreboard players reset @s sgs_draftleft
scoreboard players reset @s sgs_setup
scoreboard players reset @s sgs_counter
scoreboard players reset @s sgs_selected
scoreboard players reset @s sgs_wineused
scoreboard players reset @s sgs_dying
scoreboard players reset @s sgs_cast
scoreboard players reset @s sgs_prompt_epoch
scoreboard players reset @s sgs_uiload
scoreboard players reset @s sgs_headmode
scoreboard players reset @s sgs_fxid
scoreboard players set @s sgs_ui 0
tag @s remove sgs.player
tag @s remove sgs.audience
