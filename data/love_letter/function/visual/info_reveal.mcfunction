execute store result score #vis_role ll_ctx run data get entity @s data.ll_reveal
data modify storage love_letter:visual info.lines append value {text:" · ",color:"gray"}
# 原中文：["间谍"]
execute if score #vis_role ll_ctx matches 0 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_reveal.text_001","fallback":"间谍","color":"white"}
# 原中文：["侍卫"]
execute if score #vis_role ll_ctx matches 1 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_reveal.text_002","fallback":"侍卫","color":"white"}
# 原中文：["牧师"]
execute if score #vis_role ll_ctx matches 2 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_reveal.text_003","fallback":"牧师","color":"white"}
# 原中文：["男爵"]
execute if score #vis_role ll_ctx matches 3 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_reveal.text_004","fallback":"男爵","color":"white"}
# 原中文：["侍女"]
execute if score #vis_role ll_ctx matches 4 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_reveal.text_005","fallback":"侍女","color":"white"}
# 原中文：["王子"]
execute if score #vis_role ll_ctx matches 5 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_reveal.text_006","fallback":"王子","color":"white"}
# 原中文：["大臣"]
execute if score #vis_role ll_ctx matches 6 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_reveal.text_007","fallback":"大臣","color":"white"}
# 原中文：["国王"]
execute if score #vis_role ll_ctx matches 7 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_reveal.text_008","fallback":"国王","color":"white"}
# 原中文：["女爵"]
execute if score #vis_role ll_ctx matches 8 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_reveal.text_009","fallback":"女爵","color":"white"}
# 原中文：["公主"]
execute if score #vis_role ll_ctx matches 9 run data modify storage love_letter:visual info.lines append value {"translate":"fimel_card.game.17.love_letter.visual.info_reveal.text_010","fallback":"公主","color":"white"}
