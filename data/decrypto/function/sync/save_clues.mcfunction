execute unless score @s dc_state matches 2 run return 0
execute if score #sync_team dc_ctx matches 1 if data entity @s data.decrypto.sync.white.clues run return 0
execute if score #sync_team dc_ctx matches 2 if data entity @s data.decrypto.sync.black.clues run return 0
execute if score #sync_team dc_ctx matches 1 run data modify entity @s data.decrypto.sync.white.clues set from storage decrypto:input clues
execute if score #sync_team dc_ctx matches 2 run data modify entity @s data.decrypto.sync.black.clues set from storage decrypto:input clues
function decrypto:player/audience
tag @a[tag=dc.sync_submitter] remove dc.sync_submitter
execute as @a[tag=dc.audience,scores={dc_encoder=1}] if score @s dc_team = #sync_team dc_ctx run tag @s add dc.sync_submitter
# 原中文：["[谍报风云] "," 已提交加密提示。"]
tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.sync.save_clues.text_002","fallback":"[谍报风云] ",color:"aqua"},{selector:"@a[tag=dc.sync_submitter]",color:"gold"},{"translate":"fimel_card.game.06.decrypto.sync.save_clues.text_001","fallback":" 已提交加密提示。",color:"green"}]
execute if score @s dc_mode matches 3 if data entity @s data.decrypto.sync.white.clues run return run function decrypto:sync/open_guesses
execute if data entity @s data.decrypto.sync.white.clues if data entity @s data.decrypto.sync.black.clues run return run function decrypto:sync/open_guesses
function decrypto:hint/update
