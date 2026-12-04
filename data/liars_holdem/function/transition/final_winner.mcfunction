function liars_holdem:transition/cleanup
# 原中文：["最后的幸存者"]
summon minecraft:text_display ~ ~ ~ {data:{liars_holdem:{transition_template:1b}},text:{"translate":"fimel_card.game.02.liars_holdem.transition.final_winner.text_001","fallback":"最后的幸存者",color:'gold',bold:true},see_through:0b}
function liars_holdem:transition/load_template
