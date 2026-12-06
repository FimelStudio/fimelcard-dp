# 密码必须固化为面板内的文字；不能让延迟解析的组件引用共享storage。
execute store result storage decrypto:title password.d1 int 1 run scoreboard players get @s dc_w1
execute store result storage decrypto:title password.d2 int 1 run scoreboard players get @s dc_w2
execute store result storage decrypto:title password.d3 int 1 run scoreboard players get @s dc_w3
# 原中文：["本轮密码："]
data modify storage decrypto:title password.label set value "fimel_card.game.06.decrypto.title.append_white_password.text_001"
function decrypto:title/password_text with storage decrypto:title password
data modify storage fimel_title:io font set value "minecraft:default_mod"
data modify storage fimel_title:io neg_font set value "minecraft:default_neg"
data modify storage fimel_title:io x set value 24.0d
data modify storage fimel_title:io y set value -192.0d
data modify storage fimel_title:io dx set value 0.0d
data modify storage fimel_title:io dy set value 0.0d
data modify storage fimel_title:io align set value "left"
data modify storage fimel_title:io origin set value "up-left"
function fimel_title:new_text
