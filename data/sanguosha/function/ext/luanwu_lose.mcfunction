data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.amount set value 1
data modify storage sanguosha:runtime frame.fn set value "sanguosha:health/lose"
function sanguosha:queue/copy
