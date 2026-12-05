execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return 0
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hp matches 1.. run return 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_dying 1
function sanguosha:feedback/dying
data modify storage sanguosha:runtime frame.fn set value "sanguosha:dying/seek"
data modify storage sanguosha:runtime frame.cursor set value 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn store result storage sanguosha:runtime frame.cursor int 1 run scoreboard players get @s sgs_order
data modify storage sanguosha:runtime frame.checked set value 0
function sanguosha:queue/copy
