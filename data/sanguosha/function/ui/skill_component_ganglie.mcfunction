# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【刚烈】","color":"light_purple","extra":[{"text":" 受到伤害后可判定；若不是红桃，令伤害来源选择弃两张手牌或受到你造成的1点普通伤害。","color":"gray"}]}}
