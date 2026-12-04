# 当前执行者是目标牌桌控制器，输入值已经由保存入口完成范围校验
scoreboard players operation @s fc_max = #settings_rounds fc_ctx
scoreboard players operation @s fc_rule = #settings_rule fc_ctx
execute store result storage fast_card:debug rounds int 1 run scoreboard players get @s fc_max
function fast_card:debug/log_round_config with storage fast_card:debug
execute if score @s fc_rule matches 0 run function fast_card:log {text:"Fast Card设置已保存：无牌型乱按忽略"}
execute if score @s fc_rule matches 1 run function fast_card:log {text:"Fast Card设置已保存：无牌型乱按立即判负"}
# 原中文：["当前牌桌设置已保存：","局数 ","；无牌型乱按 ","忽略"]
execute if score @s fc_rule matches 0 run tellraw @a[tag=ct.settings_actor,limit=1] [{text:'[Fast Card] ',color:'gold'},{"translate":"fimel_card.game.01.fast_card.settings.apply.text_003","fallback":"当前牌桌设置已保存：",color:'green'},{"translate":"fimel_card.game.01.fast_card.settings.apply.text_004","fallback":"局数 ",color:'gray'},{score:{name:'@s',objective:'fc_max'},color:'yellow'},{"translate":"fimel_card.game.01.fast_card.settings.apply.text_005","fallback":"；无牌型乱按 ",color:'gray'},{"translate":"fimel_card.game.01.fast_card.settings.apply.text_006","fallback":"忽略",color:'aqua'}]
# 原中文：["当前牌桌设置已保存：","局数 ","；无牌型乱按 ","立即判负"]
execute if score @s fc_rule matches 1 run tellraw @a[tag=ct.settings_actor,limit=1] [{text:'[Fast Card] ',color:'gold'},{"translate":"fimel_card.game.01.fast_card.settings.apply.text_003","fallback":"当前牌桌设置已保存：",color:'green'},{"translate":"fimel_card.game.01.fast_card.settings.apply.text_004","fallback":"局数 ",color:'gray'},{score:{name:'@s',objective:'fc_max'},color:'yellow'},{"translate":"fimel_card.game.01.fast_card.settings.apply.text_005","fallback":"；无牌型乱按 ",color:'gray'},{"translate":"fimel_card.game.01.fast_card.settings.apply.text_007","fallback":"立即判负",color:'red'}]
