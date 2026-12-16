scoreboard players operation #ctx cp_ctx = @s cp_id
scoreboard players set @s cp_state 1
execute as @a[tag=cp.player] if score @s cp_id = #ctx cp_ctx run scoreboard players set @s cp_play 0
execute as @a[tag=cp.player] if score @s cp_id = #ctx cp_ctx run scoreboard players set @s cp_locked 0
execute as @a[tag=cp.player] if score @s cp_id = #ctx cp_ctx run scoreboard players set @s cp_ready 0
execute as @a[tag=cp.player] if score @s cp_id = #ctx cp_ctx run function critical_point:player/stash_cards
execute as @a[tag=cp.player] if score @s cp_id = #ctx cp_ctx run function critical_point:input/give_signal_tools
function critical_point:player/mark_audience
# 原中文：["════ 第 "," 轮 ════"]
tellraw @a[tag=cp.audience] [{"translate":"fimel_card.game.07.critical_point.round.begin.text_001","fallback":"════ 第 ",color:'gold',bold:true},{score:{name:'@s',objective:'cp_round'},color:'gold'},{"translate":"fimel_card.game.07.critical_point.round.begin.text_002","fallback":" 轮 ════",color:'gold',bold:true}]
# 原中文：["请先按Q丢出黑色或白色染料，表示本轮倾向出偏大或偏小的牌；随后获得剩余数字牌，选一张按Q锁定。所有人锁定后才会统一公开。"]
tellraw @a[tag=cp.audience] [{"translate":"fimel_card.game.07.critical_point.round.begin.text_003","fallback":"请先按%1$s丢出黑色或白色染料，表示本轮倾向出偏大或偏小的牌；随后获得剩余数字牌，选一张按%1$s锁定。所有人锁定后才会统一公开。","with":[{"keybind":"key.drop"}],color:'yellow'}]
tag @a[tag=cp.audience] remove cp.audience
