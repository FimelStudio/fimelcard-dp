# 原中文：["不出"]
data modify storage doudizhu:hud played set value {"translate":"fimel_card.game.10.doudizhu.hud.record_pass.text_001","fallback":"不出",color:"gray"}
execute store result storage doudizhu:hud seat int 1 run scoreboard players get @s dd_seat
function doudizhu:hud/store_play with storage doudizhu:hud
