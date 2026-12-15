data modify storage sanguosha:fx args set value {targets:[],model:"back",source:0,from:0,cap:4}
data modify storage sanguosha:fx args.source set from storage sanguosha:runtime frame.source
data modify storage sanguosha:fx args.from set from storage sanguosha:runtime frame.source
data modify storage sanguosha:fx args.kind set from storage sanguosha:runtime frame.kind
execute store result storage sanguosha:fx args.cap int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_capacity
function sanguosha:fx/model with storage sanguosha:runtime frame
# 原中文：["有人向你使用了牌"]
data modify storage sanguosha:fx args.subtitle set value {"translate":"fimel_card.game.24.sanguosha.fx.prepare.text_001","fallback":"有人向你使用了牌",color:"yellow",extra:[]}
execute store result score #fx_source sgs_ctx run data get storage sanguosha:fx args.source
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #fx_source sgs_ctx run data modify storage sanguosha:fx args.subtitle set from entity @s data.sgs.name
# 原中文：[" → 你："]
data modify storage sanguosha:fx args.subtitle.extra set value [{"translate":"fimel_card.game.24.sanguosha.fx.prepare.text_002","fallback":" → 你：",color:"yellow"}]
function sanguosha:fx/card_name with storage sanguosha:runtime frame
