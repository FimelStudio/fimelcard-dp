execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[0] run return 0
function sanguosha:skill/mark_used {skill:"fanjian"}
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.target
# 原中文：["反间：请先猜一种花色，再获得周瑜的一张随机手牌。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"fanjian","prompt_text":{"translate":"fimel_card.game.24.sanguosha.skill.apply_fanjian.text_001","fallback":"反间：请先猜一种花色，再获得周瑜的一张随机手牌。","color":"yellow"},"accept":"sanguosha:skill/fanjian_result","reject":"sanguosha:skill/fanjian_result"}
function sanguosha:prompt/open
function sanguosha:feedback/skill {key:"fanjian"}
