execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.judges[0] run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[1] run return 0
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["地主判定阶段：可发动飞扬，弃置两张手牌并弃置自己判定区的一张牌。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"ddz_feiyang_offer","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ddz.feiyang_offer.text_001","fallback":"地主判定阶段：可发动飞扬，弃置两张手牌并弃置自己判定区的一张牌。","color":"yellow"},"accept":"sanguosha:ddz/feiyang_choose","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
