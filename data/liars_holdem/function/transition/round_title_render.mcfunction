# 标题模板与动画库生成的正式实体都使用vertical，保证玩家从各座位观看时始终朝向视线
# 原中文：["第 ","$(round)"," 局"]
$summon minecraft:text_display ~ ~ ~ {data:{liars_holdem:{transition_template:1b}},text:[{"translate":"fimel_card.game.02.liars_holdem.transition.round_title_render.text_001","fallback":"第 ",color:"red",bold:true},{"translate":"$(round)","fallback":"$(round)",color:"gold",bold:true},{"translate":"fimel_card.game.02.liars_holdem.transition.round_title_render.text_002","fallback":" 局",color:"red",bold:true}],billboard:"vertical",see_through:0b}
function liars_holdem:transition/load_template
