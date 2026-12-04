# 当前执行者是目标牌桌控制器，输入已经由settings/save完成范围和状态校验
scoreboard players operation @s hb_clue_max = #settings_clues hb_ctx
scoreboard players operation @s hb_strike_max = #settings_strikes hb_ctx
scoreboard players operation @s hb_storm = #settings_storm hb_ctx
function hanabi:log {text:"花火设置已保存"}
# 原中文：["[花火] ","当前牌桌设置已保存：","提示 ","；失误 "]
tellraw @a[tag=ct.settings_actor,limit=1] [{"translate":"fimel_card.game.03.hanabi.settings.apply.text_001","fallback":"[花火] ",color:'light_purple'},{"translate":"fimel_card.game.03.hanabi.settings.apply.text_002","fallback":"当前牌桌设置已保存：",color:'green'},{"translate":"fimel_card.game.03.hanabi.settings.apply.text_003","fallback":"提示 ",color:'gray'},{score:{name:'@s',objective:'hb_clue_max'},color:'aqua'},{"translate":"fimel_card.game.03.hanabi.settings.apply.text_004","fallback":"；失误 ",color:'gray'},{score:{name:'@s',objective:'hb_strike_max'},color:'red'}]
# 原中文：["[花火] ","彩色风暴：关闭"]
execute if score @s hb_storm matches 0 run tellraw @a[tag=ct.settings_actor,limit=1] [{"translate":"fimel_card.game.03.hanabi.settings.apply.text_001","fallback":"[花火] ",color:'light_purple'},{"translate":"fimel_card.game.03.hanabi.settings.apply.text_005","fallback":"彩色风暴：关闭",color:'gray'}]
# 原中文：["[花火] ","彩色风暴：开启"]
execute if score @s hb_storm matches 1 run tellraw @a[tag=ct.settings_actor,limit=1] [{"translate":"fimel_card.game.03.hanabi.settings.apply.text_001","fallback":"[花火] ",color:'light_purple'},{"translate":"fimel_card.game.03.hanabi.settings.apply.text_006","fallback":"彩色风暴：开启",color:'light_purple',bold:true}]
# 原中文：["[花火] ","奖励牌：固定六张，完成烟花序列时随机抽取并立即使用。"]
tellraw @a[tag=ct.settings_actor,limit=1] [{"translate":"fimel_card.game.03.hanabi.settings.apply.text_001","fallback":"[花火] ",color:'light_purple'},{"translate":"fimel_card.game.03.hanabi.settings.apply.text_007","fallback":"奖励牌：固定六张，完成烟花序列时随机抽取并立即使用。",color:'gold'}]
