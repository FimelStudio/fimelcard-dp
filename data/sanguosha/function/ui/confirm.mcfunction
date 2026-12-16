# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 1 unless score @s sgs_headmode matches 1 if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"skill_select"} unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec{max_targets:0} run return run function sanguosha:targeting/begin_heads
data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
function sanguosha:queue/context with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{prompt_kind:"skill_select"} run function sanguosha:skill/validate
execute if data storage sanguosha:runtime frame{prompt_kind:"skill_select"} unless score #selection_ok sgs_ctx matches 1 run return run function sanguosha:ui/open
function sanguosha:prompt/accept
function sanguosha:input/sync
