function decrypto:player/audience
function decrypto:round/generate_code
scoreboard players operation @s dc_b1 = #code1 dc_ctx
scoreboard players operation @s dc_b2 = #code2 dc_ctx
scoreboard players operation @s dc_b3 = #code3 dc_ctx
# 原中文：["[谍报风云] ","红队密码已结算；现在由蓝队加密者生成并提交提示。"]
tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.start_black.text_002","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.round.start_black.text_001","fallback":"红队密码已结算；现在由蓝队加密者生成并提交提示。",color:'yellow'}]
function decrypto:round/start_black_prompt
