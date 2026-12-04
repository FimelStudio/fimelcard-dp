# 根据执行者的lh_card把统一牌面定义写入临时storage
# id按黑桃、方块、红心、梅花各A至K连续编号；A在牌型计算中为14
# 原中文：["黑桃A"]
execute if score @s lh_card matches 1 run data modify storage liars_holdem:card def set value {id:1,rank:14,suit:1,model:"card:poker/c_a",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_001",glyph:"\u0101"}
# 原中文：["黑桃2"]
execute if score @s lh_card matches 2 run data modify storage liars_holdem:card def set value {id:2,rank:2,suit:1,model:"card:poker/c_2",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_002",glyph:"\u0102"}
# 原中文：["黑桃3"]
execute if score @s lh_card matches 3 run data modify storage liars_holdem:card def set value {id:3,rank:3,suit:1,model:"card:poker/c_3",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_003",glyph:"\u0103"}
# 原中文：["黑桃4"]
execute if score @s lh_card matches 4 run data modify storage liars_holdem:card def set value {id:4,rank:4,suit:1,model:"card:poker/c_4",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_004",glyph:"\u0104"}
# 原中文：["黑桃5"]
execute if score @s lh_card matches 5 run data modify storage liars_holdem:card def set value {id:5,rank:5,suit:1,model:"card:poker/c_5",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_005",glyph:"\u0105"}
# 原中文：["黑桃6"]
execute if score @s lh_card matches 6 run data modify storage liars_holdem:card def set value {id:6,rank:6,suit:1,model:"card:poker/c_6",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_006",glyph:"\u0106"}
# 原中文：["黑桃7"]
execute if score @s lh_card matches 7 run data modify storage liars_holdem:card def set value {id:7,rank:7,suit:1,model:"card:poker/c_7",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_007",glyph:"\u0107"}
# 原中文：["黑桃8"]
execute if score @s lh_card matches 8 run data modify storage liars_holdem:card def set value {id:8,rank:8,suit:1,model:"card:poker/c_8",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_008",glyph:"\u0108"}
# 原中文：["黑桃9"]
execute if score @s lh_card matches 9 run data modify storage liars_holdem:card def set value {id:9,rank:9,suit:1,model:"card:poker/c_9",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_009",glyph:"\u0109"}
# 原中文：["黑桃10"]
execute if score @s lh_card matches 10 run data modify storage liars_holdem:card def set value {id:10,rank:10,suit:1,model:"card:poker/c_10",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_010",glyph:"\u0110"}
# 原中文：["黑桃J"]
execute if score @s lh_card matches 11 run data modify storage liars_holdem:card def set value {id:11,rank:11,suit:1,model:"card:poker/c_j",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_011",glyph:"\u0111"}
# 原中文：["黑桃Q"]
execute if score @s lh_card matches 12 run data modify storage liars_holdem:card def set value {id:12,rank:12,suit:1,model:"card:poker/c_q",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_012",glyph:"\u0112"}
# 原中文：["黑桃K"]
execute if score @s lh_card matches 13 run data modify storage liars_holdem:card def set value {id:13,rank:13,suit:1,model:"card:poker/c_k",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_013",glyph:"\u0113"}

# 原中文：["方块A"]
execute if score @s lh_card matches 14 run data modify storage liars_holdem:card def set value {id:14,rank:14,suit:2,model:"card:poker/d_a",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_014",glyph:"\u0201"}
# 原中文：["方块2"]
execute if score @s lh_card matches 15 run data modify storage liars_holdem:card def set value {id:15,rank:2,suit:2,model:"card:poker/d_2",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_015",glyph:"\u0202"}
# 原中文：["方块3"]
execute if score @s lh_card matches 16 run data modify storage liars_holdem:card def set value {id:16,rank:3,suit:2,model:"card:poker/d_3",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_016",glyph:"\u0203"}
# 原中文：["方块4"]
execute if score @s lh_card matches 17 run data modify storage liars_holdem:card def set value {id:17,rank:4,suit:2,model:"card:poker/d_4",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_017",glyph:"\u0204"}
# 原中文：["方块5"]
execute if score @s lh_card matches 18 run data modify storage liars_holdem:card def set value {id:18,rank:5,suit:2,model:"card:poker/d_5",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_018",glyph:"\u0205"}
# 原中文：["方块6"]
execute if score @s lh_card matches 19 run data modify storage liars_holdem:card def set value {id:19,rank:6,suit:2,model:"card:poker/d_6",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_019",glyph:"\u0206"}
# 原中文：["方块7"]
execute if score @s lh_card matches 20 run data modify storage liars_holdem:card def set value {id:20,rank:7,suit:2,model:"card:poker/d_7",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_020",glyph:"\u0207"}
# 原中文：["方块8"]
execute if score @s lh_card matches 21 run data modify storage liars_holdem:card def set value {id:21,rank:8,suit:2,model:"card:poker/d_8",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_021",glyph:"\u0208"}
# 原中文：["方块9"]
execute if score @s lh_card matches 22 run data modify storage liars_holdem:card def set value {id:22,rank:9,suit:2,model:"card:poker/d_9",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_022",glyph:"\u0209"}
# 原中文：["方块10"]
execute if score @s lh_card matches 23 run data modify storage liars_holdem:card def set value {id:23,rank:10,suit:2,model:"card:poker/d_10",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_023",glyph:"\u0210"}
# 原中文：["方块J"]
execute if score @s lh_card matches 24 run data modify storage liars_holdem:card def set value {id:24,rank:11,suit:2,model:"card:poker/d_j",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_024",glyph:"\u0211"}
# 原中文：["方块Q"]
execute if score @s lh_card matches 25 run data modify storage liars_holdem:card def set value {id:25,rank:12,suit:2,model:"card:poker/d_q",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_025",glyph:"\u0212"}
# 原中文：["方块K"]
execute if score @s lh_card matches 26 run data modify storage liars_holdem:card def set value {id:26,rank:13,suit:2,model:"card:poker/d_k",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_026",glyph:"\u0213"}

# 原中文：["红心A"]
execute if score @s lh_card matches 27 run data modify storage liars_holdem:card def set value {id:27,rank:14,suit:3,model:"card:poker/h_a",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_027",glyph:"\u0301"}
# 原中文：["红心2"]
execute if score @s lh_card matches 28 run data modify storage liars_holdem:card def set value {id:28,rank:2,suit:3,model:"card:poker/h_2",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_028",glyph:"\u0302"}
# 原中文：["红心3"]
execute if score @s lh_card matches 29 run data modify storage liars_holdem:card def set value {id:29,rank:3,suit:3,model:"card:poker/h_3",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_029",glyph:"\u0303"}
# 原中文：["红心4"]
execute if score @s lh_card matches 30 run data modify storage liars_holdem:card def set value {id:30,rank:4,suit:3,model:"card:poker/h_4",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_030",glyph:"\u0304"}
# 原中文：["红心5"]
execute if score @s lh_card matches 31 run data modify storage liars_holdem:card def set value {id:31,rank:5,suit:3,model:"card:poker/h_5",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_031",glyph:"\u0305"}
# 原中文：["红心6"]
execute if score @s lh_card matches 32 run data modify storage liars_holdem:card def set value {id:32,rank:6,suit:3,model:"card:poker/h_6",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_032",glyph:"\u0306"}
# 原中文：["红心7"]
execute if score @s lh_card matches 33 run data modify storage liars_holdem:card def set value {id:33,rank:7,suit:3,model:"card:poker/h_7",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_033",glyph:"\u0307"}
# 原中文：["红心8"]
execute if score @s lh_card matches 34 run data modify storage liars_holdem:card def set value {id:34,rank:8,suit:3,model:"card:poker/h_8",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_034",glyph:"\u0308"}
# 原中文：["红心9"]
execute if score @s lh_card matches 35 run data modify storage liars_holdem:card def set value {id:35,rank:9,suit:3,model:"card:poker/h_9",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_035",glyph:"\u0309"}
# 原中文：["红心10"]
execute if score @s lh_card matches 36 run data modify storage liars_holdem:card def set value {id:36,rank:10,suit:3,model:"card:poker/h_10",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_036",glyph:"\u0310"}
# 原中文：["红心J"]
execute if score @s lh_card matches 37 run data modify storage liars_holdem:card def set value {id:37,rank:11,suit:3,model:"card:poker/h_j",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_037",glyph:"\u0311"}
# 原中文：["红心Q"]
execute if score @s lh_card matches 38 run data modify storage liars_holdem:card def set value {id:38,rank:12,suit:3,model:"card:poker/h_q",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_038",glyph:"\u0312"}
# 原中文：["红心K"]
execute if score @s lh_card matches 39 run data modify storage liars_holdem:card def set value {id:39,rank:13,suit:3,model:"card:poker/h_k",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_039",glyph:"\u0313"}

# 原中文：["梅花A"]
execute if score @s lh_card matches 40 run data modify storage liars_holdem:card def set value {id:40,rank:14,suit:4,model:"card:poker/s_a",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_040",glyph:"\u0401"}
# 原中文：["梅花2"]
execute if score @s lh_card matches 41 run data modify storage liars_holdem:card def set value {id:41,rank:2,suit:4,model:"card:poker/s_2",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_041",glyph:"\u0402"}
# 原中文：["梅花3"]
execute if score @s lh_card matches 42 run data modify storage liars_holdem:card def set value {id:42,rank:3,suit:4,model:"card:poker/s_3",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_042",glyph:"\u0403"}
# 原中文：["梅花4"]
execute if score @s lh_card matches 43 run data modify storage liars_holdem:card def set value {id:43,rank:4,suit:4,model:"card:poker/s_4",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_043",glyph:"\u0404"}
# 原中文：["梅花5"]
execute if score @s lh_card matches 44 run data modify storage liars_holdem:card def set value {id:44,rank:5,suit:4,model:"card:poker/s_5",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_044",glyph:"\u0405"}
# 原中文：["梅花6"]
execute if score @s lh_card matches 45 run data modify storage liars_holdem:card def set value {id:45,rank:6,suit:4,model:"card:poker/s_6",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_045",glyph:"\u0406"}
# 原中文：["梅花7"]
execute if score @s lh_card matches 46 run data modify storage liars_holdem:card def set value {id:46,rank:7,suit:4,model:"card:poker/s_7",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_046",glyph:"\u0407"}
# 原中文：["梅花8"]
execute if score @s lh_card matches 47 run data modify storage liars_holdem:card def set value {id:47,rank:8,suit:4,model:"card:poker/s_8",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_047",glyph:"\u0408"}
# 原中文：["梅花9"]
execute if score @s lh_card matches 48 run data modify storage liars_holdem:card def set value {id:48,rank:9,suit:4,model:"card:poker/s_9",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_048",glyph:"\u0409"}
# 原中文：["梅花10"]
execute if score @s lh_card matches 49 run data modify storage liars_holdem:card def set value {id:49,rank:10,suit:4,model:"card:poker/s_10",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_049",glyph:"\u0410"}
# 原中文：["梅花J"]
execute if score @s lh_card matches 50 run data modify storage liars_holdem:card def set value {id:50,rank:11,suit:4,model:"card:poker/s_j",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_050",glyph:"\u0411"}
# 原中文：["梅花Q"]
execute if score @s lh_card matches 51 run data modify storage liars_holdem:card def set value {id:51,rank:12,suit:4,model:"card:poker/s_q",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_051",glyph:"\u0412"}
# 原中文：["梅花K"]
execute if score @s lh_card matches 52 run data modify storage liars_holdem:card def set value {id:52,rank:13,suit:4,model:"card:poker/s_k",name:"fimel_card.game.02.liars_holdem.card.load_definition.name_052",glyph:"\u0413"}
