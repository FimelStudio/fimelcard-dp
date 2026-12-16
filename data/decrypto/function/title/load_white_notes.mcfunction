# 原中文：["敌方笔记 · 蓝队（5秒翻页）"]
data modify storage fimel_title:io text set value [{text:'    ',bold:false},{"translate":"fimel_card.game.06.decrypto.title.load_white_notes.text_001","fallback":"敌方笔记 · 蓝队（5秒翻页）",color:'blue',shadow_color:0}]
data modify storage fimel_title:io y set value -18.0d
function fimel_title:new_text
function decrypto:title/page_group {side:"white",digit:1,y:-36}
function decrypto:title/page_group {side:"white",digit:2,y:-68}
function decrypto:title/page_group {side:"white",digit:3,y:-100}
function decrypto:title/page_group {side:"white",digit:4,y:-132}
