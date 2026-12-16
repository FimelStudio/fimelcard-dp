scoreboard players set @s dd_autopass -1
scoreboard players set @s dd_hint 0
function doudizhu:input/sync
function doudizhu:player/audience
scoreboard players set @s dd_bot_timer 0
scoreboard players operation #turn dd_ctx = @s dd_turn
function doudizhu:clock/reset
scoreboard players operation #phase dd_ctx = @s dd_state
scoreboard players operation #bidmode dd_ctx = @s dd_bidmode
# 原中文：["轮到 "," 叫分。按Q打开选择。"]
execute as @e[tag=dd.actors] if score @s dd_seat = #turn dd_ctx if score #phase dd_ctx matches 2 unless score #bidmode dd_ctx matches 1..2 run tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.round.announce.text_001","fallback":"轮到 ",color:"gray"},{selector:"@s",color:"yellow"},{"translate":"fimel_card.game.10.doudizhu.round.announce.text_002","fallback":" 叫分。按%1$s打开选择。","with":[{"keybind":"key.drop"}],color:"gray"}]
# 原中文：["轮到 "," 出牌。按Q打开手牌。"]
execute as @a[tag=dd.audience] if score @s dd_seat = #turn dd_ctx if score #phase dd_ctx matches 3 run tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.round.announce.text_001","fallback":"轮到 ",color:"gray"},{selector:"@s",color:"yellow"},{"translate":"fimel_card.game.10.doudizhu.round.announce.text_003","fallback":" 出牌。按%1$s打开手牌。","with":[{"keybind":"key.drop"}],color:"gray"}]
# 原中文：["轮到 "," 操作，按Q打开选择。"]
execute if score #phase dd_ctx matches 2 if score #bidmode dd_ctx matches 1 as @e[tag=dd.actors] if score @s dd_seat = #turn dd_ctx run tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.round.announce.text_001","fallback":"轮到 ",color:"gray"},{selector:"@s",color:"yellow"},{"translate":"fimel_card.game.10.doudizhu.round.announce.text_004","fallback":" 操作，按%1$s打开选择。","with":[{"keybind":"key.drop"}],color:"gray"}]
# 原中文：["手速制开始！前2秒叫地主×4，超过2秒至5秒×2，超过5秒至15秒×1；超时无人叫则重发。按Q打开面板，人机将在3秒后参与。"]
execute if score #phase dd_ctx matches 2 if score #bidmode dd_ctx matches 2 run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.round.announce.text_005","fallback":"手速制开始！前2秒叫地主×4，超过2秒至5秒×2，超过5秒至15秒×1；超时无人叫则重发。按%1$s打开面板，人机将在3秒后参与。","with":[{"keybind":"key.drop"}],color:"gold"}
tag @a[tag=dd.audience] remove dd.audience
tag @e[tag=dd.actors] remove dd.actors
