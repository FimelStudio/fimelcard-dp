# 原中文：["结束游戏"]
execute as @e[type=minecraft:text_display,tag=ct.vote] if score @s ct_id = #vote_table ct_ctx run data modify entity @s text set value {"translate":"fimel_card.common.cardtable.vote.update_text.text_001","fallback":"结束游戏",color:"red"}
