scoreboard players set #sgs_expected ct_ctx 0
scoreboard players set #session_online ct_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.part,scores={sgs_alive=1}] if score @s ct_id = #session_table ct_ctx run function sanguosha:session/count_member
scoreboard players operation @s ct_expected = #sgs_expected ct_ctx
