execute unless data storage sanguosha:hud mirror_source[0] run return 0
data modify storage fimel_title:io text.extra prepend from storage sanguosha:hud mirror_source[0]
data remove storage sanguosha:hud mirror_source[0]
function sanguosha:hud/mirror_next
