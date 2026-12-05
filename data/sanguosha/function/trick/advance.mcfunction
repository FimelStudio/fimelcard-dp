$scoreboard players set #cursor sgs_ctx $(cursor)
$scoreboard players set #checked sgs_ctx $(checked)
scoreboard players add #cursor sgs_ctx 1
scoreboard players add #checked sgs_ctx 1
execute if score #cursor sgs_ctx >= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count run scoreboard players set #cursor sgs_ctx 0
execute store result storage sanguosha:runtime frame.cursor int 1 run scoreboard players get #cursor sgs_ctx
execute store result storage sanguosha:runtime frame.checked int 1 run scoreboard players get #checked sgs_ctx
data modify storage sanguosha:runtime frame.fn set value "sanguosha:trick/seek"
function sanguosha:queue/copy
