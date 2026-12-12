execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 1 run function sanguosha:ui/text {"text":{"text":"你是地主：独自对抗两名农民，体力与上限＋1，拥有飞扬、跋扈。","color":"red"}}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 2 run function sanguosha:ui/text {"text":{"text":"你是农民：与另一名农民合作击败地主；队友阵亡可回复1点体力或摸两张牌。","color":"green"}}
