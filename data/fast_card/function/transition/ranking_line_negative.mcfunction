kill @e[type=minecraft:text_display,nbt={data:{fast_card:{transition_template:1b}}},distance=..0.05]
# 原中文：["$(rank). ","$(seat)号座位  ","$(score)分  ","($(delta))  "]
$summon minecraft:text_display ~ ~ ~ {data:{fast_card:{transition_template:1b}},text:[{"translate":"fimel_card.game.01.fast_card.transition.ranking_line_negative.text_001","fallback":"%1$s. ","with":[{"translate":"$(rank)","fallback":"$(rank)"}],color:'yellow',bold:true},{"translate":"fimel_card.game.01.fast_card.transition.ranking_line_negative.text_002","fallback":"%1$s号座位  ","with":[{"translate":"$(seat)","fallback":"$(seat)"}],color:'white'},{"translate":"fimel_card.game.01.fast_card.transition.ranking_line_negative.text_003","fallback":"%1$s分  ","with":[{"translate":"$(score)","fallback":"$(score)"}],color:'gold'},{"translate":"fimel_card.game.01.fast_card.transition.ranking_line_negative.text_004","fallback":"(%1$s)  ","with":[{"translate":"$(delta)","fallback":"$(delta)"}],color:'red'}],see_through:0b}
data modify storage fimel_anim_text:runtime positional.typewriter.data set value {analyse:0b,sound:0,speed:300,style:0,width:48,entity_properties:{billboard:"vertical",alignment:"center",line_width:320,background:0,shadow:1b,see_through:0b,view_range:20f,brightness:{block:15,sky:15}}}
data modify storage fimel_anim_text:runtime positional.typewriter.data.text set value []
data modify storage fimel_anim_text:runtime positional.typewriter.data.text append from entity @e[type=minecraft:text_display,nbt={data:{fast_card:{transition_template:1b}}},distance=..0.01,limit=1] text
kill @e[type=minecraft:text_display,nbt={data:{fast_card:{transition_template:1b}}},distance=..0.01,limit=1]
summon minecraft:text_display ~ ~ ~ {data:{fast_card:{transition_template:1b}},text:{selector:'@a[tag=fc.rank_pick,limit=1]',color:'white'},see_through:0b}
data modify storage fimel_anim_text:runtime positional.typewriter.data.text append from entity @e[type=minecraft:text_display,nbt={data:{fast_card:{transition_template:1b}}},distance=..0.01,limit=1] text
kill @e[type=minecraft:text_display,nbt={data:{fast_card:{transition_template:1b}}},distance=..0.01,limit=1]
function fast_card:transition/library_typewriter_load
