# 原中文：["[卡坦岛] "," 达到 10 分，获得胜利！"]
$tellraw @a[tag=ca.audience] [{"translate":"fimel_card.game.21.catan.game.winner_announce.text_003","fallback":"[卡坦岛] ",color:"gold"},{nbt:"data.catan.p$(winner).name",entity:"@s",interpret:true},{"translate":"fimel_card.game.21.catan.game.winner_announce.text_001","fallback":" 达到 10 分，获得胜利！",color:"gold"}]
# 原中文：["最终胜利者"]
$function cardtable:game/result/title {audience:"@a[tag=ca.audience]",title:{"translate":"fimel_card.game.21.catan.game.winner_announce.text_002","fallback":"最终胜利者",color:"gold",bold:true},subtitle:{nbt:"data.catan.p$(winner).name",entity:"@s",interpret:true}}
