# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["当前叫号：$(current)；桌上共$(total)张。点击数字叫号，必须高于当前叫号、不小于自己扣牌数；开始竞标后不能加牌。"]
$data modify storage skull:ui dialog.body append value {type:"minecraft:plain_message",contents:{"translate":"fimel_card.game.09.skull.ui.bid_info.text_001","fallback":"当前叫号：%1$s；桌上共%2$s张。点击数字叫号，必须高于当前叫号、不小于自己扣牌数；开始竞标后不能加牌。","with":[{"translate":"$(current)","fallback":"$(current)"},{"translate":"$(total)","fallback":"$(total)"}],color:"yellow"}}
