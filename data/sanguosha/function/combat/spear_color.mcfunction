data modify storage sanguosha:runtime spear_first set from storage sanguosha:runtime frame.selected[0]
data modify storage sanguosha:runtime spear_second set from storage sanguosha:runtime frame.selected[1]
function sanguosha:combat/spear_first_color with storage sanguosha:runtime spear_first
function sanguosha:combat/spear_second_color with storage sanguosha:runtime spear_second
data modify storage sanguosha:runtime frame.red set value -1
execute if score #spear_color_a sgs_ctx = #spear_color_b sgs_ctx store result storage sanguosha:runtime frame.red int 1 run scoreboard players get #spear_color_a sgs_ctx
