# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function chess:input/context
execute unless entity @s[tag=ch.actor] run return 0
execute unless entity @e[tag=ch.current,scores={ch_state=3},limit=1] run return 0
execute unless score @s ch_side = @e[tag=ch.current,limit=1] ch_turn run return 0
function chess:ui/begin
# 原中文：["升变为后"]
function chess:ui/button {code:10,label:{"translate":"fimel_card.game.12.chess.ui.promotion.label_001","fallback":"升变为后"},color:"gold"}
# 原中文：["升变为车"]
function chess:ui/button {code:11,label:{"translate":"fimel_card.game.12.chess.ui.promotion.label_002","fallback":"升变为车"},color:"white"}
# 原中文：["升变为象"]
function chess:ui/button {code:12,label:{"translate":"fimel_card.game.12.chess.ui.promotion.label_003","fallback":"升变为象"},color:"white"}
# 原中文：["升变为马"]
function chess:ui/button {code:13,label:{"translate":"fimel_card.game.12.chess.ui.promotion.label_004","fallback":"升变为马"},color:"white"}
# 原中文：["认输"]
function chess:ui/button {code:9,label:{"translate":"fimel_card.game.12.chess.ui.promotion.label_005","fallback":"认输"},color:"red"}
function chess:ui/promotion_show with storage chess:ui
tag @a[tag=ch.actor] remove ch.actor
