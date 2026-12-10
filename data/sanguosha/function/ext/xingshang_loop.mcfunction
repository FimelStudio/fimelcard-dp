execute unless data storage sanguosha:runtime frame.loot[0] run return 0
data modify storage sanguosha:runtime loot_card set from storage sanguosha:runtime frame.loot[0]
data remove storage sanguosha:runtime frame.loot[0]
function sanguosha:ext/loot_card with storage sanguosha:runtime loot_card
function sanguosha:ext/xingshang_loop
