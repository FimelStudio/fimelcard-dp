# 与左上角笔记共用 BetterTitle 的 Actionbar，避免互相覆盖。
# 原中文：["等待其他玩家提交"]
data modify storage fimel_title:io text set value [{"translate":"fimel_card.game.06.decrypto.title.append_action.text_001","fallback":"等待其他玩家提交",color:"gray"}]
# 原中文：["本轮轮空 · 可查看笔记"]
execute if score @s dc_hint matches 2 run data modify storage fimel_title:io text set value [{"translate":"fimel_card.game.06.decrypto.title.append_action.text_002","fallback":"本轮轮空 · 可查看笔记",color:"gray"}]
# 原中文：["请加密 · 写好三条提示后按 Q 提交"]
execute if score @s dc_hint matches 3 run data modify storage fimel_title:io text set value [{"translate":"fimel_card.game.06.decrypto.title.append_action.text_003","fallback":"请加密 · 写好三条提示后按 %1$s 提交","with":[{"keybind":"key.drop"}],color:"gold"}]
# 原中文：["请加密 · 手持紫色染料按 Q"]
execute if score @s dc_hint matches 4 run data modify storage fimel_title:io text set value [{"translate":"fimel_card.game.06.decrypto.title.append_action.text_004","fallback":"请加密 · 手持紫色染料按 %1$s","with":[{"keybind":"key.drop"}],color:"gold"}]
# 原中文：["请解密 · 手持紫色染料按 Q"]
execute if score @s dc_hint matches 5 run data modify storage fimel_title:io text set value [{"translate":"fimel_card.game.06.decrypto.title.append_action.text_005","fallback":"请解密 · 手持紫色染料按 %1$s","with":[{"keybind":"key.drop"}],color:"aqua"}]
# 原中文：["请拦截 · 手持紫色染料按 Q"]
execute if score @s dc_hint matches 6 run data modify storage fimel_title:io text set value [{"translate":"fimel_card.game.06.decrypto.title.append_action.text_006","fallback":"请拦截 · 手持紫色染料按 %1$s","with":[{"keybind":"key.drop"}],color:"light_purple"}]
execute as @e[type=minecraft:marker,tag=dc.title_controller,scores={dc_seconds=1..},limit=1] run function decrypto:title/append_timer
data modify storage fimel_title:io font set value "minecraft:default_mod"
data modify storage fimel_title:io neg_font set value "minecraft:default_neg"
data modify storage fimel_title:io x set value 0.0d
data modify storage fimel_title:io y set value 0.0d
data modify storage fimel_title:io dx set value 0.0d
data modify storage fimel_title:io dy set value 0.0d
data modify storage fimel_title:io align set value "middle"
data modify storage fimel_title:io origin set value "default"
function fimel_title:new_text
