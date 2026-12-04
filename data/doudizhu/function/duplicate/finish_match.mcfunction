function doudizhu:duplicate/match_audience
function doudizhu:duplicate/totals
# 原中文：["红队获胜！"]
execute if score @s dd_team_one > @s dd_team_two run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.duplicate.finish_match.text_001","fallback":"红队获胜！",color:"red",bold:true}
# 原中文：["蓝队获胜！"]
execute if score @s dd_team_two > @s dd_team_one run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.duplicate.finish_match.text_002","fallback":"蓝队获胜！",color:"blue",bold:true}
# 原中文：["红队获胜"]
execute if score @s dd_team_one > @s dd_team_two run function doudizhu:team/result_title {team:1,title:{"translate":"fimel_card.game.10.doudizhu.duplicate.finish_match.text_003","fallback":"红队获胜",color:"red",bold:true}}
# 原中文：["蓝队获胜"]
execute if score @s dd_team_two > @s dd_team_one run function doudizhu:team/result_title {team:2,title:{"translate":"fimel_card.game.10.doudizhu.duplicate.finish_match.text_004","fallback":"蓝队获胜",color:"blue",bold:true}}
function doudizhu:game/abort
