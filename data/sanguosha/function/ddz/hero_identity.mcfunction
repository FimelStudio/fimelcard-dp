# 原中文：["你是地主：独自对抗两名农民，体力与上限＋1，拥有飞扬、跋扈。"]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 1 run function sanguosha:ui/text {"text":{"translate":"fimel_card.game.24.sanguosha.ddz.hero_identity.text_001","fallback":"你是地主：独自对抗两名农民，体力与上限＋1，拥有飞扬、跋扈。","color":"red"}}
# 原中文：["你是农民：与另一名农民合作击败地主；队友阵亡可回复1点体力或摸两张牌。"]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 2 run function sanguosha:ui/text {"text":{"translate":"fimel_card.game.24.sanguosha.ddz.hero_identity.text_002","fallback":"你是农民：与另一名农民合作击败地主；队友阵亡可回复1点体力或摸两张牌。","color":"green"}}
