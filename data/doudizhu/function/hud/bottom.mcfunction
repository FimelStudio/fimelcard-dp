# Bottom identities persist on the original card markers until this deal is cleared.
# 原中文：["底牌："]
data modify storage fimel_title:io text set value {"translate":"fimel_card.game.10.doudizhu.hud.bottom.text_004","fallback":"底牌：",color:"gray",shadow_color:0,extra:[]}
scoreboard players set #hud_bottom_count dd_ctx 0
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=54}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=53}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=49}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=50}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=51}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=52}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=45}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=46}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=47}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=48}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=41}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=42}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=43}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=44}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=37}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=38}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=39}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=40}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=33}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=34}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=35}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=36}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=29}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=30}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=31}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=32}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=25}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=26}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=27}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=28}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=21}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=22}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=23}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=24}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=17}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=18}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=19}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=20}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=13}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=14}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=15}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=16}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=9}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=10}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=11}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=12}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=5}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=6}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=7}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=8}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=1}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=2}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=3}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 as @e[tag=dd.card,tag=dd.bottom_card,scores={dd_card=4}] if score @s dd_id = #hud_table dd_ctx run function doudizhu:hud/bottom_card {"glyph":"","selected_glyph":""}
# 原中文：["等待叫分结束"]
execute unless score @e[tag=dd.current,limit=1] dd_state matches 3..4 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.bottom.text_001","fallback":"等待叫分结束",color:"gray"}
# 原中文：["本局未记录，下局生效"]
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 if score #hud_bottom_count dd_ctx matches 0 unless score @e[tag=dd.current,limit=1] dd_void matches 1 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.bottom.text_002","fallback":"本局未记录，下局生效",color:"gray"}
# 原中文：["本桌流局"]
execute if score @e[tag=dd.current,limit=1] dd_void matches 1 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.bottom.text_003","fallback":"本桌流局",color:"gray"}
data modify storage fimel_title:io font set value "card:doudizhu/hud"
data modify storage fimel_title:io neg_font set value "card:doudizhu/hud_neg"
data modify storage fimel_title:io x set value 8.0d
data modify storage fimel_title:io y set value -18.0d
data modify storage fimel_title:io dx set value 0.0d
data modify storage fimel_title:io dy set value 0.0d
data modify storage fimel_title:io align set value "left"
data modify storage fimel_title:io origin set value "up-left"
function fimel_title:new_text
