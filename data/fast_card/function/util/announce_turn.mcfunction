# 用临时标签确保文本中的玩家名只来自当前牌桌
scoreboard players operation #ctx_id fc_ctx = @s fc_id
scoreboard players operation #ctx_turn fc_ctx = @s fc_turn
tag @a[tag=fc.announced_turn] remove fc.announced_turn
execute as @a[tag=fc.player] if score @s fc_id = #ctx_id fc_ctx if score @s fc_seat = #ctx_turn fc_ctx run tag @s add fc.announced_turn
# 原中文：["现在由 "," 按Q传出一张牌。"]
execute as @a[tag=fc.player] if score @s fc_id = #ctx_id fc_ctx run tellraw @s [{text:'[Fast Card] ',color:'gold'},{"translate":"fimel_card.game.01.fast_card.util.announce_turn.text_001","fallback":"现在由 ",color:'gray'},{selector:'@a[tag=fc.announced_turn,limit=1]',color:'yellow'},{"translate":"fimel_card.game.01.fast_card.util.announce_turn.text_002","fallback":" 按%1$s传出一张牌。","with":[{"keybind":"key.drop"}],color:'gray'}]
# 原中文：["当前出牌："]
execute as @a[tag=fc.player] if score @s fc_id = #ctx_id fc_ctx run title @s actionbar [{"translate":"fimel_card.game.01.fast_card.util.announce_turn.text_003","fallback":"当前出牌：",color:'gray'},{selector:'@a[tag=fc.announced_turn,limit=1]',color:'yellow'}]
tag @a[tag=fc.announced_turn] remove fc.announced_turn
