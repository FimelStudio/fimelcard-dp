scoreboard players operation #ctx dd_ctx = @s dd_id
scoreboard players operation #double_table dd_ctx = @s dd_id
function doudizhu:player/audience
execute as @a[tag=dd.actors,tag=dd.audience,tag=ct.player] if score @s ct_id = #double_table dd_ctx run function doudizhu:double/reopen
function doudizhu:action/clear_context
tag @a[tag=dd.audience] remove dd.audience
tag @e[tag=dd.actors] remove dd.actors
