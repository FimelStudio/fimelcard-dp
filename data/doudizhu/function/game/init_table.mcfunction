execute unless score @s dd_fastpass matches 0..1 run scoreboard players set @s dd_fastpass 1
execute unless score @s dd_double matches 0..1 run scoreboard players set @s dd_double 0
# 设置保存在控制器上，切换游戏和结束比赛不清除。
execute unless score @s dd_mode matches 0..2 run scoreboard players set @s dd_mode 0
execute unless score @s dd_max matches 1..32 run scoreboard players set @s dd_max 1

execute unless score @s dd_audio matches 0..1 run scoreboard players set @s dd_audio 1

execute unless score @s dd_bidmode matches 0..2 run scoreboard players set @s dd_bidmode 0
# 从旧牌桌迁移原叫地主设置。开局时再将设置复制到本场的叫地主模式。
execute unless score @s dd_classic_bid matches 0..2 run scoreboard players operation @s dd_classic_bid = @s dd_bidmode
execute unless score @s dd_scoring matches 0..1 run scoreboard players set @s dd_scoring 0

execute unless score @s dd_counts matches 0..1 run scoreboard players set @s dd_counts 1

execute unless score @s dd_counter matches 0..1 run scoreboard players set @s dd_counter 0

execute unless score @s dd_noshuffle matches 0..1 run scoreboard players set @s dd_noshuffle 0
execute unless score @s dd_hide_score matches 0..1 run scoreboard players set @s dd_hide_score 0
execute unless score @s dd_turn_limit matches 0 unless score @s dd_turn_limit matches 30 unless score @s dd_turn_limit matches 60 unless score @s dd_turn_limit matches 90 unless score @s dd_turn_limit matches 120 run scoreboard players set @s dd_turn_limit 0
