scoreboard players set @s it_used 2
function ito:game/history
scoreboard players operation #revealed_owner it_ctx = @s it_owner
scoreboard players operation #revealed_number it_ctx = @s it_number
# 原中文：["[命悬一线] "," 打出了 ["]
execute as @a[tag=it.audience] if score @s it_seat = #revealed_owner it_ctx run tellraw @a[tag=it.audience] [{"translate":"fimel_card.game.19.ito.game.reveal.text_001","fallback":"[命悬一线] ",color:"gold"},{selector:"@s"},{"translate":"fimel_card.game.19.ito.game.reveal.text_002","fallback":" 打出了 [",color:"white"},{score:{name:"#revealed_number",objective:"it_ctx"},color:"gold"},{text:"]",color:"white"}]
