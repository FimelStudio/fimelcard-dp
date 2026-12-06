# 原中文：["第$(round)轮 · "," 行动 · 右键选择/确认 · 左键取消"]
$data modify storage fimel_title:io text set value {"translate":"fimel_card.game.22.splendor.hud.status.text_001","fallback":"第%1$s轮 · ","with":[{"translate":"$(round)","fallback":"$(round)"}],color:"gold",bold:false,extra:[{nbt:"data.splendor.p$(turn).name",entity:"@e[tag=sp.current,limit=1]",interpret:true},{"translate":"fimel_card.game.22.splendor.hud.status.text_002","fallback":" 行动 · %1$s选择/确认 · %2$s取消","with":[{"keybind":"key.use"},{"keybind":"key.attack"}],color:"yellow"}]}
# 原中文：["宝石超过10颗：右键选退珠、左键撤销，或Q丢出多余宝石"]
execute if score @e[tag=sp.current,limit=1] sp_state matches 2 run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.22.splendor.hud.status.text_003","fallback":"宝石超过10颗：%1$s选退珠、%2$s撤销，或%3$s丢出多余宝石","with":[{"keybind":"key.use"},{"keybind":"key.attack"},{"keybind":"key.drop"}],color:"yellow"}
# 原中文：["交易结束 · 查看本局结果"]
execute if score @e[tag=sp.current,limit=1] sp_state matches 4 run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.22.splendor.hud.status.text_004","fallback":"交易结束 · 查看本局结果",color:"gold"}
function splendor:hud/center
