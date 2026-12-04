scoreboard players set @s sk_state 1
scoreboard players add @s sk_round 1
scoreboard players set @s sk_bid 0
scoreboard players set @s sk_total 0
scoreboard players set @s sk_flipped 0
scoreboard players set @s sk_lead 0
scoreboard players operation @s sk_turn = @s sk_first
function skull:round/epoch
function skull:player/audience
scoreboard players set @a[tag=sk.audience] sk_count 0
scoreboard players set @a[tag=sk.audience] sk_done 0
scoreboard players set @a[tag=sk.audience] sk_pass 0
function skull:round/reset_seat {seat:1}
function skull:round/reset_seat {seat:2}
function skull:round/reset_seat {seat:3}
function skull:round/reset_seat {seat:4}
function skull:round/reset_seat {seat:5}
function skull:round/reset_seat {seat:6}
function skull:round/reset_seat {seat:7}
function skull:round/reset_seat {seat:8}
# 原中文：["[骷髅牌] 第 ","@s"," 轮：每人选中一张手牌按Q秘密扣下；紫色染料按Q打开叫号等操作界面。"]
tellraw @a[tag=sk.audience] [{"translate":"fimel_card.game.09.skull.round.begin.text_001","fallback":"[骷髅牌] 第 ",color:"gold"},{score:{name:"@s",objective:"sk_round"}},{"translate":"fimel_card.game.09.skull.round.begin.text_002","fallback":" 轮：每人选中一张手牌按%1$s秘密扣下；紫色染料按%1$s打开叫号等操作界面。","with":[{"keybind":"key.drop"}]}]
execute as @a[tag=sk.audience] run function skull:hand/sync
function skull:hud/update
function skull:ui/refresh
function skull:log {text:"新回合：同步首次扣牌"}
