execute as @a[tag=sgs.audience] if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_seat run function sanguosha:feedback/notice {"text":{"text":"没有与展示牌同花色的手牌，火攻结算结束。","color":"yellow"}}
tellraw @a[tag=sgs.audience] [{text:"[三国杀] 火攻结算结束，未造成伤害。",color:"gray"}]
