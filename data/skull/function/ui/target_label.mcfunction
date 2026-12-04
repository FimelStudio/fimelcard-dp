# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 对话框不会解析selector组件，先沿用现有名字解析入口得到静态文本。
# 原中文：["座位$(seat)"]
$data modify storage skull:ui target_name set value {"translate":"fimel_card.game.09.skull.ui.target_label.text_001","fallback":"座位%1$s","with":[{"translate":"$(seat)","fallback":"$(seat)"}]}
$execute as @a[tag=sk.player,scores={sk_id=$(table),sk_seat=$(seat)},limit=1] at @s run function hanabi:name/resolve
$execute if entity @a[tag=sk.player,scores={sk_id=$(table),sk_seat=$(seat)},limit=1] run data modify storage skull:ui target_name set from storage hanabi:name resolved
# 原中文：["翻 "]
$data modify storage skull:ui dialog.actions append value {label:{"translate":"fimel_card.game.09.skull.ui.target_label.text_002","fallback":"翻 ",extra:[]},action:{type:"minecraft:run_command",command:"trigger sk_action set $(value)"}}
data modify storage skull:ui dialog.actions[-1].label.extra append from storage skull:ui target_name
