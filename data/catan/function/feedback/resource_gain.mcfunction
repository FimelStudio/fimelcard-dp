# 原中文：["资源"]
$data modify storage catan:feedback gain set value {owner:$(owner),amount:$(amount),resource:$(resource),label:{"translate":"fimel_card.game.21.catan.feedback.resource_gain.label_001","fallback":"资源"}}
# 原中文：["木材"]
execute if data storage catan:feedback gain{resource:0} run data modify storage catan:feedback gain.label set value {"translate":"fimel_card.game.21.catan.feedback.resource_gain.label_002","fallback":"木材"}
# 原中文：["砖块"]
execute if data storage catan:feedback gain{resource:1} run data modify storage catan:feedback gain.label set value {"translate":"fimel_card.game.21.catan.feedback.resource_gain.label_003","fallback":"砖块"}
# 原中文：["羊毛"]
execute if data storage catan:feedback gain{resource:2} run data modify storage catan:feedback gain.label set value {"translate":"fimel_card.game.21.catan.feedback.resource_gain.label_004","fallback":"羊毛"}
# 原中文：["粮食"]
execute if data storage catan:feedback gain{resource:3} run data modify storage catan:feedback gain.label set value {"translate":"fimel_card.game.21.catan.feedback.resource_gain.label_005","fallback":"粮食"}
# 原中文：["矿石"]
execute if data storage catan:feedback gain{resource:4} run data modify storage catan:feedback gain.label set value {"translate":"fimel_card.game.21.catan.feedback.resource_gain.label_006","fallback":"矿石"}
function cardtable:i18n/call {"fn":"catan:feedback/gain_message","source":"storage","target":"catan:feedback","path":"gain","prefix":"gain.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
