# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function catan:ui/begin
scoreboard players set @s ca_panel 4
# 原中文：["卡坦岛 · 开发牌"]
data modify storage catan:ui title set value "fimel_card.game.21.catan.ui.development.value_001"
data modify storage catan:ui columns set value 2
data modify storage catan:ui old0 set from storage catan:ui hand.dev[0]
data modify storage catan:ui old1 set from storage catan:ui hand.dev[1]
data modify storage catan:ui old2 set from storage catan:ui hand.dev[2]
data modify storage catan:ui old3 set from storage catan:ui hand.dev[3]
data modify storage catan:ui old4 set from storage catan:ui hand.dev[4]
data modify storage catan:ui new0 set from storage catan:ui hand.fresh[0]
data modify storage catan:ui new1 set from storage catan:ui hand.fresh[1]
data modify storage catan:ui new2 set from storage catan:ui hand.fresh[2]
data modify storage catan:ui new3 set from storage catan:ui hand.fresh[3]
data modify storage catan:ui new4 set from storage catan:ui hand.fresh[4]
function catan:ui/development_note with storage catan:ui
# 原中文：["骑士"]
function catan:ui/icon_button {"code":600,"label":{"translate":"fimel_card.game.21.catan.ui.development.label_002","fallback":"骑士"},"color":"aqua","icon":""}
# 原中文：["修路"]
function catan:ui/icon_button {"code":601,"label":{"translate":"fimel_card.game.21.catan.ui.development.label_003","fallback":"修路"},"color":"aqua","icon":""}
# 原中文：["垄断"]
function catan:ui/icon_button {"code":602,"label":{"translate":"fimel_card.game.21.catan.ui.development.label_004","fallback":"垄断"},"color":"aqua","icon":""}
# 原中文：["发明"]
function catan:ui/icon_button {"code":603,"label":{"translate":"fimel_card.game.21.catan.ui.development.label_001","fallback":"发明"},"color":"aqua","icon":""}
function catan:ui/show with storage catan:ui
