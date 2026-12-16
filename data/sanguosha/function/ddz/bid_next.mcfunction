execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz{step:3} run return run function sanguosha:ddz/assign
execute store result score #bid_order sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz.start
execute store result score #bid_step sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz.step
scoreboard players operation #bid_order sgs_ctx += #bid_step sgs_ctx
scoreboard players set #bid_three sgs_ctx 3
scoreboard players operation #bid_order sgs_ctx %= #bid_three sgs_ctx
data modify storage sanguosha:runtime frame set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order = #bid_order sgs_ctx store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["斗地主叫分：查看自己的备选武将后选择；只能叫比当前最高分更高的分数。最高3分。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"ddz_bid","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ddz.bid_next.text_001","fallback":"斗地主叫分：查看自己的备选武将后选择；只能叫比当前最高分更高的分数。最高3分。","color":"yellow"},"accept":"sanguosha:ddz/bid_accept","reject":"sanguosha:ddz/bid_pass"}
function sanguosha:prompt/open
