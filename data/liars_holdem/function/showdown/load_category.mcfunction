# 原中文：["皇家同花顺"]
execute if score @s lh_cat matches 10 run data modify storage liars_holdem:showdown category set value {"translate":"fimel_card.game.02.liars_holdem.showdown.load_category.text_001","fallback":"皇家同花顺",color:"gold",bold:true}
# 原中文：["同花顺"]
execute if score @s lh_cat matches 9 run data modify storage liars_holdem:showdown category set value {"translate":"fimel_card.game.02.liars_holdem.showdown.load_category.text_002","fallback":"同花顺",color:"red",bold:true}
# 原中文：["四条"]
execute if score @s lh_cat matches 8 run data modify storage liars_holdem:showdown category set value {"translate":"fimel_card.game.02.liars_holdem.showdown.load_category.text_003","fallback":"四条",color:"red"}
# 原中文：["葫芦"]
execute if score @s lh_cat matches 7 run data modify storage liars_holdem:showdown category set value {"translate":"fimel_card.game.02.liars_holdem.showdown.load_category.text_004","fallback":"葫芦",color:"light_purple"}
# 原中文：["同花"]
execute if score @s lh_cat matches 6 run data modify storage liars_holdem:showdown category set value {"translate":"fimel_card.game.02.liars_holdem.showdown.load_category.text_005","fallback":"同花",color:"aqua"}
# 原中文：["顺子"]
execute if score @s lh_cat matches 5 run data modify storage liars_holdem:showdown category set value {"translate":"fimel_card.game.02.liars_holdem.showdown.load_category.text_006","fallback":"顺子",color:"green"}
# 原中文：["三条"]
execute if score @s lh_cat matches 4 run data modify storage liars_holdem:showdown category set value {"translate":"fimel_card.game.02.liars_holdem.showdown.load_category.text_007","fallback":"三条",color:"blue"}
# 原中文：["两对"]
execute if score @s lh_cat matches 3 run data modify storage liars_holdem:showdown category set value {"translate":"fimel_card.game.02.liars_holdem.showdown.load_category.text_008","fallback":"两对",color:"dark_aqua"}
# 原中文：["一对"]
execute if score @s lh_cat matches 2 run data modify storage liars_holdem:showdown category set value {"translate":"fimel_card.game.02.liars_holdem.showdown.load_category.text_009","fallback":"一对",color:"white"}
# 原中文：["高牌"]
execute if score @s lh_cat matches 1 run data modify storage liars_holdem:showdown category set value {"translate":"fimel_card.game.02.liars_holdem.showdown.load_category.text_010","fallback":"高牌",color:"gray"}
