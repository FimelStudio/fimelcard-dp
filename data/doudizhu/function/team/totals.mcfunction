function doudizhu:team/migrate_score
# 原中文：["橙队累计 ","　青队累计 "]
tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.team.totals.text_001","fallback":"橙队累计 ",color:"gold",bold:true},{score:{name:"@s",objective:"dd_team_one"},color:"gold"},{"translate":"fimel_card.game.10.doudizhu.team.totals.text_002","fallback":"　青队累计 ",color:"aqua",bold:true},{score:{name:"@s",objective:"dd_team_two"},color:"aqua"}]
