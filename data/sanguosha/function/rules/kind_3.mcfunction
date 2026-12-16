# 原中文：["你的体力已满；出牌阶段只能对自己使用桃。"]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp >= @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_3.text_001","fallback":"你的体力已满；出牌阶段只能对自己使用桃。","color":"red"}}
