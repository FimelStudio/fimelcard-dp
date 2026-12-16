function sanguosha:feedback/chat_type with storage sanguosha:runtime played_type
data modify storage sanguosha:runtime chat_message set from storage sanguosha:runtime chat_type
execute unless data storage sanguosha:runtime chat_materials[0] run return 0
data modify storage sanguosha:runtime chat_material set from storage sanguosha:runtime chat_materials[0]
data modify storage sanguosha:runtime chat_compare set from storage sanguosha:runtime played_type.key
execute store success score #chat_converted sgs_ctx run data modify storage sanguosha:runtime chat_compare set from storage sanguosha:runtime chat_material.key
execute unless data storage sanguosha:runtime chat_materials[1] if score #chat_converted sgs_ctx matches 0 run return run function sanguosha:feedback/chat_single
data modify storage sanguosha:runtime chat_message.extra set value [{text:"〔",color:"gray"}]
function sanguosha:feedback/chat_materials
data modify storage sanguosha:runtime chat_message.extra append value {text:"〕",color:"gray"}
