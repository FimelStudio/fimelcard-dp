scoreboard players operation #nonce av_ctx = @s av_ui_base
# 原中文：["确认提前翻牌？","确认后公开刺客身份并停止当前流程。刺杀不中梅林则好人立即获胜。","取消（Q重开）"]
data modify storage avalon:ui dialog set value {"type":"minecraft:multi_action","title":{"translate":"fimel_card.game.16.avalon.dialog.confirm_early.text_001","fallback":"确认提前翻牌？","color":"red"},"body":[{"type":"minecraft:plain_message","contents":{"translate":"fimel_card.game.16.avalon.dialog.confirm_early.text_002","fallback":"确认后公开刺客身份并停止当前流程。刺杀不中梅林则好人立即获胜。"}}],"actions":[],"exit_action":{"label":{"translate":"fimel_card.game.16.avalon.dialog.confirm_early.text_003","fallback":"取消（%1$s重开）","with":[{"keybind":"key.drop"}]},action:{type:"minecraft:run_command",command:"trigger ct_ui_close set 1"}},"pause":false,after_action:"none"}
# 原中文：["确认翻牌，进入刺杀"]
function avalon:dialog/button {code:41,label:{"translate":"fimel_card.game.16.avalon.dialog.confirm_early.label_001","fallback":"确认翻牌，进入刺杀"}}
# 原中文：["取消"]
function avalon:dialog/button {code:99,label:{"translate":"fimel_card.game.16.avalon.dialog.confirm_early.label_002","fallback":"取消"}}
scoreboard players set @s av_action 0
scoreboard players enable @s av_action
function avalon:dialog/show with storage avalon:ui
tag @s remove av.actor
tag @e[tag=av.current] remove av.current
