scoreboard players operation #table ll_ctx = @s ct_id
# 原中文：["[情书] 需要2～6人；四人桌最多4人。"]
execute as @a[tag=ct.player] if score @s ct_id = #table ll_ctx run tellraw @s {"translate":"fimel_card.game.17.love_letter.game.bad_count.text_001","fallback":"[情书] 需要2～6人；四人桌最多4人。",color:"yellow"}
function love_letter:log {text:"拒绝开局：人数或桌型不符合情书要求"}
return fail
