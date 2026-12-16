# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return 0
$execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"grace"} run return run function sanguosha:ui/grace_submit {id:$(id)}
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"skill_select"} run return run function sanguosha:ui/toggle_cost with storage sanguosha:input dropped
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"fire_cost"} run return run function sanguosha:fire/select_cost
function sanguosha:input/read_card with storage sanguosha:input dropped
execute if score #owned sgs_ctx matches 1 run function sanguosha:response/card
function sanguosha:input/sync
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if score @s sgs_uiepoch = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch run function sanguosha:ui/open
