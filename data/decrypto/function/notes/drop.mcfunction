# 按掉落物的实际丢出者处理，不依赖丢弃统计或三格范围。
tag @e[tag=dc.note_drop] remove dc.note_drop
tag @s add dc.note_drop
execute on origin if entity @s[tag=dc.player,tag=ct.player,tag=!ct.paused_return] unless score @s ct_paused matches 1 at @s run function decrypto:notes/use_item
tag @e[tag=dc.note_drop] remove dc.note_drop
