data modify storage sanguosha:runtime suit_compare set value {a:-1,b:-2}
data modify storage sanguosha:runtime cost set from storage sanguosha:runtime frame.selected[0]
function sanguosha:ext/first_suit with storage sanguosha:runtime cost
data modify storage sanguosha:runtime cost set from storage sanguosha:runtime frame.selected[1]
function sanguosha:ext/second_suit with storage sanguosha:runtime cost
execute store result score #suit_a sgs_ctx run data get storage sanguosha:runtime suit_compare.a
execute store result score #suit_b sgs_ctx run data get storage sanguosha:runtime suit_compare.b
execute unless score #suit_a sgs_ctx = #suit_b sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0
