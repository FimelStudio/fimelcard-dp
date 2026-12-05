$scoreboard players set #actual_suit sgs_ctx $(suit)
execute store result score #guessed_suit sgs_ctx run data get storage sanguosha:runtime frame.offered_card
execute if score #actual_suit sgs_ctx = #guessed_suit sgs_ctx run return 0
data modify storage sanguosha:runtime frame.amount set value 1
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.element set value "normal"
data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"
function sanguosha:queue/copy
