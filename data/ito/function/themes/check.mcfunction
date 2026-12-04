scoreboard players set @s it_state 2
function ito:game/epoch
execute as @a[tag=it.audience] run dialog clear @s
# 原中文：["[命悬一线] 本关主题："]
# i18n:resolved
data modify storage cardtable:i18n value set value ""
data modify storage cardtable:i18n value set from entity @s data.ito.theme.text
function cardtable:i18n/coerce
data modify storage cardtable:i18n nbt.v0 set from storage cardtable:i18n component
tellraw @a[tag=it.audience] [{"translate":"fimel_card.game.19.ito.themes.check.text_001","fallback":"[命悬一线] 本关主题：",color:"gold"},{nbt:"nbt.v0",storage:"cardtable:i18n",interpret:true}]
# 原中文：["[命悬一线] 为每张牌写描述，可以随时修改。先讨论好，再由想出牌的人主动提交。"]
tellraw @a[tag=it.audience] {"translate":"fimel_card.game.19.ito.themes.check.text_002","fallback":"[命悬一线] 为每张牌写描述，可以随时修改。先讨论好，再由想出牌的人主动提交。","color":"yellow"}
# 原中文：["第三关公共参照数字：","。请大家先共同想一个对应的描述。"]
execute if score @s it_mode matches 0 if score @s it_round matches 3 run tellraw @a[tag=it.audience] [{"translate":"fimel_card.game.19.ito.themes.check.text_003","fallback":"第三关公共参照数字：",color:"aqua"},{nbt:"data.ito.reference",entity:"@s"},{"translate":"fimel_card.game.19.ito.themes.check.text_004","fallback":"。请大家先共同想一个对应的描述。"}]
function ito:hud/refresh
function ito:visual/refresh
