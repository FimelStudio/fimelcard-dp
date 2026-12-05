$scoreboard players remove @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hp $(amount)
data modify storage sanguosha:runtime frame.source set value 0
data modify storage sanguosha:runtime frame.fn set value "sanguosha:dying/check"
function sanguosha:queue/copy
function sanguosha:system/bump
