# 原中文：[" 已失去全部卡牌，淘汰出局。"]
tellraw @a[tag=sk.audience] [{selector:"@s"},{"translate":"fimel_card.game.09.skull.player.eliminate.text_001","fallback":" 已失去全部卡牌，淘汰出局。",color:"red"}]
function skull:player/clear_state
function cardtable:seat/remove_player
