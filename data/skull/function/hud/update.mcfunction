function skull:player/audience
function skull:visual/refresh
# 原中文：["本轮出牌数量\n"]
data modify storage skull:hud text set value {"translate":"fimel_card.game.09.skull.hud.update.text_001","fallback":"本轮出牌数量\n",color:"gold",bold:false,extra:[]}
execute as @a[tag=sk.audience] run function skull:hud/player
execute as @e[type=minecraft:text_display,tag=sk.board] if score @s sk_id = #ctx sk_ctx run data modify entity @s text set from storage skull:hud text
