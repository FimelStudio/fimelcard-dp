scoreboard players operation #setting_received sgs_ctx = @s sgs_settings
scoreboard players set @s sgs_settings 0
execute unless entity @s[tag=ct.player] run return 0
execute unless score @s ct_id = @s sgs_settable run return 0
execute unless score @s sgs_setload = #load sgs_ctx run return 0
execute unless score @s sgs_setseat = @s ct_seat run return 0
scoreboard players set #setting_factor sgs_ctx 100
scoreboard players operation #setting_nonce sgs_ctx = #setting_received sgs_ctx
scoreboard players operation #setting_nonce sgs_ctx /= #setting_factor sgs_ctx
execute unless score #setting_nonce sgs_ctx = @s sgs_setnonce run return 0
scoreboard players reset @s sgs_setnonce
scoreboard players operation #setting_choice sgs_ctx = #setting_received sgs_ctx
scoreboard players operation #setting_choice sgs_ctx %= #setting_factor sgs_ctx
scoreboard players operation #setting_table sgs_ctx = @s sgs_settable
tag @a[tag=ct.settings_actor] remove ct.settings_actor
tag @s add ct.settings_actor
execute as @e[type=minecraft:marker,tag=ct.controller,scores={ct_state=0,ct_game=24}] if score @s ct_id = #setting_table sgs_ctx at @s run function sanguosha:settings/apply
