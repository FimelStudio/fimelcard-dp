# 宏立即展开数字，将红蓝队、不同牌桌和不同回合的密码各自保存在面板内。
# 原中文：["$(d1)","$(d2)","$(d3)"]
$data modify storage fimel_title:io text set value [{text:'    ',bold:false},{"translate":"fimel_card.game.06.decrypto.title.password_text.text_001","fallback":"%1$s","with":[$(label)],color:'gold',shadow_color:0},{"translate":"$(d1)","fallback":"$(d1)",color:'yellow'},{text:' - ',color:'gray'},{"translate":"$(d2)","fallback":"$(d2)",color:'yellow'},{text:' - ',color:'gray'},{"translate":"$(d3)","fallback":"$(d3)",color:'yellow'}]
