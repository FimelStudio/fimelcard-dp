# 原中文：["剩余 ","$(count)"," 张"]
$data modify entity @s text set value {text:"",extra:[{"translate":"fimel_card.game.17.love_letter.visual.deck_text.text_001","fallback":"剩余 ",color:"gray"},{"translate":"$(count)","fallback":"$(count)",color:"gold"},{"translate":"fimel_card.game.17.love_letter.visual.deck_text.text_002","fallback":" 张",color:"gray"}]}
$data modify entity @s data.ll_count set value $(count)
