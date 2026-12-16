scoreboard players operation #ctx dc_ctx = @s dc_id
tag @a[tag=dc.round_audience] remove dc.round_audience
execute as @a[tag=dc.player] if score @s dc_id = #ctx dc_ctx run tag @s add dc.round_audience
# 原中文：["[谍报风云] 第 "," 回合开始"]
execute if score @s dc_mode matches 3 run tellraw @a[tag=dc.round_audience] [{"translate":"fimel_card.game.06.decrypto.round.announce_start.text_001","fallback":"[谍报风云] 第 ","color":"aqua"},{"score":{"name":"@s","objective":"dc_round"},"color":"yellow"},{"text":" / ","color":"gray"},{"text":"5","color":"yellow"},{"translate":"fimel_card.game.06.decrypto.round.announce_start.text_002","fallback":" 回合开始","color":"gold"}]
# 原中文：["[谍报风云] 第 "," 回合开始"]
execute if score @s dc_mode matches 4 run tellraw @a[tag=dc.round_audience] [{"translate":"fimel_card.game.06.decrypto.round.announce_start.text_001","fallback":"[谍报风云] 第 ","color":"aqua"},{"score":{"name":"@s","objective":"dc_round"},"color":"yellow"},{"text":" / ","color":"gray"},{"score":{"name":"@s","objective":"dc_round_limit"},"color":"yellow"},{"translate":"fimel_card.game.06.decrypto.round.announce_start.text_002","fallback":" 回合开始","color":"gold"}]
tag @a[tag=dc.round_audience] remove dc.round_audience
