# 原中文：["未知玩家"]
data modify storage avalon:names leader set value {"translate":"fimel_card.game.16.avalon.dialog.names.text_001","fallback":"未知玩家"}
data modify storage avalon:names team set value []
data modify storage avalon:names evil set value []
data modify storage avalon:names pair set value []
data modify storage avalon:names known set value []
# 原中文：["尚未选择"]
data modify storage avalon:names target set value {"translate":"fimel_card.game.16.avalon.dialog.names.text_002","fallback":"尚未选择"}
execute as @a[tag=av.audience,scores={av_seat=1}] at @s run function avalon:dialog/name_one
execute as @a[tag=av.audience,scores={av_seat=2}] at @s run function avalon:dialog/name_one
execute as @a[tag=av.audience,scores={av_seat=3}] at @s run function avalon:dialog/name_one
execute as @a[tag=av.audience,scores={av_seat=4}] at @s run function avalon:dialog/name_one
execute as @a[tag=av.audience,scores={av_seat=5}] at @s run function avalon:dialog/name_one
execute as @a[tag=av.audience,scores={av_seat=6}] at @s run function avalon:dialog/name_one
execute as @a[tag=av.audience,scores={av_seat=7}] at @s run function avalon:dialog/name_one
execute as @a[tag=av.audience,scores={av_seat=8}] at @s run function avalon:dialog/name_one
