# 玩家提交已由picker/handle验证；再次选择当前游戏不重置原设置。
# 原中文：["[牌桌] 已选择：阿瓦隆。四座桌无法开局，请使用八座桌（5～8 人）。"]
execute if score #pick_choice ct_ctx matches 16 unless score @s ct_capacity matches 8 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_001","fallback":"[牌桌] 已选择：阿瓦隆。四座桌无法开局，请使用八座桌（5～8 人）。",color:"yellow"}
execute if score @s ct_game = #pick_choice ct_ctx run return 0
# 即使随后切回同一游戏，旧椅子窗口也不能再次生效。
scoreboard players add @s ct_ch_epoch 1
execute if score @s ct_game matches 11 run function uno:settings/invalidate_table
execute if score @s ct_game matches 12 run function chess:game/remove
execute if score @s ct_game matches 13 run function xiangqi:game/remove
execute if score @s ct_game matches 14 run function gomoku:game/remove
execute if score @s ct_game matches 15 run function aeroplane_chess:game/remove
execute if score @s ct_game matches 17 run function love_letter:game/remove
execute if score @s ct_game matches 18 run function guandan:game/remove
execute if score @s ct_game matches 20 run function weiqi:game/remove
execute if score @s ct_game matches 19 run function ito:game/remove
execute if score @s ct_game matches 21 run function catan:game/remove
execute if score @s ct_game matches 22 run function splendor:game/remove
execute if score @s ct_game matches 23 run function magical_athlete:game/remove
execute if score @s ct_game matches 24 run function sanguosha:game/remove
scoreboard players operation @s ct_game = #pick_choice ct_ctx
scoreboard players operation #ctx_id ct_ctx = @s ct_id
# 其他人的旧窗口也失效，防止覆盖刚刚选定的游戏。
execute as @a if score @s ct_pick_table = #ctx_id ct_ctx run scoreboard players reset @s ct_pick_table
# 四座和八座桌都开放全部游戏；人数由各游戏单独校验。
# 原中文：["[牌桌] ","已选择："]
execute if score @s ct_game matches 1 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_002","fallback":"已选择：",color:'gray'},{text:'Fast Card',color:'gold'}]
execute if score @s ct_game matches 1 run function cardtable:log {text:"切换游戏：Fast Card"}
# 原中文：["[牌桌] ","已选择：","赌命德州扑克"]
execute if score @s ct_game matches 2 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_002","fallback":"已选择：",color:'gray'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_004","fallback":"赌命德州扑克",color:'red'}]
execute if score @s ct_game matches 2 run function cardtable:log {text:"切换游戏：赌命德州扑克"}
# 原中文：["[牌桌] ","已选择：","花火"]
execute if score @s ct_game matches 3 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_002","fallback":"已选择：",color:'gray'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_005","fallback":"花火",color:'light_purple'}]
execute if score @s ct_game matches 3 run function cardtable:log {text:"切换游戏：花火"}
# 原中文：["[牌桌] ","已选择：","出包魔法师"]
execute if score @s ct_game matches 4 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_002","fallback":"已选择：",color:'gray'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_006","fallback":"出包魔法师",color:'dark_purple'}]
execute if score @s ct_game matches 4 run function cardtable:log {text:"切换游戏：出包魔法师"}
# 原中文：["[牌桌] ","已选择：","瞎掰王"]
execute if score @s ct_game matches 5 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_002","fallback":"已选择：",color:'gray'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_007","fallback":"瞎掰王",color:'yellow'}]
execute if score @s ct_game matches 5 run function cardtable:log {text:"切换游戏：瞎掰王"}
# 原中文：["[牌桌] ","已选择：","谍报风云"]
execute if score @s ct_game matches 6 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_002","fallback":"已选择：",color:'gray'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_008","fallback":"谍报风云",color:'aqua'}]
execute if score @s ct_game matches 6 run function cardtable:log {text:"切换游戏：谍报风云"}
# 原中文：["[牌桌] ","已选择：","临界点"]
execute if score @s ct_game matches 7 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_002","fallback":"已选择：",color:'gray'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_009","fallback":"临界点",color:'red'}]
execute if score @s ct_game matches 7 run function cardtable:log {text:"切换游戏：临界点"}
# 原中文：["[牌桌] ","已选择：问非所答"]
execute if score @s ct_game matches 8 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_010","fallback":"已选择：问非所答",color:'gold'}]
# 原中文：["[牌桌] ","已选择：骷髅牌"]
execute if score @s ct_game matches 9 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.menu.select_game.text_011","fallback":"已选择：骷髅牌",color:'gold'}]
execute if score @s ct_game matches 8 run function cardtable:log {text:"切换游戏：问非所答"}
execute if score @s ct_game matches 9 run function cardtable:log {text:"切换游戏：骷髅牌"}
# 原中文：["[牌桌] ","已选择：斗地主"]
execute if score @s ct_game matches 10 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:"dark_aqua"},{"translate":"fimel_card.common.cardtable.menu.select_game.text_014","fallback":"已选择：斗地主",color:"gold"}]
execute if score @s ct_game matches 10 run function cardtable:log {text:"切换游戏：斗地主"}
# 原中文：["[牌桌] ","已选择：UNO"]
execute if score @s ct_game matches 11 run tellraw @a[tag=ct.switch_actor,limit=1] [{"translate":"fimel_card.common.cardtable.menu.select_game.text_003","fallback":"[牌桌] ",color:"dark_aqua"},{"translate":"fimel_card.common.cardtable.menu.select_game.text_016","fallback":"已选择：UNO",color:"red"}]
execute if score @s ct_game matches 11 run function cardtable:log {text:"切换游戏：UNO"}
# 原中文：["[牌桌] 已选择：国际象棋"]
execute if score @s ct_game matches 12 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_018","fallback":"[牌桌] 已选择：国际象棋",color:"gold"}
# 原中文：["[牌桌] 已选择：中国象棋"]
execute if score @s ct_game matches 13 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_019","fallback":"[牌桌] 已选择：中国象棋",color:"gold"}
# 原中文：["[牌桌] 已选择：五子棋"]
execute if score @s ct_game matches 14 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_020","fallback":"[牌桌] 已选择：五子棋",color:"gold"}
execute if score @s ct_game matches 14 run function cardtable:log {text:"切换游戏：五子棋"}
# 原中文：["[牌桌] 已选择：飞行棋"]
execute if score @s ct_game matches 15 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_022","fallback":"[牌桌] 已选择：飞行棋",color:"gold"}
execute if score @s ct_game matches 15 run function cardtable:log {text:"切换游戏：飞行棋"}
# 原中文：["[牌桌] 已选择：阿瓦隆"]
execute if score @s ct_game matches 16 if score @s ct_capacity matches 8 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_024","fallback":"[牌桌] 已选择：阿瓦隆",color:"gold"}
# 原中文：["[牌桌] 已选择：情书"]
execute if score @s ct_game matches 17 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_025","fallback":"[牌桌] 已选择：情书",color:"gold"}
execute if score @s ct_game matches 17 run function cardtable:log {text:"切换游戏：情书"}
# 原中文：["[牌桌] 已选择：掼蛋"]
execute if score @s ct_game matches 18 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_027","fallback":"[牌桌] 已选择：掼蛋",color:"gold"}
execute if score @s ct_game matches 18 run function cardtable:log {text:"切换游戏：掼蛋"}
# 原中文：["[牌桌] 已选择：围棋"]
execute if score @s ct_game matches 20 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_029","fallback":"[牌桌] 已选择：围棋",color:"gold"}
execute if score @s ct_game matches 20 run function cardtable:log {text:"切换游戏：围棋"}
# 原中文：["[牌桌] 已选择：命悬一线"]
execute if score @s ct_game matches 19 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_031","fallback":"[牌桌] 已选择：命悬一线",color:"gold"}
execute if score @s ct_game matches 19 run function cardtable:log {text:"切换游戏：命悬一线"}
# 原中文：["[牌桌] 已选择：卡坦岛"]
execute if score @s ct_game matches 21 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_033","fallback":"[牌桌] 已选择：卡坦岛",color:"gold"}
execute if score @s ct_game matches 21 run function cardtable:log {text:"切换游戏：卡坦岛"}
# 原中文：["[牌桌] 已选择：璀璨宝石"]
execute if score @s ct_game matches 22 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_035","fallback":"[牌桌] 已选择：璀璨宝石",color:"gold"}
execute if score @s ct_game matches 22 run function cardtable:log {text:"切换游戏：璀璨宝石"}
# 原中文：["[牌桌] 已选择：胡闹运动会"]
execute if score @s ct_game matches 23 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_037","fallback":"[牌桌] 已选择：胡闹运动会",color:"gold"}
execute if score @s ct_game matches 23 run function cardtable:log {text:"切换游戏：胡闹运动会"}
# 原中文：["[牌桌] 已选择：三国杀"]
execute if score @s ct_game matches 24 run tellraw @a[tag=ct.switch_actor,limit=1] {"translate":"fimel_card.common.cardtable.menu.select_game.text_012","fallback":"[牌桌] 已选择：三国杀",color:"gold"}
execute if score @s ct_game matches 24 run function cardtable:log {text:"切换游戏：三国杀"}
function cardtable:game/init_selected
function cardtable:menu/render
