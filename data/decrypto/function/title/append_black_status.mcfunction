data modify storage fimel_title:io font set value "minecraft:default_mod"
data modify storage fimel_title:io neg_font set value "minecraft:default_neg"
# 原中文：["己方："]
data modify storage fimel_title:io text set value [{text:'    ',bold:false},{"translate":"fimel_card.game.06.decrypto.title.append_black_status.text_001","fallback":"己方：",bold:false,color:'aqua'}]
data modify storage fimel_title:io text append from storage decrypto:hud black.extra[0]
data modify storage fimel_title:io text append from storage decrypto:hud black.extra[1]
data modify storage fimel_title:io text append from storage decrypto:hud black.extra[2]
data modify storage fimel_title:io text append from storage decrypto:hud black.extra[3]
data modify storage fimel_title:io text append from storage decrypto:hud black.extra[4]
data modify storage fimel_title:io text append from storage decrypto:hud black.extra[5]
data modify storage fimel_title:io text append from storage decrypto:hud black.extra[6]
data modify storage fimel_title:io text append from storage decrypto:hud black.extra[7]
data modify storage fimel_title:io x set value 24.0d
data modify storage fimel_title:io y set value -170.0d
data modify storage fimel_title:io dx set value 0.0d
data modify storage fimel_title:io dy set value 0.0d
data modify storage fimel_title:io align set value "left"
data modify storage fimel_title:io origin set value "up-left"
function fimel_title:new_text
execute if score @s dc_encoder matches 1 as @e[type=minecraft:marker,tag=dc.controller,tag=dc.title_controller,scores={dc_state=4},limit=1] run function decrypto:title/append_black_password

execute if score @s dc_encoder matches 1 as @e[type=minecraft:marker,tag=dc.controller,tag=dc.title_controller,scores={dc_state=2,dc_sync=1},limit=1] run function decrypto:title/append_black_password
