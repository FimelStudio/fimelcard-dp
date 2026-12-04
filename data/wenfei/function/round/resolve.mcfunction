scoreboard players set @s wq_state 4
function wenfei:round/new_epoch
function wenfei:player/mark_audience
clear @a[tag=wq.audience] *[minecraft:custom_data~{wenfei:{tool:"score"}}]
scoreboard players operation #gain wq_ctx = @s wq_gain
execute as @a[tag=wq.audience,scores={wq_guess=1}] run scoreboard players operation @s wq_score += #gain wq_ctx
data modify storage wenfei:io result set from entity @s data.wenfei
# 原中文：["正确问题："]
# i18n:resolved
data modify storage cardtable:i18n value set value ""
data modify storage cardtable:i18n value set from storage wenfei:io result.correct.text
function cardtable:i18n/coerce
data modify storage cardtable:i18n nbt.v0 set from storage cardtable:i18n component
tellraw @a[tag=wq.audience] [{"translate":"fimel_card.game.08.wenfei.round.resolve.text_001","fallback":"正确问题：",color:"gold"},{nbt:"nbt.v0",storage:"cardtable:i18n",interpret:true}]
# 原中文：["本轮排列：\n"]
tellraw @a[tag=wq.audience] [{"translate":"fimel_card.game.08.wenfei.round.resolve.text_002","fallback":"本轮排列：\n",color:"aqua"},{nbt:"result.placed[]",storage:"wenfei:io",interpret:true,separator:{text:""}}]
# 原中文：[" 本轮获得 "," 分。"]
tellraw @a[tag=wq.audience] [{selector:"@a[tag=wq.audience,scores={wq_guess=1},limit=1]"},{"translate":"fimel_card.game.08.wenfei.round.resolve.text_003","fallback":" 本轮获得 "},{score:{name:"@s",objective:"wq_gain"}},{"translate":"fimel_card.game.08.wenfei.round.resolve.text_004","fallback":" 分。",color:"green"}]
# 原中文：[" 累计："," 分"]
execute as @a[tag=wq.audience] run tellraw @a[tag=wq.audience] [{selector:"@s"},{"translate":"fimel_card.game.08.wenfei.round.resolve.text_005","fallback":" 累计："},{score:{name:"@s",objective:"wq_score"}},{"translate":"fimel_card.game.08.wenfei.round.resolve.text_006","fallback":" 分"}]
function wenfei:log {text:"回合结算完成"}
function wenfei:hud/update
function wenfei:round/next
