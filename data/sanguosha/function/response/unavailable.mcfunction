scoreboard players set #delay_response sgs_ctx 0
execute if data storage sanguosha:runtime frame{prompt_kind:"jink"} run scoreboard players set #delay_response sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"slash"} run scoreboard players set #delay_response sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"duel"} run scoreboard players set #delay_response sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"collateral_slash"} run scoreboard players set #delay_response sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"blade_slash"} run scoreboard players set #delay_response sgs_ctx 1
execute unless score #delay_response sgs_ctx matches 1 run return run function sanguosha:response/auto_pass
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.auto_pass_ticks run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.auto_pass_ticks set value 20
scoreboard players operation @s sgs_prompt_epoch = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch
dialog clear @s
