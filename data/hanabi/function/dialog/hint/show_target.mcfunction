scoreboard players set @s ct_ui_close 0
scoreboard players enable @s ct_ui_close
# 原中文：["选择提示对象","取消提示"]
$dialog show @s {type:"minecraft:notice",title:{"translate":"fimel_card.game.03.hanabi.dialog.hint.show_target.text_001","fallback":"选择提示对象",color:"yellow"},body:[{type:"minecraft:plain_message",width:430,contents:$(target_body)}],pause:false,can_close_with_escape:false,action:{label:{"translate":"fimel_card.game.03.hanabi.dialog.hint.show_target.text_002","fallback":"取消提示",color:"gray"},action:{type:"minecraft:run_command",command:"trigger hb_action set 390"}},after_action:"none"}
