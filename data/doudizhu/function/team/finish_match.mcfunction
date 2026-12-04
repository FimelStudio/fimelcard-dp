function doudizhu:team/totals
# 原中文：["橙队获胜！"]
execute if score @s dd_team_one > @s dd_team_two run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.team.finish_match.text_001","fallback":"橙队获胜！",color:"gold",bold:true}
# 原中文：["青队获胜！"]
execute if score @s dd_team_two > @s dd_team_one run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.team.finish_match.text_002","fallback":"青队获胜！",color:"aqua",bold:true}
# 原中文：["两队同分，平局。"]
execute if score @s dd_team_one = @s dd_team_two run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.team.finish_match.text_003","fallback":"两队同分，平局。",color:"yellow"}
# 原中文：["橙队获胜"]
execute if score @s dd_team_one > @s dd_team_two run function doudizhu:team/result_title {team:1,title:{"translate":"fimel_card.game.10.doudizhu.team.finish_match.text_004","fallback":"橙队获胜",color:"gold",bold:true}}
# 原中文：["青队获胜"]
execute if score @s dd_team_two > @s dd_team_one run function doudizhu:team/result_title {team:2,title:{"translate":"fimel_card.game.10.doudizhu.team.finish_match.text_005","fallback":"青队获胜",color:"aqua",bold:true}}
# 原中文：["平局"]
execute if score @s dd_team_one = @s dd_team_two run function cardtable:game/result/title {audience:"@a[tag=dd.audience]",title:{"translate":"fimel_card.game.10.doudizhu.team.finish_match.text_006","fallback":"平局",color:"yellow",bold:true},subtitle:{text:""}}
function doudizhu:game/abort
