execute if score @s gd_state matches 5 run return 0
scoreboard players set @s gd_state 5
scoreboard players set @s gd_timer 120
scoreboard players operation #match gd_ctx = @s gd_matchwin
# 原中文：["[掼蛋] 固定副数结束，双方级数相同，本场平局。"]
execute if score #match gd_ctx matches 2 run tellraw @a[tag=gd.audience] {"translate":"fimel_card.game.18.guandan.round.match_over.text_001","fallback":"[掼蛋] 固定副数结束，双方级数相同，本场平局。",color:"gold"}
# 原中文：["[掼蛋] 本场胜者：第","队！"]
execute if score #match gd_ctx matches 0..1 run tellraw @a[tag=gd.audience] [{"translate":"fimel_card.game.18.guandan.round.match_over.text_002","fallback":"[掼蛋] 本场胜者：第",color:"gold"},{score:{name:"@s",objective:"gd_matchwin"}},{"translate":"fimel_card.game.18.guandan.round.match_over.text_003","fallback":"队！"}]
data modify storage cardtable:result names set value {text:"",extra:[]}
execute as @e[tag=gd.board] if score @s gd_team = #match gd_ctx run function guandan:round/winner
# 原中文：["平局"]
execute if score #match gd_ctx matches 2 run function cardtable:game/result/title {audience:"@a[tag=gd.audience]",title:{"translate":"fimel_card.game.18.guandan.round.match_over.text_004","fallback":"平局",color:"yellow",bold:true},subtitle:{text:""}}
# 原中文：["第","队获胜"]
execute if score #match gd_ctx matches 0..1 run function cardtable:game/result/title {audience:"@a[tag=gd.audience]",title:[{"translate":"fimel_card.game.18.guandan.round.match_over.text_005","fallback":"第",color:"gold",bold:true},{score:{name:"@s",objective:"gd_matchwin"},color:"gold",bold:true},{"translate":"fimel_card.game.18.guandan.round.match_over.text_006","fallback":"队获胜",color:"gold",bold:true}],subtitle:{nbt:"names",storage:"cardtable:result",interpret:true}}
function guandan:sound/end
function guandan:log {text:"掼蛋整场结束，锁定结算并等待返回大厅"}
