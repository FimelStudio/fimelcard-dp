# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute as @a[scores={sgs_settings=1..}] at @s run function sanguosha:settings/save
execute in minecraft:overworld as @e[type=minecraft:marker,tag=sgs.controller,scores={ct_state=1}] at @s run function sanguosha:engine/tick
execute in minecraft:the_nether as @e[type=minecraft:marker,tag=sgs.controller,scores={ct_state=1}] at @s run function sanguosha:engine/tick
execute in minecraft:the_end as @e[type=minecraft:marker,tag=sgs.controller,scores={ct_state=1}] at @s run function sanguosha:engine/tick
execute as @a[tag=sgs.player,scores={sgs_ui=1..}] at @s run function sanguosha:ui/receive
execute as @a[tag=sgs.player,tag=ct.player] at @s run function sanguosha:input/tick
execute in minecraft:overworld as @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{sanguosha:{mirror:1b}}}}}] at @s run function sanguosha:input/drop
execute in minecraft:the_nether as @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{sanguosha:{mirror:1b}}}}}] at @s run function sanguosha:input/drop
execute in minecraft:the_end as @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{sanguosha:{mirror:1b}}}}}] at @s run function sanguosha:input/drop
execute in minecraft:overworld as @e[type=minecraft:interaction,tag=sgs.hit] if data entity @s interaction at @s run function sanguosha:visual/click
execute in minecraft:the_nether as @e[type=minecraft:interaction,tag=sgs.hit] if data entity @s interaction at @s run function sanguosha:visual/click
execute in minecraft:the_end as @e[type=minecraft:interaction,tag=sgs.hit] if data entity @s interaction at @s run function sanguosha:visual/click

execute as @a[scores={sgs_gallery=1..}] run function sanguosha:gallery/receive
