# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["玩家"]
data modify storage guandan:ui line_name set value {"translate":"fimel_card.game.18.guandan.ui.player_line.text_001","fallback":"玩家"}
data modify storage guandan:ui line_name set from entity @s data.gd_name
execute store result storage guandan:ui line_seat int 1 run scoreboard players get @s gd_seat
execute store result storage guandan:ui line_team int 1 run scoreboard players get @s gd_team
# 原中文：[""]
data modify storage guandan:ui line_count set value {"text":""}
execute if entity @e[tag=gd.current,scores={gd_show=1},limit=1] run function guandan:ui/player_count
data modify storage guandan:ui line_status set value ""
# 原中文：[" · 头游"]
execute if score @s gd_rank matches 1 run data modify storage guandan:ui line_status set value "fimel_card.game.18.guandan.ui.player_line.value_001"
# 原中文：[" · 二游"]
execute if score @s gd_rank matches 2 run data modify storage guandan:ui line_status set value "fimel_card.game.18.guandan.ui.player_line.value_002"
# 原中文：[" · 三游"]
execute if score @s gd_rank matches 3 run data modify storage guandan:ui line_status set value "fimel_card.game.18.guandan.ui.player_line.value_003"
# 原中文：[" · 末游"]
execute if score @s gd_rank matches 4 run data modify storage guandan:ui line_status set value "fimel_card.game.18.guandan.ui.player_line.value_004"
execute if score @s gd_seat = @e[tag=gd.current,limit=1] gd_turn if score @e[tag=gd.current,limit=1] gd_state matches 3 run data modify storage guandan:ui line_status set value " ▶"
function cardtable:i18n/call {"fn":"guandan:ui/player_append","source":"storage","target":"guandan:ui","path":"","prefix":"","label":0,"line_count":1,"count_text":0,"name":0,"estimate_note":0}
