# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"collateral_target"} run return run function sanguosha:ui/collateral_target with storage sanguosha:ui picked
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"team_unit"} run return run function sanguosha:team/choose_unit with storage sanguosha:ui picked
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"skill_select"} run return 0
function sanguosha:targeting/toggle_prompt with storage sanguosha:ui picked
function sanguosha:system/bump
function sanguosha:ui/open
