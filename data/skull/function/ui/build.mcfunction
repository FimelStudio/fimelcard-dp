# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score @s sk_state matches 1 run return run function skull:ui/place_hint
# 原中文：["骷髅牌","花牌＝各自套装的花卉，骷髅＝糖骷髅。扣牌请关闭界面，选中要出的牌按Q。叫号、翻牌和弃牌点击按钮；紫色染料按Q可重开。","关闭"]
data modify storage skull:ui dialog set value {type:"minecraft:multi_action",title:{"translate":"fimel_card.game.09.skull.ui.build.text_001","fallback":"骷髅牌",color:"gold",bold:true},body:[{type:"minecraft:plain_message",width:460,contents:{"translate":"fimel_card.game.09.skull.ui.build.text_002","fallback":"花牌＝各自套装的花卉，骷髅＝糖骷髅。扣牌请关闭界面，选中要出的牌按%1$s。叫号、翻牌和弃牌点击按钮；紫色染料按%1$s可重开。","with":[{"keybind":"key.drop"}],color:"gray"}}],actions:[],columns:4,exit_action:{label:{"translate":"fimel_card.game.09.skull.ui.build.text_003","fallback":"关闭"},action:{type:"minecraft:run_command",command:"trigger ct_ui_close set 1"}},pause:false,after_action:"none"}
scoreboard players operation #base sk_ctx = @s sk_epoch
scoreboard players operation #base sk_ctx *= #hundred sk_ctx
function skull:ui/load_hand with storage skull:ui view
execute if score @s sk_state matches 2..3 if score @s sk_turn = #view_seat sk_ctx run function skull:ui/bids
execute if score @s sk_state matches 4 if score @s sk_lead = #view_seat sk_ctx run function skull:ui/targets
execute if score @s sk_state matches 5 if score @s sk_lead = #view_seat sk_ctx run function skull:ui/discard
# 原中文：["当前无需你操作，请等待聊天栏通知。"]
execute unless data storage skull:ui dialog.actions[0] run data modify storage skull:ui dialog.body append value {type:"minecraft:plain_message",contents:{"translate":"fimel_card.game.09.skull.ui.build.text_004","fallback":"当前无需你操作，请等待聊天栏通知。",color:"yellow"}}
execute unless data storage skull:ui dialog.actions[0] run data modify storage skull:ui dialog.type set value "minecraft:notice"
execute unless data storage skull:ui dialog.actions[0] run data modify storage skull:ui dialog.action set from storage skull:ui dialog.exit_action
execute as @a[tag=sk.viewer,limit=1] run function skull:ui/show with storage skull:ui
