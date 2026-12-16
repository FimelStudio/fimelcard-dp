data modify storage sanguosha:runtime frame.choices set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ddz.candidates
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_heromode matches 1 run data modify storage sanguosha:runtime frame.choices set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["斗地主选将：地主先选；地主经典随机五选一，农民三选一。地主体力与上限＋1，身份公开，不启用主公技。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"hero","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ddz.hero_offer.text_001","fallback":"斗地主选将：地主先选；地主经典随机五选一，农民三选一。地主体力与上限＋1，身份公开，不启用主公技。","color":"yellow"},"accept":"sanguosha:setup/hero_chosen","reject":"sanguosha:setup/hero_first"}
function sanguosha:prompt/open
