execute if score @s dc_mode matches 4 run return run function decrypto:sync/end_records
# 在清理玩家状态和左上角面板前，向本桌玩家公开本局密码词语。
scoreboard players operation #ctx dc_ctx = @s dc_id
tag @a[tag=dc.end_audience] remove dc.end_audience
execute as @a[tag=dc.player] if score @s dc_id = #ctx dc_ctx run tag @s add dc.end_audience
function decrypto:hud/load_keywords
# 原中文：["════ 本局密码词语公开 ════"]
tellraw @a[tag=dc.end_audience] [{"translate":"fimel_card.game.06.decrypto.game.announce_keywords.text_001","fallback":"════ 本局密码词语公开 ════",color:'gold',bold:true}]
# 原中文：["红队："]
execute if score @s dc_mode matches 4 run tellraw @a[tag=dc.end_audience] [{"translate":"fimel_card.game.06.decrypto.game.announce_keywords.text_002","fallback":"红队：",color:'red',bold:true},{nbt:'white',storage:'decrypto:hud',interpret:true,color:'aqua'}]
# 原中文：["蓝队："]
execute if score @s dc_mode matches 4 run tellraw @a[tag=dc.end_audience] [{"translate":"fimel_card.game.06.decrypto.game.announce_keywords.text_003","fallback":"蓝队：",color:'blue',bold:true},{nbt:'black',storage:'decrypto:hud',interpret:true,color:'light_purple'}]
# 原中文：["合作队："]
execute if score @s dc_mode matches 3 run tellraw @a[tag=dc.end_audience] [{"translate":"fimel_card.game.06.decrypto.game.announce_keywords.text_004","fallback":"合作队：",color:'white',bold:true},{nbt:'white',storage:'decrypto:hud',interpret:true,color:'aqua'}]
tag @a[tag=dc.end_audience] remove dc.end_audience
