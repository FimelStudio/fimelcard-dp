function sanguosha:feedback/judgment_start
function sanguosha:deck/refill
# 原中文：["牌堆已空"]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment set value {id:0,suit:-1,rank:0,red:0,label:{"translate":"fimel_card.game.24.sanguosha.judge.start.label_001","fallback":"牌堆已空"}}
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0] run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0] run data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
data modify storage sanguosha:runtime frame.fn set value "sanguosha:judge/finish"
function sanguosha:queue/copy
function sanguosha:ext/judge_reactions
function sanguosha:system/dirty
