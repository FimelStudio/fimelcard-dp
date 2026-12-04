function hanabi:score/update
execute if score @s hb_reason matches 1 run scoreboard players set @s hb_score 0
function hanabi:player/tag_audience
# 原中文：["════════ 花火结算 ════════"]
tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_001","fallback":"════════ 花火结算 ════════",color:"light_purple",bold:true}]
# 原中文：["失误次数达到本桌上限（","），整场烟花熄灭，本局失败。"]
execute if score @s hb_reason matches 1 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_002","fallback":"失误次数达到本桌上限（",color:"red"},{score:{name:"@s",objective:"hb_strike_max"},color:"gold"},{"translate":"fimel_card.game.03.hanabi.result.announce.text_003","fallback":"），整场烟花熄灭，本局失败。",color:"red"}]
# 原中文：["牌库与所有普通手牌均已用完，烟花表演完成。"]
execute if score @s hb_reason matches 2 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_004","fallback":"牌库与所有普通手牌均已用完，烟花表演完成。",color:"gold"}]
# 原中文：["五种烟花全部完成，完美的25分！"]
execute if score @s hb_reason matches 3 if score @s hb_storm matches 0 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_005","fallback":"五种烟花全部完成，完美的25分！",color:"green",bold:true}]
# 原中文：["六种烟花全部完成，神圣的30分彩色风暴！"]
execute if score @s hb_reason matches 3 if score @s hb_storm matches 1 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_006","fallback":"六种烟花全部完成，神圣的30分彩色风暴！",color:"light_purple",bold:true}]
# 原中文：["没有可继续行动的玩家，牌局结束。"]
execute if score @s hb_reason matches 4 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_007","fallback":"没有可继续行动的玩家，牌局结束。",color:"yellow"}]
# 原中文：["最终得分："]
execute if score @s hb_storm matches 0 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_008","fallback":"最终得分：",color:"gray"},{score:{name:"@s",objective:"hb_score"},color:"gold",bold:true},{text:" / 25",color:"gray"}]
# 原中文：["最终得分："]
execute if score @s hb_storm matches 1 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_008","fallback":"最终得分：",color:"gray"},{score:{name:"@s",objective:"hb_score"},color:"gold",bold:true},{text:" / 30",color:"light_purple"}]
# 原中文：["评价：烟火刚刚起步，再试一次吧。"]
execute if score @s hb_score matches 0..5 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_009","fallback":"评价：烟火刚刚起步，再试一次吧。",color:"gray"}]
# 原中文：["评价：平凡但完整的表演。"]
execute if score @s hb_score matches 6..10 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_010","fallback":"评价：平凡但完整的表演。",color:"white"}]
# 原中文：["评价：很精彩，配合已经相当不错。"]
execute if score @s hb_score matches 11..15 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_011","fallback":"评价：很精彩，配合已经相当不错。",color:"aqua"}]
# 原中文：["评价：华丽的烟花大会！"]
execute if score @s hb_score matches 16..20 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_012","fallback":"评价：华丽的烟花大会！",color:"light_purple"}]
# 原中文：["评价：大师级合作，只差最后一点。"]
execute if score @s hb_score matches 21..24 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_013","fallback":"评价：大师级合作，只差最后一点。",color:"yellow"}]
# 原中文：["评价：传说中的完美烟花，无论成年人还是小孩子都看得瞠目结舌。"]
execute if score @s hb_storm matches 1 if score @s hb_score matches 25 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_014","fallback":"评价：传说中的完美烟花，无论成年人还是小孩子都看得瞠目结舌。",color:"gold",bold:true}]
# 原中文：["评价：超越传说，彩色风暴距离神圣只差一步。"]
execute if score @s hb_storm matches 1 if score @s hb_score matches 26..29 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_015","fallback":"评价：超越传说，彩色风暴距离神圣只差一步。",color:"light_purple"}]
# 原中文：["评价：神圣的花火，比星星更加璀璨夺目。"]
execute if score @s hb_storm matches 1 if score @s hb_score matches 30 run tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.result.announce.text_016","fallback":"评价：神圣的花火，比星星更加璀璨夺目。",color:"aqua",bold:true}]
# 原中文：["烟花表演结束"]
data modify storage hanabi:result title set value {"translate":"fimel_card.game.03.hanabi.result.announce.text_017","fallback":"烟花表演结束",color:"gold",bold:true}
# 原中文：["花火失败"]
execute if score @s hb_reason matches 1 run data modify storage hanabi:result title set value {"translate":"fimel_card.game.03.hanabi.result.announce.text_018","fallback":"花火失败",color:"red",bold:true}
# 原中文：["合作队获胜"]
execute if score @s hb_reason matches 3 run data modify storage hanabi:result title set value {"translate":"fimel_card.game.03.hanabi.result.announce.text_019","fallback":"合作队获胜",color:"green",bold:true}
function hanabi:result/title with storage hanabi:result
# 按最终得分、各颜色完成进度生成本局专属终场烟花。
function hanabi:firework/finale/start
