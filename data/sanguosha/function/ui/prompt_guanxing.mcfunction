# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:skill/guanxing_layout
data modify storage sanguosha:ui dialog.title set value {text:"三国杀 · 观星",color:"gold"}
data modify storage sanguosha:ui dialog.body set value []
function sanguosha:ui/text {"text":{"text":"牌顶区（右端最先摸到）","color":"gold"}}
function sanguosha:ui/guanxing_row {zone:"top",base:1100}
function sanguosha:ui/text {"text":{"text":"牌底区（左端位于整个牌堆最底部）","color":"aqua"}}
function sanguosha:ui/guanxing_row {zone:"bottom",base:900}
function sanguosha:ui/button {"label":{"text":"完成观星","color":"yellow"},"code":14}
function sanguosha:ui/text {"text":{"text":"操作：点击上方牌面，移到下方牌底区；点击下方牌面，返回上方牌顶区。移动的牌追加到目标行最右侧，可来回移动调整顺序。两行均从左到右按“底→顶”排列；上方最右侧的牌最先摸到，下方最左侧的牌最后摸到。确认排列后点击“完成观星”。","color":"white"}}
