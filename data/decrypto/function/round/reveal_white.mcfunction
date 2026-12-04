function decrypto:player/audience
# 红队提交完成后立即公开提示，并依次进行蓝队拦截、红队解密。
# 原中文：["[红队提示] "]
tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.reveal_white.text_001","fallback":"[红队提示] ",color:'red'},{nbt:'white.1',storage:'decrypto:round',interpret:true,color:'aqua'},{text:'　/　',color:'gray'},{nbt:'white.2',storage:'decrypto:round',interpret:true,color:'aqua'},{text:'　/　',color:'gray'},{nbt:'white.3',storage:'decrypto:round',interpret:true,color:'aqua'}]
# 原中文：["[谍报风云] ","请讨论并填写红队密码。第一轮不进行拦截。"]
tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.reveal_white.text_003","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.round.reveal_white.text_002","fallback":"请讨论并填写红队密码。第一轮不进行拦截。",color:'yellow'}]
execute if score @s dc_round matches 1 run scoreboard players set @s dc_state 6
execute unless score @s dc_round matches 1 run scoreboard players set @s dc_state 5
# 将已公开提示保存在本桌控制器，避免持续显示读取到另一桌的临时存储。
data modify entity @s data.decrypto.active_clues set from storage decrypto:round white
function decrypto:hud/clues
function decrypto:round/open_guess
