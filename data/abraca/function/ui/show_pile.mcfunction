# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 不绑定关闭命令，玩家直接关闭窗口即可。
# 原中文：["已施放咒语","1 古代巨龙：$(p1) / 1\n2 黑暗幽灵：$(p2) / 2\n3 甜蜜的梦：$(p3) / 3\n4 猫头鹰：$(p4) / 4\n5 闪电暴风雨：$(p5) / 5\n6 暴风雪：$(p6) / 6\n7 火球：$(p7) / 7\n8 魔法药水：$(p8) / 8"]
$dialog show @a[tag=ab.pile_actor,limit=1] {type:"minecraft:notice",title:{"translate":"fimel_card.game.04.abraca.ui.show_pile.text_002","fallback":"已施放咒语",color:"aqua",bold:true},body:[{type:"minecraft:plain_message",width:360,contents:[{"translate":"fimel_card.game.04.abraca.ui.show_pile.text_001","fallback":"1 古代巨龙：%1$s / 1\n2 黑暗幽灵：%2$s / 2\n3 甜蜜的梦：%3$s / 3\n4 猫头鹰：%4$s / 4\n5 闪电暴风雨：%5$s / 5\n6 暴风雪：%6$s / 6\n7 火球：%7$s / 7\n8 魔法药水：%8$s / 8","with":[{"translate":"$(p1)","fallback":"$(p1)"},{"translate":"$(p2)","fallback":"$(p2)"},{"translate":"$(p3)","fallback":"$(p3)"},{"translate":"$(p4)","fallback":"$(p4)"},{"translate":"$(p5)","fallback":"$(p5)"},{"translate":"$(p6)","fallback":"$(p6)"},{"translate":"$(p7)","fallback":"$(p7)"},{"translate":"$(p8)","fallback":"$(p8)"}],color:"white"}]}],pause:false}
