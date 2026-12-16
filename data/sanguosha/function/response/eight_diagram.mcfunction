data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
function sanguosha:queue/context with storage sanguosha:runtime frame
execute unless data storage sanguosha:runtime frame{prompt_kind:"jink",ignore_armor:0} run return 0
execute if data storage sanguosha:runtime frame{diagram_used:1} run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor{key:"eight_diagram"} run return 0
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.diagram_used set value 1
function sanguosha:prompt/suspend
data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt
data modify storage sanguosha:runtime frame.reason set value "eight_diagram"
data modify storage sanguosha:runtime frame.continuation set value "sanguosha:combat/eight_result"
function sanguosha:judge/start with storage sanguosha:runtime frame
function sanguosha:combat/weapon_voice {key:"eight_diagram"}
