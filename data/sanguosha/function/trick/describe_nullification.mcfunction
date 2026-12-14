function sanguosha:feedback/chat_type with storage sanguosha:runtime prompt
# 原中文：["无懈可击："]
data modify storage sanguosha:runtime prompt.prompt_text set value {"translate":"fimel_card.game.24.sanguosha.trick.describe_nullification.text_001","fallback":"无懈可击：",color:"yellow",extra:[]}
execute if entity @e[type=minecraft:marker,tag=sgs.source,limit=1] run data modify storage sanguosha:runtime prompt.prompt_text.extra append from entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.name
# 原中文：["使用的"]
execute if entity @e[type=minecraft:marker,tag=sgs.source,limit=1] run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {"translate":"fimel_card.game.24.sanguosha.trick.describe_nullification.text_002","fallback":"使用的",color:"gray"}
# 原中文：["延时锦囊判定："]
execute unless entity @e[type=minecraft:marker,tag=sgs.source,limit=1] run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {"translate":"fimel_card.game.24.sanguosha.trick.describe_nullification.text_003","fallback":"延时锦囊判定：",color:"gray"}
data modify storage sanguosha:runtime prompt.prompt_text.extra append from storage sanguosha:runtime chat_type
# 原中文：["，当前受影响玩家："]
data modify storage sanguosha:runtime prompt.prompt_text.extra append value {"translate":"fimel_card.game.24.sanguosha.trick.describe_nullification.text_004","fallback":"，当前受影响玩家：",color:"gray"}
data modify storage sanguosha:runtime prompt.prompt_text.extra append from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.name
# 原中文：["。上一张无懈可击由"]
execute if data storage sanguosha:runtime prompt.counter_name run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {"translate":"fimel_card.game.24.sanguosha.trick.describe_nullification.text_005","fallback":"。上一张无懈可击由",color:"gray"}
execute if data storage sanguosha:runtime prompt.counter_name run data modify storage sanguosha:runtime prompt.prompt_text.extra append from storage sanguosha:runtime prompt.counter_name
# 原中文：["打出"]
execute if data storage sanguosha:runtime prompt.counter_name run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {"translate":"fimel_card.game.24.sanguosha.trick.describe_nullification.text_006","fallback":"打出",color:"gray"}
# 原中文：["。确认打出将取消该锦囊对这名玩家的效果；也可不响应。"]
execute if data storage sanguosha:runtime prompt{cancelled:0} run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {"translate":"fimel_card.game.24.sanguosha.trick.describe_nullification.text_007","fallback":"。确认打出将取消该锦囊对这名玩家的效果；也可不响应。",color:"yellow"}
# 原中文：["。该效果已被抵消；现在打出将反制上一张无懈可击，使原效果恢复。"]
execute if data storage sanguosha:runtime prompt{cancelled:1} run data modify storage sanguosha:runtime prompt.prompt_text.extra append value {"translate":"fimel_card.game.24.sanguosha.trick.describe_nullification.text_008","fallback":"。该效果已被抵消；现在打出将反制上一张无懈可击，使原效果恢复。",color:"yellow"}
