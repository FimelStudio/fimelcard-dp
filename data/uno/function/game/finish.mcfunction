execute unless entity @s[tag=un.controller] run return fail
function uno:system/context
scoreboard players set #u_best un_ctx -1
execute as @e[tag=un.audience] if score @s un_score > #u_best un_ctx run scoreboard players operation #u_best un_ctx = @s un_score
# 原中文：["[UNO] 本场结束，最高总分 "]
tellraw @a[tag=un.audience] [{"translate":"fimel_card.game.11.uno.game.finish.text_001","fallback":"[UNO] 本场结束，最高总分 ",color:'gold'},{score:{name:'#u_best',objective:'un_ctx'},color:'yellow'},{text:'。'}]
scoreboard players operation #u_winner un_ctx = @s un_winner
# 原中文：["本场胜者："]
execute if score @s un_mode matches 0 as @a[tag=un.audience] if score @s un_seat = #u_winner un_ctx run tellraw @a[tag=un.audience] [{"translate":"fimel_card.game.11.uno.game.finish.text_002","fallback":"本场胜者：",color:'gold'},{selector:'@s',color:'aqua'}]
# 原中文：["本场胜者："]
execute unless score @s un_mode matches 0 as @a[tag=un.audience] if score @s un_score = #u_best un_ctx run tellraw @a[tag=un.audience] [{"translate":"fimel_card.game.11.uno.game.finish.text_002","fallback":"本场胜者：",color:'gold'},{selector:'@s',color:'aqua'}]
# 原中文：[" 分"]
execute as @a[tag=un.audience] run tellraw @a[tag=un.audience] [{selector:'@s',color:'aqua'},{text:'：'},{score:{name:'@s',objective:'un_score'},color:'yellow'},{"translate":"fimel_card.game.11.uno.game.finish.text_003","fallback":" 分"}]
tag @a[tag=ct.final_winner] remove ct.final_winner
execute if score @s un_mode matches 0 as @a[tag=un.audience] if score @s un_seat = #u_winner un_ctx run tag @s add ct.final_winner
execute unless score @s un_mode matches 0 as @a[tag=un.audience] if score @s un_score = #u_best un_ctx run tag @s add ct.final_winner
# 原中文：["最终胜利者"]
execute if entity @a[tag=ct.final_winner] run function cardtable:game/result/title {audience:"@a[tag=un.audience]",title:{"translate":"fimel_card.game.11.uno.game.finish.text_004","fallback":"最终胜利者",color:"gold",bold:true},subtitle:{selector:"@a[tag=ct.final_winner]"}}
tag @a[tag=ct.final_winner] remove ct.final_winner
function uno:log {text:"完成整场结算，返回大厅"}
function uno:game/cleanup
