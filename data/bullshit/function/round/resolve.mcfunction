execute unless score @s bw_state matches 2 run return 0
scoreboard players set @s bw_state 4
scoreboard players set @s bw_timer 140
function bullshit:player/mark_audience
scoreboard players operation #ctx bw_ctx = @s bw_id
tellraw @a[tag=bw.audience] {translate:"fimel_card.game.05.bullshit.round.resolve.accusation",fallback:"大聪明 %1$s 指认了 %2$s。",with:[{selector:"@a[tag=bw.audience,tag=bw.smart,limit=1]",color:"gold"},{selector:"@a[tag=bw.audience,tag=bw.guess,limit=1]",color:"aqua"}]}
# 原中文：["════ 本轮身份公开 ════"]
tellraw @a[tag=bw.audience] [{"translate":"fimel_card.game.05.bullshit.round.resolve.text_001","fallback":"════ 本轮身份公开 ════",color:'yellow',bold:true}]
# 原中文：[" 是大聪明。"]
execute as @a[tag=bw.smart] if score @s bw_id = #ctx bw_ctx run tellraw @a[tag=bw.audience] [{selector:'@s',color:'gold'},{"translate":"fimel_card.game.05.bullshit.round.resolve.text_002","fallback":" 是大聪明。",color:'yellow'}]
# 原中文：[" 是老实人。"]
execute as @a[tag=bw.honest] if score @s bw_id = #ctx bw_ctx run tellraw @a[tag=bw.audience] [{selector:'@s',color:'green'},{"translate":"fimel_card.game.05.bullshit.round.resolve.text_003","fallback":" 是老实人。",color:'green'}]
# 原中文：[" 是瞎掰人。"]
execute as @a[tag=bw.bluffer] if score @s bw_id = #ctx bw_ctx run tellraw @a[tag=bw.audience] [{selector:'@s',color:'light_purple'},{"translate":"fimel_card.game.05.bullshit.round.resolve.text_004","fallback":" 是瞎掰人。",color:'light_purple'}]
execute as @a[tag=bw.guess] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 2 run scoreboard players add @a[tag=bw.audience,tag=bw.smart,limit=1] bw_score 1
execute as @a[tag=bw.guess] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 2 run scoreboard players add @s bw_score 1
# 原中文：["[瞎掰王] ","指认正确：大聪明与老实人各得1分。"]
execute as @a[tag=bw.guess] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 2 run tellraw @a[tag=bw.audience] [{"translate":"fimel_card.game.05.bullshit.round.resolve.text_009","fallback":"[瞎掰王] ",color:'yellow'},{"translate":"fimel_card.game.05.bullshit.round.resolve.text_005","fallback":"指认正确：大聪明与老实人各得1分。",color:'green'}]
execute as @a[tag=bw.guess] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 3 run scoreboard players add @s bw_score 1
# 原中文：["[瞎掰王] ","指认错误：被指认的瞎掰人得1分。"]
execute as @a[tag=bw.guess] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 3 run tellraw @a[tag=bw.audience] [{"translate":"fimel_card.game.05.bullshit.round.resolve.text_009","fallback":"[瞎掰王] ",color:'yellow'},{"translate":"fimel_card.game.05.bullshit.round.resolve.text_006","fallback":"指认错误：被指认的瞎掰人得1分。",color:'red'}]
execute as @a[tag=bw.player,scores={bw_bs=1}] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 3 run scoreboard players add @a[tag=bw.audience,tag=bw.smart,limit=1] bw_score 1
execute as @a[tag=bw.player,scores={bw_bs=1}] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 3 run scoreboard players remove @s bw_score 1
# 原中文：["[净他喵扯淡！] ","打中瞎掰人：大聪明+1，目标-1。"]
execute as @a[tag=bw.player,scores={bw_bs=1}] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 3 run tellraw @a[tag=bw.audience] [{"translate":"fimel_card.game.05.bullshit.round.resolve.text_010","fallback":"[净他喵扯淡！] ",color:'red'},{"translate":"fimel_card.game.05.bullshit.round.resolve.text_007","fallback":"打中瞎掰人：大聪明+1，目标-1。",color:'green'}]
execute as @a[tag=bw.player,scores={bw_bs=1}] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 2 run scoreboard players remove @a[tag=bw.audience,tag=bw.smart,limit=1] bw_score 3
execute as @a[tag=bw.player,scores={bw_bs=1}] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 2 run scoreboard players remove @s bw_score 1
# 原中文：["[净他喵扯淡！] ","误伤老实人：大聪明-3，老实人-1。"]
execute as @a[tag=bw.player,scores={bw_bs=1}] if score @s bw_id = #ctx bw_ctx if score @s bw_role matches 2 run tellraw @a[tag=bw.audience] [{"translate":"fimel_card.game.05.bullshit.round.resolve.text_010","fallback":"[净他喵扯淡！] ",color:'red'},{"translate":"fimel_card.game.05.bullshit.round.resolve.text_008","fallback":"误伤老实人：大聪明-3，老实人-1。",color:'red'}]
clear @a[tag=bw.audience,tag=bw.smart] minecraft:paper[minecraft:custom_data~{bullshit:{card:1b}}]
clear @a[tag=bw.audience,tag=bw.smart] minecraft:lime_dye[minecraft:custom_data~{bullshit:{card:1b}}]
dialog clear @a[tag=bw.audience]
tellraw @a[tag=bw.audience] {translate:"fimel_card.game.05.bullshit.round.resolve.wait",fallback:"本轮结算已公布，7秒后继续。",color:"gray"}
tag @a[tag=bw.audience] remove bw.audience
tag @a[tag=bw.guess] remove bw.guess
