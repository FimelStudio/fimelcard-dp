execute unless data storage sanguosha:ui candidate_scan[0] run return 0
data modify storage sanguosha:ui candidate set from storage sanguosha:ui candidate_scan[0]
data remove storage sanguosha:ui candidate_scan[0]
function sanguosha:ddz/remove_candidate with storage sanguosha:ui candidate
function sanguosha:ddz/remove_candidate_loop
