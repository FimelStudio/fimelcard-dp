scoreboard players set @s ct_wait 0
execute if score @s ct_game matches 18 run function guandan:music/pause
execute if score @s ct_game matches 22 run function splendor:sound/pause
execute if score @s ct_game matches 23 run function magical_athlete:sound/pause
execute if score @s ct_game matches 24 run function sanguosha:audio/pause
execute as @a[tag=ct.player] if score @s ct_id = #session_table ct_ctx run dialog clear @s
# 原中文：["[牌桌] 有玩家离线，对局已暂停；全部玩家回来后继续，也可投票结束游戏。"]
execute as @a[tag=ct.player] if score @s ct_id = #session_table ct_ctx run tellraw @s {"translate":"fimel_card.common.cardtable.session.pause.text_001","fallback":"[牌桌] 有玩家离线，对局已暂停；全部玩家回来后继续，也可投票结束游戏。",color:"yellow"}
