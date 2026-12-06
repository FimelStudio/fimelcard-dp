execute unless score @s dc_state matches 5 run return 0
execute unless data storage decrypto:guess {phase:5} unless data storage decrypto:guess {phase:6} unless data storage decrypto:guess {phase:7} unless data storage decrypto:guess {phase:8} run return 0
$execute if data entity @s data.decrypto.sync.answers.p$(phase) run return 0
$data modify entity @s data.decrypto.sync.answers.p$(phase) set from storage decrypto:guess answer
function decrypto:player/audience
# 原中文：[" 已提交一组答案。"]
tellraw @a[tag=dc.audience] [{selector:"@a[tag=dc.sync_submitter]",color:"gold"},{"translate":"fimel_card.game.06.decrypto.sync.store_answers.text_001","fallback":" 已提交一组答案。",color:"green"}]
execute unless data entity @s data.decrypto.sync.answers.p6 run return 0
execute if score @s dc_mode matches 4 unless data entity @s data.decrypto.sync.answers.p8 run return 0
execute if score @s dc_round matches 2.. unless data entity @s data.decrypto.sync.answers.p5 run return 0
execute if score @s dc_round matches 2.. if score @s dc_mode matches 4 unless data entity @s data.decrypto.sync.answers.p7 run return 0
function decrypto:sync/resolve
