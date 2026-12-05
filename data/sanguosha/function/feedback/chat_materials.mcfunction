execute unless data storage sanguosha:runtime chat_materials[0] run return 0
data modify storage sanguosha:runtime chat_material set from storage sanguosha:runtime chat_materials[0]
data remove storage sanguosha:runtime chat_materials[0]
function sanguosha:feedback/chat_card with storage sanguosha:runtime chat_material
data modify storage sanguosha:runtime chat_message.extra append from storage sanguosha:runtime chat_card
execute if data storage sanguosha:runtime chat_materials[0] run data modify storage sanguosha:runtime chat_message.extra append value {text:"、",color:"gray"}
function sanguosha:feedback/chat_materials
