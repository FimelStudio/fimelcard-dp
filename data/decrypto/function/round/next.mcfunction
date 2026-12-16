function decrypto:player/audience
scoreboard players add @s dc_round 1
# 原中文：["[谍报风云] ","五轮结束，合作队获胜！"]
execute if score @s dc_mode matches 3 if score @s dc_round matches 6.. run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.next.text_007","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.round.next.text_001","fallback":"五轮结束，合作队获胜！",color:'gold'}]
# 原中文：["合作队获胜"]
execute if score @s dc_mode matches 3 if score @s dc_round matches 6.. run function cardtable:game/result/title {audience:"@a[tag=dc.audience]",title:{"translate":"fimel_card.game.06.decrypto.round.next.text_002","fallback":"合作队获胜",color:"green",bold:true},subtitle:{selector:"@a[tag=dc.audience,scores={dc_team=1}]",separator:{text:"、"}}}
execute if score @s dc_mode matches 3 if score @s dc_round matches 6.. run function decrypto:game/finish
execute if score @s dc_mode matches 3 if score @s dc_round matches 6.. run return 0
# 原中文：["[谍报风云] ","已完成设定的 "," 轮，回合数耗尽，本局结束。"]
execute if score @s dc_mode matches 4 if score @s dc_round > @s dc_round_limit run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.next.text_007","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.round.next.text_003","fallback":"已完成设定的 ",color:'yellow'},{score:{name:'@s',objective:'dc_round_limit'},color:'gold'},{"translate":"fimel_card.game.06.decrypto.round.next.text_004","fallback":" 轮，回合数耗尽，本局结束。",color:'yellow'}]
# 原中文：["回合数耗尽","双方未达成胜利条件"]
execute if score @s dc_mode matches 4 if score @s dc_round > @s dc_round_limit run function cardtable:game/result/title {audience:"@a[tag=dc.audience]",title:{"translate":"fimel_card.game.06.decrypto.round.next.text_005","fallback":"回合数耗尽",color:"yellow",bold:true},subtitle:{"translate":"fimel_card.game.06.decrypto.round.next.text_006","fallback":"双方未达成胜利条件"}}
execute if score @s dc_mode matches 4 if score @s dc_round > @s dc_round_limit run function decrypto:game/finish
execute if score @s dc_mode matches 4 if score @s dc_round > @s dc_round_limit run return 0
# 整局沿用开局词条和累计电报记录；回合间只生成新数字密码。
function decrypto:round/announce_start
function decrypto:words/announce_private
scoreboard players set @s dc_state 1
scoreboard players set @s dc_pos 1
scoreboard players set @s dc_clue 0
scoreboard players operation #ctx dc_ctx = @s dc_id
# 三人模式中合作队两人每轮交换加密/解密，截密者身份保持不变。
execute if score @s dc_mode matches 3 as @a[tag=dc.player,scores={dc_team=1}] if score @s dc_id = #ctx dc_ctx run function decrypto:player/toggle_encoder
function decrypto:roles/update
function decrypto:player/announce_roles
function decrypto:player/announce_public
function decrypto:round/generate_code
scoreboard players operation @s dc_w1 = #code1 dc_ctx
scoreboard players operation @s dc_w2 = #code2 dc_ctx
scoreboard players operation @s dc_w3 = #code3 dc_ctx
function decrypto:round/start_white_prompt
