# 原中文：["第 $(round) 回合 · 加密超时","加密超时的队伍记一次失误。该队密码的解密及对手对该密码的拦截取消。已提交提示的密码照常解密和拦截，首轮只解密。","关闭"]
tag @s add dc.ui_opened
tag @s remove dc.ui_guess
$dialog show @s {type:"minecraft:notice",title:{"translate":"fimel_card.game.06.decrypto.timer.show_notice.text_001","fallback":"第 %1$s 回合 · 加密超时","with":[{"translate":"$(round)","fallback":"$(round)"}],color:"red"},body:[{type:"minecraft:plain_message",width:320,contents:{"translate":"fimel_card.game.06.decrypto.timer.show_notice.text_002","fallback":"加密超时的队伍记一次失误。该队密码的解密及对手对该密码的拦截取消。已提交提示的密码照常解密和拦截，首轮只解密。",color:"yellow"}}],action:{label:{"translate":"fimel_card.game.06.decrypto.timer.show_notice.text_003","fallback":"关闭"}},pause:false}
