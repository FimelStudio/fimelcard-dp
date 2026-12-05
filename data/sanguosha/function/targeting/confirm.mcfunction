$data modify storage sanguosha:ui picked set value {seat:$(target)}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run function sanguosha:targeting/toggle_prompt with storage sanguosha:ui picked
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 run function sanguosha:targeting/toggle_pending with storage sanguosha:ui picked
function sanguosha:system/bump
scoreboard players operation @s sgs_prompt_epoch = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch
function sanguosha:input/sync
function sanguosha:targeting/head_hint
