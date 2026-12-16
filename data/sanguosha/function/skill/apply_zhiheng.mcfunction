execute store result storage sanguosha:runtime frame.amount int 1 run data get storage sanguosha:runtime frame.selected
function sanguosha:skill/mark_used {skill:"zhiheng"}
data modify storage sanguosha:runtime frame.fn set value "sanguosha:skill/draw_amount"
function sanguosha:queue/copy
function sanguosha:skill/discard_selected
function sanguosha:feedback/skill {key:"zhiheng"}
