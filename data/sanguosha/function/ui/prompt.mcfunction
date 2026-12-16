# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}
data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:runtime frame.prompt_text
function sanguosha:ui/prompt_dispatch with storage sanguosha:runtime frame
function sanguosha:ui/show with storage sanguosha:ui dialog
