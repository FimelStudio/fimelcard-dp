# 根据颜色与数字写入统一牌面定义；颜色1至6依次为白、红、蓝、黄、绿、彩色
scoreboard players operation #def hb_ctx = @s hb_color
scoreboard players remove #def hb_ctx 1
scoreboard players set #five hb_ctx 5
scoreboard players operation #def hb_ctx *= #five hb_ctx
scoreboard players operation #def hb_ctx += @s hb_rank

# 原中文：["白色1"]
execute if score #def hb_ctx matches 1 run data modify storage hanabi:card def set value {color:1,rank:1,model:"card:hanabi/w_1",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_001","fallback":"白色1"},glyph:"\uE101",color_glyph:"\uE011",rank_glyph:"\uE021"}
# 原中文：["白色2"]
execute if score #def hb_ctx matches 2 run data modify storage hanabi:card def set value {color:1,rank:2,model:"card:hanabi/w_2",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_002","fallback":"白色2"},glyph:"\uE102",color_glyph:"\uE011",rank_glyph:"\uE022"}
# 原中文：["白色3"]
execute if score #def hb_ctx matches 3 run data modify storage hanabi:card def set value {color:1,rank:3,model:"card:hanabi/w_3",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_003","fallback":"白色3"},glyph:"\uE103",color_glyph:"\uE011",rank_glyph:"\uE023"}
# 原中文：["白色4"]
execute if score #def hb_ctx matches 4 run data modify storage hanabi:card def set value {color:1,rank:4,model:"card:hanabi/w_4",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_004","fallback":"白色4"},glyph:"\uE104",color_glyph:"\uE011",rank_glyph:"\uE024"}
# 原中文：["白色5"]
execute if score #def hb_ctx matches 5 run data modify storage hanabi:card def set value {color:1,rank:5,model:"card:hanabi/w_5",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_005","fallback":"白色5"},glyph:"\uE105",color_glyph:"\uE011",rank_glyph:"\uE025"}

# 原中文：["红色1"]
execute if score #def hb_ctx matches 6 run data modify storage hanabi:card def set value {color:2,rank:1,model:"card:hanabi/r_1",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_006","fallback":"红色1"},glyph:"\uE201",color_glyph:"\uE012",rank_glyph:"\uE021"}
# 原中文：["红色2"]
execute if score #def hb_ctx matches 7 run data modify storage hanabi:card def set value {color:2,rank:2,model:"card:hanabi/r_2",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_007","fallback":"红色2"},glyph:"\uE202",color_glyph:"\uE012",rank_glyph:"\uE022"}
# 原中文：["红色3"]
execute if score #def hb_ctx matches 8 run data modify storage hanabi:card def set value {color:2,rank:3,model:"card:hanabi/r_3",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_008","fallback":"红色3"},glyph:"\uE203",color_glyph:"\uE012",rank_glyph:"\uE023"}
# 原中文：["红色4"]
execute if score #def hb_ctx matches 9 run data modify storage hanabi:card def set value {color:2,rank:4,model:"card:hanabi/r_4",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_009","fallback":"红色4"},glyph:"\uE204",color_glyph:"\uE012",rank_glyph:"\uE024"}
# 原中文：["红色5"]
execute if score #def hb_ctx matches 10 run data modify storage hanabi:card def set value {color:2,rank:5,model:"card:hanabi/r_5",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_010","fallback":"红色5"},glyph:"\uE205",color_glyph:"\uE012",rank_glyph:"\uE025"}

# 原中文：["蓝色1"]
execute if score #def hb_ctx matches 11 run data modify storage hanabi:card def set value {color:3,rank:1,model:"card:hanabi/b_1",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_011","fallback":"蓝色1"},glyph:"\uE301",color_glyph:"\uE013",rank_glyph:"\uE021"}
# 原中文：["蓝色2"]
execute if score #def hb_ctx matches 12 run data modify storage hanabi:card def set value {color:3,rank:2,model:"card:hanabi/b_2",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_012","fallback":"蓝色2"},glyph:"\uE302",color_glyph:"\uE013",rank_glyph:"\uE022"}
# 原中文：["蓝色3"]
execute if score #def hb_ctx matches 13 run data modify storage hanabi:card def set value {color:3,rank:3,model:"card:hanabi/b_3",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_013","fallback":"蓝色3"},glyph:"\uE303",color_glyph:"\uE013",rank_glyph:"\uE023"}
# 原中文：["蓝色4"]
execute if score #def hb_ctx matches 14 run data modify storage hanabi:card def set value {color:3,rank:4,model:"card:hanabi/b_4",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_014","fallback":"蓝色4"},glyph:"\uE304",color_glyph:"\uE013",rank_glyph:"\uE024"}
# 原中文：["蓝色5"]
execute if score #def hb_ctx matches 15 run data modify storage hanabi:card def set value {color:3,rank:5,model:"card:hanabi/b_5",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_015","fallback":"蓝色5"},glyph:"\uE305",color_glyph:"\uE013",rank_glyph:"\uE025"}

# 原中文：["黄色1"]
execute if score #def hb_ctx matches 16 run data modify storage hanabi:card def set value {color:4,rank:1,model:"card:hanabi/y_1",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_016","fallback":"黄色1"},glyph:"\uE401",color_glyph:"\uE014",rank_glyph:"\uE021"}
# 原中文：["黄色2"]
execute if score #def hb_ctx matches 17 run data modify storage hanabi:card def set value {color:4,rank:2,model:"card:hanabi/y_2",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_017","fallback":"黄色2"},glyph:"\uE402",color_glyph:"\uE014",rank_glyph:"\uE022"}
# 原中文：["黄色3"]
execute if score #def hb_ctx matches 18 run data modify storage hanabi:card def set value {color:4,rank:3,model:"card:hanabi/y_3",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_018","fallback":"黄色3"},glyph:"\uE403",color_glyph:"\uE014",rank_glyph:"\uE023"}
# 原中文：["黄色4"]
execute if score #def hb_ctx matches 19 run data modify storage hanabi:card def set value {color:4,rank:4,model:"card:hanabi/y_4",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_019","fallback":"黄色4"},glyph:"\uE404",color_glyph:"\uE014",rank_glyph:"\uE024"}
# 原中文：["黄色5"]
execute if score #def hb_ctx matches 20 run data modify storage hanabi:card def set value {color:4,rank:5,model:"card:hanabi/y_5",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_020","fallback":"黄色5"},glyph:"\uE405",color_glyph:"\uE014",rank_glyph:"\uE025"}

# 原中文：["绿色1"]
execute if score #def hb_ctx matches 21 run data modify storage hanabi:card def set value {color:5,rank:1,model:"card:hanabi/g_1",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_021","fallback":"绿色1"},glyph:"\uE501",color_glyph:"\uE015",rank_glyph:"\uE021"}
# 原中文：["绿色2"]
execute if score #def hb_ctx matches 22 run data modify storage hanabi:card def set value {color:5,rank:2,model:"card:hanabi/g_2",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_022","fallback":"绿色2"},glyph:"\uE502",color_glyph:"\uE015",rank_glyph:"\uE022"}
# 原中文：["绿色3"]
execute if score #def hb_ctx matches 23 run data modify storage hanabi:card def set value {color:5,rank:3,model:"card:hanabi/g_3",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_023","fallback":"绿色3"},glyph:"\uE503",color_glyph:"\uE015",rank_glyph:"\uE023"}
# 原中文：["绿色4"]
execute if score #def hb_ctx matches 24 run data modify storage hanabi:card def set value {color:5,rank:4,model:"card:hanabi/g_4",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_024","fallback":"绿色4"},glyph:"\uE504",color_glyph:"\uE015",rank_glyph:"\uE024"}
# 原中文：["绿色5"]
execute if score #def hb_ctx matches 25 run data modify storage hanabi:card def set value {color:5,rank:5,model:"card:hanabi/g_5",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_025","fallback":"绿色5"},glyph:"\uE505",color_glyph:"\uE015",rank_glyph:"\uE025"}

# 原中文：["彩色1"]
execute if score #def hb_ctx matches 26 run data modify storage hanabi:card def set value {color:6,rank:1,model:"card:hanabi/m_1",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_026","fallback":"彩色1"},glyph:"\uE601",color_glyph:"\uE016",rank_glyph:"\uE021"}
# 原中文：["彩色2"]
execute if score #def hb_ctx matches 27 run data modify storage hanabi:card def set value {color:6,rank:2,model:"card:hanabi/m_2",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_027","fallback":"彩色2"},glyph:"\uE602",color_glyph:"\uE016",rank_glyph:"\uE022"}
# 原中文：["彩色3"]
execute if score #def hb_ctx matches 28 run data modify storage hanabi:card def set value {color:6,rank:3,model:"card:hanabi/m_3",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_028","fallback":"彩色3"},glyph:"\uE603",color_glyph:"\uE016",rank_glyph:"\uE023"}
# 原中文：["彩色4"]
execute if score #def hb_ctx matches 29 run data modify storage hanabi:card def set value {color:6,rank:4,model:"card:hanabi/m_4",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_029","fallback":"彩色4"},glyph:"\uE604",color_glyph:"\uE016",rank_glyph:"\uE024"}
# 原中文：["彩色5"]
execute if score #def hb_ctx matches 30 run data modify storage hanabi:card def set value {color:6,rank:5,model:"card:hanabi/m_5",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_030","fallback":"彩色5"},glyph:"\uE605",color_glyph:"\uE016",rank_glyph:"\uE025"}

# 本体道具牌覆盖颜色/数字定义；完整图片在所有公开视图中共用
# 原中文：["提示牌"]
execute if score @s hb_reward matches 1 run data modify storage hanabi:card def set value {color:0,rank:0,model:"card:hanabi/tool_hint",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_031","fallback":"提示牌"},glyph:"\uE701",color_glyph:"\uE701",rank_glyph:"\uE701"}
# 原中文：["恢复牌"]
execute if score @s hb_reward matches 2 run data modify storage hanabi:card def set value {color:0,rank:0,model:"card:hanabi/tool_restore",name:{"translate":"fimel_card.game.03.hanabi.card.load_definition.name_032","fallback":"恢复牌"},glyph:"\uE702",color_glyph:"\uE702",rank_glyph:"\uE702"}
