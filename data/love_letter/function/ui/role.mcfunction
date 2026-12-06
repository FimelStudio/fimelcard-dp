# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["0 · 间谍","本轮唯一仍存活、曾打出或弃过间谍的玩家额外获得1枚好感。"]
execute if score #ui_card ll_ctx matches 0 run data merge storage love_letter:ui {"role_name":"fimel_card.game.17.love_letter.ui.role.role_name_001","effect":"fimel_card.game.17.love_letter.ui.role.effect_001","glyph":"","glyphs":["","","","","",""]}
execute if score #ui_card ll_ctx matches 0 run data modify storage love_letter:ui "role" set value {"translate":"fimel_card.game.17.love_letter.ui.role.text_001","fallback":"0 · 间谍","color":"yellow"}
# 原中文：["1 · 侍卫","选择另一位未受保护的玩家，猜测其手牌（不能猜侍卫），猜中则淘汰。"]
execute if score #ui_card ll_ctx matches 1 run data merge storage love_letter:ui {"role_name":"fimel_card.game.17.love_letter.ui.role.role_name_002","effect":"fimel_card.game.17.love_letter.ui.role.effect_002","glyph":"","glyphs":["","","","","",""]}
execute if score #ui_card ll_ctx matches 1 run data modify storage love_letter:ui "role" set value {"translate":"fimel_card.game.17.love_letter.ui.role.text_002","fallback":"1 · 侍卫","color":"yellow"}
# 原中文：["2 · 牧师","秘密查看另一位未受保护玩家的手牌。"]
execute if score #ui_card ll_ctx matches 2 run data merge storage love_letter:ui {"role_name":"fimel_card.game.17.love_letter.ui.role.role_name_003","effect":"fimel_card.game.17.love_letter.ui.role.effect_003","glyph":"","glyphs":["","","","","",""]}
execute if score #ui_card ll_ctx matches 2 run data modify storage love_letter:ui "role" set value {"translate":"fimel_card.game.17.love_letter.ui.role.text_003","fallback":"2 · 牧师","color":"yellow"}
# 原中文：["3 · 男爵","与你选的未受保护玩家秘密比较留牌，点数低者淘汰，同值均留下。"]
execute if score #ui_card ll_ctx matches 3 run data merge storage love_letter:ui {"role_name":"fimel_card.game.17.love_letter.ui.role.role_name_004","effect":"fimel_card.game.17.love_letter.ui.role.effect_004","glyph":"","glyphs":["","","","","",""]}
execute if score #ui_card ll_ctx matches 3 run data modify storage love_letter:ui "role" set value {"translate":"fimel_card.game.17.love_letter.ui.role.text_004","fallback":"3 · 男爵","color":"yellow"}
# 原中文：["4 · 侍女","保护自己直到下一回合开始，其他玩家不能将你选为角色效果的目标。"]
execute if score #ui_card ll_ctx matches 4 run data merge storage love_letter:ui {"role_name":"fimel_card.game.17.love_letter.ui.role.role_name_005","effect":"fimel_card.game.17.love_letter.ui.role.effect_005","glyph":"","glyphs":["","","","","",""]}
execute if score #ui_card ll_ctx matches 4 run data modify storage love_letter:ui "role" set value {"translate":"fimel_card.game.17.love_letter.ui.role.text_005","fallback":"4 · 侍女","color":"yellow"}
# 原中文：["5 · 王子","选择任何未受保护的玩家（可以自己），公开弃掉手牌再补一张；弃公主则淘汰且不补。"]
execute if score #ui_card ll_ctx matches 5 run data merge storage love_letter:ui {"role_name":"fimel_card.game.17.love_letter.ui.role.role_name_006","effect":"fimel_card.game.17.love_letter.ui.role.effect_006","glyph":"","glyphs":["","","","","",""]}
execute if score #ui_card ll_ctx matches 5 run data modify storage love_letter:ui "role" set value {"translate":"fimel_card.game.17.love_letter.ui.role.text_006","fallback":"5 · 王子","color":"yellow"}
# 原中文：["6 · 大臣","最多再摸两张，秘密留一张，其余自行排序放回牌库底。"]
execute if score #ui_card ll_ctx matches 6 run data merge storage love_letter:ui {"role_name":"fimel_card.game.17.love_letter.ui.role.role_name_007","effect":"fimel_card.game.17.love_letter.ui.role.effect_007","glyph":"","glyphs":["","","","","",""]}
execute if score #ui_card ll_ctx matches 6 run data modify storage love_letter:ui "role" set value {"translate":"fimel_card.game.17.love_letter.ui.role.text_007","fallback":"6 · 大臣","color":"yellow"}
# 原中文：["7 · 国王","与另一位未受保护玩家交换留牌。"]
execute if score #ui_card ll_ctx matches 7 run data merge storage love_letter:ui {"role_name":"fimel_card.game.17.love_letter.ui.role.role_name_008","effect":"fimel_card.game.17.love_letter.ui.role.effect_008","glyph":"","glyphs":["","","","","",""]}
execute if score #ui_card ll_ctx matches 7 run data modify storage love_letter:ui "role" set value {"translate":"fimel_card.game.17.love_letter.ui.role.text_008","fallback":"7 · 国王","color":"yellow"}
# 原中文：["8 · 女爵","与国王或王子同时在手时必须打出；可以主动打出，其他玩家不知道是否被迫。"]
execute if score #ui_card ll_ctx matches 8 run data merge storage love_letter:ui {"role_name":"fimel_card.game.17.love_letter.ui.role.role_name_009","effect":"fimel_card.game.17.love_letter.ui.role.effect_009","glyph":"","glyphs":["","","","","",""]}
execute if score #ui_card ll_ctx matches 8 run data modify storage love_letter:ui "role" set value {"translate":"fimel_card.game.17.love_letter.ui.role.text_009","fallback":"8 · 女爵","color":"yellow"}
# 原中文：["9 · 公主","打出或被弃掉便立即淘汰。"]
execute if score #ui_card ll_ctx matches 9 run data merge storage love_letter:ui {"role_name":"fimel_card.game.17.love_letter.ui.role.role_name_010","effect":"fimel_card.game.17.love_letter.ui.role.effect_010","glyph":"","glyphs":["","","","","",""]}
execute if score #ui_card ll_ctx matches 9 run data modify storage love_letter:ui "role" set value {"translate":"fimel_card.game.17.love_letter.ui.role.text_010","fallback":"9 · 公主","color":"yellow"}
