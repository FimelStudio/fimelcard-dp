function doudizhu:player/audience
scoreboard players set @e[tag=dd.actors] dd_team 2
function doudizhu:team/assign_fixed
# 原中文：["橙队 "]
execute as @e[tag=dd.actors,scores={dd_team=1}] run tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.team.assign.text_001","fallback":"橙队 ",color:"gold",bold:true},{selector:"@s",color:"gold"}]
# 原中文：["青队 "]
execute as @e[tag=dd.actors,scores={dd_team=2}] run tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.team.assign.text_002","fallback":"青队 ",color:"aqua",bold:true},{selector:"@s",color:"aqua"}]
