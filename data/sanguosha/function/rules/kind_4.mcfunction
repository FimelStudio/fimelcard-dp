# 原中文：["本出牌阶段已经使用过酒。"]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_wineused matches 1 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_4.text_001","fallback":"本出牌阶段已经使用过酒。","color":"red"}}
