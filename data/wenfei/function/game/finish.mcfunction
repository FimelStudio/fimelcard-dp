scoreboard players set @s wq_state 0
function wenfei:player/mark_audience
# 原中文：["══ 问非所答·最终成绩 ══"]
tellraw @a[tag=wq.audience] {"translate":"fimel_card.game.08.wenfei.game.finish.text_001","fallback":"══ 问非所答·最终成绩 ══",color:"gold"}
scoreboard players set #best wq_ctx -1
execute as @a[tag=wq.audience] if score @s wq_score > #best wq_ctx run scoreboard players operation #best wq_ctx = @s wq_score
execute as @a[tag=wq.audience] run function wenfei:game/rank_player
# 原中文：["获胜：","（并列最高分共同获胜）"]
execute as @a[tag=wq.audience] if score @s wq_score = #best wq_ctx run tellraw @a[tag=wq.audience] [{"translate":"fimel_card.game.08.wenfei.game.finish.text_002","fallback":"获胜：",color:"gold"},{selector:"@s"},{"translate":"fimel_card.game.08.wenfei.game.finish.text_003","fallback":"（并列最高分共同获胜）"}]
tag @a[tag=ct.final_winner] remove ct.final_winner
execute as @a[tag=wq.audience] if score @s wq_score = #best wq_ctx run tag @s add ct.final_winner
# 原中文：["最终胜利者"]
execute if entity @a[tag=ct.final_winner] run function cardtable:game/result/title {audience:"@a[tag=wq.audience]",title:{"translate":"fimel_card.game.08.wenfei.game.finish.text_004","fallback":"最终胜利者",color:"gold",bold:true},subtitle:{selector:"@a[tag=ct.final_winner]"}}
tag @a[tag=ct.final_winner] remove ct.final_winner
function wenfei:log {text:"正常完成全部回合"}
function wenfei:game/abort
