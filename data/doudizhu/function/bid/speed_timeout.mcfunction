function doudizhu:player/audience
dialog clear @a[tag=dd.audience]
# 原中文：["手速制：15秒内无人叫地主，重新发牌，本局不计分。"]
tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.bid.speed_timeout.text_001","fallback":"手速制：15秒内无人叫地主，重新发牌，本局不计分。",color:"yellow"}
function doudizhu:deal/start
