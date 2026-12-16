execute store result storage guandan:hud public_count int 1 run scoreboard players get @s gd_count
function cardtable:i18n/call {"fn":"guandan:hud/public_label","source":"storage","target":"guandan:hud","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
data modify storage fimel_title:io text.extra append from entity @s data.gd_name
execute unless entity @s[tag=gd.bot] if entity @e[tag=gd.current,scores={gd_state=2..3,gd_limit=1..,gd_clock=1..},limit=1] run function guandan:hud/countdown
execute if score @e[tag=gd.current,limit=1] gd_show matches 1 run function guandan:hud/public_count with storage guandan:hud
execute if score @s gd_seat = @e[tag=gd.current,limit=1] gd_turn run data modify storage fimel_title:io text.extra append value {text:" ◀",color:"green"}
data modify storage fimel_title:io font set value "minecraft:default_mod"
data modify storage fimel_title:io neg_font set value "minecraft:default_neg"
data modify storage fimel_title:io dx set value 0.0d
data modify storage fimel_title:io dy set value 0.0d
function fimel_title:new_text
# 原中文：["本轮："]
data modify storage fimel_title:io text set value {"translate":"fimel_card.game.18.guandan.hud.public_row.text_001","fallback":"本轮：",color:"gray",shadow_color:0,extra:[]}
data modify storage guandan:hud shown set from entity @s data.last_play
# 原中文：["尚未出牌"]
execute unless data storage guandan:hud shown[0] run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.18.guandan.hud.public_row.text_002","fallback":"尚未出牌"}
function guandan:hud/public_cards
data modify storage fimel_title:io font set value "card:guandan/public"
data modify storage fimel_title:io neg_font set value "card:guandan/public_neg"
data modify storage fimel_title:io dy set value -20.0d
function fimel_title:new_text
execute unless data entity @s data.last_play[0] run return 0
data modify storage fimel_title:io text set value {text:"",color:"gray",shadow_color:0}
# Resolve the label now, not later in the viewer context.
data modify storage cardtable:i18n value set from entity @s data.last_label
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
data modify storage fimel_title:io text merge from storage cardtable:i18n component
data modify storage fimel_title:io font set value "minecraft:default_mod"
data modify storage fimel_title:io neg_font set value "minecraft:default_neg"
data modify storage fimel_title:io dy set value -22.0d
function fimel_title:new_text
