function sanguosha:feedback/chat_suit with storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.prompt_text set value {text:"火攻：",color:"yellow",extra:[]}
data modify storage sanguosha:runtime prompt.prompt_text.extra append from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.name
data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"展示了",color:"gray"}
data modify storage sanguosha:runtime prompt.prompt_text.extra append from storage sanguosha:runtime chat_suit
data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"。是否弃置一张同花色手牌，对其造成1点火焰伤害？",color:"yellow"}
