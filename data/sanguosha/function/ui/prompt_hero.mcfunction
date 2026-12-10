# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.title set value {text:"三国杀 · 选择武将",color:"gold"}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 run function sanguosha:ui/hero_identity
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_heromode matches 1 run function sanguosha:ui/text {"text":{"text":"自选武将：以下列出所有尚未被选用的武将，向下滚动可查看全部。","color":"aqua"}}
function sanguosha:ui/text {"text":{"text":"鼠标悬停武将牌查看体力与完整技能，点击牌面确认选择。","color":"yellow"}}
data modify storage sanguosha:ui heroes set from storage sanguosha:runtime frame.choices
function sanguosha:ui/sort_heroes
data modify storage sanguosha:ui grid set value {text:"",extra:[]}
scoreboard players set #hero_grid_row sgs_ctx 0
function sanguosha:ui/hero_grid_rows
data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}
data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui grid
