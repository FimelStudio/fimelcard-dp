# 原中文：["没有与展示牌同花色的手牌，火攻结算结束。"]
execute as @a[tag=sgs.audience] if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_seat run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.fire.no_cost.text_001","fallback":"没有与展示牌同花色的手牌，火攻结算结束。","color":"yellow"}}
# 原中文：["[三国杀] 火攻结算结束，未造成伤害。"]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.fire.no_cost.text_002","fallback":"[三国杀] 火攻结算结束，未造成伤害。",color:"gray"}]
