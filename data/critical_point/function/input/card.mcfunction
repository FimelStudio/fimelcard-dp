# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set @s cp_drop 0
scoreboard players operation #ctx cp_ctx = @s cp_id
execute unless entity @e[tag=cp.input_drop,limit=1] run return 0
execute unless entity @s[tag=cp.signal_used] run function critical_point:input/return_card
execute unless entity @s[tag=cp.signal_used] run return 0
tag @e[tag=cp.current] remove cp.current
execute as @e[type=minecraft:marker,tag=cp.controller,scores={cp_state=1}] if score @s cp_id = #ctx cp_ctx run tag @s add cp.current
execute if score @s cp_locked matches 1 run function critical_point:input/return_card
execute if score @s cp_locked matches 1 run return 0
execute unless entity @e[tag=cp.current,limit=1] run function critical_point:input/return_card
execute unless entity @e[tag=cp.current,limit=1] run return 0
execute if items entity @e[tag=cp.input_drop,limit=1] contents minecraft:paper[minecraft:custom_data~{critical_point:{card:1b}}] run scoreboard players set @s cp_play 1
execute if items entity @e[tag=cp.input_drop,limit=1] contents minecraft:paper[minecraft:custom_data~{critical_point:{card:2b}}] run scoreboard players set @s cp_play 2
execute if items entity @e[tag=cp.input_drop,limit=1] contents minecraft:paper[minecraft:custom_data~{critical_point:{card:3b}}] run scoreboard players set @s cp_play 3
execute if items entity @e[tag=cp.input_drop,limit=1] contents minecraft:paper[minecraft:custom_data~{critical_point:{card:4b}}] run scoreboard players set @s cp_play 4
execute if items entity @e[tag=cp.input_drop,limit=1] contents minecraft:paper[minecraft:custom_data~{critical_point:{card:5b}}] run scoreboard players set @s cp_play 5
kill @e[tag=cp.input_drop,limit=1]
scoreboard players set @s cp_locked 1
# 原中文：["[临界点] ","已秘密锁定 "," 点。"]
tellraw @s [{"translate":"fimel_card.game.07.critical_point.input.card.text_003","fallback":"[临界点] ",color:'red'},{"translate":"fimel_card.game.07.critical_point.input.card.text_001","fallback":"已秘密锁定 ",color:'gray'},{score:{name:'@s',objective:'cp_play'},color:'gold',bold:true},{"translate":"fimel_card.game.07.critical_point.input.card.text_002","fallback":" 点。",color:'gray'}]
execute as @e[tag=cp.current,limit=1] at @s run function critical_point:round/check_all
tag @e[tag=cp.current] remove cp.current
