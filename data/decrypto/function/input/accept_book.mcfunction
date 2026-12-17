# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 整本校验通过后才写入回合；转为纯文本组件以复用笔记和面板。
execute if items entity @e[type=minecraft:item,tag=dc.submitted_book,limit=1] contents minecraft:written_book run return run function decrypto:input/unsigned_book
data modify storage decrypto:input pages set value []
data modify storage decrypto:input pages set from entity @e[type=minecraft:item,tag=dc.submitted_book,limit=1] Item.components."minecraft:writable_book_content".pages
execute store result score #pages dc_ctx run data get storage decrypto:input pages
execute unless score #pages dc_ctx matches 3 run return run function decrypto:input/reject_book
# 兼容字符串页面与{raw:...}形式；不通过宏拼接玩家输入。
data modify storage decrypto:input clues set value [{text:""},{text:""},{text:""}]
data modify storage decrypto:input clues[0].text set from storage decrypto:input pages[0]
execute if data storage decrypto:input pages[0].raw run data modify storage decrypto:input clues[0].text set from storage decrypto:input pages[0].raw
data modify storage decrypto:input clues[1].text set from storage decrypto:input pages[1]
execute if data storage decrypto:input pages[1].raw run data modify storage decrypto:input clues[1].text set from storage decrypto:input pages[1].raw
data modify storage decrypto:input clues[2].text set from storage decrypto:input pages[2]
execute if data storage decrypto:input pages[2].raw run data modify storage decrypto:input clues[2].text set from storage decrypto:input pages[2].raw
execute if data storage decrypto:input clues[{text:""}] run return run function decrypto:input/reject_book
scoreboard players operation #book_team dc_ctx = @a[tag=dc.submitter,limit=1] dc_team
execute if score #book_team dc_ctx matches 1 run data remove entity @s data.decrypto.legacy_books.white
execute if score #book_team dc_ctx matches 2 run data remove entity @s data.decrypto.legacy_books.black
kill @e[type=minecraft:item,tag=dc.submitted_book,limit=1]
# 原中文：["[谍报风云] ","三条提示已提交。"]
execute unless score @s dc_sync matches 1 run tellraw @a[tag=dc.submitter,limit=1] [{"translate":"fimel_card.game.06.decrypto.input.accept_book.text_002","fallback":"[谍报风云] ",color:"aqua"},{"translate":"fimel_card.game.06.decrypto.input.accept_book.text_001","fallback":"三条提示已提交。",color:"green"}]
execute if score @s dc_sync matches 1 run return run function decrypto:sync/save_clues
scoreboard players set @s dc_clue 0
data modify storage decrypto:input name set from storage decrypto:input clues[0]
function decrypto:input/save_prompt
data modify storage decrypto:input name set from storage decrypto:input clues[1]
function decrypto:input/save_prompt
data modify storage decrypto:input name set from storage decrypto:input clues[2]
function decrypto:input/save_prompt
