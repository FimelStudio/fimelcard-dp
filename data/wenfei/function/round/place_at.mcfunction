$execute if data entity @s data.wenfei.used.p$(points) run return run function wenfei:ui/open_all
$data modify entity @s data.wenfei.used.p$(points) set value 1b
# 原中文：["$(points)分："]
$data modify storage wenfei:io placement.component set value {"translate":"fimel_card.game.08.wenfei.round.place_at.text_001","fallback":"%1$s分：","with":[{"translate":"$(points)","fallback":"$(points)"}],extra:[]}
data modify storage wenfei:io question set value {text:""}
function cardtable:i18n/clear_content {"source":"storage","target":"wenfei:io","path":"question"}
data modify storage wenfei:io question.translate set from entity @s data.wenfei.current.text
data modify storage wenfei:io placement.component.extra append from storage wenfei:io question
data modify storage wenfei:io placement.component.extra append value {text:"\n"}
data modify entity @s data.wenfei.placed append from storage wenfei:io placement.component
function wenfei:player/mark_audience
# 原中文：["[问非所答] "," 将「","」评为 $(points) 分。"]
# i18n:resolved
data modify storage cardtable:i18n value set value ""
data modify storage cardtable:i18n value set from storage wenfei:io question
function cardtable:i18n/coerce
data modify storage cardtable:i18n nbt.v0 set from storage cardtable:i18n component
$tellraw @a[tag=wq.audience] [{"translate":"fimel_card.game.08.wenfei.round.place_at.text_004","fallback":"[问非所答] ",color:"gold"},{selector:"@a[tag=wq.audience,scores={wq_guess=1},limit=1]"},{"translate":"fimel_card.game.08.wenfei.round.place_at.text_002","fallback":" 将「"},{nbt:"nbt.v0",storage:"cardtable:i18n",interpret:true},{"translate":"fimel_card.game.08.wenfei.round.place_at.text_003","fallback":"」评为 %1$s 分。","with":[{"translate":"$(points)","fallback":"$(points)"}],color:"aqua"}]
execute store result score #id wq_ctx run data get entity @s data.wenfei.current.id
execute store result score #correct wq_ctx run data get entity @s data.wenfei.correct.id
$execute if score #id wq_ctx = #correct wq_ctx run scoreboard players set @s wq_gain $(points)
scoreboard players add @s wq_index 1
function wenfei:log {text:"猜题者锁定当前题目的分数位置"}
execute if score @s wq_index matches 5 run return run function wenfei:round/resolve
function wenfei:round/new_epoch
function wenfei:round/current
function wenfei:ui/open_all
