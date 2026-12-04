function liars_holdem:log {text:"管理员中止赌命德州扑克"}
scoreboard players operation #ctx_id lh_ctx = @s lh_id
# 原中文：["[赌命德州扑克] ","本场游戏已被管理员中止。"]
execute as @a[tag=lh.player] if score @s lh_id = #ctx_id lh_ctx run tellraw @s [{"translate":"fimel_card.game.02.liars_holdem.game.abort.text_001","fallback":"[赌命德州扑克] ",color:'red'},{"translate":"fimel_card.game.02.liars_holdem.game.abort.text_002","fallback":"本场游戏已被管理员中止。",color:'yellow'}]
function liars_holdem:game/cleanup
