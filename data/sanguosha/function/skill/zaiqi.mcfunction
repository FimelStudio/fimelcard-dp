function sanguosha:feedback/skill {key:"zaiqi"}
scoreboard players operation #reveal_left sgs_ctx = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp
scoreboard players operation #reveal_left sgs_ctx -= @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp
function sanguosha:ext/zaiqi_loop
