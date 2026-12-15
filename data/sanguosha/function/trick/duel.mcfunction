data modify storage sanguosha:runtime frame.need set value 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 24 run data modify storage sanguosha:runtime frame.need set value 2
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.target
# 原中文：["决斗：按要求连续打出杀，放弃则受到对方造成的伤害。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"duel","prompt_text":{"translate":"fimel_card.game.24.sanguosha.trick.duel.text_001","fallback":"决斗：按要求连续打出杀，放弃则受到对方造成的伤害。","color":"yellow"},"accept":"sanguosha:duel/answered","reject":"sanguosha:response/hit"}
function sanguosha:prompt/open
