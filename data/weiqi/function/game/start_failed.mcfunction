function weiqi:system/context
# 原中文：["[围棋] 座椅骑乘失败，请重新入座后开始。"]
tellraw @a[tag=go.audience] {"translate":"fimel_card.game.20.weiqi.game.start_failed.text_001","fallback":"[围棋] 座椅骑乘失败，请重新入座后开始。", "color": "red"}
execute as @a[tag=go.audience] run function weiqi:player/clear_state
