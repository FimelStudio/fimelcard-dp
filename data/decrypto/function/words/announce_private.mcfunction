scoreboard players operation #ctx dc_ctx = @s dc_id
function decrypto:hud/load_keywords
# 原中文：["[本局己方词条] "]
execute as @a[tag=dc.player,scores={dc_team=1}] if score @s dc_id = #ctx dc_ctx run tellraw @s [{"translate":"fimel_card.game.06.decrypto.words.announce_private.text_001","fallback":"[本局己方词条] ",color:'white',bold:true},{nbt:'white',storage:'decrypto:hud',interpret:true,color:'aqua'}]
# 原中文：["[本局己方词条] "]
execute if score @s dc_mode matches 4 as @a[tag=dc.player,scores={dc_team=2}] if score @s dc_id = #ctx dc_ctx run tellraw @s [{"translate":"fimel_card.game.06.decrypto.words.announce_private.text_001","fallback":"[本局己方词条] ",color:'white',bold:true},{nbt:'black',storage:'decrypto:hud',interpret:true,color:'light_purple'}]
