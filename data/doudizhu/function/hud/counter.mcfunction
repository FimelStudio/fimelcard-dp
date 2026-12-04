function doudizhu:hud/counter_count
data modify storage fimel_title:io font set value "minecraft:default_mod"
data modify storage fimel_title:io neg_font set value "minecraft:default_neg"
data modify storage fimel_title:io align set value "middle"
data modify storage fimel_title:io origin set value "up"
data modify storage fimel_title:io dx set value 0.0d
data modify storage fimel_title:io dy set value 0.0d
# 原中文：["大王"]
data modify storage doudizhu:counter label set value {"translate":"fimel_card.game.10.doudizhu.hud.counter.label_001","fallback":"大王"}
data modify storage doudizhu:counter x set value -136.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_17 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["小王"]
data modify storage doudizhu:counter label set value {"translate":"fimel_card.game.10.doudizhu.hud.counter.label_002","fallback":"小王"}
data modify storage doudizhu:counter x set value -104.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_16 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["2"]
data modify storage doudizhu:counter label set value {"text":"2"}
data modify storage doudizhu:counter x set value -80.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_15 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["A"]
data modify storage doudizhu:counter label set value {"text":"A"}
data modify storage doudizhu:counter x set value -62.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_14 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["K"]
data modify storage doudizhu:counter label set value {"text":"K"}
data modify storage doudizhu:counter x set value -44.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_13 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["Q"]
data modify storage doudizhu:counter label set value {"text":"Q"}
data modify storage doudizhu:counter x set value -26.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_12 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["J"]
data modify storage doudizhu:counter label set value {"text":"J"}
data modify storage doudizhu:counter x set value -8.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_11 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["10"]
data modify storage doudizhu:counter label set value {"text":"10"}
data modify storage doudizhu:counter x set value 10.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_10 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["9"]
data modify storage doudizhu:counter label set value {"text":"9"}
data modify storage doudizhu:counter x set value 28.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_9 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["8"]
data modify storage doudizhu:counter label set value {"text":"8"}
data modify storage doudizhu:counter x set value 46.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_8 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["7"]
data modify storage doudizhu:counter label set value {"text":"7"}
data modify storage doudizhu:counter x set value 64.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_7 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["6"]
data modify storage doudizhu:counter label set value {"text":"6"}
data modify storage doudizhu:counter x set value 82.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_6 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["5"]
data modify storage doudizhu:counter label set value {"text":"5"}
data modify storage doudizhu:counter x set value 100.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_5 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["4"]
data modify storage doudizhu:counter label set value {"text":"4"}
data modify storage doudizhu:counter x set value 118.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_4 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["3"]
data modify storage doudizhu:counter label set value {"text":"3"}
data modify storage doudizhu:counter x set value 136.0d
execute store result storage doudizhu:counter count int 1 run scoreboard players get #counter_3 dd_ctx
function cardtable:i18n/call {"fn":"doudizhu:hud/counter_cell","source":"storage","target":"doudizhu:counter","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
