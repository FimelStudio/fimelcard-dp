# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[谍报风云] ","提交失败：提示册必须恰好3页，每页一条且不能为空。书已退回脚边，拾起后可继续修改。"]
tellraw @a[tag=dc.submitter,limit=1] [{"translate":"fimel_card.game.06.decrypto.input.reject_book.text_002","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.input.reject_book.text_001","fallback":"提交失败：提示册必须恰好3页，每页一条且不能为空。书已退回脚边，拾起后可继续修改。",color:'red'}]
tag @e[type=minecraft:item,tag=dc.submitted_book,limit=1] add dc.book_rejected
data merge entity @e[type=minecraft:item,tag=dc.submitted_book,limit=1] {PickupDelay:0s}
data modify entity @e[type=minecraft:item,tag=dc.submitted_book,limit=1] Owner set from storage decrypto:input submitter_uuid
execute at @a[tag=dc.submitter,limit=1] run tp @e[type=minecraft:item,tag=dc.submitted_book,limit=1] ~ ~0.5 ~
