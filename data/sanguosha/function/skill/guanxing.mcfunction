data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing set value {remaining:[],top:[],bottom:[]}
scoreboard players set #gx_left sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 run scoreboard players add #gx_left sgs_ctx 1
execute if score #gx_left sgs_ctx matches 6.. run scoreboard players set #gx_left sgs_ctx 5
function sanguosha:skill/guanxing_draw
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"guanxing","prompt_text":{"text":"观星：依次选择牌放到牌堆顶或底；未选择的牌按原序放回顶端。","color":"yellow"},"accept":"sanguosha:skill/guanxing_done","reject":"sanguosha:skill/guanxing_done"}
function sanguosha:prompt/open
