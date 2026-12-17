execute unless data entity @s data.decrypto.history_pages run data modify entity @s data.decrypto.history_pages set value []
data modify storage decrypto:review page set value {type:"minecraft:plain_message",width:460,contents:{text:"",extra:[]}}
data modify storage decrypto:review page.contents.extra set from entity @s data.decrypto.review_text
data modify entity @s data.decrypto.history_pages append from storage decrypto:review page
data modify storage decrypto:review page set value {"type":"minecraft:plain_message","width":460,"contents":{"text":"红队提示：","color":"red","extra":[]}}
execute if data entity @s data.decrypto.sync.white.clues[0] run data modify storage decrypto:review page.contents.extra append from entity @s data.decrypto.sync.white.clues[0]
data modify storage decrypto:review page.contents.extra append value {text:" / "}
execute if data entity @s data.decrypto.sync.white.clues[1] run data modify storage decrypto:review page.contents.extra append from entity @s data.decrypto.sync.white.clues[1]
data modify storage decrypto:review page.contents.extra append value {text:" / "}
execute if data entity @s data.decrypto.sync.white.clues[2] run data modify storage decrypto:review page.contents.extra append from entity @s data.decrypto.sync.white.clues[2]
data modify storage decrypto:review page.contents.extra append value {text:" / "}
data modify entity @s data.decrypto.history_pages append from storage decrypto:review page
data modify storage decrypto:review page set value {"type":"minecraft:plain_message","width":460,"contents":{"text":"蓝队提示：","color":"blue","extra":[]}}
execute if data entity @s data.decrypto.sync.black.clues[0] run data modify storage decrypto:review page.contents.extra append from entity @s data.decrypto.sync.black.clues[0]
data modify storage decrypto:review page.contents.extra append value {text:" / "}
execute if data entity @s data.decrypto.sync.black.clues[1] run data modify storage decrypto:review page.contents.extra append from entity @s data.decrypto.sync.black.clues[1]
data modify storage decrypto:review page.contents.extra append value {text:" / "}
execute if data entity @s data.decrypto.sync.black.clues[2] run data modify storage decrypto:review page.contents.extra append from entity @s data.decrypto.sync.black.clues[2]
data modify storage decrypto:review page.contents.extra append value {text:" / "}
execute if score @s dc_mode matches 4 run data modify entity @s data.decrypto.history_pages append from storage decrypto:review page
