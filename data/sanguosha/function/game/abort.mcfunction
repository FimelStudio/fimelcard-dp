function sanguosha:system/context
# 原中文：["[三国杀] 本局已中止，返回大厅。"]
tellraw @a[tag=sgs.audience] {"translate":"fimel_card.game.24.sanguosha.game.abort.text_001","fallback":"[三国杀] 本局已中止，返回大厅。","color":"gold"}
function sanguosha:game/cleanup
