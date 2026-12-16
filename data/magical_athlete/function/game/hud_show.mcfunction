# 原中文：["[胡闹运动会] 轮到 "," 选角，请用紫色染料Q选择。"]
$execute if score @s ma_state matches 1 run tellraw @a[tag=ma.audience] [{"translate":"fimel_card.game.23.magical_athlete.game.hud_show.text_001","fallback":"[胡闹运动会] 轮到 ",color:"gold"},{nbt:"data.magical_athlete.p$(turn).name",entity:"@s",interpret:true},{"translate":"fimel_card.game.23.magical_athlete.game.hud_show.text_002","fallback":" 选角，请用紫色染料%1$s选择。","with":[{"keybind":"key.drop"}],color:"yellow"}]
# 原中文：["[胡闹运动会] 请各队用紫色染料Q选择本场出场选手。"]
execute if score @s ma_state matches 2 run tellraw @a[tag=ma.audience] {"translate":"fimel_card.game.23.magical_athlete.game.hud_show.text_003","fallback":"[胡闹运动会] 请各队用紫色染料%1$s选择本场出场选手。","with":[{"keybind":"key.drop"}],color:"yellow"}
# 原中文：["[胡闹运动会] 第$(round)场，轮到 "," 行动：骰子Q开始，接受/重掷/技能使用快捷栏选项Q确认。"]
$execute if score @s ma_state matches 3 if score @s ma_pending matches 0 run tellraw @a[tag=ma.audience] [{"translate":"fimel_card.game.23.magical_athlete.game.hud_show.text_004","fallback":"[胡闹运动会] 第%1$s场，轮到 ","with":[{"translate":"$(round)","fallback":"$(round)"}],color:"gold"},{nbt:"data.magical_athlete.p$(turn).name",entity:"@s",interpret:true},{"translate":"fimel_card.game.23.magical_athlete.game.hud_show.text_005","fallback":" 行动：骰子%1$s开始，接受/重掷/技能使用快捷栏选项%1$s确认。","with":[{"keybind":"key.drop"}],color:"yellow"}]
# 原中文：["[胡闹运动会] 本场结束，请用紫色染料Q确认进入下一场。"]
execute if score @s ma_state matches 4 run tellraw @a[tag=ma.audience] {"translate":"fimel_card.game.23.magical_athlete.game.hud_show.text_006","fallback":"[胡闹运动会] 本场结束，请用紫色染料%1$s确认进入下一场。","with":[{"keybind":"key.drop"}],color:"gold"}
