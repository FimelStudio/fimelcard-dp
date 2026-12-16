function doudizhu:visual/clear
function doudizhu:game/ensure_match
execute if score @s dd_humans matches 4 run function doudizhu:team/prepare_deal
function doudizhu:player/audience
tag @s remove dd.music_exciting
tag @s remove dd.low_cards_announced
execute unless score @s dd_audio matches 0 as @a[tag=dd.audience] run function doudizhu:music/start_normal
# 新一局或全不叫重发时清除旧出牌记录，累计分数保持。
data modify entity @s data.doudizhu set value {}
execute as @e[tag=dd.actors] run scoreboard players set @s dd_ai_shape 0
execute as @e[tag=dd.actors] run scoreboard players set @s dd_ai_pass 0
execute as @e[tag=dd.actors] run scoreboard players set @s dd_ai_chain 0
scoreboard players set @e[tag=dd.actors] dd_factor 1
scoreboard players set @e[tag=dd.actors] dd_dchosen 0
scoreboard players reset @a[tag=dd.audience] dd_double_pick
execute as @e[tag=dd.actors] run scoreboard players set @s dd_action 0
execute as @a[tag=dd.audience] run dialog clear @s
function doudizhu:deck/prepare
execute as @e[tag=dd.card] if score @s dd_id = #ctx dd_ctx run kill @s
scoreboard players set @s dd_void 0
scoreboard players set @s dd_state 1
scoreboard players set @s dd_timer 0
scoreboard players set @s dd_bid 0
scoreboard players set @s dd_bidcount 0
scoreboard players set @s dd_bidphase 0
scoreboard players set @s dd_firstcall 0
scoreboard players set @s dd_bidleft 0
execute as @e[tag=dd.actors] run scoreboard players set @s dd_eligible 0
scoreboard players set @s dd_lord 0
scoreboard players set @s dd_last 0
scoreboard players set @s dd_passes 0
scoreboard players set @s dd_type 0
scoreboard players set @s dd_mult 1
execute as @e[tag=dd.actors] run scoreboard players set @s dd_plays 0
function doudizhu:deck/create
tag @e[tag=dd.pool] remove dd.pool
execute as @e[tag=dd.card] if score @s dd_id = #ctx dd_ctx run tag @s add dd.pool
execute unless score @s dd_humans matches 4 run scoreboard players operation @s dd_turn = @e[tag=dd.actors,sort=random,limit=1] dd_seat
execute if score @s dd_humans matches 4 run scoreboard players operation @s dd_turn = @s dd_bidbye
execute if score @s dd_humans matches 4 run function doudizhu:round/select_next
execute unless score @s dd_lane matches 1..2 run function doudizhu:deck/order
execute if score @s dd_lane matches 1..2 run function doudizhu:duplicate/deal_hands
execute unless score @s dd_lane matches 1..2 as @e[tag=dd.actors] run function doudizhu:deal/hand
tag @e[tag=dd.pool] remove dd.pool
execute unless score @s dd_lane matches 2 run function cardtable:animation/deal/clear
execute unless score @s dd_lane matches 2 run function cardtable:animation/deal/box/spawn
# 原中文：["[斗地主] 第 "," 局：发牌中，每人17张，留3张底牌。"]
tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.deal.start.text_001","fallback":"[斗地主] 第 ",color:"gold"},{score:{name:"@s",objective:"dd_round"}},{text:" / "},{score:{name:"@s",objective:"dd_limit"}},{"translate":"fimel_card.game.10.doudizhu.deal.start.text_002","fallback":" 局：发牌中，每人17张，留3张底牌。"}]
# 原中文：[" 本局叫分轮空。"]
execute if score @s dd_humans matches 4 as @e[tag=dd.actor] if score @s dd_id = #ctx dd_ctx if score @s dd_seat = #out dd_ctx run tellraw @a[tag=dd.audience] [{selector:"@s",color:"yellow"},{"translate":"fimel_card.game.10.doudizhu.deal.start.text_003","fallback":" 本局叫分轮空。",color:"gray"}]
tag @a[tag=dd.audience] remove dd.audience
tag @e[tag=dd.actors] remove dd.actors
