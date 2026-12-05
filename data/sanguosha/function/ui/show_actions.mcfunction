# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute store success score #dialog_shown sgs_ctx run dialog show @s {type:"minecraft:multi_action",title:$(title),body:$(body),columns:3,actions:$(actions),exit_action:{label:{text:"返回游戏"},action:{type:"minecraft:run_command",command:"trigger ct_ui_close set 1"}},pause:false,can_close_with_escape:true,after_action:"none"}
return run function sanguosha:ui/mark_shown
