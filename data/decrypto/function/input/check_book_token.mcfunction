scoreboard players set #book_valid dc_ctx 0
execute if score @s ct_paused matches 1 run return 0
scoreboard players operation #book_team dc_ctx = @a[tag=dc.submitter,limit=1] dc_team
execute unless score @s dc_state matches 2 unless score @s dc_state matches 4 run return 0
execute unless data entity @e[tag=dc.submitted_book,limit=1] Item.components."minecraft:custom_data".decrypto.token run return run function decrypto:input/legacy_book_token
scoreboard players set #book_table dc_ctx -1
scoreboard players set #book_round dc_ctx -1
scoreboard players set #book_token dc_ctx -1
scoreboard players set #book_owner_team dc_ctx -1
execute store result score #book_table dc_ctx run data get entity @e[tag=dc.submitted_book,limit=1] Item.components."minecraft:custom_data".decrypto.table
execute store result score #book_round dc_ctx run data get entity @e[tag=dc.submitted_book,limit=1] Item.components."minecraft:custom_data".decrypto.round
execute store result score #book_token dc_ctx run data get entity @e[tag=dc.submitted_book,limit=1] Item.components."minecraft:custom_data".decrypto.token
execute store result score #book_owner_team dc_ctx run data get entity @e[tag=dc.submitted_book,limit=1] Item.components."minecraft:custom_data".decrypto.team
execute unless score @s dc_id = #book_table dc_ctx run return 0
execute unless score @s dc_round = #book_round dc_ctx run return 0
execute unless score @s dc_form = #book_token dc_ctx run return 0
execute unless score #book_owner_team dc_ctx = #book_team dc_ctx run return 0
scoreboard players set #book_valid dc_ctx 1
