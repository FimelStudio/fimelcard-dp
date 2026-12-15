function sanguosha:feedback/chat_suit with storage sanguosha:runtime frame
# 原中文：["火攻："]
data modify storage sanguosha:runtime prompt.prompt_text set value {"translate":"fimel_card.game.24.sanguosha.fire.cost_description.text_001","fallback":"火攻：",color:"yellow",extra:[]}
data modify storage sanguosha:runtime prompt.prompt_text.extra append from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.name
# 原中文：["展示了"]
data modify storage sanguosha:runtime prompt.prompt_text.extra append value {"translate":"fimel_card.game.24.sanguosha.fire.cost_description.text_002","fallback":"展示了",color:"gray"}
data modify storage sanguosha:runtime prompt.prompt_text.extra append from storage sanguosha:runtime chat_suit
# 原中文：["。是否弃置一张同花色手牌，对其造成1点火焰伤害？"]
data modify storage sanguosha:runtime prompt.prompt_text.extra append value {"translate":"fimel_card.game.24.sanguosha.fire.cost_description.text_003","fallback":"。是否弃置一张同花色手牌，对其造成1点火焰伤害？",color:"yellow"}
