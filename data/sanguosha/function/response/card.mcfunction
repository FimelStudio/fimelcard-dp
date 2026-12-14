data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
function sanguosha:queue/context with storage sanguosha:runtime frame
execute store result storage sanguosha:runtime response.owner int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat
scoreboard players set #eligible sgs_ctx 0
function sanguosha:response/eligibility
# 原中文：["这张牌不能用于当前响应；手牌已保留。"]
execute unless score #eligible sgs_ctx matches 1 as @a[tag=sgs.operator,limit=1] run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.response.card.text_001","fallback":"这张牌不能用于当前响应；手牌已保留。","color":"red"}}
execute if data storage sanguosha:runtime frame{prompt_kind:"pindian"} run return run function sanguosha:ext/pindian/card with storage sanguosha:runtime response
execute if data storage sanguosha:runtime frame{prompt_kind:"fire_show"} run return run function sanguosha:fire/shown_card with storage sanguosha:runtime response
execute if data storage sanguosha:runtime frame{prompt_kind:"guidao"} run return run function sanguosha:ext/guidao_replace with storage sanguosha:runtime response
execute if data storage sanguosha:runtime frame{prompt_kind:"guicai"} run return run function sanguosha:judge/replace with storage sanguosha:runtime response
execute if data storage sanguosha:runtime frame{prompt_kind:"collateral_slash"} run return run function sanguosha:collateral/response with storage sanguosha:runtime response
execute if data storage sanguosha:runtime frame{prompt_kind:"blade_slash"} run return run function sanguosha:collateral/response with storage sanguosha:runtime response
execute if data storage sanguosha:runtime frame{accept:"sanguosha:lord/helped",suspended:0} run return run function sanguosha:lord/active_response
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 4 if data storage sanguosha:runtime response{as_slash:1} run scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_slashany 1
function sanguosha:ext/jink_trigger
function sanguosha:response/count with storage sanguosha:runtime frame
function sanguosha:response/discard_cost with storage sanguosha:runtime response
function sanguosha:ext/prioritize_leiji with storage sanguosha:runtime response
