function sanguosha:audio/stop_music
scoreboard players operation #result_seat sgs_ctx = @s sgs_seat
scoreboard players set #won sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #result_seat sgs_ctx run function sanguosha:feedback/check_winner
title @s times 10 100 20
# 原中文：["三国杀 · 对局结束"]
title @s title {"translate":"fimel_card.game.24.sanguosha.feedback.result_player.text_001","fallback":"三国杀 · 对局结束",color:"gold"}
# 原中文：["你所在的阵营获胜！"]
execute if score #won sgs_ctx matches 1 run title @s subtitle {"translate":"fimel_card.game.24.sanguosha.feedback.result_player.text_002","fallback":"你所在的阵营获胜！",color:"green"}
# 原中文：["本局惜败，下次再战。"]
execute unless score #won sgs_ctx matches 1 run title @s subtitle {"translate":"fimel_card.game.24.sanguosha.feedback.result_player.text_003","fallback":"本局惜败，下次再战。",color:"yellow"}
execute if score #won sgs_ctx matches 1 at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.45
execute unless score #won sgs_ctx matches 1 at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.5
execute if score #won sgs_ctx matches 1 at @s run particle minecraft:firework ~ ~1.5 ~ 0.2 0.3 0.2 0.02 12 force @s
