# 密码必须固化为面板内的文字；不能让延迟解析的组件引用共享storage。
execute store result storage decrypto:title password.d1 int 1 run scoreboard players get @s dc_b1
execute store result storage decrypto:title password.d2 int 1 run scoreboard players get @s dc_b2
execute store result storage decrypto:title password.d3 int 1 run scoreboard players get @s dc_b3
# 原中文：["本轮密码："]
data modify storage decrypto:title password.label set value {"translate":"fimel_card.game.06.decrypto.title.append_black_password.text_001","fallback":"本轮密码："}
function cardtable:i18n/call {"fn":"decrypto:title/password_text","source":"storage","target":"decrypto:title","path":"password","prefix":"password.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
data modify storage fimel_title:io font set value "minecraft:default_mod"
data modify storage fimel_title:io neg_font set value "minecraft:default_neg"
data modify storage fimel_title:io x set value 24.0d
data modify storage fimel_title:io y set value -192.0d
data modify storage fimel_title:io dx set value 0.0d
data modify storage fimel_title:io dy set value 0.0d
data modify storage fimel_title:io align set value "left"
data modify storage fimel_title:io origin set value "up-left"
function fimel_title:new_text
