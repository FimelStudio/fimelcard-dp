data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.pindian_actor
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.pindian_actor
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.pindian_target
function sanguosha:queue/context with storage sanguosha:runtime frame
execute store result score #pd_a sgs_ctx run data get storage sanguosha:runtime frame.stake_a.rank
execute store result score #pd_b sgs_ctx run data get storage sanguosha:runtime frame.stake_b.rank
data modify storage sanguosha:runtime frame.pindian_won set value 0
execute if score #pd_a sgs_ctx > #pd_b sgs_ctx run data modify storage sanguosha:runtime frame.pindian_won set value 1
function sanguosha:feedback/chat_card with storage sanguosha:runtime frame.stake_a
data modify storage sanguosha:runtime pd_a_text set from storage sanguosha:runtime chat_card
function sanguosha:feedback/chat_card with storage sanguosha:runtime frame.stake_b
# 原中文：["[三国杀] 拼点："," 对 "]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.ext.pindian.finish.text_001","fallback":"[三国杀] 拼点：",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{text:" ",color:"white"},{nbt:"pd_a_text",storage:"sanguosha:runtime",interpret:true},{"translate":"fimel_card.game.24.sanguosha.ext.pindian.finish.text_002","fallback":" 对 ",color:"white"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{text:" ",color:"white"},{nbt:"chat_card",storage:"sanguosha:runtime",interpret:true}]
function sanguosha:ext/pindian/abandon
execute if data storage sanguosha:runtime frame{skill:"tianyi"} run function sanguosha:ext/pindian/tianyi
execute if data storage sanguosha:runtime frame{skill:"quhu"} run function sanguosha:ext/pindian/quhu
execute if data storage sanguosha:runtime frame{skill:"lieren"} run function sanguosha:ext/pindian/lieren
execute if data storage sanguosha:runtime frame{skill:"zhiba"} run function sanguosha:ext/pindian/zhiba
function sanguosha:system/bump
