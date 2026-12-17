function decrypto:notes/bind
execute unless score #notes_ok dc_ctx matches 1 run return 0
data modify storage decrypto:history body set value []
data modify storage decrypto:history body append value {"type":"minecraft:plain_message","width":460,"contents":{"text":"红队 · 已公开历史提示","color":"red","bold":true}}
data modify storage decrypto:history row set value {"type":"minecraft:plain_message","width":460,"contents":{"text":"1：","extra":[]}}
data modify storage decrypto:history pending set value []
execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.white.k1 run data modify storage decrypto:history pending set from entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.white.k1
function decrypto:notes/history_items
execute unless data storage decrypto:history row.contents.extra[0] run data remove storage decrypto:history row.contents.extra
data modify storage decrypto:history body append from storage decrypto:history row
data modify storage decrypto:history row set value {"type":"minecraft:plain_message","width":460,"contents":{"text":"2：","extra":[]}}
data modify storage decrypto:history pending set value []
execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.white.k2 run data modify storage decrypto:history pending set from entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.white.k2
function decrypto:notes/history_items
execute unless data storage decrypto:history row.contents.extra[0] run data remove storage decrypto:history row.contents.extra
data modify storage decrypto:history body append from storage decrypto:history row
data modify storage decrypto:history row set value {"type":"minecraft:plain_message","width":460,"contents":{"text":"3：","extra":[]}}
data modify storage decrypto:history pending set value []
execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.white.k3 run data modify storage decrypto:history pending set from entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.white.k3
function decrypto:notes/history_items
execute unless data storage decrypto:history row.contents.extra[0] run data remove storage decrypto:history row.contents.extra
data modify storage decrypto:history body append from storage decrypto:history row
data modify storage decrypto:history row set value {"type":"minecraft:plain_message","width":460,"contents":{"text":"4：","extra":[]}}
data modify storage decrypto:history pending set value []
execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.white.k4 run data modify storage decrypto:history pending set from entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.white.k4
function decrypto:notes/history_items
execute unless data storage decrypto:history row.contents.extra[0] run data remove storage decrypto:history row.contents.extra
data modify storage decrypto:history body append from storage decrypto:history row
data modify storage decrypto:history body append value {"type":"minecraft:plain_message","width":460,"contents":{"text":"蓝队 · 已公开历史提示","color":"blue","bold":true}}
data modify storage decrypto:history row set value {"type":"minecraft:plain_message","width":460,"contents":{"text":"1：","extra":[]}}
data modify storage decrypto:history pending set value []
execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.black.k1 run data modify storage decrypto:history pending set from entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.black.k1
function decrypto:notes/history_items
execute unless data storage decrypto:history row.contents.extra[0] run data remove storage decrypto:history row.contents.extra
data modify storage decrypto:history body append from storage decrypto:history row
data modify storage decrypto:history row set value {"type":"minecraft:plain_message","width":460,"contents":{"text":"2：","extra":[]}}
data modify storage decrypto:history pending set value []
execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.black.k2 run data modify storage decrypto:history pending set from entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.black.k2
function decrypto:notes/history_items
execute unless data storage decrypto:history row.contents.extra[0] run data remove storage decrypto:history row.contents.extra
data modify storage decrypto:history body append from storage decrypto:history row
data modify storage decrypto:history row set value {"type":"minecraft:plain_message","width":460,"contents":{"text":"3：","extra":[]}}
data modify storage decrypto:history pending set value []
execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.black.k3 run data modify storage decrypto:history pending set from entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.black.k3
function decrypto:notes/history_items
execute unless data storage decrypto:history row.contents.extra[0] run data remove storage decrypto:history row.contents.extra
data modify storage decrypto:history body append from storage decrypto:history row
data modify storage decrypto:history row set value {"type":"minecraft:plain_message","width":460,"contents":{"text":"4：","extra":[]}}
data modify storage decrypto:history pending set value []
execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.black.k4 run data modify storage decrypto:history pending set from entity @e[tag=dc.notes_table,limit=1] data.decrypto.sync_history.black.k4
function decrypto:notes/history_items
execute unless data storage decrypto:history row.contents.extra[0] run data remove storage decrypto:history row.contents.extra
data modify storage decrypto:history body append from storage decrypto:history row
execute if data entity @e[tag=dc.notes_table,limit=1] data.decrypto.history_pages[] run data modify storage decrypto:history body append from entity @e[tag=dc.notes_table,limit=1] data.decrypto.history_pages[]
function decrypto:notes/history_dialog with storage decrypto:history
