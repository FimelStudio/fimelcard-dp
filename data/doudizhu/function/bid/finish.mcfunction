execute if score @s dd_bid matches 0 if score @s dd_humans matches 4 run return run function doudizhu:game/washout
execute if score @s dd_bid matches 0 run return run function doudizhu:deal/start
function doudizhu:player/audience
execute if score @s dd_humans matches 4 run function doudizhu:team/replace
tag @e[tag=dd.bottom] remove dd.bottom
execute as @e[tag=dd.card,scores={dd_owner=0}] if score @s dd_id = #ctx dd_ctx run tag @s add dd.bottom
execute as @e[tag=dd.card,scores={dd_owner=0}] if score @s dd_id = #ctx dd_ctx run scoreboard players operation @s dd_owner = @e[tag=dd.current,limit=1] dd_lord
scoreboard players operation @s dd_turn = @s dd_lord
scoreboard players set @s dd_state 3
# 原中文：["地主：","。底牌已加入地主手牌。"]
execute as @e[tag=dd.actors] if score @s dd_seat = @e[tag=dd.current,limit=1] dd_lord run tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.bid.finish.text_001","fallback":"地主：",color:"gold"},{selector:"@s",color:"yellow"},{"translate":"fimel_card.game.10.doudizhu.bid.finish.text_002","fallback":"。底牌已加入地主手牌。",color:"gray"}]
tag @e[tag=dd.bottom] add dd.bottom_card
tag @e[tag=dd.hand] remove dd.hand
tag @e[tag=dd.bottom] add dd.hand
scoreboard players set @e[tag=dd.bottom] dd_selected 1
function doudizhu:hand/build_play
# 原中文：["底牌："]
tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.bid.finish.text_003","fallback":"底牌：",color:"gold"},{nbt:"played",storage:"doudizhu:ui",interpret:true}]
scoreboard players set @e[tag=dd.bottom] dd_selected 0
tag @e[tag=dd.bottom] remove dd.bottom
tag @e[tag=dd.hand] remove dd.hand
function doudizhu:double/begin
execute if score @s dd_state matches 5 run return 0
function doudizhu:round/announce
function doudizhu:system/refresh
