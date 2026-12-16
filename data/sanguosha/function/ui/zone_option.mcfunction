# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui back_option set value {command:0}
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.options append from storage sanguosha:ui option
scoreboard players operation #ui_code sgs_ctx = #option sgs_ctx
scoreboard players add #ui_code sgs_ctx 500
execute store result storage sanguosha:ui back_allowed.code int 1 run scoreboard players get #ui_code sgs_ctx
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append from storage sanguosha:ui back_allowed
scoreboard players operation #ui_code sgs_ctx += #ui_base sgs_ctx
execute store result storage sanguosha:ui back_option.command int 1 run scoreboard players get #ui_code sgs_ctx
execute if data storage sanguosha:ui option{public:1b} run data modify storage sanguosha:ui back_option.id set from storage sanguosha:ui option.id
execute if data storage sanguosha:ui option{public:1b} if data storage sanguosha:ui option.as_kind run data modify storage sanguosha:ui back_option.as_kind set from storage sanguosha:ui option.as_kind
data modify storage sanguosha:ui back_options append from storage sanguosha:ui back_option
scoreboard players add #option sgs_ctx 1
