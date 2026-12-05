# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #highlight sgs_ctx 0
scoreboard players operation #highlight_table sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_id
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 4 as @a[tag=sgs.audience] if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn at @s run function sanguosha:targeting/preview
execute as @a[tag=sgs.audience] if entity @s[tag=sgs.aim_preview] unless score @s sgs_seat = #highlight sgs_ctx run effect clear @s minecraft:glowing
execute as @a[tag=sgs.audience] if entity @s[tag=sgs.aim_preview] unless score @s sgs_seat = #highlight sgs_ctx run tag @s remove sgs.aim_preview
execute as @a[tag=sgs.audience] if score @s sgs_seat = #highlight sgs_ctx run tag @s add sgs.aim_preview
execute as @a[tag=sgs.audience] if entity @s[tag=sgs.aim_preview] run effect give @s minecraft:glowing 1 0 true
execute as @e[type=minecraft:item_display,tag=sgs.aim_card] if score @s ct_id = #highlight_table sgs_ctx unless score @s sgs_vseat = #highlight sgs_ctx run data merge entity @s {Glowing:0b}
execute as @e[type=minecraft:item_display,tag=sgs.aim_card] if score @s ct_id = #highlight_table sgs_ctx unless score @s sgs_vseat = #highlight sgs_ctx run tag @s remove sgs.aim_card
execute as @e[type=minecraft:item_display,tag=sgs.visual,tag=!sgs.aim_card,scores={sgs_vslot=0}] if score @s ct_id = #highlight_table sgs_ctx if score @s sgs_vseat = #highlight sgs_ctx run function sanguosha:targeting/highlight_card
