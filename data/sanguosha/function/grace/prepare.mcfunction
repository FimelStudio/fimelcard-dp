data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.market set value []
scoreboard players operation #market_left sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count
function sanguosha:grace/reveal
function sanguosha:queue/push {"event":{"fn":"sanguosha:grace/cleanup"}}
