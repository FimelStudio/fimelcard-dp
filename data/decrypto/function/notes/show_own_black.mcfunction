function decrypto:notes/bind
execute unless score #notes_ok dc_ctx matches 1 run return 0
# 原中文：["—— 密电记录·蓝队 ——"]
tellraw @s [{"translate":"fimel_card.game.06.decrypto.notes.show_own_black.text_001","fallback":"—— 密电记录·蓝队 ——",color:'blue',bold:true}]
tellraw @s [{text:'1：',color:'gold'},{nbt:'data.decrypto.sync_history.black.k1[]',entity:'@e[tag=dc.notes_table,limit=1]',interpret:true,separator:{text:'、',color:'gray'}}]
tellraw @s [{text:'2：',color:'gold'},{nbt:'data.decrypto.sync_history.black.k2[]',entity:'@e[tag=dc.notes_table,limit=1]',interpret:true,separator:{text:'、',color:'gray'}}]
tellraw @s [{text:'3：',color:'gold'},{nbt:'data.decrypto.sync_history.black.k3[]',entity:'@e[tag=dc.notes_table,limit=1]',interpret:true,separator:{text:'、',color:'gray'}}]
tellraw @s [{text:'4：',color:'gold'},{nbt:'data.decrypto.sync_history.black.k4[]',entity:'@e[tag=dc.notes_table,limit=1]',interpret:true,separator:{text:'、',color:'gray'}}]
