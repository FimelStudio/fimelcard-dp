# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set @s ct_ui_close 0
scoreboard players enable @s ct_ui_close
execute unless data storage sanguosha:ui dialog.actions[0] run return run function sanguosha:ui/show_text with storage sanguosha:ui dialog
return run function sanguosha:ui/show_actions with storage sanguosha:ui dialog
