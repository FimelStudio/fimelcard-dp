scoreboard players set @s cp_state 4
scoreboard players set @s cp_timer 100
function critical_point:input/clear_tools
function critical_point:player/mark_audience
# 原中文：["════════ 村民阵营获胜 ════════"]
tellraw @a[tag=cp.audience] [{"translate":"fimel_card.game.07.critical_point.game.finish_villagers.text_001","fallback":"════════ 村民阵营获胜 ════════",color:'green',bold:true}]
# 原中文：["狼人是："]
tellraw @a[tag=cp.audience] [{"translate":"fimel_card.game.07.critical_point.game.finish_villagers.text_002","fallback":"狼人是：",color:'gray'},{selector:'@a[tag=cp.wolf,tag=cp.audience,limit=1]',color:'dark_red',bold:true}]
# 原中文：["村民阵营获胜"]
function cardtable:game/result/title {audience:"@a[tag=cp.audience]",title:{"translate":"fimel_card.game.07.critical_point.game.finish_villagers.text_003","fallback":"村民阵营获胜",color:"green",bold:true},subtitle:{selector:"@a[tag=cp.audience,tag=!cp.wolf]",separator:{text:"、"}}}
tag @a[tag=cp.audience] remove cp.audience
