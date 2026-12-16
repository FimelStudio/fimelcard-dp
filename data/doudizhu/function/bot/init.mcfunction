tag @s add dd.actor
tag @s add dd.bot
scoreboard players operation @s dd_id = #ctx dd_ctx
$scoreboard players set @s dd_seat $(seat)
# 原中文：["人机$(seat)"]
$data modify entity @s CustomName set value {"translate":"fimel_card.game.10.doudizhu.bot.init.text_001","fallback":"人机%1$s","with":[{"translate":"$(seat)","fallback":"$(seat)"}],color:"aqua"}
scoreboard players set @s dd_plays 0
scoreboard players set @s dd_points 0
scoreboard players set @s dd_total 0
