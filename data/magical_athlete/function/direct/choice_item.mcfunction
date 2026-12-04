$execute if items entity @s hotbar.$(slot) * unless items entity @s hotbar.$(slot) *[minecraft:custom_data~{magical_athlete:{tool:1b}}] run return run function magical_athlete:direct/space_notice
# 原中文：["$(label)"]
$data modify storage magical_athlete:ui choice set value {kind:"$(kind)",target:$(target),label:{"translate":"fimel_card.game.23.magical_athlete.direct.choice_item.label_001","fallback":"%1$s","with":[$(label)]},slot:$(slot),code:$(code),epoch:$(epoch),table:$(table),model:"minecraft:lime_dye"}
function magical_athlete:direct/choice_model with storage magical_athlete:ui choice
function cardtable:i18n/call {"fn":"magical_athlete:direct/choice_item_apply","source":"storage","target":"magical_athlete:ui","path":"choice","prefix":"choice.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
