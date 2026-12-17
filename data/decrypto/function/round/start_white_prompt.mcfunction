function decrypto:prompt/reset_instructions
function decrypto:table/clear
scoreboard players set @s dc_review 0
scoreboard players set @s dc_review_end 0
data remove entity @s data.decrypto.legacy_books
data remove entity @s data.decrypto.round
execute if score @s dc_mode matches 4 run return run function decrypto:sync/begin
execute if score @s dc_encode_limit matches 1.. run return run function decrypto:sync/begin
execute if score @s dc_guess_limit matches 1.. run return run function decrypto:sync/begin
function decrypto:input/new_book_token
scoreboard players set @s dc_state 2
function decrypto:title/update_all
scoreboard players set @s dc_clue 0
scoreboard players operation #ctx dc_ctx = @s dc_id
scoreboard players operation #prompt_input dc_ctx = @s dc_input
# 保留原有私密密码聊天提示，仅发给本桌当前加密者。
tag @a[tag=dc.prompt_audience] remove dc.prompt_audience
execute as @a[tag=dc.player,scores={dc_team=1,dc_encoder=1}] if score @s dc_id = #ctx dc_ctx run tag @s add dc.prompt_audience
# 原中文：["[本轮密码] "]
tellraw @a[tag=dc.prompt_audience] [{"translate":"fimel_card.game.06.decrypto.round.start_white_prompt.text_002","fallback":"[本轮密码] ",color:'gold'},{score:{name:'@s',objective:'dc_w1'}},{text:' - '},{score:{name:'@s',objective:'dc_w2'}},{text:' - '},{score:{name:'@s',objective:'dc_w3'}}]
tag @a[tag=dc.prompt_audience] remove dc.prompt_audience
execute as @a[tag=dc.player,scores={dc_team=1,dc_encoder=1}] if score @s dc_id = #ctx dc_ctx run function decrypto:prompt/give_selected
# 原中文：["[谍报风云] ","现在由红队加密者填写并提交三条提示。"]
execute as @a[tag=dc.player] if score @s dc_id = #ctx dc_ctx run tellraw @s [{"translate":"fimel_card.game.06.decrypto.round.start_white_prompt.text_003","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.round.start_white_prompt.text_001","fallback":"现在由红队加密者填写并提交三条提示。",color:'yellow'}]
