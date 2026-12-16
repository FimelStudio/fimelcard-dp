# 原中文：["[情书] 本场胜者："," 好感。"]
tellraw @a[tag=ll.audience] [{"translate":"fimel_card.game.17.love_letter.game.match_winner.text_001","fallback":"[情书] 本场胜者：",color:"gold"},{nbt:"data.ll_name",entity:"@s",interpret:true,color:"aqua"},{text:" · "},{score:{name:"@s",objective:"ll_points"}},{"translate":"fimel_card.game.17.love_letter.game.match_winner.text_002","fallback":" 好感。"}]
function cardtable:game/result/append_name {path:"data.ll_name"}
scoreboard players operation #victory_seat ll_ctx = @s ll_seat
execute as @a[tag=ll.audience] if score @s ll_seat = #victory_seat ll_ctx at @s run function love_letter:game/firework
