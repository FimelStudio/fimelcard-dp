# 原中文：["获胜：","分，","张开发卡"]
$tellraw @a[tag=sp.audience] [{"translate":"fimel_card.game.22.splendor.game.announce.text_001","fallback":"获胜：",color:"gold"},{nbt:"data.splendor.p$(side).name",entity:"@s",interpret:true},{text:" · ",color:"gray"},{nbt:"data.splendor.p$(side).vp",entity:"@s"},{"translate":"fimel_card.game.22.splendor.game.announce.text_002","fallback":"分，",color:"gray"},{nbt:"data.splendor.p$(side).card_count",entity:"@s"},{"translate":"fimel_card.game.22.splendor.game.announce.text_003","fallback":"张开发卡",color:"gray"}]
$function cardtable:game/result/append_name {path:"data.splendor.p$(side).name"}
$execute as @a[tag=sp.audience,scores={sp_side=$(side)}] at @s run function splendor:game/firework
