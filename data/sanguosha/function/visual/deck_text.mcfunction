# 原中文：["余牌 $(count)"]
$execute as @e[type=minecraft:text_display,tag=sgs.visual,scores={sgs_vid=3}] if score @s ct_id = #vis_table sgs_ctx run data modify entity @s text set value {"translate":"fimel_card.game.24.sanguosha.visual.deck_text.text_001","fallback":"余牌 %1$s","with":[{"translate":"$(count)","fallback":"$(count)"}],color:"gold",bold:true}
