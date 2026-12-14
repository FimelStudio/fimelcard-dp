execute unless data storage sanguosha:ui readonly[0] run return 0
data modify storage sanguosha:ui readonly_skill set from storage sanguosha:ui readonly[0]
data remove storage sanguosha:ui readonly[0]
function sanguosha:i18n/call {"fn":"sanguosha:inspect/readonly_text","source":"storage","target":"sanguosha:ui","path":"readonly_skill","prefix":"readonly_skill.","label":0,"line_count":0,"count_text":0,"name":1,"estimate_note":0,"description":1,"public_label":0}
function sanguosha:inspect/readonly_loop
