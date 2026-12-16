data modify storage decrypto:timer notice set value {}
scoreboard players set #notice_round dc_ctx -1
scoreboard players set #notice_table dc_ctx -1
scoreboard players set #notice_token dc_ctx -1
execute store result storage decrypto:timer notice.round int 1 store result score #notice_round dc_ctx run data get entity @s Item.components."minecraft:custom_data".decrypto.round
execute store result score #notice_table dc_ctx run data get entity @s Item.components."minecraft:custom_data".decrypto.table
execute store result score #notice_token dc_ctx run data get entity @s Item.components."minecraft:custom_data".decrypto.token
execute on origin if entity @s[tag=dc.player,tag=ct.player,tag=!ct.paused_return] unless score @s ct_paused matches 1 run function decrypto:timer/open_notice
kill @s
