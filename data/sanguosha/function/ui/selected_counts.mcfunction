# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$function sanguosha:ui/text {text:{text:"已选择 $(cards) 张牌、$(targets) 名目标",color:"yellow"}}
