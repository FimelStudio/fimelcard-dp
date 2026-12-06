# 原中文：["已出完手牌"]
data modify storage fimel_title:io text set value {"translate":"fimel_card.game.18.guandan.hud.empty_hand.text_001","fallback":"已出完手牌",color:"gray",shadow_color:0}
# 原中文：["正在发牌…"]
execute if score @e[tag=gd.current,limit=1] gd_state matches 1 run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score @e[tag=gd.current,limit=1] gd_state matches 1 run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.18.guandan.hud.empty_hand.text_002","fallback":"正在发牌…"}
data modify storage fimel_title:io y set value 18.0d
function guandan:hud/text_default
