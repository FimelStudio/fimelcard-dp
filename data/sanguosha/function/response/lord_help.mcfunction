execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 run return 0
data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
function sanguosha:queue/context with storage sanguosha:runtime frame
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 run return 0
execute if data storage sanguosha:runtime frame{lord_used:1} run return 0
scoreboard players set #help_valid sgs_ctx 0
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 1 if data storage sanguosha:runtime frame{prompt_kind:"jink"} run scoreboard players set #help_valid sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 8 if data storage sanguosha:runtime frame{prompt_kind:"slash"} run scoreboard players set #help_valid sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 8 if data storage sanguosha:runtime frame{prompt_kind:"duel"} run scoreboard players set #help_valid sgs_ctx 1
execute unless score #help_valid sgs_ctx matches 1 run return 0
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.lord_used set value 1
function sanguosha:prompt/suspend
data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt
data modify storage sanguosha:runtime frame.lord set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.help_cursor set value 0
data modify storage sanguosha:runtime frame.help_kind set value "slash"
data modify storage sanguosha:runtime frame.help_kingdom set value "shu"
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 1 run data modify storage sanguosha:runtime frame.help_kind set value "jink"
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 1 run data modify storage sanguosha:runtime frame.help_kingdom set value "wei"
function sanguosha:lord/seek with storage sanguosha:runtime frame
