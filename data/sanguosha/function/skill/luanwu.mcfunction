data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext.luanwu set value 1b
function sanguosha:feedback/skill {key:"luanwu"}
scoreboard players operation #riot_order sgs_ctx = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_order
scoreboard players add #riot_order sgs_ctx 7
scoreboard players set #riot_left sgs_ctx 7
scoreboard players set #eight sgs_ctx 8
function sanguosha:ext/luanwu_enqueue
