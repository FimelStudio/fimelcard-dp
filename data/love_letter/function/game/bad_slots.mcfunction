# 原中文：["[情书] 请先腾空快捷栏第1、2格。"]
execute as @a[tag=ct.player] if score @s ct_id = #table ll_ctx run tellraw @s {"translate":"fimel_card.game.17.love_letter.game.bad_slots.text_001","fallback":"[情书] 请先腾空快捷栏第1、2格。",color:"yellow"}
return fail
