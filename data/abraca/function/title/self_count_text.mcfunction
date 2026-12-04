# 将本人的数字写成文字快照，避免共享临时记分被下一位玩家覆盖。
# 原中文：["你手上有 $(self_count) 张牌"]
$data modify storage fimel_title:io text set value {"translate":"fimel_card.game.04.abraca.title.self_count_text.text_001","fallback":"你手上有 %1$s 张牌","with":[{"translate":"$(self_count)","fallback":"$(self_count)"}],color:"gold",shadow_color:0}
