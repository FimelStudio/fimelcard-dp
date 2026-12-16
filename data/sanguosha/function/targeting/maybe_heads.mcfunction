scoreboard players set #heads_handled sgs_ctx 0
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 1 run return 0
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return 0
execute unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"skill_select"} run function sanguosha:targeting/check_costs
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"collateral_target"} run scoreboard players set #heads_handled sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"team_unit"} run scoreboard players set #heads_handled sgs_ctx 1
execute unless score #heads_handled sgs_ctx matches 1 run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.target_objects run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.target_objects set value []
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.targets run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.targets set value []
scoreboard players set @s sgs_headmode 1
scoreboard players operation @s sgs_prompt_epoch = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch
dialog clear @s
function sanguosha:input/sync
function sanguosha:targeting/head_hint
