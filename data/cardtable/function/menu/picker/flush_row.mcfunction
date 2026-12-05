data modify storage cardtable:picker row set value {"type":"minecraft:plain_message","width":466,"contents":{"text":"","extra":[]}}
data modify storage cardtable:picker row.contents.extra append from storage cardtable:picker lines[0].extra[]
data modify storage cardtable:picker row.contents.extra append value {"text":"\n"}
data modify storage cardtable:picker row.contents.extra append from storage cardtable:picker lines[1].extra[]
data modify storage cardtable:picker row.contents.extra append value {"text":"\n"}
data modify storage cardtable:picker row.contents.extra append from storage cardtable:picker lines[2].extra[]
data modify storage cardtable:picker row.contents.extra append value {"text":"\n"}
data modify storage cardtable:picker row.contents.extra append from storage cardtable:picker lines[3].extra[]
data modify storage cardtable:picker row.contents.extra append value {"text":"\n"}
data modify storage cardtable:picker row.contents.extra append from storage cardtable:picker lines[4].extra[]
data modify storage cardtable:picker row.contents.extra append value {"text":"\n"}
data modify storage cardtable:picker row.contents.extra append from storage cardtable:picker lines[5].extra[]
data modify storage cardtable:picker row.contents.extra append value {"text":"\n"}
data modify storage cardtable:picker row.contents.extra append from storage cardtable:picker lines[6].extra[]
data modify storage cardtable:picker row.contents.extra append value {"text":"\n"}
data modify storage cardtable:picker row.contents.extra append from storage cardtable:picker lines[7].extra[]
execute store result storage cardtable:picker row_index int 1 run scoreboard players get #pick_row ct_ctx
function cardtable:menu/picker/row_font with storage cardtable:picker
execute if score #pick_row ct_ctx matches 0 run data modify storage cardtable:picker dialog.body append value {"type":"minecraft:plain_message","width":466,"contents":{"text":"","extra":[]}}
execute if score #pick_row ct_ctx matches 1.. run data modify storage cardtable:picker dialog.body[-1].contents.extra append value {text:"\n"}
data modify storage cardtable:picker dialog.body[-1].contents.extra append from storage cardtable:picker row.contents.extra[]
scoreboard players add #pick_row ct_ctx 1
function cardtable:menu/picker/reset_row
