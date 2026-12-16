function sanguosha:skill/mark_used {skill:"qiangxi"}
function sanguosha:feedback/skill {key:"qiangxi"}
data modify storage sanguosha:runtime frame.target set value 0
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime frame.amount set value 1
data modify storage sanguosha:runtime frame.kind set value 0
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.materials set value []
data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"
function sanguosha:queue/copy
execute unless data storage sanguosha:runtime frame.selected[0] run function sanguosha:ext/qiangxi_lose with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame.selected[0] run function sanguosha:skill/discard_selected
