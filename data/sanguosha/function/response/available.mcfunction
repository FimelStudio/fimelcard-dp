scoreboard players set #response_known sgs_ctx 0
scoreboard players set #can_respond sgs_ctx 0
scoreboard players set #lord_available sgs_ctx 0
data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
function sanguosha:queue/context with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{prompt_kind:"jink"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"slash"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"duel"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"nullification"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"rescue"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"guicai"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"fire_show"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"fire_cost"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"collateral_slash"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"blade_slash"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"double_sword"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"guidao"} run scoreboard players set #response_known sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"pindian"} run scoreboard players set #response_known sgs_ctx 1
execute unless score #response_known sgs_ctx matches 1 run return 0
data modify storage sanguosha:response cards set value []
data modify storage sanguosha:response equipment set value []
scoreboard players set #collect_response sgs_ctx 1
function sanguosha:response/scan_part
function sanguosha:response/noncard
