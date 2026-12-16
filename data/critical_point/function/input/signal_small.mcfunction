# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 消耗当前掉落物；无效阶段或本轮已提示时不重复广播。
kill @e[type=minecraft:item,tag=cp.input_drop,limit=1]
execute if entity @s[tag=cp.signal_used] run return 0
scoreboard players operation #ctx cp_ctx = @s cp_id
execute if score @s cp_locked matches 1 run return 0
tag @e[type=minecraft:marker,tag=cp.current] remove cp.current
execute as @e[type=minecraft:marker,tag=cp.controller,scores={cp_state=1}] if score @s cp_id = #ctx cp_ctx run tag @s add cp.current
execute unless entity @e[type=minecraft:marker,tag=cp.current,limit=1] run return 0
tag @s add cp.signal_used
function critical_point:input/clear_signal_tools
function critical_point:player/restore_cards
tag @s add cp.signal_actor
execute as @a[tag=cp.player] if score @s cp_id = #ctx cp_ctx run tag @s add cp.audience
# 原中文：["[临界点] ","：我这把会出偏小的牌。"]
tellraw @a[tag=cp.audience] [{"translate":"fimel_card.game.07.critical_point.input.signal_small.text_002","fallback":"[临界点] ",color:'red'},{selector:'@a[tag=cp.signal_actor,limit=1]',color:'yellow'},{"translate":"fimel_card.game.07.critical_point.input.signal_small.text_001","fallback":"：我这把会出偏小的牌。",color:'gray'}]
tag @a[tag=cp.audience] remove cp.audience
tag @s remove cp.signal_actor
tag @e[type=minecraft:marker,tag=cp.current] remove cp.current
