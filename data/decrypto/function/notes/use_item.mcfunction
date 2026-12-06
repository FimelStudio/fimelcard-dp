function decrypto:notes/bind
execute unless score #notes_ok dc_ctx matches 1 run return 0
tag @s add dc.note_owner
scoreboard players set #has_note dc_ctx 0
execute as @e[type=minecraft:item,tag=dc.note_drop] run function decrypto:input/own_note
tag @s remove dc.note_owner
execute unless score #has_note dc_ctx matches 1 run return 0
function decrypto:input/give_notes
# 物品栏“密电记录”显示己方本局历轮已经结算的提示；左上角面板仍显示敌方笔记。
execute if score @s dc_team matches 1 run function decrypto:notes/show_own_white
execute if score @s dc_team matches 2 run function decrypto:notes/show_own_black
