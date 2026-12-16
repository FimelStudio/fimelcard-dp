function sanguosha:fx/collateral
data modify storage sanguosha:runtime frame.lender set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.offered_card
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.lender
function sanguosha:collateral/ask with storage sanguosha:runtime frame
