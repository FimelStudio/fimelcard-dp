# 注册游戏初始化分派：只负责为当前牌桌准备该游戏自己的默认设置
execute if score @s ct_game matches 1 run function fast_card:game/init_table
execute if score @s ct_game matches 2 run function liars_holdem:game/init_table
execute if score @s ct_game matches 3 run function hanabi:game/init_table
execute if score @s ct_game matches 4 run function abraca:game/init_table
execute if score @s ct_game matches 5 run function bullshit:game/init_table
execute if score @s ct_game matches 6 run function decrypto:game/init_table
execute if score @s ct_game matches 7 run function critical_point:game/init_table
execute if score @s ct_game matches 8 run function wenfei:game/init_table
execute if score @s ct_game matches 9 run function skull:game/init_table
execute if score @s ct_game matches 10 run function doudizhu:game/init_table
execute if score @s ct_game matches 11 run function uno:game/init_table
execute if score @s ct_game matches 12 run function chess:game/init_table
execute if score @s ct_game matches 13 run function xiangqi:game/init_table
execute if score @s ct_game matches 14 run function gomoku:game/init_table
execute if score @s ct_game matches 15 run function aeroplane_chess:game/init_table
execute if score @s ct_game matches 16 run function avalon:game/init_table
execute if score @s ct_game matches 17 run function love_letter:game/init_table
execute if score @s ct_game matches 18 run function guandan:game/init_table
execute if score @s ct_game matches 20 run function weiqi:game/init_table
execute if score @s ct_game matches 19 run function ito:game/init_table
execute if score @s ct_game matches 21 run function catan:game/init_table
# 新游戏最低人数可能更高，保留已有占用座并立即补足。
function cardtable:chairs/layout/ensure
execute if score @s ct_game matches 22 run function splendor:game/init_table
execute if score @s ct_game matches 23 run function magical_athlete:game/init_table
execute if score @s ct_game matches 24 run function sanguosha:game/init_table
