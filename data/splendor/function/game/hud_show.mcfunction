# 原中文：["璀璨宝石 · 第$(round)轮 · "," 行动 · 右键拿取/购买 · 紫色染料Q更多操作"]
$data modify storage fimel_title:io text set value {"translate":"fimel_card.game.22.splendor.game.hud_show.text_001","fallback":"璀璨宝石 · 第%1$s轮 · ","with":[{"translate":"$(round)","fallback":"$(round)"}],color:"gold",extra:[{nbt:"data.splendor.p$(turn).name",entity:"@e[tag=sp.current,limit=1]",interpret:true},{"translate":"fimel_card.game.22.splendor.game.hud_show.text_002","fallback":" 行动 · %1$s拿取/购买 · 紫色染料%2$s更多操作","with":[{"keybind":"key.use"},{"keybind":"key.drop"}],color:"yellow"}]}
function splendor:hud/text
