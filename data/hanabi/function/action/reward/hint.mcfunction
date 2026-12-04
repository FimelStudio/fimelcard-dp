# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 奖励牌“提示恢复”：抽到后立即生效，不占普通手牌，也不额外消耗回合
function hanabi:player/tag_audience
# 原中文：["[花火] 奖励牌：","提示恢复","——恢复1枚提示标记。"]
tellraw @a[tag=hb.audience] [{"translate":"fimel_card.game.03.hanabi.action.reward.hint.text_001","fallback":"[花火] 奖励牌：",color:"light_purple"},{"translate":"fimel_card.game.03.hanabi.action.reward.hint.text_002","fallback":"提示恢复",color:"aqua",bold:true},{"translate":"fimel_card.game.03.hanabi.action.reward.hint.text_003","fallback":"——恢复1枚提示标记。",color:"gray"}]
playsound minecraft:block.amethyst_block.resonate master @a[tag=hb.audience] ~ ~ ~ 0.9 1.35
playsound minecraft:block.note_block.chime master @a[tag=hb.audience] ~ ~ ~ 0.55 1.75
scoreboard players add @s hb_clues 1
execute if score @s hb_clues > @s hb_clue_max run scoreboard players operation @s hb_clues = @s hb_clue_max
function hanabi:log {text:"奖励牌提示恢复已立即结算"}
function hanabi:hud/update
function hanabi:reward/finish
