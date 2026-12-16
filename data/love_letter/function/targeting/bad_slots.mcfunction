# 原中文：["[情书] 头颅精准选择需要使用快捷栏，请先腾空全部9格。"]
execute as @a[tag=ct.player] if score @s ct_id = #table ll_ctx run tellraw @s {"translate":"fimel_card.game.17.love_letter.targeting.bad_slots.text_001","fallback":"[情书] 头颅精准选择需要使用快捷栏，请先腾空全部9格。",color:"yellow"}
return fail
