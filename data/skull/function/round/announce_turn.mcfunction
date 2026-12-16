function skull:player/audience
scoreboard players operation #turn sk_ctx = @s sk_turn
# 原中文：["[骷髅牌] 轮到 "," 行动。"]
execute as @a[tag=sk.audience] if score @s sk_seat = #turn sk_ctx run tellraw @a[tag=sk.audience] [{"translate":"fimel_card.game.09.skull.round.announce_turn.text_001","fallback":"[骷髅牌] 轮到 ",color:"yellow"},{selector:"@s"},{"translate":"fimel_card.game.09.skull.round.announce_turn.text_002","fallback":" 行动。"}]
