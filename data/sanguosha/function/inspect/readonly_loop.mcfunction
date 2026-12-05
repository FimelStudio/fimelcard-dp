execute unless data storage sanguosha:ui readonly[0] run return 0
data modify storage sanguosha:ui readonly_skill set from storage sanguosha:ui readonly[0]
data remove storage sanguosha:ui readonly[0]
function sanguosha:inspect/readonly_text with storage sanguosha:ui readonly_skill
function sanguosha:inspect/readonly_loop
