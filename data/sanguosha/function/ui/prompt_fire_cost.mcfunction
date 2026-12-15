# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:ui/hand
# 原中文：["只显示可弃置的同花色手牌。先点选一张，再确认；放弃不扣牌。"]
function sanguosha:ui/text {"text":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_fire_cost.text_001","fallback":"只显示可弃置的同花色手牌。先点选一张，再确认；放弃不扣牌。","color":"gray"}}
# 原中文：["确认弃牌并造成火焰伤害"]
execute if score @s sgs_selected matches 1.. run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_fire_cost.text_002","fallback":"确认弃牌并造成火焰伤害","color":"yellow"},"code":10}
# 原中文：["放弃火攻伤害"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_fire_cost.text_003","fallback":"放弃火攻伤害","color":"gray"},"code":13}
