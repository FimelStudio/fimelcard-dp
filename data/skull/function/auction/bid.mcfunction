scoreboard players operation #bid sk_ctx = #choice sk_ctx
# 20至24张使用70至74，保留30的放弃动作，兼容重载前的旧按钮。
execute if score #choice sk_ctx matches 11..29 run scoreboard players remove #bid sk_ctx 10
execute if score #choice sk_ctx matches 70..74 run scoreboard players remove #bid sk_ctx 50
execute unless score #bid sk_ctx > @s sk_bid run return 0
execute if score #bid sk_ctx > @s sk_total run return 0
execute if score #bid sk_ctx < @a[tag=sk.actor,limit=1] sk_count run return 0
execute unless entity @a[tag=sk.actor,scores={sk_pass=0}] run return 0
scoreboard players operation @s sk_bid = #bid sk_ctx
scoreboard players operation @s sk_lead = #actor_seat sk_ctx
scoreboard players set @s sk_state 3
dialog clear @a[tag=sk.actor,limit=1]
function skull:player/audience
# 原中文：["[骷髅牌] "," 叫号：","@s"," 张花。"]
tellraw @a[tag=sk.audience] [{"translate":"fimel_card.game.09.skull.auction.bid.text_003","fallback":"[骷髅牌] ",color:"gold"},{selector:"@a[tag=sk.actor,limit=1]"},{"translate":"fimel_card.game.09.skull.auction.bid.text_001","fallback":" 叫号：",color:"yellow"},{score:{name:"@s",objective:"sk_bid"}},{"translate":"fimel_card.game.09.skull.auction.bid.text_002","fallback":" 张花。"}]
function skull:log {text:"有效叫号：进入或继续竞标"}
execute if score @s sk_bid = @s sk_total run return run function skull:challenge/start
function skull:round/next_turn
