# 原中文：["暂无手牌"]
data modify storage fimel_title:io text set value {"translate":"fimel_card.game.11.uno.hud.no_cards.text_001","fallback":"暂无手牌",color:"gray",shadow_color:0}
# 原中文：["正在发牌…"]
execute if score @e[tag=un.current,limit=1] un_state matches 1 run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score @e[tag=un.current,limit=1] un_state matches 1 run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.11.uno.hud.no_cards.text_002","fallback":"正在发牌…"}
data modify storage fimel_title:io y set value 8.0d
function uno:hud/text_default
