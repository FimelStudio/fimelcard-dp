execute if data entity @s data.skull.finishing run return 0
function skull:player/audience
# 原中文：["最终胜利者"]
execute if entity @a[tag=sk.audience,scores={sk_wins=2..}] run function cardtable:game/result/title {audience:"@a[tag=sk.audience]",title:{"translate":"fimel_card.game.09.skull.game.finish.text_001","fallback":"最终胜利者",color:"gold",bold:true},subtitle:{selector:"@a[tag=sk.audience,scores={sk_wins=2..}]"}}
# 原中文：["最终胜利者"]
execute unless entity @a[tag=sk.audience,scores={sk_wins=2..}] if score @s sk_players matches 1 run function cardtable:game/result/title {audience:"@a[tag=sk.audience]",title:{"translate":"fimel_card.game.09.skull.game.finish.text_001","fallback":"最终胜利者",color:"gold",bold:true},subtitle:{selector:"@a[tag=sk.audience]"}}
# 原中文：["[骷髅牌] "," 累计成功两次，赢得本局！"]
execute as @a[tag=sk.audience,scores={sk_wins=2..}] run tellraw @a[tag=sk.audience] [{"translate":"fimel_card.game.09.skull.game.finish.text_004","fallback":"[骷髅牌] ",color:"gold"},{selector:"@s"},{"translate":"fimel_card.game.09.skull.game.finish.text_002","fallback":" 累计成功两次，赢得本局！",color:"green",bold:true}]
# 原中文：["[骷髅牌] "," 成为唯一仍有牌的玩家，赢得本局！"]
execute if score @s sk_players matches 1 as @a[tag=sk.audience] run tellraw @a[tag=sk.audience] [{"translate":"fimel_card.game.09.skull.game.finish.text_004","fallback":"[骷髅牌] ",color:"gold"},{selector:"@s"},{"translate":"fimel_card.game.09.skull.game.finish.text_003","fallback":" 成为唯一仍有牌的玩家，赢得本局！",color:"green",bold:true}]
function skull:log {text:"满足胜利条件，正常结束游戏"}
data modify entity @s data.skull.finishing set value 1b
scoreboard players set @s sk_state 6
scoreboard players set @s sk_timer 32
