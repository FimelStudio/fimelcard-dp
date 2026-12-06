# 宏立即展开数字，将红蓝队、不同牌桌和不同回合的密码各自保存在面板内。
$data modify storage fimel_title:io text set value [{text:'    ',bold:false},{translate:'$(label)',fallback:'本轮密码：',color:'gold',shadow_color:0},{text:'$(d1)',color:'yellow'},{text:' - ',color:'gray'},{text:'$(d2)',color:'yellow'},{text:' - ',color:'gray'},{text:'$(d3)',color:'yellow'}]
