execute unless score @s ct_state matches 1 run return fail
execute unless score @a[tag=ct.voter,limit=1] ct_id = @s ct_id run return fail
# 同一玩家每场游戏只能投一次
# 原中文：["[牌桌] ","你已经投过结束票了。"]
execute if score @a[tag=ct.voter,limit=1] ct_voted matches 1 run tellraw @a[tag=ct.voter,limit=1] [{"translate":"fimel_card.common.cardtable.vote.accept.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{"translate":"fimel_card.common.cardtable.vote.accept.text_001","fallback":"你已经投过结束票了。",color:'yellow'}]
execute if score @a[tag=ct.voter,limit=1] ct_voted matches 1 run return fail

scoreboard players set @a[tag=ct.voter,limit=1] ct_voted 1
function cardtable:vote/count
execute store result storage cardtable:debug votes int 1 run scoreboard players get @s ct_votes
function cardtable:debug/log_vote with storage cardtable:debug
scoreboard players operation #ctx_id ct_ctx = @s ct_id
# 原中文：["[牌桌] "," 投票结束游戏（"]
execute as @a[tag=ct.player] if score @s ct_id = #ctx_id ct_ctx run tellraw @s [{"translate":"fimel_card.common.cardtable.vote.accept.text_003","fallback":"[牌桌] ",color:'dark_aqua'},{selector:'@a[tag=ct.voter,limit=1]',color:'yellow'},{"translate":"fimel_card.common.cardtable.vote.accept.text_002","fallback":" 投票结束游戏（",color:'gray'},{score:{name:'@e[tag=ct.vote_controller,limit=1]',objective:'ct_votes'},color:'gold'},{text:'/',color:'gray'},{score:{name:'#vote_need',objective:'ct_ctx'},color:'gold'},{text:'）。',color:'gray'}]

function cardtable:vote/refresh
