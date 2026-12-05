execute unless data storage sanguosha:runtime check_cards[0] run return 0
data modify storage sanguosha:runtime cost set from storage sanguosha:runtime check_cards[0]
data remove storage sanguosha:runtime check_cards[0]
function sanguosha:skill/check_card with storage sanguosha:runtime cost
function sanguosha:skill/check_card_loop
