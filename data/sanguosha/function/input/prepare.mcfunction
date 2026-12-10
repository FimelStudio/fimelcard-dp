# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:runtime frame set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
function sanguosha:ext/hongyan_response
data modify storage sanguosha:runtime frame merge from storage sanguosha:runtime response
data modify storage sanguosha:runtime frame.card set from storage sanguosha:runtime response.id
data modify storage sanguosha:runtime cost set from storage sanguosha:runtime response
execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat
execute store result storage sanguosha:runtime frame.source int 1 run scoreboard players get @s sgs_seat
execute store result storage sanguosha:runtime frame.target int 1 run scoreboard players get @s sgs_aim
function sanguosha:input/conversion
execute if score #conversion_bad sgs_ctx matches 1 run return 0
scoreboard players set #needs_target sgs_ctx 0
execute if data storage sanguosha:runtime frame{kind:1} run scoreboard players set #needs_target sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:5} run scoreboard players set #needs_target sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:6} run scoreboard players set #needs_target sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:7} run scoreboard players set #needs_target sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:8} run scoreboard players set #needs_target sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:9} run scoreboard players set #needs_target sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:15} run scoreboard players set #needs_target sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:17} run scoreboard players set #needs_target sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:19} run scoreboard players set #needs_target sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:20} run scoreboard players set #needs_target sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:3} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:4} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:10} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:21} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:22} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:23} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:24} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:25} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:26} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:27} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:28} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:29} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:30} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:31} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:32} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:33} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:34} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:35} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:36} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:37} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:38} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:39} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:40} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:41} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:42} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
execute if data storage sanguosha:runtime frame{kind:43} run data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
function sanguosha:queue/context with storage sanguosha:runtime frame
