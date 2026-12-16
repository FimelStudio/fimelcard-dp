execute unless score @s ct_ch_epoch = @a[tag=ct.settings_actor,tag=ct.player,limit=1] sgs_setlayout run return 0
scoreboard players set #setting_ten sgs_ctx 10
scoreboard players operation #setting_value sgs_ctx = #setting_choice sgs_ctx
scoreboard players operation #setting_value sgs_ctx %= #setting_ten sgs_ctx
scoreboard players operation #setting_choice sgs_ctx /= #setting_ten sgs_ctx
execute unless score #setting_choice sgs_ctx matches 1..5 run return 0
execute unless score #setting_value sgs_ctx matches 0..2 run return 0
execute unless score #setting_choice sgs_ctx matches 1 if score #setting_value sgs_ctx matches 2 run return 0
execute if score #setting_choice sgs_ctx matches 1 run scoreboard players operation @s sgs_mode = #setting_value sgs_ctx
execute if score #setting_choice sgs_ctx matches 2 run scoreboard players operation @s sgs_teams = #setting_value sgs_ctx
execute if score #setting_choice sgs_ctx matches 3 run scoreboard players operation @s sgs_aimmode = #setting_value sgs_ctx
execute if score #setting_choice sgs_ctx matches 4 run scoreboard players operation @s sgs_music = #setting_value sgs_ctx
execute if score #setting_choice sgs_ctx matches 5 run scoreboard players operation @s sgs_heromode = #setting_value sgs_ctx
function sanguosha:settings/open
