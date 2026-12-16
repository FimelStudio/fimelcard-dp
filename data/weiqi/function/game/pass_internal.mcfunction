function weiqi:system/context
function weiqi:engine/pass
function weiqi:game/clear_requests
function weiqi:sound/pass
# 原中文：["[围棋] 黑方停一手。"]
execute if score @s go_turn matches -1 run tellraw @a[tag=go.audience] {"translate":"fimel_card.game.20.weiqi.game.pass_internal.text_001","fallback":"[围棋] 黑方停一手。",color:"yellow"}
# 原中文：["[围棋] 白方停一手。"]
execute if score @s go_turn matches 1 run tellraw @a[tag=go.audience] {"translate":"fimel_card.game.20.weiqi.game.pass_internal.text_002","fallback":"[围棋] 白方停一手。",color:"yellow"}
execute if score @s go_passes matches 2.. run return run function weiqi:game/start_scoring
function weiqi:clock/update
function weiqi:ui/refresh
