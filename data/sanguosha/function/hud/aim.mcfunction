# 原中文：["已选中："]
data modify storage fimel_title:io text set value {"translate":"fimel_card.game.24.sanguosha.hud.aim.text_001","fallback":"已选中：",color:"yellow",extra:[]}
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #aim_seat sgs_ctx run data modify storage fimel_title:io text.extra append from entity @s data.sgs.name
