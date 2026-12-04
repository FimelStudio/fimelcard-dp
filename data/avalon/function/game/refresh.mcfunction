scoreboard players set #manual_ui av_ctx 0
scoreboard players add @s av_epoch 1
function avalon:context
clear @a[tag=av.audience] *[minecraft:custom_data~{avalon:{head:1b}}]
function avalon:player/heads
# 原中文：["背包已满，请为快捷栏前面的选人头颅腾出空间。"]
execute if score @s av_state matches 1 if score #head_blocked av_ctx matches 1 as @a[tag=av.audience] if score @s av_seat = #leader av_ctx run tellraw @s {"translate":"fimel_card.game.16.avalon.game.refresh.text_001","fallback":"背包已满，请为快捷栏前面的选人头颅腾出空间。",color:"yellow"}
# 原中文：["队长：对玩家头颅按Q选中／取消；选好后对第9格身份卡按Q确认队伍。"]
execute if score @s av_state matches 1 run tellraw @a[tag=av.audience] {"translate":"fimel_card.game.16.avalon.game.refresh.text_002","fallback":"队长：对玩家头颅按%1$s选中／取消；选好后对第9格身份卡按%1$s确认队伍。","with":[{"keybind":"key.drop"}],color:"yellow"}
function avalon:game/announce
dialog clear @a[tag=av.audience]
function avalon:hud/update
tag @e[tag=av.current] remove av.current
tag @s add av.current
execute as @a[tag=av.audience] run function avalon:dialog/open
tag @s remove av.current
