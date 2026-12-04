# 成功施法后继续按Q，或丢出第9格黑色染料结束。
execute as @a[tag=ab.actor,limit=1] run function abraca:ui/open_cast
# 原中文：["[出包魔法师] ","可继续施法，或按Q丢出第9格黑色染料，补牌并交给下一位玩家。"]
tellraw @a[tag=ab.actor,limit=1] [{"translate":"fimel_card.game.04.abraca.turn.continue.text_002","fallback":"[出包魔法师] ",color:'dark_purple'},{"translate":"fimel_card.game.04.abraca.turn.continue.text_001","fallback":"可继续施法，或按%1$s丢出第9格黑色染料，补牌并交给下一位玩家。","with":[{"keybind":"key.drop"}],color:'gray'}]
