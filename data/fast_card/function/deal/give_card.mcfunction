# 所有牌统一使用纸；Fast Card只设置牌面，飞行参数由cardtable公共动画模块写入
# 花色模型前缀：d=方块、c=黑桃、h=红心、s=梅花
tag @e[type=minecraft:item,tag=fc.new_dealt_card] remove fc.new_dealt_card
function cardtable:animation/deal/spawn_card
tag @e[type=minecraft:item,tag=ct.new_dealt_card,distance=..2,sort=nearest,limit=1] add fc.new_dealt_card

# 原中文：["黑桃10"]
execute if score @s fc_card matches 1 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/c_10",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_001","fallback":"黑桃10"},minecraft:custom_data={fast_card:{card:1b,id:1,rank:10,suit:"spade"}},minecraft:max_stack_size=1]
# 原中文：["红心10"]
execute if score @s fc_card matches 2 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/h_10",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_002","fallback":"红心10"},minecraft:custom_data={fast_card:{card:1b,id:2,rank:10,suit:"heart"}},minecraft:max_stack_size=1]
# 原中文：["梅花10"]
execute if score @s fc_card matches 3 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/s_10",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_003","fallback":"梅花10"},minecraft:custom_data={fast_card:{card:1b,id:3,rank:10,suit:"club"}},minecraft:max_stack_size=1]
# 原中文：["方块10"]
execute if score @s fc_card matches 4 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/d_10",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_004","fallback":"方块10"},minecraft:custom_data={fast_card:{card:1b,id:4,rank:10,suit:"diamond"}},minecraft:max_stack_size=1]
# 原中文：["黑桃J"]
execute if score @s fc_card matches 5 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/c_j",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_005","fallback":"黑桃J"},minecraft:custom_data={fast_card:{card:1b,id:5,rank:11,suit:"spade"}},minecraft:max_stack_size=1]
# 原中文：["红心J"]
execute if score @s fc_card matches 6 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/h_j",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_006","fallback":"红心J"},minecraft:custom_data={fast_card:{card:1b,id:6,rank:11,suit:"heart"}},minecraft:max_stack_size=1]
# 原中文：["梅花J"]
execute if score @s fc_card matches 7 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/s_j",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_007","fallback":"梅花J"},minecraft:custom_data={fast_card:{card:1b,id:7,rank:11,suit:"club"}},minecraft:max_stack_size=1]
# 原中文：["方块J"]
execute if score @s fc_card matches 8 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/d_j",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_008","fallback":"方块J"},minecraft:custom_data={fast_card:{card:1b,id:8,rank:11,suit:"diamond"}},minecraft:max_stack_size=1]
# 原中文：["黑桃Q"]
execute if score @s fc_card matches 9 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/c_q",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_009","fallback":"黑桃Q"},minecraft:custom_data={fast_card:{card:1b,id:9,rank:12,suit:"spade"}},minecraft:max_stack_size=1]
# 原中文：["红心Q"]
execute if score @s fc_card matches 10 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/h_q",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_010","fallback":"红心Q"},minecraft:custom_data={fast_card:{card:1b,id:10,rank:12,suit:"heart"}},minecraft:max_stack_size=1]
# 原中文：["梅花Q"]
execute if score @s fc_card matches 11 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/s_q",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_011","fallback":"梅花Q"},minecraft:custom_data={fast_card:{card:1b,id:11,rank:12,suit:"club"}},minecraft:max_stack_size=1]
# 原中文：["方块Q"]
execute if score @s fc_card matches 12 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/d_q",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_012","fallback":"方块Q"},minecraft:custom_data={fast_card:{card:1b,id:12,rank:12,suit:"diamond"}},minecraft:max_stack_size=1]
# 原中文：["黑桃K"]
execute if score @s fc_card matches 13 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/c_k",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_013","fallback":"黑桃K"},minecraft:custom_data={fast_card:{card:1b,id:13,rank:13,suit:"spade"}},minecraft:max_stack_size=1]
# 原中文：["红心K"]
execute if score @s fc_card matches 14 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/h_k",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_014","fallback":"红心K"},minecraft:custom_data={fast_card:{card:1b,id:14,rank:13,suit:"heart"}},minecraft:max_stack_size=1]
# 原中文：["梅花K"]
execute if score @s fc_card matches 15 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/s_k",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_015","fallback":"梅花K"},minecraft:custom_data={fast_card:{card:1b,id:15,rank:13,suit:"club"}},minecraft:max_stack_size=1]
# 原中文：["方块K"]
execute if score @s fc_card matches 16 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/d_k",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_016","fallback":"方块K"},minecraft:custom_data={fast_card:{card:1b,id:16,rank:13,suit:"diamond"}},minecraft:max_stack_size=1]
# 原中文：["小丑牌"]
execute if score @s fc_card matches 17 run item replace entity @e[type=minecraft:item,tag=fc.new_dealt_card,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/joker",minecraft:item_name={"translate":"fimel_card.game.01.fast_card.items.text_017","fallback":"小丑牌"},minecraft:custom_data={fast_card:{card:1b,id:17,rank:0,suit:"joker"}},minecraft:max_stack_size=1]

# 把目标座位交给公共发牌接口；牌堆标记已由deal/one在调用前移除
data modify storage cardtable:deal seat set from storage fast_card:deal seat
function cardtable:animation/deal/launch with storage cardtable:deal
tag @e[type=minecraft:item,tag=fc.new_dealt_card,distance=..2] remove fc.new_dealt_card
