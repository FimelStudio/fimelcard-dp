scoreboard players set #minus_one dd_ctx -1
scoreboard players operation #blue_points dd_ctx = #pair_points dd_ctx
scoreboard players operation #blue_points dd_ctx *= #minus_one dd_ctx
# 原中文：["蓝队本副得 "," 分。"]
tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.duplicate.announce_blue.text_001","fallback":"蓝队本副得 ",color:"blue"},{score:{name:"#blue_points",objective:"dd_ctx"}},{"translate":"fimel_card.game.10.doudizhu.duplicate.announce_blue.text_002","fallback":" 分。"}]
