function sanguosha:feedback/chat_type with storage sanguosha:runtime prompt
data modify storage sanguosha:runtime prompt.prompt_text set value {text:"无懈可击：",color:"yellow",extra:[]}
execute if entity @e[type=minecraft:marker,tag=sgs.source,limit=1] run data modify storage sanguosha:runtime prompt.prompt_text.extra append from entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.name
execute if entity @e[type=minecraft:marker,tag=sgs.source,limit=1] run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"使用的",color:"gray"}
execute unless entity @e[type=minecraft:marker,tag=sgs.source,limit=1] run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"延时锦囊判定：",color:"gray"}
data modify storage sanguosha:runtime prompt.prompt_text.extra append from storage sanguosha:runtime chat_type
data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"，当前受影响玩家：",color:"gray"}
data modify storage sanguosha:runtime prompt.prompt_text.extra append from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.name
execute if data storage sanguosha:runtime prompt.counter_name run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"。上一张无懈可击由",color:"gray"}
execute if data storage sanguosha:runtime prompt.counter_name run data modify storage sanguosha:runtime prompt.prompt_text.extra append from storage sanguosha:runtime prompt.counter_name
execute if data storage sanguosha:runtime prompt.counter_name run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"打出",color:"gray"}
execute if data storage sanguosha:runtime prompt{cancelled:0} run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"。确认打出将取消该锦囊对这名玩家的效果；也可不响应。",color:"yellow"}
execute if data storage sanguosha:runtime prompt{cancelled:1} run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {text:"。该效果已被抵消；现在打出将反制上一张无懈可击，使原效果恢复。",color:"yellow"}
