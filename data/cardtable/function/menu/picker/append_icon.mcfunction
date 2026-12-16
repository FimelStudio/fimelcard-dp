data modify storage cardtable:picker lines[0].extra append from storage cardtable:picker candidate.slices[0][]
data modify storage cardtable:picker lines[1].extra append from storage cardtable:picker candidate.slices[1][]
data modify storage cardtable:picker lines[2].extra append from storage cardtable:picker candidate.slices[2][]
data modify storage cardtable:picker lines[3].extra append from storage cardtable:picker candidate.slices[3][]
data modify storage cardtable:picker lines[4].extra append from storage cardtable:picker candidate.slices[4][]
data modify storage cardtable:picker lines[5].extra append from storage cardtable:picker candidate.slices[5][]
data modify storage cardtable:picker lines[6].extra append from storage cardtable:picker candidate.slices[6][]
data modify storage cardtable:picker lines[7].extra append from storage cardtable:picker candidate.slices[7][]
scoreboard players add #pick_visible ct_ctx 1
scoreboard players add #pick_col ct_ctx 1
execute if score #pick_col ct_ctx matches 6 run function cardtable:menu/picker/flush_row
